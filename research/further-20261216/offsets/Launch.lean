import Visits
import Mathlib.Tactic.FieldSimp

/-!
A finite list of possible limiting normalized heights yields only
finitely many exceptional positive odd launches. No assumption on abc,
Vojta or the algebraicity of the candidate real numbers is needed here.
-/
namespace LaunchCount
open Filter Finset
open scoped Topology
noncomputable section

/-- Normalization at shortcut time n, equal to the odd-time normalization
at each odd return. The numerator counts all divisions by two. -/
def ratio (x n : ℕ) : ℝ :=
  2^n * (T^[n] x : ℝ) / (3^q x n * (x : ℝ))

theorem ratio_bound (x : ℕ) (hx : 0 < x) (n : ℕ) :
    ratio x n ≤ Real.exp (∑ i ∈ range n, (T^[i] x : ℝ)⁻¹) := by
  induction n with
  | zero => simp [ratio, q, div_self (show (x:ℝ) ≠ 0 by positivity)]
  | succ n ih =>
    let y := T^[n] x
    have hy : 0 < y := iter_pos hx n
    have ht : (2:ℝ) * T y ≤ 3^(y%2) * ((y:ℝ) + 1) := by
      have hz : 0 < 3^(y%2) := by positivity
      have hn : 2 * T y ≤ 3^(y%2) * (y+1) := by
        rw [step, mul_add, mul_one]
        omega
      exact_mod_cast hn
    rw [sum_range_succ, Real.exp_add]
    change ratio x (n+1) ≤ _ * Real.exp (y:ℝ)⁻¹
    calc
      _ = 2^n * ((2:ℝ)*T y) / (3^q x n * 3^(y%2) * x) := by
        rw [ratio, q, pow_add (3:ℝ), pow_succ (2:ℝ), Function.iterate_succ_apply', mul_assoc]
      _ ≤ 2^n * (3^(y%2) * ((y:ℝ) + 1)) / (3^q x n * 3^(y%2) * x) :=
        div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left ht (by positivity)) (by positivity)
      _ = ratio x n * ((y:ℝ)⁻¹ + 1) := by
        unfold ratio; dsimp [y] at *
        field_simp
        ring
      _ ≤ _ := mul_le_mul ih (Real.add_one_le_exp _) (by positivity) (Real.exp_pos _).le

theorem hits {B : ℝ} (hB : 1 < B) :
    ∃ L : ℕ, ∀ x : ℕ, 0 < x → Simple x → Tendsto (ratio x) atTop (𝓝 B) →
        ∃ n : ℕ, T^[n] x ≤ L := by
  have hz := tendsto_pow_atTop_nhds_zero_of_lt_one
    (show (0:ℝ) ≤ 31/32 by norm_num) (show (31/32:ℝ) < 1 by norm_num)
  have he : Tendsto (fun k : ℕ => Real.exp (2976 * (31/32:ℝ)^k)) atTop (𝓝 1) := by
    simpa using ((hz.const_mul 2976).rexp)
  obtain ⟨k,hk⟩ := (he.eventually (gt_mem_nhds hB)).exists
  refine ⟨32^k, ?_⟩
  intro x hx hs hlim
  by_contra h
  push Not at h
  apply not_le_of_gt hk
  apply le_of_tendsto hlim
  exact Eventually.of_forall fun n => (ratio_bound x hx n).trans
    (Real.exp_le_exp.mpr (harmonic x hs k (range n) (fun i _ => (h i).le)))

theorem q_add (x n j : ℕ) : q x (j+n) = q x n + q (T^[n] x) j := by
  induction j with
  | zero => simp [q]
  | succ j ih =>
    rw [Nat.succ_add, q, ih, Function.iterate_add_apply, q, add_assoc]

theorem tail (x n j : ℕ) (hx : 0 < x) :
    ratio x (j+n) * (3^q x n * (x:ℝ)) =
      2^n * (2^j * (T^[j] (T^[n] x) : ℝ) / 3^q (T^[n] x) j) := by
  rw [ratio, Function.iterate_add_apply, q_add, pow_add, pow_add]
  field_simp

private theorem exp_le {a b u v : ℕ} (hu : Odd u) (h : 2^b*u = 2^a*v) : a ≤ b := by
  by_contra hl
  have hh : b+1 ≤ a := by omega
  obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hh
  rw [hd, pow_add, pow_succ, mul_assoc, mul_assoc] at h
  have hm : 2 ∣ u := by
    refine ⟨2^d * v, ?_⟩
    exact Nat.eq_of_mul_eq_mul_left (show 0 < 2^b by positivity) (by rw [h])
  exact hu.not_two_dvd_nat hm

