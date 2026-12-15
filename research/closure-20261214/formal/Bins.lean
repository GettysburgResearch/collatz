import Witness

/-!
Reduction to a finite residue-avoidance test at each dyadic scale. The uniform
claim across all scales remains open. The cleared denominators avoid real
powers, exponentials, and any analytic assumptions on the gap law.
-/
namespace Collatz.Gaps

def Band (g k : Nat) := 512 ≤ g ∧ g < 12*3^k ∧ 50*k ≤ 19*g

/-- At fixed scale and trit height the only required clock totals span at most four integers. -/
def Bin (g k t : Nat) := 2^t * 3^k < g*3^g ∧ g*3^g < 12*(2^t * 3^k)

/-- Retaining the exact endpoint halves the maximum number of clock totals. -/
def Tight (g D t : Nat) := 2^t*D < g*3^g ∧ g*3^g < 4*(2^t*D)

/-- A positive-gap address in a given trit band, with a positive odd representative. -/
def Address (g k : Nat) (w : List Nat) (D : Nat) :=
    w.length = g ∧ (∀ a ∈ w, 0 < a) ∧ D%2 = 1 ∧ 3^k ≤ D ∧ D < 3*3^k ∧
    D < 3^g ∧ (2^w.sum*D) % 3^g = offset w % 3^g

theorem Bin.four {g k t u : Nat} (ht : Bin g k t) (hu : Bin g k u) : t ≤ u+3 := by
  apply Nat.le_of_not_gt
  intro h
  have hc : 2^t * 3^k < 2^t * 3^k := by
    calc
      _ < g*3^g := ht.1
      _ < 12*(2^u * 3^k) := hu.2
      _ ≤ 16*(2^u * 3^k) := Nat.mul_le_mul_right _ (by decide)
      _ = 2^(u+4) * 3^k := by rw [Nat.pow_add, Nat.mul_comm (2^u) (2^4), Nat.mul_assoc]
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) h)
  exact Nat.lt_irrefl _ hc

theorem Tight.two {g D t u : Nat} (ht : Tight g D t) (hu : Tight g D u) : t ≤ u+1 := by
  apply Nat.le_of_not_gt
  intro h
  have hc : 2^t*D < 2^t*D := by
    calc
      _ < g*3^g := ht.1
      _ < 4*(2^u*D) := hu.2
      _ = 2^(u+2)*D := by rw [Nat.pow_add, Nat.mul_comm (2^u) (2^2), Nat.mul_assoc]
      _ ≤ _ := Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) h)
  exact Nat.lt_irrefl _ hc

theorem Bin.bound {g k t : Nat} (ht : Bin g k t) : t < 3*g := by
  have hb : 2^t < 2^(3*g) := by
    calc
      _ ≤ 2^t * 3^k := Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide))
      _ < g*3^g := ht.1
      _ ≤ 2^g * 4^g := Nat.mul_le_mul (Nat.le_of_lt Nat.lt_two_pow_self)
        (Nat.pow_le_pow_left (by decide) _)
      _ = _ := by rw [← Nat.mul_pow, Nat.pow_mul]
  exact Nat.lt_of_not_ge (fun h =>
    Nat.not_le_of_gt hb (Nat.pow_le_pow_right (by decide) h))

theorem Tight.bin {g D k t : Nat} (h : Tight g D t) (hl : 3^k ≤ D)
    (hr : D < 3*3^k) : Bin g k t := by
  refine ⟨Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ hl) h.1,?_⟩
  calc
    _ < 4*(2^t*D) := h.2
    _ ≤ 4*(2^t*(3*3^k)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.le_of_lt hr))
    _ = _ := by grind

theorem Trace.tight {g m D : Nat} {w : List Nat} (h : Trace m g w D)
    (hm : 0 < m) (hl : 2*m ≤ g) (hr : g < 4*m) : Tight g D w.sum := by
  constructor
  · apply Nat.lt_of_mul_lt_mul_right (a := m^g)
    calc
      _ ≤ (3*m+1)^g * m := h.distortion
      _ = m*(3*m+1)^g := Nat.mul_comm _ _
      _ < g*(3*m)^g := price hm hl (Nat.le_of_lt hr)
      _ = _ := by rw [Nat.mul_pow, Nat.mul_assoc]
  · calc
      _ < (4*m)*3^g := Nat.mul_lt_mul_of_pos_right hr (Nat.pow_pos (by decide))
      _ = 4*(3^g*m) := by ac_rfl
      _ ≤ 4*(2^w.sum*D) := Nat.mul_le_mul_left _ (by rw [h.affine]; omega)

/-- Every actual least failure gives an address in the narrow bins. -/
theorem First.collision {m : Nat} (hm : First m) :
    ∃ g k w D, Dyadic g ∧ Band g k ∧ Address g k w D ∧
      Bin g k w.sum ∧ Tight g D w.sum ∧ Trace m g w D ∧
      2*m ≤ g ∧ g < 4*m ∧ m ≤ D ∧ 50*k < 19*g := by
  obtain ⟨g,hd,hg,hl,hr⟩ := scale hm.large
  obtain ⟨w,D,hw⟩ := hm.trace g
  have hD : m ≤ D := hw.reach ▸ hm.floor w.sum
  obtain ⟨k,hkl,hkr⟩ := trit (Nat.lt_of_lt_of_le hm.pos hD)
  have hk := trit_bound hd hg hl hw.height hkl
  have hb : D < 3^g := by
    calc
      _ < 3*3^k := hkr
      _ = 3^(k+1) := by rw [Nat.pow_succ, Nat.mul_comm]
      _ ≤ _ := Nat.pow_le_pow_right (by decide) (by omega)
  have ht := hw.tight hm.pos hl hr
  have hadd : Address g k w D := by
    refine ⟨hw.len,hw.positive,hw.odd,hkl,hkr,hb,?_⟩
    rw [hw.affine, Nat.add_mul_mod_self_left]
  exact ⟨g,k,w,D,hd,⟨hg,by omega,by omega⟩,hadd,ht.bin hkl hkr,ht,
    hw,hl,hr,hD,hk⟩

/-- Open sufficient condition at the coarse trit band: exclude individual
words with cost above one but below the factor-12 ceiling. -/
def EmptyBins := ∀ g k w D, Dyadic g → Band g k → Address g k w D → ¬ Bin g k w.sum

/-- A weaker open sufficient condition using the actual endpoint. -/
def EmptyTight := ∀ g k w D, Dyadic g → Band g k → Address g k w D → ¬ Tight g D w.sum

theorem of_tight (h : EmptyTight) : ReachesOne := by
  apply Classical.byContradiction
  intro hf
  obtain ⟨_,hm⟩ := first_failure hf
  obtain ⟨g,k,w,D,hd,hb,ha,_,ht,_⟩ := hm.collision
  exact h g k w D hd hb ha ht

theorem of_bins (h : EmptyBins) : ReachesOne := by
  apply of_tight
  intro g k w D hd hb ha ht
  exact h g k w D hd hb ha (ht.bin ha.2.2.2.1 ha.2.2.2.2.1)

end Collatz.Gaps
