import Ladder
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
A bound for *all* starts that reach a prescribed moving target at arbitrary times
before the three-fifths score goes negative. No floor assumption, no
limit or analytic preprint input. Compile Ladder.lean first.
-/
namespace ThreeFifths.Tails
open Finset

def bit (x i : ℕ) : ℕ := (T^[i] x) % 2
def Same (x z n : ℕ) : Prop := ∀ i < n, bit x i = bit z i
def Alone (A : Finset ℕ) (n : ℕ) : Prop :=
  ∀ x ∈ A, ∀ z ∈ A, Same x z n
def cost (x n : ℕ) : ℕ := 3^(Q x n) * 2^(n-Q x n)

theorem leq (x n : ℕ) : Q x n ≤ n := by
  induction n with
  | zero => simp [Q]
  | succ n ih => rw [Q]; omega

theorem rise (x n : ℕ) :
    cost x (n+1) = cost x n * if bit x n = 0 then 2 else 3 := by
  have h := leq x n
  unfold cost bit
  rw [Q]
  split
  next he =>
    rw [he,Nat.add_zero, show n+1-Q x n=n-Q x n+1 by omega,pow_succ]
    ring
  next he =>
    rw [show (T^[n] x)%2=1 by omega, show n+1-(Q x n+1)=n-Q x n by omega,pow_succ]
    ring

/-- A parity cylinder is contained in one binary residue, and the map
    to the endpoint on it is injective. -/
theorem separate {x z n : ℕ} (hs : Same x z n) (hl : x ≤ z) :
    T^[n] x ≤ T^[n] z ∧
    2^n * (T^[n] z - T^[n] x) = 3^(Q x n) * (z-x) := by
  induction n with
  | zero => simpa [Q]
  | succ n ih =>
    obtain ⟨ha,hb⟩ := ih (fun i hi => hs i (by omega))
    have g := hs n (by omega)
    unfold bit at g
    have one : ∀ a b : ℕ, a ≤ b → a%2 = b%2 →
        T a ≤ T b ∧ 2*(T b - T a) = 3^(a%2)*(b-a) := by
      intro a b h he
      unfold T
      by_cases hv : a%2=0
      · rw [ite_eq_left hv,ite_eq_left (he.symm.trans hv),hv,pow_zero]
        omega
      · rw [ite_eq_right hv,ite_eq_right (by omega : ¬ b%2=0), show a%2=1 by omega, pow_one]
        omega
    obtain ⟨hc,hd⟩ := one _ _ ha g
    rw [Function.iterate_succ_apply',Function.iterate_succ_apply']
    refine ⟨hc,?_⟩
    rw [Q,pow_add 3,pow_succ 2 n,mul_assoc,hd]
    calc
      _ = 3^((T^[n] x)%2) * (2^n * (T^[n] z - T^[n] x)) := by ring
      _ = _ := by rw [hb]; ring

theorem gap {x z n : ℕ} (hs : Same x z n) (hl : x < z) :
    2^n ≤ z-x ∧ T^[n] x < T^[n] z := by
  obtain ⟨ha,hb⟩ := separate hs hl.le
  have hcp := ((show Nat.Coprime 2 3 by decide).pow_left n).pow_right (Q x n)
  have hpos : 0 < z-x := by omega
  have hm : 0 < 3^(Q x n) * (z-x) := Nat.mul_pos (by positivity) hpos
  rw [← hb] at hm
  exact ⟨Nat.le_of_dvd hpos (hcp.dvd_of_dvd_mul_left ⟨_,hb.symm⟩),
      by by_contra he; rw [show T^[n] z - T^[n] x = 0 by omega, mul_zero] at hm; omega⟩

/-- If every length N tape has multiplicity at most M then the sum
    of 3^q 2^(N-q) is at most M 5^N. -/
