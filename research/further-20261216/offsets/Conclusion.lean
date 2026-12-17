import Squares

/-! Match the rational abc statement, and give a cutoff in the actual date. -/
namespace PrefixPower
open UniqueFactorizationMonoid

def RationalABC : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ K : ℝ, ∀ a b c : ℕ, 0 < a → 0 < b → a + b = c → Nat.Coprime a b →
    (c : ℝ) ≤ K * ((radical (a*b*c) : ℕ) : ℝ) ^ (1 + ε)

theorem specialize (abc : RationalABC) : ∃ K : ℝ, 1 ≤ K ∧ ABCAt K := by
  obtain ⟨K,h⟩ := abc (1/10000) (by norm_num)
  refine ⟨max 1 K,le_max_left _ _,?_⟩
  intro a b c ha hb he hg
  exact (h a b c ha hb he hg).trans
    (mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity))

theorem exists_cutoff {K : ℝ} {a x : ℕ → ℕ} (p : Path a x) :
    ∃ N : ℕ, ∀ j ≥ N, Late K (x 0) (A a j) := by
  obtain ⟨n,hn⟩ := exists_nat_gt (10000*(Real.log K / Real.log 2 + 1 + L 3 + L (x 0)))
  refine ⟨max n 10000,fun j hj => ?_⟩
  have h := hj.trans (p.clock_ge j)
  have h' : (n : ℝ) ≤ A a j := by exact_mod_cast (le_max_left _ _).trans h
  exact ⟨(le_max_right _ _).trans h,by linarith⟩

theorem eventual (abc : RationalABC) {a x : ℕ → ℕ} (p : Path a x) :
    ∃ N : ℕ, ∀ j l : ℕ, N ≤ j → j < l → ∀ D u v : ℕ,
      0 < D → 0 < u → 0 < v →
      (∀ k : ℕ, 3 ≤ k → C a j = D*u^k → C a l = D*v^k → False) ∧
      (C a j = D*u^2 → C a l = D*v^2 →
        (∃ q, l-j = 2*q) ∧ (A a j : ℝ) < 586/1000*A a l ∧
        386/1000*(A a l : ℝ) < L (x l) ∧
        (∀ m w : ℕ, l < m → 0 < w → C a m = D*w^2 → False)) := by
  obtain ⟨K,hK,ha⟩ := specialize abc
  obtain ⟨N,hN⟩ := exists_cutoff (K:=K) p
  refine ⟨N,?_⟩
  intro j l hj hjl D u v hD hu hv
  have hl := le_trans hj hjl.le
  have sj := hN j hj
  have sl := hN l hl
  refine ⟨fun _ hk => higher hK ha p sj sl hjl hD hu hv hk,?_⟩
  intro ej el
  obtain ⟨hp,hg,hx⟩ := square_pair hK ha p sj sl hjl hD hu hv ej el
  exact ⟨hp,hg,hx,fun m _ hlm hw =>
    no_three hK ha p sj sl (hN m (hl.trans hlm.le)) hjl hlm hD hu hv hw ej el⟩

#print axioms eventual

end PrefixPower
