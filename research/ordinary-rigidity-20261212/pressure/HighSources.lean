import Charge

/-!
# From a trit progression comparison to the high-source bound

We keep a single unweighted discrepancy estimate as a named input.
All shifts of the upper endpoint in an octave are allowed. The proof
below takes care of the difference between the exact seed and the
residue test, including the inverse weight and the order of summation.
-/

noncomputable section
namespace HighSources
open OrdinaryCharge OrdinaryWindow OrdinaryHardy Finset

def test (x : ℕ) : ℝ := (if x%3 = 2 then 3 else 0) - 1
def f (n : ℕ) (S : Finset ℕ) (x : ℕ) : ℝ := if run n x ∈ S then b x else 0
def g (n : ℕ) (S : Finset ℕ) (x : ℕ) : ℝ := if run n x ∈ S then test x else 0
def raw (n : ℕ) (S : Finset ℕ) := total (g n S)
def scale (j : ℕ) : ℕ := 2^j

/-- One trit tested against an arbitrary set of terminal values. -/
def Progression : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ j n m : ℕ, 1 ≤ j → j ≤ 3*n →
    scale j ≤ m → m ≤ 2*scale j → ∀ S : Finset ℕ,
    |raw n S m - raw n S (scale j)| ≤ C * scale j / ((j:ℝ)*(j+1))

lemma rem_bound (x L n : ℕ) (S : Finset ℕ) (hl : 0 < L) (hx : L < x) :
    |(2*(x:ℝ))*f n S x - g n S x| ≤ 3 / (L:ℝ) := by
  have hp : 1 ≤ (x:ℝ) := by exact_mod_cast (show 1 ≤ x by omega)
  have he : (L:ℝ) ≤ x := by exact_mod_cast hx.le
  have hh : 0 < 2*(x:ℝ)-1 := by linarith
  have hu : 0 < (x:ℝ) := by linarith
  unfold f g
  split
  · unfold b test
    split
    · have eq : 2*(x:ℝ)*(3/(2*x-1)-1/(2*x)) - (3-1) = 3/(2*x-1) := by
        field_simp
        ring
      rw [eq, abs_of_pos (by positivity)]
      exact div_le_div_of_nonneg_left (by norm_num) (by positivity) (by linarith)
    · have eq : 2*(x:ℝ)*(0-1/(2*x)) - (0-1) = 0 := by
        field_simp
        ring
      rw [eq,abs_zero]
      positivity
  · simp
    positivity

def u (n : ℕ) (S : Finset ℕ) (x : ℕ) := 2*(x:ℝ)*f n S x

lemma total_bound {L m : ℕ} (n : ℕ) (S : Finset ℕ) (hl : 0 < L) (hx : L ≤ m) :
    |(total (u n S) m - total (u n S) L) - (raw n S m - raw n S L)| ≤
    ((m:ℝ) - L) * (3/L) := by
  induction m, hx using Nat.le_induction with
  | base => simp
  | succ m hm ih =>
    have h := abs_le.mp (rem_bound (m+1) L n S hl (by omega))
    have a := abs_le.mp ih
    unfold raw at *
    rw [more,more (g n S)]
    unfold u at *
    push_cast at *
    apply abs_le.mpr
    constructor <;> linarith

