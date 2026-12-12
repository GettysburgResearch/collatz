import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Int.GCD
import Mathlib.Tactic.Ring

/-!
The signed orbit extracted from simultaneous sparse observations.
The analytic input is a collection of exactly vanishing groups, at
each observation, containing precisely the selected initial summands
on the initial side. The groups may differ between observations.
-/

namespace SparseStates
open Finset
variable {ι κ σ : Type*} [DecidableEq σ]

/-- Sum just those vanishing groups that meet the selected initial cluster. -/
theorem matched (A : Finset ι) (J : Finset κ) (x : ι → ℤ) (z : κ → ℤ)
    (P : ι → σ) (R : κ → σ) (G : Finset σ) (q h : ℕ)
    (hn : (∑ i ∈ A, x i) ≠ 0)
    (hg : ∀ i ∈ A, P i ∈ G)
    (he : ∀ g ∈ G, (2:ℤ)^h * (∑ j ∈ J with R j = g, z j) =
               (3:ℤ)^q * (∑ i ∈ A with P i = g, x i)) :
    ∃ L ⊆ J, L.Nonempty ∧
      (2:ℤ)^h * (∑ j ∈ L, z j) = (3:ℤ)^q * (∑ i ∈ A, x i) := by
  let L := J.filter (fun j => R j ∈ G)
  have hs : L ⊆ J := filter_subset _ _
  have ht : ∀ j ∈ L, R j ∈ G := fun j hj => (mem_filter.mp hj).2
  have eq : (2:ℤ)^h * (∑ j ∈ L, z j) = (3:ℤ)^q * (∑ i ∈ A, x i) := by
    rw [← sum_fiberwise_of_maps_to ht z, ← sum_fiberwise_of_maps_to hg x,
        mul_sum, mul_sum]
    apply sum_congr rfl
    intro g hG
    have hf : L.filter (fun j => R j = g) = J.filter (fun j => R j = g) := by
      ext j
      simp only [L, mem_filter]
      exact ⟨fun h => ⟨h.1.1,h.2⟩, fun h => ⟨⟨h.1, by rwa [h.2]⟩, h.2⟩⟩
    rw [hf]
    exact he g hG
  refine ⟨L, hs, ?_, eq⟩
  by_contra h
  have e0 := not_nonempty_iff_eq_empty.mp h
  rw [e0, sum_empty, mul_zero] at eq
  exact mul_ne_zero (pow_ne_zero q (by decide : (3:ℤ) ≠ 0)) hn eq.symm

lemma clear (q h : ℕ) (U V : ℤ) (he : (2:ℤ)^h * V = 3^q * U) :
    (2:ℤ)^h ∣ U := by
  have hd : (2:ℤ)^h ∣ 3^q * U := ⟨V, he.symm⟩
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow, Int.natAbs_mul, Int.natAbs_pow] at hd
  rw [← Int.natAbs_dvd_natAbs, Int.natAbs_pow]
  exact ((show Nat.Coprime (2:ℤ).natAbs (3:ℤ).natAbs by decide).pow h q).dvd_of_dvd_mul_left hd

def step (x : ℤ) : ℤ := (3^(x%2).toNat * x + x%2) / 2

lemma twice_step (x : ℤ) :
    2 * step x = 3^(x%2).toNat * x + x%2 := by
  have hx : x%2=0 ∨ x%2=1 := by omega
  rcases hx with h|h <;> simp [step,h] <;> omega

def lift (q : ℕ → ℕ) (U : ℤ) (t : ℕ) : ℤ := 3^(q t) * U / 2^t

lemma lift_eq (q : ℕ → ℕ) (U : ℤ) (t H : ℕ) (ht : t≤H) (hd : (2:ℤ)^H ∣ U) :
    2^t * lift q U t = 3^(q t) * U := by
  have ht' := (pow_dvd_pow (2:ℤ) ht).trans hd
  exact Int.mul_ediv_cancel' (dvd_mul_of_dvd_right ht' _)

