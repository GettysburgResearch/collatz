import Mathlib.Tactic.Ring

/-!
Finite identities for the half-line recurrence in CATALAN.md.
A stage stores an ordinary source, the distance above the lower
barrier in reverse time, and the number of odd departures.
The analytical mixing and asymptotic estimates are separate.
-/

namespace IntegralOrbits.Catalan

def addBit (s : Int × Int) (b : Bool) : Int × Int :=
  let t := if b then s.1 + 1 else s.1 - 1
  (t, min s.2 t)

/-- The state at a cut includes the current height in the running minimum. -/
def mark (w : List Bool) := w.foldl addBit (0,0)

lemma low_le_height (w : List Bool) : (mark w).2 ≤ (mark w).1 := by
  suffices ∀ s : Int × Int, s.2 ≤ s.1 →
      (w.foldl addBit s).2 ≤ (w.foldl addBit s).1 from this (0,0) (by decide)
  induction w with
  | nil => exact fun _ h => h
  | cons a w ih => exact fun s _ => ih (addBit s a) (min_le_right _ _)

/-- Swapping adjacent complete odd gaps 1 and 2 in any context preserves both marks. -/
theorem swap (p s : List Bool) :
    mark (p ++ [true, true, false] ++ s) =
    mark (p ++ [true, false, true] ++ s) := by
  have h := low_le_height p
  simp only [mark, List.foldl_append] at h ⊢
  congr 1
  simp [addBit]
  omega

def T (x : Nat) : Nat := if x % 2 = 0 then x / 2 else (3*x+1)/2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => orbit (T x) n

