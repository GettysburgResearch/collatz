import Linear
import Mathlib.Data.Finset.Sigma
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
The finite separation behind INTERSECTION §2. The two coordinates
of a point are the differences from an observed pair, reduced
modulo 2^n. No distribution or limiting statement is assumed.
-/
namespace Erasure.Intersection
open Finset

theorem split_power {d b : ℕ} (hd : ¬ 2^(b+1) ∣ d) :
    ∃ j u : ℕ, j ≤ b ∧ u%2 = 1 ∧ d=2^j*u := by
  induction b generalizing d with
  | zero =>
    simp only [zero_add, pow_one] at hd
    exact ⟨0,d,le_rfl,by omega,by simp⟩
  | succ b ih =>
    by_cases e : 2 ∣ d
    · obtain ⟨w,rfl⟩ := e
      have h : ¬ 2^(b+1) ∣ w := by
        intro h
        apply hd
        rw [pow_succ']
        exact Nat.mul_dvd_mul_left 2 h
      obtain ⟨j,u,hj,hu,hw⟩ := ih h
      exact ⟨j+1,u,by omega,hu,by rw [hw,pow_succ',mul_assoc]⟩
    · exact ⟨0,d,by omega,by omega,by simp⟩

theorem recover {n b d z A A' : ℕ}
    (h : ¬ 2^(b+1) ∣ d)
    (he : d*A ≡ z [MOD 2^n]) (he' : d*A' ≡ z [MOD 2^n]) :
    A ≡ A' [MOD 2^(n-b)] := by
  by_cases hb : n ≤ b
  · rw [Nat.sub_eq_zero_of_le hb,pow_zero]
    exact (show A % 1 = A' % 1 by omega)
  obtain ⟨j,u,hj,hu,hd⟩ := split_power h
  have h' := he.trans he'.symm
  rw [hd,mul_assoc,mul_assoc,show 2^n = 2^j*2^(n-j) by
    rw [←pow_add,Nat.add_sub_of_le (by omega)]] at h'
  have cp : Nat.Coprime (2^(n-j)) u := by
    apply Nat.Coprime.pow_left
    unfold Nat.Coprime
    rw [Nat.gcd_rec,hu,Nat.gcd_one_left]
  exact (Nat.ModEq.cancel_left_of_coprime cp
    (Nat.ModEq.mul_left_cancel' (by positivity) h')).of_dvd (Nat.pow_dvd_pow _ (by omega))

def admissible (n b A : ℕ) (z : ℕ × ℕ) : Prop :=
    (¬ 2^(b+1) ∣ z.1) ∧ z.1*A ≡ z.2 [MOD 2^n]

theorem count {n b : ℕ} (hb : b ≤ n)
    (S : Finset (ℕ × ℕ)) (slopes : Finset ℕ) (lines : ℕ → Finset (ℕ × ℕ))
    (bounds : ∀ A ∈ slopes, A < 2^n)
    (good : ∀ A ∈ slopes, ∀ z ∈ lines A, z ∈ S ∧ admissible n b A z) :
    (∑ A ∈ slopes, (lines A).card) ≤ S.card * 2^b := by
  let pairs : Finset (Σ _ : ℕ, ℕ × ℕ) := slopes.sigma lines
  let code : (Σ _ : ℕ, ℕ × ℕ) → (ℕ × ℕ) × ℕ :=
    fun x => (x.2, x.1 / 2^(n-b))
  have enc : pairs.card ≤ (S ×ˢ range (2^b)).card := by
    apply card_le_card_of_injOn code
    · intro x hx
      obtain ⟨hA,hz⟩ := mem_sigma.mp hx
      apply mem_product.mpr
      refine ⟨(good _ hA _ hz).1,mem_range.mpr ?_⟩
      change x.1 / 2^(n-b) < 2^b
      rw [Nat.div_lt_iff_lt_mul (by positivity),←pow_add,Nat.add_sub_of_le hb]
      exact bounds _ hA
    · rintro ⟨A,z⟩ hx ⟨a,w⟩ hy heq
      obtain ⟨hz,hd⟩ := Prod.mk.inj heq
      change z = w at hz
      change A / 2^(n-b) = a / 2^(n-b) at hd
      subst w
      obtain ⟨hA,hx'⟩ := mem_sigma.mp hx
      obtain ⟨ha,hy'⟩ := mem_sigma.mp hy
      obtain ⟨_,h₁,h₂⟩ := good _ hA _ hx'
      obtain ⟨_,_,h₃⟩ := good _ ha _ hy'
      have hlow : A % 2^(n-b) = a % 2^(n-b) := recover h₁ h₂ h₃
      have h := Nat.mod_add_div A (2^(n-b))
      rw [hlow,hd,Nat.mod_add_div] at h
      rw [h]
  dsimp [pairs] at enc
  rw [card_sigma,card_product,card_range] at enc
  exact enc

theorem rate {n b K : ℕ} (hb : b ≤ n)
    (S : Finset (ℕ × ℕ)) (slopes : Finset ℕ) (lines : ℕ → Finset (ℕ × ℕ))
    (bounds : ∀ A ∈ slopes, A < 2^n)
    (good : ∀ A ∈ slopes, ∀ z ∈ lines A, z ∈ S ∧ admissible n b A z)
    (mass : ∀ A ∈ slopes, K ≤ (lines A).card) :
    slopes.card * K ≤ S.card * 2^b := by
  calc
    _ = ∑ _ ∈ slopes, K := by simp
    _ ≤ _ := (sum_le_sum mass).trans (count hb S slopes lines bounds good)

#print axioms recover
#print axioms count
#print axioms rate
end Erasure.Intersection
