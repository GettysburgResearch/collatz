import AtFour

/-!
# Bounded absolute variation at the fixed target

The only analytic input here is the comparison of a starting trit
against a finite set of outputs. Every selection of arrival dates is
allowed. Hits of 4 are unique, so the selection becomes a single
output test, used at a different intermediate date in each octave.
-/
noncomputable section
namespace FourVariation
open OrdinaryWindow OrdinaryCharge OrdinaryHardy Finset AtFour
open HighSources (scale scale_next near)
open scoped Classical

def hit (D : Finset ℕ) (x : ℕ) : Prop := ∃ t ∈ D, run t x = 4
def piece (D : Finset ℕ) (x : ℕ) : ℝ := if hit D x then b x else 0
def amount (D : Finset ℕ) := total (piece D)
def jump (n : ℕ) := incoming (n+1) - incoming n

lemma unique (x m n : ℕ) (hm : run m x = 4) (hn : run n x = 4) : m = n := by
  have nogo (t : ℕ) : run (t+1) 4 ≤ 2 := by
    induction t with
    | zero => decide
    | succ t ih =>
      rw [run_next]
      unfold step
      split <;> omega
  have ordered (i j : ℕ) (hi : run i x = 4) (hj : run j x = 4) : j ≤ i := by
    by_contra! h
    have e : run (i+(j-i-1+1)) x = 4 := by rwa [show i+(j-i-1+1) = j by omega]
    rw [OrdinaryHardy.run_add,hi] at e
    have q := nogo (j-i-1)
    omega
  exact le_antisymm (ordered n m hn hm) (ordered m n hm hn)

lemma as_packet (n X : ℕ) (h : 2^n*4 ≤ X) :
    jump n = packet b X n 4 := by
  unfold jump incoming
  rw [packet_true a (n+1) 4 _ (by decide) le_rfl,packet_true a n 4 _ (by decide) le_rfl,
      packet_true b n 4 _ (by decide) h, diff n 4 (by decide)]

lemma collected (D : Finset ℕ) (X : ℕ) (h : ∀ n ∈ D, 2^n*4 ≤ X) :
    ∑ n ∈ D, jump n = amount D X := by
  rw [sum_congr rfl (fun n hn => as_packet n X (h n hn))]
  unfold amount total packet piece
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  by_cases hh : hit D x
  · rw [ite_eq_left hh]
    obtain ⟨i,hi,he⟩ := hh
    rw [sum_eq_single_of_mem i hi,ite_eq_left he]
    intro j _ hj
    exact ite_eq_right (fun h' => hj (unique x j i h' he))
  · rw [ite_eq_right hh]
    apply sum_eq_zero
    intro i hi
    exact ite_eq_right (fun he => hh ⟨i,hi,he⟩)

def later (D : Finset ℕ) (m y : ℕ) := ∃ t ∈ D, m ≤ t ∧ run (t-m) y = 4

def targets (D : Finset ℕ) (m U : ℕ) :=
  ((Icc 1 U).image (run m)).filter (later D m)

lemma stage (D : Finset ℕ) (m U x : ℕ) (hl : 2^m*4 < x) (hu : x ≤ U) :
    hit D x ↔ run m x ∈ targets D m U := by
  have him : run m x ∈ (Icc 1 U).image (run m) :=
    mem_image.mpr ⟨x,mem_Icc.mpr ⟨by omega,hu⟩,rfl⟩
  rw [targets,mem_filter,and_iff_right him]
  constructor
  · rintro ⟨t,ht,he⟩
    have hm : m ≤ t := by
      by_contra! hn
      have h := (run_bounds t x).1
      rw [he] at h
      have hk := Nat.pow_le_pow_right (by decide : 1 ≤ 2) hn.le
      omega
    exact ⟨t,ht,hm,by rw [← OrdinaryHardy.run_add,Nat.add_sub_of_le hm,he]⟩
  · rintro ⟨t,ht,hm,he⟩
    rw [← OrdinaryHardy.run_add,Nat.add_sub_of_le hm] at he
    exact ⟨t,ht,he⟩