theorem weighted (A : Finset ℕ) (N M : ℕ)
    (hm : ∀ B : Finset ℕ, B ⊆ A → Alone B N → #B ≤ M) :
    ∑ x ∈ A, cost x N ≤ M * 5^N := by
  have g : ∀ k j w : ℕ, ∀ B : Finset ℕ, j+k=N → B ⊆ A → Alone B j →
      (∀ x ∈ B, cost x j = w) → ∑ x ∈ B, cost x N ≤ M * 5^k * w := by
    intro k
    induction k with
    | zero =>
      intro j w B hj hB hs hw
      rw [Nat.add_zero] at hj
      subst j
      rw [sum_const_nat hw,pow_zero,mul_one]
      exact Nat.mul_le_mul_right _ (hm B hB hs)
    | succ k ih =>
      intro j w B hj hB hs hw
      have part (C : Finset ℕ) (a : ℕ) (hc : C ⊆ B) (he : ∀ x ∈ C, bit x j = a) :
          ∑ x ∈ C, cost x N ≤ M * 5^k * (w * if a=0 then 2 else 3) := by
        apply ih (j+1) _ C (by omega) (Subset.trans hc hB)
        · intro x hx z hz i hi
          by_cases h : i=j
          · rw [h,he _ hx,he _ hz]
          exact hs x (hc hx) z (hc hz) i (by omega)
        · intro x hx
          rw [rise,hw _ (hc hx),he _ hx]
      rw [← sum_filter_add_sum_filter_not B (fun x => bit x j = 0)]
      have p := part (B.filter fun x => bit x j = 0) 0 (filter_subset _ _)
        (fun _ hx => (mem_filter.mp hx).2)
      have t := part (B.filter fun x => ¬ bit x j = 0) 1 (filter_subset _ _)
        (fun x hx => by have u := (mem_filter.mp hx).2; unfold bit at *; omega)
      norm_num at p t
      exact le_trans (Nat.add_le_add p t) (by rw [pow_succ]; exact le_of_eq (by ring))
  simpa using g N 0 1 A (by omega) (Subset.refl A)
    (fun _ _ _ _ i hi => by omega) (by simp [cost,Q])

theorem score_price {x j n : ℕ} (hs : 0 ≤ S x n) (hn : n ≤ 5*j) :
    108^j ≤ cost x n * 3^(5*j-n) := by
  have hq := leq x n
  unfold S at hs
  have h : n-Q x n ≤ 2*j := by omega
  let t := 2*j-(n-Q x n)
  have ht : 2*j=t+(n-Q x n) := by unfold t; omega
  have he : Q x n+(5*j-n)=3*j+t := by omega
  unfold cost
  calc
    _ = 3^(3*j) * 2^(2*j) := by rw [pow_mul,pow_mul,← mul_pow]; rfl
    _ = 3^(3*j) * (2^t * 2^(n-Q x n)) := by rw [ht,pow_add 2]
    _ ≤ 3^(3*j) * (3^t * 2^(n-Q x n)) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) _))
    _ = _ := by rw [← mul_assoc,← pow_add,← he,pow_add 3 (Q x n)]; ring

