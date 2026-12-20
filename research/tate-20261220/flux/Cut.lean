import synchronous.Gain

/-! A finite conditional argument converting exceptional lengths to
mismatch counts. It assumes the scale bound, which is proved on paper. -/
open Finset IncomingClock Synchronous
namespace CutCount

def bit (x j : ℕ) := E j x % 2

def misses (x lo hi p : ℕ) :=
  (Ico lo hi).filter (fun i => i+p < hi ∧ bit x i ≠ bit x (i+p))

/-- Cut immediately before the later position of an unequal pair.
An interval with no interior cut has all comparisons at distance p equal. -/
def cuts (x lo hi p : ℕ) := (misses x lo hi p).image (fun i => i+p)

def piecewise (x lo hi p k : ℕ) :=
  ∃ c : Finset ℕ, c.card < k ∧
    ∀ i : ℕ, lo ≤ i → i+p < hi →
      (∀ j ∈ c, j ≤ i ∨ i+p < j) → bit x i = bit x (i+p)

theorem cut (x lo hi p k : ℕ) (h : (misses x lo hi p).card < k) :
    piecewise x lo hi p k := by
  refine ⟨cuts x lo hi p, lt_of_le_of_lt card_image_le h, ?_⟩
  intro i hi' hip clear
  by_contra ne
  have mem : i ∈ misses x lo hi p :=
    mem_filter.mpr ⟨mem_Ico.mpr ⟨hi',by omega⟩,hip,ne⟩
  have m : i+p ∈ cuts x lo hi p := mem_image.mpr ⟨i,mem,rfl⟩
  have hp : p ≠ 0 := by intro h0; simp [h0] at ne
  have u := clear (i+p) m
  omega

open scoped Classical
noncomputable def exceptions (x p k : ℕ) (J : Finset ℕ) :=
  J.filter (fun j => piecewise x (2^j) (2^(j+1)) p k)

theorem window_disjoint (x p i j : ℕ) (lt : i < j) :
    Disjoint (misses x (2^i) (2^(i+1)) p) (misses x (2^j) (2^(j+1)) p) := by
  apply disjoint_left.mpr
  intro a hi hj
  have u := (mem_Ico.mp (mem_filter.mp hi).1).2
  have v := (mem_Ico.mp (mem_filter.mp hj).1).1
  have w : 2^(i+1) ≤ 2^j := Nat.pow_le_pow_right (by decide) lt
  omega

/-- The exponent set can be any finite set of windows fitting in [0,N). -/
theorem dyadic (x p k N Emax : ℕ) (J : Finset ℕ)
    (fit : ∀ j ∈ J, 2^(j+1) ≤ N)
    (bound : (exceptions x p k J).card ≤ Emax) :
    (J.card - Emax)*k ≤ (misses x 0 N p).card := by
  classical
  let A := J \ exceptions x p k J
  let M := fun j => misses x (2^j) (2^(j+1)) p
  have sub : A.biUnion M ⊆ misses x 0 N p := by
    intro i hi
    obtain ⟨j,hj,hij⟩ := mem_biUnion.mp hi
    have hN := fit j (mem_sdiff.mp hj).1
    obtain ⟨r,u,v⟩ := mem_filter.mp hij
    exact mem_filter.mpr ⟨mem_Ico.mpr ⟨by omega, by omega⟩,by omega,v⟩
  have card : (A.biUnion M).card = ∑ j ∈ A, (M j).card := by
    apply card_biUnion
    intro i _ j _ ne
    rcases lt_or_gt_of_ne ne with h|h
    · exact window_disjoint x p i j h
    · exact (window_disjoint x p j i h).symm
  have good (j : ℕ) (hj : j ∈ A) : k ≤ (M j).card := by
    by_contra! small
    have u := mem_sdiff.mp hj
    exact u.2 (mem_filter.mpr ⟨u.1,cut _ _ _ _ _ small⟩)
  have many : J.card - Emax ≤ A.card := by
    have hsub : exceptions x p k J ⊆ J := filter_subset _ _
    dsimp [A]
    rw [card_sdiff_of_subset hsub]
    omega
  calc
    _ ≤ A.card*k := Nat.mul_le_mul_right _ many
    _ = ∑ _j ∈ A, k := by simp
    _ ≤ ∑ j ∈ A, (M j).card := sum_le_sum good
    _ = _ := card.symm
    _ ≤ _ := card_le_card sub

/-- Minima are indexed by the preceding even input in the cycle. -/
def minima (x P : ℕ) :=
  (range P).filter (fun i => bit x i = 0 ∧ bit x (i+1) = 1)

theorem twiceMinima (x P : ℕ) (ret : E P x = x) :
    ((range P).filter (fun i => bit x i ≠ bit x (i+1))).card =
      2*(minima x P).card := by
  have aux (n : ℕ) :
      ((range n).filter (fun i => bit x i ≠ bit x (i+1))).card + bit x n =
        2*(minima x n).card + bit x 0 := by
    induction n with
    | zero => simp [minima]
    | succ n ih =>
      unfold minima at ih ⊢
      rw [range_add_one,filter_insert,filter_insert]
      have notm (q : ℕ → Prop) [DecidablePred q] :
          n ∉ (range n).filter q := by simp
      have b : bit x n ≤ 1 := by unfold bit; omega
      have b' : bit x (n+1) ≤ 1 := by unfold bit; omega
      split_ifs <;> (try simp only [card_insert_of_notMem (notm _)]) <;> omega
  have u := aux P
  have v : bit x P = bit x 0 := by rw [bit,ret]; rfl
  omega

/-- The period conclusion uses the exceptional-window count as a hypothesis. -/
theorem cycleBound (x pLen k Emax : ℕ) (J : Finset ℕ) (ret : E pLen x = x)
    (fit : ∀ j ∈ J, 2^(j+1) ≤ pLen)
    (bound : (exceptions x 1 k J).card ≤ Emax) :
    (J.card - Emax)*k ≤ 2 * (minima x pLen).card := by
  rw [← twiceMinima _ _ ret]
  apply (dyadic x 1 k pLen Emax J fit bound).trans
  apply card_le_card
  intro i hi
  obtain ⟨m,_,b⟩ := mem_filter.mp hi
  exact mem_filter.mpr ⟨mem_range.mpr (mem_Ico.mp m).2,b⟩

#print axioms dyadic
#print axioms cycleBound
end CutCount
