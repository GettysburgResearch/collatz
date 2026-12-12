import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
A compact well-ordered set attached to a graded component.
The hypotheses express the uniform limit at high grades, finite
superlevels of the coordinate increments, and arbitrarily close
predecessors. COMPONENT.md verifies these hypotheses on a hypothetical
escaping component. The final lemmas check the arithmetic of (7).
-/

namespace OddComponent
open Set Filter Topology
noncomputable section

structure Data (C : Type*) where
  S : C → C
  V : C → ℝ
  L : ℝ
  b : C → ℤ
  step : ∀ x, b (S x) = b x + 1
  up : ∀ x, V x < V (S x)
  pos : ∀ x, 0 < V x
  lt : ∀ x, V x < L
  exists_high : ∀ B, ∃ x, B ≤ b x
  uniform : ∀ r < L, ∃ B, ∀ x, B ≤ b x → r < V x
  jumps : ∀ ε > 0, {x | ε ≤ V (S x) - V x}.Finite
  back : ∀ y, ∀ r < V y, ∃ x, S x = y ∧ r < V x

namespace Data
variable {C : Type*} (D : Data C)

def K (B : ℤ) : Set ℝ :=
  {r | r = D.L ∨ ∃ x, B ≤ D.b x ∧ D.V x = r}

theorem mono {A B : ℤ} (h : A ≤ B) : D.K B ⊆ D.K A := by
  rintro r (h | ⟨x, hx, hr⟩)
  · exact Or.inl h
  exact Or.inr ⟨x, le_trans h hx, hr⟩

theorem bounds (B : ℤ) : D.K B ⊆ Icc 0 D.L := by
  rintro r (rfl | ⟨x, _, rfl⟩)
  · obtain ⟨x, _⟩ := D.exists_high B
    exact ⟨le_trans (D.pos x).le (D.lt x).le, le_rfl⟩
  exact ⟨(D.pos x).le, (D.lt x).le⟩

theorem small_jumps (r : ℝ) {ε : ℝ} (he : 0 < ε) :
    ∃ δ > 0, ∀ x, D.V x ≠ r → |D.V x - r| < δ → D.V (D.S x) - D.V x < ε := by
  let A := D.V '' {x | ε ≤ D.V (D.S x) - D.V x}
  have hf : (A \ {r}).Finite := ((D.jumps ε he).image D.V).sdiff
  have hr : (A \ {r})ᶜ ∈ 𝓝 r := hf.isClosed.isOpen_compl.mem_nhds (by simp)
  obtain ⟨δ, hd, hsub⟩ := Metric.mem_nhds_iff.mp hr
  refine ⟨δ, hd, ?_⟩
  intro x hne hx
  have hm : D.V x ∈ Metric.ball r δ := by simpa [Metric.mem_ball, Real.dist_eq] using hx
  by_contra! h
  exact hsub hm ⟨⟨x, h, rfl⟩, hne⟩

private def Local (B : ℤ) (r : ℝ) : Prop :=
  ∃ δ > 0, ∀ x, B ≤ D.b x → D.V x ≠ r → |D.V x - r| < δ →
    D.V x < r ∧ r ∈ D.K (B+1)

private theorem local_down (B : ℤ) (r : ℝ) (h : D.Local (B+1) r) :
    D.Local B r := by
  obtain ⟨ε, he, hh⟩ := h
  obtain ⟨δ, hd, hsmall⟩ := D.small_jumps r (half_pos he)
  refine ⟨min δ (ε/2), lt_min hd (half_pos he), ?_⟩
  intro x hb hne hx
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hx
  have hu := D.up x
  have hg : B+1 ≤ D.b (D.S x) := by rw [D.step]; omega
  by_cases hy : D.V (D.S x) = r
  · exact ⟨hu.trans_eq hy, Or.inr ⟨D.S x, hg, hy⟩⟩
  have hnear : |D.V (D.S x) - r| < ε := by
    obtain ⟨hl, hr⟩ := abs_lt.mp h₂
    have hj := hsmall x hne h₁
    apply abs_lt.mpr
    constructor <;> linarith
  obtain ⟨hlt, hm⟩ := hh _ hg hy hnear
  exact ⟨hu.trans hlt, D.mono (show B+1 ≤ B+1+1 by omega) hm⟩

private theorem local_all (B : ℤ) (r : ℝ) : D.Local B r := by
  by_cases h : r < D.L
  · obtain ⟨A, hA⟩ := D.uniform ((r+D.L)/2) (by linarith)
    have ht : D.Local (max A B) r := by
      refine ⟨(D.L-r)/2, by linarith, ?_⟩
      intro x hx _ hclose
      have hhigh := hA x (le_trans (le_max_left _ _) hx)
      have := (abs_lt.mp hclose).2
      exfalso
      linarith
    have hi : ∀ n : ℕ, D.Local (max A B - n) r := by
      intro n
      induction n with
      | zero => simpa
      | succ n ih =>
        apply D.local_down
        rwa [show max A B - (↑(n+1) : ℤ) + 1 = max A B - (↑n : ℤ) by omega]
    have hh := hi (max A B - B).toNat
    rwa [Int.toNat_of_nonneg (by omega), sub_sub_cancel] at hh
  · by_cases hr : r = D.L
    · subst r
      exact ⟨1, by norm_num, fun x _ _ _ => ⟨D.lt x, Or.inl rfl⟩⟩
    refine ⟨r-D.L, sub_pos.mpr (lt_of_le_of_ne (not_lt.mp h) (Ne.symm hr)), ?_⟩
    intro x _ _ hclose
    have := (abs_lt.mp hclose).1
    have := D.lt x
    exfalso
    linarith