theorem same_time {x y n m : ℕ} {B : ℝ}
    (hx : Odd x) (hy : Odd y) (hB : 1 < B)
    (hu : Tendsto (ratio x) atTop (𝓝 B)) (hv : Tendsto (ratio y) atTop (𝓝 B))
    (h : T^[n] x = T^[m] y) : n = m := by
  have hxp : 0 < x := by obtain ⟨_,_⟩ := hx; omega
  have hyp : 0 < y := by obtain ⟨_,_⟩ := hy; omega
  have hp := ((hu.comp (tendsto_add_atTop_nat n)).mul_const (3^q x n * (x:ℝ))).mul_const (2^m)
  have hw := ((hv.comp (tendsto_add_atTop_nat m)).mul_const (3^q y m * (y:ℝ))).mul_const (2^n)
  have eq : B * (3^q x n * (x:ℝ)) * 2^m = B * (3^q y m * (y:ℝ)) * 2^n := by
    apply tendsto_nhds_unique hp
    apply hw.congr'
    apply Eventually.of_forall
    intro j
    simp only [Function.comp_apply]
    rw [tail x n j hxp, tail y m j hyp, h]
    ring
  have e : 2^m * (3^q x n * x) = 2^n * (3^q y m * y) := by
    have er : (2:ℝ)^m * (3^q x n * x) = 2^n * (3^q y m * y) := by
      apply mul_left_cancel₀ (show B ≠ 0 by linarith)
      convert eq using 1 <;> ring
    exact_mod_cast er
  exact Nat.le_antisymm (exp_le (((show Odd 3 by decide).pow).mul hx) e)
    (exp_le (((show Odd 3 by decide).pow).mul hy) e.symm)

theorem initial_le (x n : ℕ) : x ≤ 2^n * T^[n] x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_assoc, Function.iterate_succ_apply']
    exact ih.trans (Nat.mul_le_mul_left _ (by unfold T; split <;> omega))

def eligible (B : ℝ) (x : ℕ) : Prop :=
  Odd x ∧ Simple x ∧ Tendsto (ratio x) atTop (𝓝 B)

theorem fixed_target {B : ℝ} (hB : 1 < B) (z : ℕ) :
    Set.Finite {x : ℕ | eligible B x ∧ ∃ n, T^[n] x = z} := by
  by_cases h : ∃ x, eligible B x ∧ ∃ n, T^[n] x = z
  · obtain ⟨x, ⟨hx, _, hlim⟩, n, hn⟩ := h
    refine (Set.finite_Iic (2^n*z)).subset ?_
    rintro y ⟨⟨hy, _, hym⟩, m, hm⟩
    have he := same_time hx hy hB hlim hym (hn.trans hm.symm)
    exact Set.mem_Iic.mpr (by simpa [he,hm] using initial_le y m)
  · exact Set.finite_empty.subset (by rintro x ⟨hx,hx'⟩; exact (h ⟨x,hx,hx'⟩).elim)

theorem single_ratio {B : ℝ} (hB : 1 < B) :
    Set.Finite {x : ℕ | eligible B x} := by
  obtain ⟨L,hL⟩ := hits hB
  refine ((Set.finite_Iic L).biUnion (fun z _ => fixed_target hB z)).subset ?_
  intro x hx
  have hp : 0 < x := by obtain ⟨_,_⟩ := hx.1; omega
  obtain ⟨n,hn⟩ := hL x hp hx.2.1 hx.2.2
  exact Set.mem_biUnion (Set.mem_Iic.mpr hn) ⟨hx,n,rfl⟩

/-- Geometric input required by the application: only finitely many
limiting normalized heights strictly above one are allowed. -/
theorem finite_launches (S : Set ℝ) (fin : S.Finite) :
    Set.Finite {x : ℕ | ∃ B ∈ S, 1 < B ∧ eligible B x} := by
  have f := fin.subset (show {b ∈ S | 1 < b} ⊆ S from fun _ h => h.1)
  refine (f.biUnion (fun B h => single_ratio h.2)).subset ?_
  rintro x ⟨B,h,hB,hx⟩
  exact Set.mem_biUnion (show B ∈ {b ∈ S | 1 < b} from ⟨h,hB⟩) hx

#print axioms finite_launches
end
end LaunchCount