lemma weighted (F : ℕ → ℝ) {L U : ℕ} {R : ℝ} (hl : 0 < L) (hu : L ≤ U)
    (bnd : ∀ m, L ≤ m → m ≤ U →
        |total (fun x => 2*(x:ℝ)*F x) m - total (fun x => 2*(x:ℝ)*F x) L| ≤ R) :
    2 * |total F U - total F L| ≤ R / L := by
  let A (m : ℕ) := total (fun x => 2*(x:ℝ)*F x) m - total (fun x => 2*(x:ℝ)*F x) L
  let B (m : ℕ) := 2*(total F m - total F L)
  have ctl : ∀ m, L ≤ m → m ≤ U →
      |B m - A m / m| ≤ R / L - R / m := by
    intro m hm
    induction m, hm using Nat.le_induction with
    | base => intro; simp [A,B]
    | succ m hm ih =>
      intro he
      have hi := abs_le.mp (ih (by omega))
      have hpos : 0 < (m:ℝ) := by exact_mod_cast (show 0 < m by omega)
      have h1 : 0 < ((m+1:ℕ):ℝ) := by positivity
      have hr : 0 ≤ 1/(m:ℝ) - 1/((m+1:ℕ):ℝ) := sub_nonneg.mpr
        (one_div_le_one_div_of_le hpos (by exact_mod_cast (Nat.le_succ m)))
      have a : |A m| ≤ R := bnd m hm (by omega)
      have h2 := mul_le_mul_of_nonneg_right (abs_le.mp a).1 hr
      have h3 := mul_le_mul_of_nonneg_right (abs_le.mp a).2 hr
      have eq : B (m+1) - A (m+1) / ((m+1:ℕ):ℝ) =
          B m - A m / ((m+1:ℕ):ℝ) := by
        unfold A B
        rw [more, more (fun x => 2*(x:ℝ)*F x)]
        field_simp
        ring
      rw [eq]
      simp only [div_eq_mul_inv] at h2 h3 hi ⊢
      apply abs_le.mpr
      constructor <;> linarith only [hi,h2,h3]
  have h0 : |A U| ≤ R := bnd U hu le_rfl
  have h1 := abs_le.mp (ctl U hu le_rfl)
  have h2 := div_le_div_of_nonneg_right h0 (Nat.cast_nonneg (α := ℝ) U)
  have h4 : |A U / U| ≤ R / U := by
    rw [abs_div, show |(U:ℝ)| = (U:ℝ) from abs_of_nonneg (Nat.cast_nonneg U)]
    exact h2
  have h3 := abs_le.mp h4
  have e : |B U| ≤ R / L := by
    apply abs_le.mpr
    constructor <;> linarith
  simpa [B,abs_mul] using e


lemma scale_pos (j : ℕ) : 0 < scale j := by unfold scale; positivity