/-- There are no accumulation points from the right. -/
theorem local_gap (B : ℤ) (r : ℝ) :
    ∃ δ > 0, ∀ t ∈ D.K B, t ≠ r → |t-r| < δ → t < r ∧ r ∈ D.K (B+1) := by
  obtain ⟨ε, he, hh⟩ := D.local_all B r
  by_cases hr : D.L = r
  · refine ⟨ε, he, ?_⟩
    rintro t (rfl | ⟨x, hx, rfl⟩) hne ht
    · exact (hne hr).elim
    exact hh x hx hne ht
  refine ⟨min ε |D.L-r|, lt_min he (abs_pos.mpr (sub_ne_zero.mpr hr)), ?_⟩
  rintro t (rfl | ⟨x, hx, rfl⟩) hne ht
  · exact (lt_irrefl _ (lt_min_iff.mp ht).2).elim
  exact hh x hx hne (lt_min_iff.mp ht).1

theorem acc_iff (B : ℤ) (r : ℝ) : AccPt r (𝓟 (D.K B)) ↔ r ∈ D.K (B+1) := by
  rw [accPt_iff_nhds]
  constructor
  · intro h
    obtain ⟨δ, hd, hh⟩ := D.local_gap B r
    obtain ⟨t, ⟨ht, hm⟩, hne⟩ := h _ (Metric.ball_mem_nhds r hd)
    exact (hh t hm hne (by simpa [Metric.mem_ball, Real.dist_eq] using ht)).2
  · intro h U hu
    obtain ⟨l, u, ⟨hl, hr⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hu
    rcases h with rfl | ⟨y, hy, rfl⟩
    · obtain ⟨A, hA⟩ := D.uniform l hl
      obtain ⟨x, hx⟩ := D.exists_high (max A B)
      have he := D.lt x
      exact ⟨D.V x, ⟨hsub ⟨hA x (by omega), he.trans hr⟩,
        Or.inr ⟨x, by omega, rfl⟩⟩, he.ne⟩
    obtain ⟨x, hx, hlx⟩ := D.back y l hl
    have he := (D.up x).trans_eq (congrArg D.V hx)
    have hb := D.step x
    rw [hx] at hb
    exact ⟨D.V x, ⟨hsub ⟨hlx, he.trans hr⟩, Or.inr ⟨x, by omega, rfl⟩⟩, he.ne⟩

theorem compact (B : ℤ) : IsCompact (D.K B) := by
  apply isCompact_Icc.of_isClosed_subset _ (D.bounds B)
  apply isClosed_of_closure_subset
  intro r hr
  by_cases hm : r ∈ D.K B
  · exact hm
  have ha : AccPt r (𝓟 (D.K B)) := by
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨t, ht⟩ := mem_closure_iff_nhds.mp hr U hU
    exact ⟨t, ht, fun he => hm (he ▸ ht.2)⟩
  exact D.mono (show B ≤ B+1 by omega) ((D.acc_iff B r).mp ha)