lemma change_test (D : Finset ℕ) (m L U : ℕ) (h : 2^m*4 ≤ L) (hl : L ≤ U) :
    amount D U - amount D L =
      mass U m (targets D m U) - mass L m (targets D m U) := by
  let f (x : ℕ) := if run m x ∈ targets D m U then b x else 0
  have hfg (i : ℕ) (hi : L < i) (hu : i ≤ U) : piece D i = f i := by
    simp only [piece,f,stage D m U i (by omega) hu]
  have a := compare (f := piece D) (g := f) (w := 1) hl
    (fun i hi hu => by rw [hfg i hi hu,mul_one])
  have b' := compare (f := f) (g := piece D) (w := 1) hl
    (fun i hi hu => by rw [hfg i hi hu,mul_one])
  rw [mul_one] at a b'
  exact le_antisymm a b'

lemma amount_bound (D : Finset ℕ) (X : ℕ) : |amount D X| ≤ total (fun i => |b i|) X := by
  induction X with
  | zero => simp [amount,total]
  | succ X ih =>
    unfold amount at *
    rw [more, more (fun i => |b i|)]
    refine (abs_add_le _ _).trans (add_le_add ih ?_)
    unfold piece
    split
    · exact le_rfl
    · rw [abs_zero]
      exact abs_nonneg _

theorem selection (p : HighSources.Progression) :
    ∃ K : ℝ, ∀ D : Finset ℕ, |∑ n ∈ D, jump n| ≤ K := by
  obtain ⟨C,hc,disc⟩ := p
  have local_bound (D : Finset ℕ) (j : ℕ) (hj : 4 ≤ j) :
      2 * |amount D (scale (j+1)) - amount D (scale j)| ≤ near C j - near C (j+1) := by
    let m := j-2
    let L := scale j
    have he : 2^m*4 = scale j := by
      change 2^m*2^2 = 2^j
      rw [← pow_add,show m+2 = j by unfold m; omega]
    have hn : j ≤ 3*m := by unfold m; omega
    rw [scale_next,change_test D m _ _ he.le (by omega)]
    let S := targets D m (2*L)
    exact HighSources.octave j m (2*L) S (by omega) (by omega) le_rfl
      (fun r lo hi => disc j m r (by omega) hn lo hi S)
  let K := total (fun i => |b i|) (scale 4)
  refine ⟨K+near C 4,fun D => ?_⟩
  have bound (j : ℕ) (hj : 4 ≤ j) :
      2 * |amount D (scale j)| ≤ 2*K+near C 4-near C j := by
    induction j, hj using Nat.le_induction with
    | base =>
      have a : |amount D (scale 4)| ≤ K := amount_bound _ _
      linarith
    | succ j hj ih =>
      have sub := abs_sub_abs_le_abs_sub (amount D (scale (j+1))) (amount D (scale j))
      linarith only [local_bound D j hj, sub, ih]
  let j := D.sup id + 4
  have hj : 4 ≤ j := by unfold j; omega
  have hx : ∀ n ∈ D, 2^n*4 ≤ scale j := by
    intro n hn
    have he : n ≤ D.sup id := le_sup (f := id) hn
    change 2^n * 2^2 ≤ 2^j
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide) (by unfold j; omega)
  rw [collected D (scale j) hx]
  have h4 : 0 ≤ near C 4 := by unfold near; positivity
  have ht : 0 ≤ near C j := by unfold near; positivity
  linarith only [bound j hj,h4,ht]

theorem variation (p : HighSources.Progression) :
    ∃ K : ℝ, ∀ D : Finset ℕ, ∑ n ∈ D, |incoming (n+1) - incoming n| ≤ K := by
  obtain ⟨K,hK⟩ := selection p
  refine ⟨2*K, fun D => ?_⟩
  have a := (abs_le.mp (hK (D.filter fun i => 0 ≤ jump i))).2
  have d := (abs_le.mp (hK (D.filter fun i => ¬ 0 ≤ jump i))).1
  rw [sum_filter] at a d
  have h (i : ℕ) : |incoming (i+1) - incoming i| =
      (if 0 ≤ jump i then jump i else 0) - (if ¬ 0 ≤ jump i then jump i else 0) := by
    change |jump i| = _
    by_cases e : 0 ≤ jump i
    · simp [e,abs_of_nonneg e]
    · simp [e,abs_of_neg (lt_of_not_ge e)]
  simp_rw [h]
  rw [sum_sub_distrib]
  linarith only [a,d]

end FourVariation

#print axioms FourVariation.collected
#print axioms FourVariation.change_test
#print axioms FourVariation.selection
#print axioms FourVariation.variation