lemma scale_next (j : ℕ) : scale (j+1) = 2 * scale j := by
  unfold scale
  rw [pow_succ']

lemma scale_le {i j : ℕ} (h : i ≤ j) : scale i ≤ scale j :=
  Nat.pow_le_pow_right (by decide : (1:ℕ) ≤ 2) h

lemma poly (j : ℕ) : j*(j+1) ≤ 2 * scale j := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [scale_next]
    have g : j+1 ≤ scale j := Nat.lt_two_pow_self
    nlinarith

def near (C : ℝ) (j : ℕ) := (C+6) / (j:ℝ)

theorem octave {C : ℝ} (j n U : ℕ) (S : Finset ℕ)
    (hj : 1 ≤ j) (hl : scale j ≤ U) (hu : U ≤ 2*scale j)
    (disc : ∀ m, scale j ≤ m → m ≤ 2*scale j →
      |raw n S m - raw n S (scale j)| ≤ C * scale j / ((j:ℝ)*(j+1))) :
    2 * |mass U n S - mass (scale j) n S| ≤ near C j - near C (j+1) := by
  let L := scale j
  have hp : 0 < L := scale_pos j
  have hp' : 0 < (L:ℝ) := by positivity
  have hm : 0 < (j:ℝ) := by exact_mod_cast (show 0 < j from hj)
  let R := C * L / ((j:ℝ)*(j+1)) + 3
  have bound : ∀ m, L ≤ m → m ≤ U → |total (u n S) m - total (u n S) L| ≤ R := by
    intro m h₁ h₂
    have e := abs_le.mp (total_bound n S hp h₁)
    have hj' := abs_le.mp (disc m h₁ (h₂.trans hu))
    have hx : m ≤ 2*L := h₂.trans hu
    have hg : ((m:ℝ) - L) * (3/L) ≤ 3 := by
      have he : (m:ℝ) ≤ 2*L := by exact_mod_cast hx
      field_simp
      linarith only [he]
    change -(C * L / ((j:ℝ)*(j+1))) ≤ _ ∧ _ ≤ C * L / ((j:ℝ)*(j+1)) at hj'
    unfold R
    apply abs_le.mpr
    constructor <;> linarith only [e,hj',hg]
  have he := weighted (f n S) hp hl bound
  refine he.trans ?_
  unfold near R
  push_cast
  have hw : (j:ℝ)*(j+1) ≤ 2*L := by exact_mod_cast poly j
  field_simp
  linarith only [hw]

theorem telescope {C : ℝ} {n : ℕ} (S : Finset ℕ)
    (hc : 0 < C)
    (oct : ∀ j U, 1 ≤ j → j ≤ 3*n → scale j ≤ U → U ≤ 2*scale j →
      2 * |mass U n S - mass (scale j) n S| ≤ near C j - near C (j+1))
    {K : ℕ} (hK : 1 ≤ K) (j : ℕ) (hj : K ≤ j) (hn : j ≤ 3*n+1)
    (X : ℕ) (hx : scale K ≤ X) (hy : X ≤ scale j) :
    2 * |mass X n S - mass (scale K) n S| ≤ near C K - near C j := by
  induction j, hj using Nat.le_induction generalizing X with
  | base =>
    rw [le_antisymm hy hx]
    simp
  | succ j hj ih =>
    have hpos : 0 < (j:ℝ) := by exact_mod_cast (show 0 < j by omega)
    have hdec : near C (j+1) ≤ near C j := by
      unfold near
      exact div_le_div_of_nonneg_left (by positivity) hpos (by exact_mod_cast Nat.le_succ j)
    by_cases h : X ≤ scale j
    · exact (ih (by omega) X hx h).trans (by linarith)
    have e := ih (by omega) (scale j) (scale_le hj) le_rfl
    rw [scale_next] at hy
    have d := oct j X (by omega) (by omega) (le_of_not_ge h) hy
    have b := abs_sub_le (mass X n S) (mass (scale j) n S) (mass (scale K) n S)
    linarith only [e,d,b]

theorem tail (p : Progression) : Tail := by
  obtain ⟨C,hc,disc⟩ := p
  intro ε hε
  obtain ⟨q,hq⟩ := exists_nat_gt ((C+6)/ε)
  let K := q+1
  refine ⟨scale K, ?_⟩
  intro X n hx hu S
  have e : 8^n = scale (3*n) := by
    unfold scale
    rw [pow_mul]
    norm_num
  have hk : 1 ≤ K := by unfold K; omega
  have ht : K ≤ 3*n := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp
    exact hx.trans (hu.trans_eq e)
  have hU : 8^n ≤ scale (3*n) := le_of_eq e
  have ho := telescope S hc (n := n)
    (fun j U hj hn hl hm => octave j n U S hj hl hm (fun m l u => disc j n m hj hn l u S))
    hk (3*n) ht (by omega)
  have hy := ho X hx (hu.trans hU)
  have hz := ho (8^n) (hx.trans hu) hU
  have hr : near C K < ε := by
    have hk' : (C+6)/ε < (K:ℝ) := hq.trans_le (by exact_mod_cast (show q ≤ K by unfold K; omega))
    have hp' : 0 < (K:ℝ) := by exact_mod_cast (show 0 < K from hk)
    unfold near
    rw [div_lt_iff₀ hp']
    linarith only [(div_lt_iff₀ hε).mp hk']
  have ht' : 0 ≤ near C (3*n) := by unfold near; positivity
  have h := abs_sub_le (mass (8^n) n S) (mass (scale K) n S) (mass X n S)
  rw [abs_sub_comm (mass (scale K) n S)] at h
  linarith only [hz,hy,h,hr,ht']

end HighSources

#print axioms HighSources.rem_bound
#print axioms HighSources.weighted
#print axioms HighSources.octave
#print axioms HighSources.tail