theorem least (B : ℤ) {s : Set ℝ} (hs : s ⊆ D.K B) (hne : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, x ≤ y := by
  have hb : BddBelow s := ⟨0, fun _ hx => (D.bounds B (hs hx)).1⟩
  obtain ⟨δ, hd, hh⟩ := D.local_gap B (sInf s)
  obtain ⟨x, hx, ht⟩ := exists_lt_of_csInf_lt hne (show sInf s < sInf s + δ by linarith)
  have hle := csInf_le hb hx
  have he : x = sInf s := by
    by_contra h
    exact (hh x (hs hx) h (abs_lt.mpr (by constructor <;> linarith))).1.not_ge hle
  exact ⟨x, hx, fun y hy => he.le.trans (csInf_le hb hy)⟩

theorem intersection (B : ℤ) : (⋂ i : ℕ, D.K (B+i)) = {D.L} := by
  ext r
  simp only [Set.mem_iInter, Set.mem_singleton_iff]
  constructor
  · intro h
    have hle := (D.bounds _ (h 0)).2
    by_contra hn
    obtain ⟨A, hA⟩ := D.uniform r (lt_of_le_of_ne hle hn)
    rcases h (A-B).toNat with he | ⟨x, hx, he⟩
    · exact hn he
    exact (hA x (by omega)).ne he.symm
  exact fun h _ => Or.inl h

theorem first (B : ℤ) : ∃ x, D.b x = B ∧ ∀ r ∈ D.K B, D.V x ≤ r := by
  obtain ⟨r, hr, hle⟩ := D.least B (s := D.K B) Set.Subset.rfl ⟨D.L, Or.inl rfl⟩
  rcases hr with rfl | ⟨x,hx,rfl⟩
  · obtain ⟨x,hx⟩ := D.exists_high B
    exact ((D.lt x).not_ge (hle _ (Or.inr ⟨x,hx,rfl⟩))).elim
  refine ⟨x, ?_, hle⟩
  obtain ⟨y,hy,_⟩ := D.back x 0 (D.pos _)
  have hb := D.step y
  rw [hy] at hb
  by_contra hn
  have hh := hle _ (Or.inr ⟨y, by omega, rfl⟩)
  exact ((D.up y).trans_eq (congrArg D.V hy)).not_ge hh

end Data

/-- The two alternatives for the successive minima in (7).
The dyadic factor is encoded as 2^p / 2^q. -/
inductive Next (x y : ℕ) : Prop
  | step (g : ℕ) (hg : 1 ≤ g) (eqn : 2^g * y = 3*x+1)
  | jump (k v : ℕ) (hk : 1 ≤ k) (hv : v%2=1) (hu : v < 2^k)
      (eqn : y = 2^k * (3*x) + v)

theorem step_or_jump {x y p q : ℕ} (hx : x%2=1) (hy : y%2=1)
    (lo : 2^q * (3*x) < 2^p * y) (hi : 2^p * y ≤ 2^q * (3*x+1)) : Next x y := by
  rcases le_total q p with h | h
  · obtain ⟨g, hg⟩ := Nat.exists_eq_add_of_le h
    rw [hg,pow_add,mul_assoc,Nat.mul_lt_mul_left (by positivity)] at lo
    rw [hg,pow_add,mul_assoc] at hi
    replace hi := Nat.le_of_mul_le_mul_left hi (by positivity)
    have hpos : 1 ≤ g := by
      by_contra! hh
      have he : g = 0 := by omega
      rw [he,pow_zero,one_mul] at lo hi
      omega
    exact Next.step g hpos (by omega)
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le h
  rw [hk,pow_add,mul_assoc,Nat.mul_lt_mul_left (by positivity)] at lo
  rw [hk,pow_add,mul_assoc] at hi
  replace hi := Nat.le_of_mul_le_mul_left hi (by positivity)
  have hpos : 1 ≤ k := by
    by_contra! hh
    have he : k = 0 := by omega
    rw [he,pow_zero,one_mul] at lo hi
    omega
  obtain ⟨v, hv⟩ := Nat.exists_eq_add_of_le lo.le
  rw [Nat.mul_add, Nat.mul_one] at hi
  have hvodd : v%2=1 := by
    obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hpos
    rw [ha,pow_add,pow_one,mul_assoc] at hv
    omega
  have hu : v < 2^k := by
    have ht : v ≤ 2^k := by omega
    apply lt_of_le_of_ne ht
    obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le hpos
    rw [ha,pow_add,pow_one]
    omega
  exact Next.jump k v hpos hvodd hu hv

theorem jump_ascent {x y z k v : ℕ} (hk : 1 ≤ k) (hv : v%2=1)
    (hu : v < 2^k) (eqn : y = 2^k * (3*x) + v) (hyz : Next y z) (hx : x%2=1) :
    9*x+2 ≤ max y z := by
  by_cases he : k = 1
  · rw [he, pow_one] at hu eqn
    have hy : y = 6*x+1 := by omega
    cases hyz with
    | step g hg h =>
      obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le hg
      rw [hj,pow_add,pow_one,mul_assoc] at h
      have hjz : 2^j*z=9*x+2 := by omega
      have hz : j=0 := by
        by_contra hh
        obtain ⟨a,ha⟩ := Nat.exists_eq_add_of_le (show 1 ≤ j by omega)
        rw [ha,pow_add,pow_one,mul_assoc] at hjz
        omega
      rw [hz,pow_zero,one_mul] at hjz
      omega
    | jump j u hj _ _ h =>
      have hpow : 2 ≤ 2^j :=
        Nat.pow_le_pow_right (by decide : 0 < 2) (show 1 ≤ j by omega)
      have := Nat.mul_le_mul_right (3*y) hpow
      omega
  have hp : 4 ≤ 2^k := Nat.pow_le_pow_right (by decide : 0 < 2) (show 2 ≤ k by omega)
  have := Nat.mul_le_mul_right (3*x) hp
  omega

end
end OddComponent

#print axioms OddComponent.Data.acc_iff
#print axioms OddComponent.Data.compact
#print axioms OddComponent.Data.least
#print axioms OddComponent.Data.intersection
#print axioms OddComponent.Data.first
#print axioms OddComponent.step_or_jump
#print axioms OddComponent.jump_ascent