/-- Subtracting one homogeneous solution preserves every departure parity
strictly before the last observation. -/
theorem path (X : ℕ → ℤ) (q : ℕ → ℕ) (U : ℤ) (H : ℕ)
    (hd : (2:ℤ)^H ∣ U)
    (hX : ∀ t < H, X (t+1) = step (X t))
    (hq : ∀ t < H, q (t+1) = q t + (X t % 2).toNat) :
    ∀ t < H,
      (X t - lift q U t) % 2 = X t % 2 ∧
      X (t+1) - lift q U (t+1) = step (X t - lift q U t) := by
  intro t ht
  have h0 := lift_eq q U t H ht.le hd
  have h1 := lift_eq q U (t+1) H ht hd
  have hd' := (pow_dvd_pow (2:ℤ) (show t+1 ≤ H from ht)).trans hd
  have hm : (2:ℤ)^(t+1) ∣ 2^t * lift q U t := by
    rw [h0]
    exact dvd_mul_of_dvd_right hd' _
  rw [pow_succ, Int.mul_dvd_mul_iff_left (pow_ne_zero _ (by decide : (2:ℤ)≠0))] at hm
  have hp : (X t - lift q U t) % 2 = X t % 2 := by
    obtain ⟨k,hk⟩ := hm
    rw [hk, Int.sub_mul_emod_self_left]
  have he : 2 * lift q U (t+1) = 3^(X t%2).toNat * lift q U t := by
    apply mul_left_cancel₀ (pow_ne_zero t (by decide : (2:ℤ) ≠ 0))
    rw [← mul_assoc, ← pow_succ, h1, hq t ht, pow_add,
        mul_left_comm ((2:ℤ)^t) _ (lift q U t), h0]
    ring
  refine ⟨hp, ?_⟩
  apply mul_left_cancel₀ (by decide : (2:ℤ) ≠ 0)
  rw [mul_sub, hX t ht, twice_step, he, twice_step, hp]
  ring

variable [DecidableEq κ]

/-- The same homogeneous solution works on the entire interval, even though
the groups proving cancellation can vary independently with each mark. -/
theorem remove_one (S : Finset ℕ) (H k : ℕ) (hH : H ∈ S)
    (hS : ∀ t ∈ S, t ≤ H) (X : ℕ → ℤ) (q : ℕ → ℕ)
    (hX : ∀ t < H, X (t+1) = step (X t))
    (hq : ∀ t < H, q (t+1) = q t + (X t % 2).toNat)
    (A : Finset ι) (x : ι → ℤ) (hn : (∑ i ∈ A, x i) ≠ 0)
    (J : ℕ → Finset κ) (z : ℕ → κ → ℤ)
    (hj : ∀ t ∈ S, (J t).card ≤ k)
    (hz : ∀ t ∈ S, X t = ∑ j ∈ J t, z t j)
    (P : ℕ → ι → σ) (R : ℕ → κ → σ) (G : ℕ → Finset σ)
    (hg : ∀ t ∈ S, ∀ i ∈ A, P t i ∈ G t)
    (he : ∀ t ∈ S, ∀ g ∈ G t,
      (2:ℤ)^t * (∑ j ∈ J t with R t j = g, z t j) =
      (3:ℤ)^(q t) * (∑ i ∈ A with P t i = g, x i)) :
    ∃ Y : ℕ → ℤ,
      (∀ t < H, Y t % 2 = X t % 2 ∧ Y (t+1) = step (Y t)) ∧
      (∀ t ∈ S, ∃ L ⊆ J t, L.card < k ∧ Y t = ∑ j ∈ L, z t j) := by
  let U := ∑ i ∈ A, x i
  have hall (t : ℕ) (ht : t ∈ S) := matched A (J t) x (z t) (P t) (R t) (G t)
    (q t) t hn (hg t ht) (he t ht)
  obtain ⟨L,_,_,hL⟩ := hall H hH
  have hd : (2:ℤ)^H ∣ U := clear _ _ _ _ hL
  refine ⟨fun t => X t - lift q U t, path X q U H hd hX hq, ?_⟩
  intro t ht
  obtain ⟨V,hV,hne,heq⟩ := hall t ht
  have he' : lift q U t = ∑ j ∈ V, z t j := by
    apply mul_left_cancel₀ (pow_ne_zero t (by decide : (2:ℤ) ≠ 0))
    exact (lift_eq q U t H (hS t ht) hd).trans heq.symm
  refine ⟨J t \ V, sdiff_subset, ?_, ?_⟩
  · have h1 := card_sdiff_add_card_eq_card hV
    have h2 := card_pos.mpr hne
    have h3 := hj t ht
    omega
  · dsimp only
    rw [hz t ht, he', ← sum_sdiff hV]
    exact add_sub_cancel_right _ _

end SparseStates

#print axioms SparseStates.matched
#print axioms SparseStates.path
#print axioms SparseStates.remove_one