def odds (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => odds (T x) n + x % 2

structure Site where
  x : Nat
  k : Nat
  q : Nat
  deriving DecidableEq, Repr

def Valid (y n : Nat) (z : Site) : Prop :=
  0 < z.x ∧ orbit z.x n = y ∧ odds z.x n = z.q ∧
  n = z.k + 2*z.q ∧ ∀ i ≤ n, i ≤ z.k + 2*odds z.x i

@[simp] lemma even_T (x : Nat) : T (2*x) = x := by unfold T; split <;> omega
@[simp] lemma odd_T (x : Nat) : T (2*x+1) = 3*x + 2 := by unfold T; split <;> omega

theorem valid_even (x k q y n : Nat) :
    Valid y (n+1) ⟨2*x,k+1,q⟩ ↔ Valid y n ⟨x,k,q⟩ := by
  simp only [Valid, orbit, odds, even_T]
  have h : (2*x)%2 = 0 := by omega
  constructor
  · rintro ⟨hx,he,ho,hq,hm⟩
    refine ⟨by omega,he,by omega,by omega,?_⟩
    intro i hi
    specialize hm (i+1) (by omega)
    simp only [odds, even_T] at hm
    omega
  · rintro ⟨hx,he,ho,hq,hm⟩
    refine ⟨by omega,he,by omega,by omega,?_⟩
    rintro (_|i) hi
    · omega
    · simp only [odds, even_T]
      specialize hm i (by omega)
      omega

theorem valid_odd (x k q y n : Nat) :
    Valid y (n+1) ⟨2*x+1,k,q+1⟩ ↔ Valid y n ⟨3*x+2,k+1,q⟩ := by
  simp only [Valid, orbit, odds, odd_T]
  have h : (2*x+1)%2 = 1 := by omega
  constructor
  · rintro ⟨hx,he,ho,hq,hm⟩
    refine ⟨by omega,he,by omega,by omega,?_⟩
    intro i hi
    specialize hm (i+1) (by omega)
    simp only [odds, odd_T] at hm
    omega
  · rintro ⟨hx,he,ho,hq,hm⟩
    refine ⟨by omega,he,by omega,by omega,?_⟩
    rintro (_|i) hi
    · omega
    · simp only [odds, odd_T]
      specialize hm i (by omega)
      omega

def evenParent (z : Site) : Site := ⟨2*z.x,z.k+1,z.q⟩
def oddParent (z : Site) : Site := ⟨2*(z.x/3)+1,z.k-1,z.q+1⟩
def parents (z : Site) : List Site :=
  if z.x % 3 = 2 ∧ 0 < z.k then [evenParent z, oddParent z] else [evenParent z]

def column (y : Nat) : Nat → List Site
  | 0 => [⟨y,0,0⟩]
  | n+1 => (column y n).flatMap parents

lemma even_mem (z : Site) : evenParent z ∈ parents z := by
  unfold parents
  split <;> simp

lemma odd_mem (x k q : Nat) : (⟨2*x+1,k,q+1⟩ : Site) ∈ parents ⟨3*x+2,k+1,q⟩ := by
  have ha : (3*x+2)%3 = 2 := by omega
  have hb : (3*x+2)/3 = x := by omega
  simp [parents, ha, oddParent, hb]

lemma parents_valid {y n : Nat} {a z : Site} (ha : Valid y n a)
    (hz : z ∈ parents a) : Valid y (n+1) z := by
  unfold parents at hz
  split at hz
  · rename_i h
    rcases List.mem_cons.mp hz with he | ho
    · rw [he]
      exact (valid_even _ _ _ _ _).mpr ha
    · have hm : z = oddParent a := List.mem_singleton.mp ho
      rw [hm]
      obtain ⟨x,k,q⟩ := a
      change x%3 = 2 ∧ k>0 at h
      let j := x / 3
      have hj : x = 3*j+2 := by dsimp [j]; omega
      have hk : k = k-1+1 := by omega
      apply (valid_odd j (k-1) q y n).mpr
      rwa [← hj, ← hk]
  · rw [List.mem_singleton.mp hz]
    exact (valid_even _ _ _ _ _).mpr ha

theorem membership {y : Nat} (hy : 0 < y) (n : Nat) (z : Site) :
    z ∈ column y n ↔ Valid y n z := by
  induction n generalizing z with
  | zero =>
    rcases z with ⟨x,k,q⟩
    simp [column, Valid, odds, orbit]
    omega
  | succ n ih =>
    rw [column, List.mem_flatMap]
    constructor
    · rintro ⟨a,ha,hz⟩
      exact parents_valid ((ih a).mp ha) hz
    · intro h
      rcases z with ⟨x,k,q⟩
      by_cases hx : x%2 = 0
      · obtain ⟨u,rfl⟩ : ∃ u, x=2*u := ⟨x/2,by omega⟩
        obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := by
          have ht := h.2.2.2.2 1 (Nat.succ_pos _)
          simp only [odds] at ht
          exact ⟨k-1,by omega⟩
        exact ⟨⟨u,j,q⟩,(ih _).mpr ((valid_even _ _ _ _ _).mp h),even_mem _⟩
      · obtain ⟨u,rfl⟩ : ∃ u, x=2*u+1 := ⟨x/2,by omega⟩
        obtain ⟨j,rfl⟩ : ∃ j, q=j+1 := by
          have ht := h.2.2.1
          simp only [odds] at ht
          exact ⟨q-1,by omega⟩
        exact ⟨⟨3*u+2,k+1,j⟩,(ih _).mpr ((valid_odd _ _ _ _ _).mp h),odd_mem _ _ _⟩

lemma parents_disjoint {a b z : Site} (ha : z ∈ parents a) (hb : z ∈ parents b) :
    a = b := by
  rcases a with ⟨x,k,q⟩
  rcases b with ⟨u,j,p⟩
  rcases z with ⟨v,l,r⟩
  unfold parents at ha hb
  split at ha <;> split at hb <;>
    simp only [List.mem_cons, List.not_mem_nil, or_false, evenParent, oddParent, Site.mk.injEq]
      at * <;> omega

lemma parents_nodup (a : Site) : (parents a).Nodup := by
  unfold parents
  split <;> simp [evenParent, oddParent]

lemma flat_parents {s : List Site} (h : s.Nodup) : (s.flatMap parents).Nodup := by
  induction s with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at h
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨parents_nodup _,ih h.2,?_⟩
    rintro z hz z' hz' rfl
    obtain ⟨b,hb,hm⟩ := List.mem_flatMap.mp hz'
    exact h.1 ((parents_disjoint hz hm).symm ▸ hb)

theorem no_duplicates (y n : Nat) : (column y n).Nodup := by
  induction n with
  | zero => simp [column]
  | succ _ ih => exact flat_parents ih

theorem distinct_sources {y n : Nat} (hy : 0 < y) {z u : Site}
    (hz : z ∈ column y n) (hu : u ∈ column y n) (h : z.x = u.x) : z = u := by
  obtain ⟨x,k,q⟩ := z
  obtain ⟨v,l,p⟩ := u
  rcases (membership hy n _).mp hz with ⟨_,_,h₁,h₂,_⟩
  rcases (membership hy n _).mp hu with ⟨_,_,h₃,h₄,_⟩
  change x = v at h
  subst v
  simp only [Site.mk.injEq] at *
  exact ⟨trivial, by omega, by omega⟩

/-- Strong interval enclosure. The source lies in ((y-1)/A,y/A]. -/
def Bound (y n : Nat) (z : Site) :=
  2^n * (y-1) + 2^z.k * 3^z.q ≤ 3^z.q * z.x ∧ 3^z.q * z.x ≤ 2^n * y

lemma even_bound {y n : Nat} {z : Site} (h : Bound y n z) :
    Bound y (n+1) (evenParent z) := by
  rcases h with ⟨hl,hu⟩
  simp only [Bound,evenParent,pow_succ]
  constructor
  · convert Nat.mul_le_mul_left 2 hl using 1 <;> ring
  · convert Nat.mul_le_mul_left 2 hu using 1 <;> ring

lemma odd_bound {y n : Nat} {z : Site} (h : Bound y n z)
    (hc : z.x%3=2 ∧ 0<z.k) : Bound y (n+1) (oddParent z) := by
  rcases z with ⟨x,_|k,q⟩
  · exact False.elim (Nat.lt_irrefl 0 hc.2)
  · change x%3=2 ∧ 0<k+1 at hc
    let j := x / 3
    have hx : x = 3*j+2 := by dsimp [j]; omega
    rcases h with ⟨hl,hu⟩
    change 2^n*(y-1) + 2^(k+1) * 3^q ≤ 3^q*x at hl
    change 3^q*x ≤ 2^n*y at hu
    rw [hx] at hl hu
    change 2^(n+1)*(y-1) + 2^k * 3^(q+1) ≤ 3^(q+1)*(2*j+1) ∧
       3^(q+1)*(2*j+1) ≤ 2^(n+1)*y
    have h1 : 3^q ≤ 2^k*3^q := by
      have := Nat.mul_le_mul_right (3^q) (show 1 ≤ 2^k from Nat.pow_pos (by decide))
      simpa using this
    constructor
    · have h2 := Nat.mul_le_mul_left 2 hl
      ring_nf at h2 h1 ⊢
      omega
    · have h2 := Nat.mul_le_mul_left 2 hu
      ring_nf at h2 ⊢
      omega

theorem enclosure {y : Nat} (hy : 0<y) {n : Nat} {z : Site} (hz : z ∈ column y n) :
    Bound y n z := by
  induction n generalizing z with
  | zero =>
    simp only [column, List.mem_singleton] at hz
    simp [hz, Bound]
    omega
  | succ n ih =>
    obtain ⟨u,hu,h⟩ := List.mem_flatMap.mp hz
    unfold parents at h
    split at h
    · rename_i hc
      rcases List.mem_cons.mp h with he | ho
      · exact he.symm ▸ even_bound (ih hu)
      · exact (List.mem_singleton.mp ho).symm ▸ odd_bound (ih hu) hc
    · exact (List.mem_singleton.mp h).symm ▸ even_bound (ih hu)

/-- Masses have the common denominator 2^n suppressed. -/
def atLevel (k : Nat) (z : Site) := if z.k = k then 3^z.q else 0
def atTrit (k : Nat) (z : Site) := if z.x % 3 = 2 then atLevel k z else 0
def sumOver (f : Site → Nat) (l : List Site) := (l.map f).sum

lemma sum_nil (f : Site → Nat) : sumOver f [] = 0 := rfl
lemma sum_cons (f : Site → Nat) (z : Site) (l : List Site) :
    sumOver f (z::l) = f z + sumOver f l := rfl
lemma sum_append (f : Site → Nat) (l t : List Site) :
    sumOver f (l++t) = sumOver f l + sumOver f t := by
  simp [sumOver,List.sum_append]

lemma one_row (k : Nat) (z : Site) :
    sumOver (atLevel k) (parents z) =
      (if k=0 then 0 else atLevel (k-1) z) + 3*atTrit (k+1) z := by
  unfold parents
  split <;> simp only [sum_cons,sum_nil,atTrit,atLevel,evenParent,oddParent,pow_succ]
  all_goals split_ifs <;> omega

theorem row (k : Nat) (l : List Site) :
    sumOver (atLevel k) (l.flatMap parents) =
      (if k=0 then 0 else sumOver (atLevel (k-1)) l) + 3*sumOver (atTrit (k+1)) l := by
  induction l with
  | nil => simp [sumOver]
  | cons a t ih =>
    rw [List.flatMap_cons,sum_append,ih,one_row]
    simp only [sum_cons]
    split <;> omega

theorem transition (y n k : Nat) :
    sumOver (atLevel k) (column y (n+1)) =
      (if k=0 then 0 else sumOver (atLevel (k-1)) (column y n)) +
      3*sumOver (atTrit (k+1)) (column y n) :=
  row _ _

def moment (z : Site) := (z.k+1)*3^z.q
def opportunity (z : Site) := z.k*3^z.q
def taken (z : Site) := if z.x%3=2 then opportunity z else 0

lemma moment_step (z : Site) :
    sumOver moment (parents z) + opportunity z = 2*moment z + 3*taken z := by
  unfold parents
  split
  · rename_i hc
    simp only [sum_cons,sum_nil,moment,evenParent,oddParent,opportunity,taken,
      hc.1,ite_true,pow_succ]
    rw [show z.k-1+1=z.k by omega]
    ring
  · rename_i hc
    simp only [sum_cons,sum_nil,moment,evenParent,opportunity,taken]
    split
    · have hz : z.k = 0 := by omega
      rw [hz]
      ring
    · ring

lemma moment_list (l : List Site) :
    sumOver moment (l.flatMap parents) + sumOver opportunity l =
       2*sumOver moment l + 3*sumOver taken l := by
  induction l with
  | nil => simp [sumOver]
  | cons a l ih =>
    rw [List.flatMap_cons,sum_append,sum_cons,sum_cons,sum_cons]
    have := moment_step a
    omega

/-- With the common denominator restored, only the signed trit term
changes the first moment of the killed simple walk. -/
theorem first_moment (y n : Nat) :
    sumOver moment (column y (n+1)) + sumOver opportunity (column y n) =
       2*sumOver moment (column y n) + 3*sumOver taken (column y n) :=
  moment_list _

#print axioms swap
#print axioms membership
#print axioms no_duplicates
#print axioms distinct_sources
#print axioms enclosure
#print axioms transition
#print axioms first_moment

end IntegralOrbits.Catalan
