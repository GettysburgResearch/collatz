import Orbit12Clocks

/-!
Finite arithmetic for comparison at arbitrary odd counts.
The order of the lists is chronological. Integers x are representatives
of ternary residues, with no binary condition until positive_landing.
-/
namespace AllClocks

open Orbit12.Clocks

def joint (w : Word) (x : Int) (v : Word) : Prop :=
  (3:Int)^wt v ∣ 2^v.length * (3^wt w * x + num w) - 2^w.length * num v

def shadow (w u : Word) : Prop :=
  wt w = wt u ∧ (3:Int)^wt w ∣ 2^u.length * num w - 2^w.length * num u

variable {w u v a b : Word} {x y : Int} {j : Nat}

theorem positive_landing (hw : hits w x y) (hy : 0 < y) :
    joint w x v ↔ ∃ z : Int, 0 < z ∧ hits v z y := by
  have eq := formula hw
  constructor
  · intro h
    apply realize _ _ hy
    apply cancel_power (k := w.length)
    unfold joint at h
    obtain ⟨t,ht⟩ := h
    rw [←eq] at ht
    refine ⟨t, ?_⟩
    grind
  · rintro ⟨z,_,hv⟩
    unfold joint
    rw [←eq]
    have f := formula hv
    refine ⟨2^w.length*z, ?_⟩
    grind

theorem common_tail (h : joint w x v) (b : Word) :
    joint (w++b) x (v++b) := by
  unfold joint at *
  obtain ⟨t,ht⟩ := h
  rw [wt_append, wt_append, List.length_append, List.length_append,
    num_append, num_append, Int.pow_add, Int.pow_add, Int.pow_add, Int.pow_add]
  refine ⟨2^b.length*t, ?_⟩
  grind

theorem unique_class (h : joint w x v) (h' : joint w y v)
    (cnt : wt v = j + wt w) : (3:Int)^j ∣ x-y := by
  obtain ⟨r,hr⟩ := h
  obtain ⟨s,hs⟩ := h'
  rw [cnt, Int.pow_add] at hr hs
  have aux : (3:Int)^wt w * (2^v.length*(x-y)) = 3^wt w * (3^j*(r-s)) := by grind
  have pos : 0 < (3:Int)^wt w := Int.pow_pos (by decide)
  exact cancel_power (k := v.length) ⟨r-s,Int.eq_of_mul_eq_mul_left (Int.ne_of_gt pos) aux⟩

theorem peel (h : joint w x (a++u)) (cnt : wt w = wt u) :
    shadow w u := by
  refine ⟨cnt, ?_⟩
  obtain ⟨t,ht⟩ := h
  rw [wt_append, num_append, List.length_append, Int.pow_add,
    Int.pow_add, ←cnt] at ht
  apply cancel_power (k := a.length)
  refine ⟨3^wt a*t + 2^w.length*num a - 2^a.length*2^u.length*x, ?_⟩
  grind

theorem tail_shadow (h : shadow (a++w) (b++u)) (cnt : wt w = wt u) :
    shadow w u := by
  refine ⟨cnt, ?_⟩
  obtain ⟨_,t,ht⟩ := h
  rw [wt_append, num_append, num_append, List.length_append, List.length_append,
    Int.pow_add, Int.pow_add, Int.pow_add, ←cnt] at ht
  apply cancel_power (k := a.length+b.length)
  rw [Int.pow_add]
  refine ⟨3^wt a*t - 2^b.length*2^u.length*num a +
                2^a.length*2^w.length*num b, ?_⟩
  grind

theorem shadow_rival (h : shadow w u) {k : Nat} (hl : w.length = u.length+k) :
    Rival w u k := by
  obtain ⟨cnt,t,ht⟩ := h
  refine ⟨hl,cnt,?_⟩
  apply cancel_power (k := u.length)
  rw [hl, Int.pow_add] at ht
  exact ⟨t,by grind⟩

/-- A tail clock bound controls where the cut can be in the rival suffix. -/
theorem cut_bound (h : shadow (a++w) (b++u)) (cnt : wt w = wt u)
    {D : Nat} (bd : ∀ v k, Rival w v k → k ≤ D) :
    b.length + (a++w).length ≤ a.length + (b++u).length + D := by
  have aux := tail_shadow h cnt
  rw [List.length_append, List.length_append]
  by_cases hh : w.length ≤ u.length
  · omega
  · have := bd u (w.length-u.length) (shadow_rival aux (by omega))
    omega

/-- The number of possible suffixes is at most the number of integer
buckets of their real corrections. -/
theorem same_bucket (h : shadow w u) (h' : shadow w v)
    (len : u.length = v.length) (same : bucket u = bucket v) : u = v := by
  obtain ⟨cnt,t,ht⟩ := h
  obtain ⟨cnt',t',ht'⟩ := h'
  apply decode u v len (cnt.symm.trans cnt')
  have hd : (3:Int)^wt w ∣ num u - num v := by
    apply cancel_power (k := w.length)
    rw [len] at ht
    exact ⟨t'-t,by grind⟩
  have eq := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hd)
  unfold bucket at same
  rw [←cnt,←cnt'] at same
  have h1 := Int.emod_add_mul_ediv (num u) (3^wt w)
  have h2 := Int.emod_add_mul_ediv (num v) (3^wt w)
  rw [eq,same] at h1
  omega

#print axioms positive_landing
#print axioms common_tail
#print axioms unique_class
#print axioms peel
#print axioms cut_bound
#print axioms same_bucket

end AllClocks