theorem price_total (A : Finset ℕ) (j n M : ℕ) (hn : n ≤ 5*j)
    (hs : ∀ x ∈ A, 0 ≤ S x n)
    (hm : ∀ B : Finset ℕ, B ⊆ A → Alone B n → #B ≤ M) :
    #A * 108^j ≤ M * 5^n * 3^(5*j-n) := by
  have p := Nat.mul_le_mul_right (3^(5*j-n)) (weighted A n M hm)
  rw [Finset.sum_mul] at p
  apply le_trans _ p
  rw [← sum_const_nat (s:=A) (f:=fun _ => 108^j) (fun _ _ => rfl)]
  exact sum_le_sum (fun i hi => score_price (hs i hi) hn)

theorem short (A : Finset ℕ) (j l : ℕ) (y : ℕ → ℕ) (hl : l ≤ 5*j)
    (hw : ∀ x ∈ A, ∃ n < l, T^[n] x = y n ∧ 0 ≤ S x n) :
    #A * 108^j ≤ 2 * 5^l * 3^(5*j-l) := by
  induction l generalizing A with
  | zero =>
    have h : A = ∅ := eq_empty_iff_forall_notMem.mpr fun x hx => by
      obtain ⟨n,hn,-⟩ := hw x hx
      omega
    simp [h]
  | succ l ih =>
    let r (x : ℕ) := T^[l] x = y l ∧ 0 ≤ S x l
    let C := A.filter r
    let E := A.filter fun x => ¬r x
    have hc : ∀ x ∈ C, T^[l] x = y l ∧ 0 ≤ S x l := fun _ hx => (mem_filter.mp hx).2
    have hE : ∀ x ∈ E, ∃ n < l, T^[n] x = y n ∧ 0 ≤ S x n := by
      intro x hx
      obtain ⟨ha,hb⟩ := mem_filter.mp hx
      obtain ⟨n,hn,h⟩ := hw x ha
      exact ⟨n,by by_contra e; have he : n=l := (by omega); subst n; exact hb h,h⟩
    have h1 := ih E (by omega) hE
    have h2 := price_total C j l 1 (by omega) (fun x hx => (hc x hx).2) (by
      intro B hB h
      apply card_le_one.mpr
      intro x hx z hz
      have ex := (hc x (hB hx)).1
      have ez := (hc z (hB hz)).1
      rcases lt_trichotomy x z with lt | eq | gt
      · have g := (gap (h x hx z hz) lt).2
        omega
      · exact eq
      · have g := (gap (h z hz x hx) gt).2
        omega)
    have size : #E + #C = #A := by
      rw [Nat.add_comm]
      exact card_filter_add_card_filter_not r
    rw [← size, Nat.add_mul]
    apply le_trans (Nat.add_le_add h1 h2)
    rw [show 5*j-l=5*j-(l+1)+1 by omega, pow_succ 3, pow_succ 5]
    nlinarith only [Nat.zero_le (5^l * 3^(5*j-(l+1)))]

/-- Counts every source once. The arrival time is unrestricted. -/
theorem all_times (A : Finset ℕ) (j : ℕ) (y : ℕ → ℕ)
    (hx : ∀ x ∈ A, x < 32^(j+1))
    (hw : ∀ x ∈ A, ∃ n, T^[n] x = y n ∧ ∀ i ≤ n, 0 ≤ S x i) :
    #A * 108^j ≤ 34 * 3125^j := by
  let r (x : ℕ) := 0 ≤ S x (5*j)
  let C := A.filter r
  let E := A.filter fun x => ¬r x
  have h1 := short E j (5*j) y le_rfl (by
    intro x he
    obtain ⟨hxA,hxE⟩ := mem_filter.mp he
    obtain ⟨n,hn,hs⟩ := hw x hxA
    exact ⟨n,lt_of_not_ge (fun u => hxE (hs _ u)),hn,hs n le_rfl⟩)
  have h2 := price_total C j (5*j) 32 le_rfl (fun _ hc => (mem_filter.mp hc).2) (by
    intro B hB hs
    let f := fun x : ℕ => x / 2^(5*j)
    have hf : ∀ x ∈ B, f x < 32 := by
      intro x hb
      apply (Nat.div_lt_iff_lt_mul (by positivity : 0 < 2^(5*j))).mpr
      have he := hx x (mem_filter.mp (hB hb)).1
      rwa [pow_mul, show (2:ℕ)^5 = 32 by decide, mul_comm, ← pow_succ]
    have hi : ∀ x ∈ B, ∀ z ∈ B, x < z → f x ≠ f z := by
      intro x hxb z hzb hl
      have h := (gap (hs x hxb z hzb) hl).1
      intro e
      have ex := Nat.div_mul_le_self x (2^(5*j))
      have ez := (Nat.div_lt_iff_lt_mul (by positivity : 0 < 2^(5*j))).mp
        (show z / 2^(5*j) < f x+1 by change f z < f x+1; omega)
      rw [Nat.add_mul,one_mul] at ez
      unfold f at ez
      omega
    rw [← card_range 32]
    apply card_le_card_of_injOn f (fun x h => mem_range.mpr (hf x h))
    intro x hxb z hzb he
    rcases lt_trichotomy x z with lt|eq|gt
    · exact (hi x hxb z hzb lt he).elim
    · exact eq
    · exact (hi z hzb x hxb gt he.symm).elim)
  have size : #E + #C = #A := by
    rw [Nat.add_comm]
    exact card_filter_add_card_filter_not r
  rw [← size,Nat.add_mul]
  apply le_trans (Nat.add_le_add h1 h2)
  rw [Nat.sub_self,pow_zero,pow_mul,show (5:ℕ)^5=3125 by decide]
  exact le_of_eq (by ring)

#print axioms separate
#print axioms weighted
#print axioms all_times

end ThreeFifths.Tails
