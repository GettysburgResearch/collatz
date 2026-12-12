import Std

/-!
Comparing positive Collatz walks with the same terminal and the same
number of odd moves. A rival uses k fewer shortcut steps.
The Bernoulli and dimension arguments are in CLOCKS.md.
-/
namespace Orbit12.Clocks

abbrev Word := List Bool

def wt : Word → Nat
  | [] => 0
  | true :: w => wt w + 1
  | false :: w => wt w

def num : Word → Int
  | [] => 0
  | true :: w => 3 ^ wt w + 2 * num w
  | false :: w => 2 * num w

def hits : Word → Int → Int → Prop
  | [], x, y => x = y
  | true :: w, x, y => ∃ z, 2 * z = 3 * x + 1 ∧ hits w z y
  | false :: w, x, y => ∃ z, 2 * z = x ∧ hits w z y

structure Rival (w v : Word) (k : Nat) : Prop where
  len : w.length = v.length + k
  count : wt w = wt v
  same : (3:Int) ^ wt w ∣ num w - 2^k * num v

def Shortest (w : Word) : Prop :=
  ∀ v k, Rival w v k → k = 0

theorem three_odd (q : Nat) : ∃ z : Int, (3:Int)^q = 2*z+1 := by
  induction q with
  | zero => exact ⟨0, by decide⟩
  | succ q ih =>
    obtain ⟨z, h⟩ := ih
    exact ⟨3*z+1, by rw [Int.pow_succ,h]; omega⟩

theorem cancel_two {q : Nat} {a : Int} (h : (3:Int)^q ∣ 2*a) : (3:Int)^q ∣ a := by
  obtain ⟨z,hz⟩ := three_odd q
  obtain ⟨k,hk⟩ := h
  refine ⟨a-z*k,?_⟩
  grind

theorem cancel_power {q k : Nat} {a : Int}
    (h : (3:Int)^q ∣ 2^k*a) : (3:Int)^q ∣ a := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [Int.pow_succ, Int.mul_comm _ 2, Int.mul_assoc] at h
    exact ih (cancel_two h)

theorem num_nonneg (w : Word) : 0 ≤ num w := by
  induction w with
  | nil => exact Int.le_refl _
  | cons b w ih =>
    have hp : 0 < (3:Int)^wt w := Int.pow_pos (by decide)
    cases b <;> simp only [num] <;> omega

