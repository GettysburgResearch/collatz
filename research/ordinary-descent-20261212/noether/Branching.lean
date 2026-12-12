import RunTransfer
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.Card

/-!
The deterministic one-sided growth estimate BRANCHING (6). Every active
column of a later row has a predecessor within twice the time delay.
This argument extends through the lower boundary at the units bit.
-/

namespace Runs

namespace Branch

def active (z i : ℕ) : Prop :=
  match i with
  | 0 => bitAt z 0 ≠ 0
  | i+1 => change z i

private theorem offset (z i j : ℕ) :
    bitAt z (i+j) = z / 2^i / 2^j % 2 := by
  rw [bitAt, Nat.div_div_eq_div_mul, pow_add]

private theorem div_bound (z i : ℕ) :
    3*(z/2^i) ≤ 3*z/2^i ∧ 3*z/2^i < 3*(z/2^i)+3 := by
  have hp : 0 < 2^i := pow_pos (by decide) _
  constructor
  · rw [Nat.le_div_iff_mul_le hp, mul_assoc]
    exact Nat.mul_le_mul_left 3 (Nat.div_mul_le_self _ _)
  · rw [Nat.div_lt_iff_lt_mul hp, add_mul, mul_assoc]
    have h := Nat.mod_lt z hp
    have he := Nat.div_add_mod z (2^i)
    rw [mul_comm (2^i)] at he
    omega

private theorem four (z i : ℕ)
    (h0 : ¬active z (i+1)) (h1 : ¬active z (i+2))
    (h2 : ¬active z (i+3)) : ¬active (3*z) (i+3) := by
  have a : bitAt z (i+0) = bitAt z (i+1) := not_ne_iff.mp h0
  have b : bitAt z (i+1) = bitAt z (i+2) := not_ne_iff.mp h1
  have c : bitAt z (i+2) = bitAt z (i+3) := not_ne_iff.mp h2
  change ¬ bitAt (3*z) (i+2) ≠ bitAt (3*z) (i+3)
  rw [offset,offset] at a b c ⊢
  norm_num at a b c ⊢
  have := div_bound z i
  have q (x : ℕ) : x%16 = x%2 + 2*(x/2%2) + 4*(x/4%2) + 8*(x/8%2) := by
    have h₁ : x/2/2 = x/4 := by rw [Nat.div_div_eq_div_mul]
    have h₂ : x/4/2 = x/8 := by rw [Nat.div_div_eq_div_mul]
    have h₃ : x/8/2 = x/16 := by rw [Nat.div_div_eq_div_mul]
    omega
  have a1 := q (z/2^i)
  have a2 := q (3*z/2^i)
  have hn : z/2^i %16 = 0 ∨ z/2^i %16 = 15 := by omega
  have hc : 3*z/2^i %16 ≤ 2 ∨ 13 ≤ 3*z/2^i %16 := by
    rcases hn with hn | hn <;> omega
  omega

theorem step {z i : ℕ} (hz : z%2 = 1) (h : active (3*z) i) :
    ∃ j, j ≤ i ∧ i ≤ j+2 ∧ active z j := by
  by_cases hi : i ≤ 2
  · refine ⟨0, by omega, by omega, ?_⟩
    simp [active,bitAt,hz]
  let r := i-3
  have he : i = r+3 := by unfold r; omega
  rw [he] at h
  by_cases h0 : active z (r+1)
  · exact ⟨r+1,by omega,by omega,h0⟩
  by_cases h1 : active z (r+2)
  · exact ⟨r+2,by omega,by omega,h1⟩
  by_cases h2 : active z (r+3)
  · exact ⟨r+3,by omega,by omega,h2⟩
  exact (four z r h0 h1 h2 h).elim

theorem predecessor {z i : ℕ} (hz : z%2=1) (u : ℕ) (h : active (3^u*z) i) :
    ∃ j, j ≤ i ∧ i ≤ j + 2*u ∧ active z j := by
  induction u generalizing i with
  | zero =>
    simp at h
    exact ⟨i,le_rfl,by omega,h⟩
  | succ u ih =>
    have hp : (3^u*z)%2 = 1 := by
      rw [Nat.mul_mod, Nat.pow_mod, hz]
      simp
    rw [pow_succ', mul_assoc] at h
    obtain ⟨j,hj,hij,ha⟩ := step hp h
    obtain ⟨k,hk,hjk,hb⟩ := ih ha
    exact ⟨k, by omega, by omega, hb⟩

noncomputable def blocks (z K L : ℕ) : Finset ℕ := by
  classical
  exact ((Finset.range K).filter (active z)).image (fun i => i/L)

theorem within {z K L u : ℕ} (hz : z%2=1) (hL : 0 < L) (hu : u ≤ L) :
    blocks (3^u*z) K L ⊆
      ((blocks z K L) ×ˢ (Finset.range 3)).image (fun p => p.1+p.2) := by
  classical
  intro b hb
  unfold blocks at hb
  obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hb
  obtain ⟨hi,ha⟩ := Finset.mem_filter.mp hi
  obtain ⟨j,hj,hij,hb⟩ := predecessor hz u ha
  have hjK : j ∈ Finset.range K := Finset.mem_range.mpr
    (hj.trans_lt (Finset.mem_range.mp hi))
  have hj' : j/L ∈ blocks z K L :=
    Finset.mem_image.mpr ⟨j,Finset.mem_filter.mpr ⟨hjK,hb⟩,rfl⟩
  have hlo : j/L ≤ i/L := Nat.div_le_div_right hj
  have hhi : i/L ≤ j/L+2 := by
    calc
      i/L ≤ (j+2*L)/L := Nat.div_le_div_right (by omega)
      _ = j/L+2 := by rw [mul_comm 2, Nat.add_mul_div_left _ _ hL]
  refine Finset.mem_image.mpr ⟨(j/L,i/L-j/L),?_,?_⟩
  · exact Finset.mem_product.mpr ⟨hj', Finset.mem_range.mpr (by omega)⟩
  · exact Nat.add_sub_of_le hlo

theorem growth {z K L u : ℕ} (hz : z%2=1) (hL : 0 < L) (hu : u ≤ L) :
    (blocks (3^u*z) K L).card ≤ 3*(blocks z K L).card := by
  classical
  apply le_trans (Finset.card_le_card (within hz hL hu))
  apply le_trans Finset.card_image_le
  rw [Finset.card_product,Finset.card_range,mul_comm]

end Branch
#print axioms Branch.step
#print axioms Branch.predecessor
#print axioms Branch.within
#print axioms Branch.growth
end Runs