theorem decode (w v : Word) (hl : w.length = v.length)
    (hq : wt w = wt v) (hb : num w = num v) : w = v := by
  induction w generalizing v with
  | nil => cases v <;> simp_all
  | cons b w ih =>
    cases v with
    | nil => simp at hl
    | cons d v =>
      obtain ⟨x,hx⟩ := three_odd (wt w)
      obtain ⟨y,hy⟩ := three_odd (wt v)
      cases b <;> cases d <;> simp only [List.length_cons, wt, num] at hl hq hb
      · exact congrArg (List.cons false) (ih v (by omega) hq (by omega))
      · omega
      · omega
      · have hq' : wt w = wt v := by omega
        rw [hq'] at hb
        exact congrArg (List.cons true) (ih v (by omega) hq' (by omega))

theorem formula {w : Word} {x y : Int} (h : hits w x y) :
    2^w.length * y = 3^wt w * x + num w := by
  induction w generalizing x with
  | nil => simp [wt,num]; exact (show x = y from h).symm
  | cons b w ih =>
    cases b
    · obtain ⟨z,hz,h'⟩ := h
      simp only [List.length_cons,wt,num,Int.pow_succ]
      have := ih h'
      grind
    · obtain ⟨z,hz,h'⟩ := h
      simp only [List.length_cons,wt,num,Int.pow_succ]
      have := ih h'
      grind

theorem realize (w : Word) (y : Int) (hy : 0 < y)
    (h : (3:Int) ^ wt w ∣ 2^w.length * y - num w) :
    ∃ x : Int, 0 < x ∧ hits w x y := by
  induction w with
  | nil => exact ⟨y,hy,rfl⟩
  | cons b w ih =>
    cases b
    · simp only [List.length_cons, wt, num, Int.pow_succ] at h
      have hs : (3:Int)^wt w ∣ 2 * (2^w.length * y - num w) := by
        obtain ⟨r,hr⟩ := h
        refine ⟨r,?_⟩
        grind
      obtain ⟨z,hz,h'⟩ := ih (cancel_two hs)
      exact ⟨2*z,by omega,z,rfl,h'⟩
    · simp only [List.length_cons, wt, num, Int.pow_succ] at h
      obtain ⟨x,hx⟩ := h
      have hs : (3:Int)^wt w ∣ 2 * (2^w.length * y - num w) := by
        refine ⟨3*x+1,?_⟩
        grind
      obtain ⟨z,hz,h'⟩ := ih (cancel_two hs)
      have h'' := formula h'
      have he : 2*z = 3*x+1 := by
        apply Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (Int.pow_pos (m := wt w) (by decide : (0:Int)<3)))
        grind
      exact ⟨x,by omega,z,he,h'⟩

variable {u v w : Word} {k l : Nat}

theorem Rival.landing (h : Rival w v k) {x y : Int} (hy : 0 < y) (hh : hits w x y) :
    ∃ z : Int, 0 < z ∧ hits v z y := by
  apply realize v y hy
  rw [←h.count]
  apply cancel_power (k := k)
  obtain ⟨r,hr⟩ := h.same
  have he := formula hh
  rw [h.len,Int.pow_add] at he
  exact ⟨x+r,by grind⟩

theorem Rival.descent (h : Rival w v k) {x y : Int} (hk : 0 < k)
    (hy : 0 < y) (hh : hits w x y) (small : num w < 3^wt w * x) :
    ∃ z : Int, 0 < z ∧ z < x ∧ hits v z y := by
  obtain ⟨z,hz,hz'⟩ := h.landing hy hh
  have hw := formula hh
  have hv := formula hz'
  rw [h.len, Int.pow_add] at hw
  rw [←h.count] at hv
  have hz0 := num_nonneg v
  have ht : 2 ≤ (2:Int)^k := by
    cases k with
    | zero => omega
    | succ k =>
      rw [Int.pow_succ]
      have : 0 < (2:Int)^k := Int.pow_pos (by decide)
      omega
  have hu : 0 < (3:Int)^wt w := Int.pow_pos (by decide)
  have hpos : 0 < 2^v.length * y := Int.mul_pos (Int.pow_pos (by decide)) hy
  have hcomp := Int.mul_le_mul_of_nonneg_right ht (Int.le_of_lt hpos)
  have he : 2^k * (2^v.length * y) = 3^wt w*x + num w := by grind
  refine ⟨z,hz,?_,hz'⟩
  apply Int.lt_of_mul_lt_mul_left (a := (3:Int)^wt w)
  · omega
  · omega

theorem wt_append (w u : Word) : wt (w++u) = wt w + wt u := by
  induction w with
  | nil => simp [wt]
  | cons b w ih => cases b <;> simp [wt,ih] <;> omega

theorem num_append (w u : Word) :
    num (w++u) = 3^wt u * num w + 2^w.length * num u := by
  induction w with
  | nil => simp [num]
  | cons b w ih =>
    cases b <;> simp only [List.cons_append,List.length_cons,num,wt_append,
                            Int.pow_add,Int.pow_succ,ih] <;> grind

theorem Rival.extend (h : Rival w v k) (u : Word) : Rival (w++u) (v++u) k := by
  refine ⟨by have := h.len; simp only [List.length_append]; omega,
          by rw [wt_append,wt_append,h.count], ?_⟩
  obtain ⟨r,hr⟩ := h.same
  rw [wt_append,num_append,num_append,h.len,Int.pow_add,Int.pow_add]
  exact ⟨r,by grind⟩

theorem Rival.chain (h : Rival w v k) (g : Rival v u l) : Rival w u (k+l) := by
  refine ⟨by have := h.len; have := g.len; omega,h.count.trans g.count,?_⟩
  obtain ⟨r,hr⟩ := h.same
  obtain ⟨s,hs⟩ := g.same
  rw [←h.count] at hs
  rw [Int.pow_add]
  exact ⟨r+2^k*s,by grind⟩

theorem repair (h : Rival w v k)
    (best : ∀ l t, Rival (w++u) l t → t ≤ k) :
    Shortest (v++u) := by
  intro z l g
  have := best z (k+l) ((h.extend u).chain g)
  omega

theorem split_odd (w : Word) (h : 0 < wt w) :
    ∃ u : Word, ∃ j : Nat,
     wt w = wt u+1 ∧ w.length = u.length+j+1 ∧
     num w = 2^j * (3^wt u + 2*num u) := by
  induction w with
  | nil => simp [wt] at h
  | cons b w ih =>
    cases b
    · obtain ⟨u,j,hq,hl,hb⟩ := ih h
      refine ⟨u,j+1,hq,by rw [List.length_cons,hl]; omega,?_⟩
      rw [num,hb,Int.pow_succ]
      grind
    · exact ⟨w,0,rfl,by simp,by simp [num]⟩

theorem prepend_odd (h : Shortest w) : Shortest (true::w) := by
  intro v k g
  have hq := g.count
  have hl := g.len
  rw [wt] at hq
  rw [List.length_cons] at hl
  obtain ⟨u,j,hq',hl',hn'⟩ := split_odd v (by omega)
  have eq : wt w = wt u := by omega
  have r : Rival w u (k+j) := by
    refine ⟨by omega,eq,?_⟩
    obtain ⟨t,ht⟩ := g.same
    rw [num,wt,Int.pow_succ,hn',←eq] at ht
    apply cancel_two
    rw [Int.pow_add]
    exact ⟨3*t+2^k*2^j-1,by grind⟩
  have := h u (k+j) r
  omega

def bucket (w : Word) : Int := num w / 3^wt w

theorem bucket_range {R : Int} (h : num w < R * 3^wt w) :
    0 ≤ bucket w ∧ bucket w < R := by
  have hp : 0 < (3:Int)^wt w := Int.pow_pos (by decide)
  exact ⟨Int.ediv_nonneg (num_nonneg w) (Int.le_of_lt hp),
         Int.ediv_lt_of_lt_mul hp h⟩

theorem fibre (h : Rival w v k) (g : Rival u v k) (same : bucket w = bucket u) :
    w = u := by
  have eq : wt w = wt u := h.count.trans g.count.symm
  apply decode w u (h.len.trans g.len.symm) eq
  unfold bucket at same
  have r := (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h.same))
  have s := (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd g.same))
  have a := Int.emod_add_mul_ediv (num w) (3^wt w)
  have b := Int.emod_add_mul_ediv (num u) (3^wt u)
  rw [eq] at r a same
  rw [r,same] at a
  rw [s] at b
  omega

#print axioms Rival.landing
#print axioms Rival.descent
#print axioms prepend_odd
#print axioms repair
#print axioms fibre

end Orbit12.Clocks
