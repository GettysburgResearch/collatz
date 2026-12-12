import Marked
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
An effective count, with all numerical constants checked using natural numbers.
The interval may begin at any nonnegative integer. Only the final numerical
choice uses a multiple of 64. This is independent of analytic inputs.
-/
namespace Kepler.Marked
open Finset

def sep (k : ℕ) (I : Finset ℕ) :=
  ∀ x ∈ I, ∀ y ∈ I, y < x → ¬ 2^k ∣ x-y

def mass (k x : ℕ) := 3^(odds x k)*2^(k-odds x k)

theorem odds_le (x k : ℕ) : odds x k ≤ k := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    rw [odds]
    omega

theorem mass_step (x k : ℕ) :
    mass (k+1) x = (if x%2=0 then 2 else 3)*mass k (step x) := by
  have a : odds x (k+1) = x%2 + odds (step x) k := by
    rw [Nat.add_comm k 1,odds_add]
    simp [odds,walk]
  have h := odds_le (step x) k
  unfold mass
  rw [a]
  split
  · next he =>
    rw [he, Nat.zero_add, show k+1-odds (step x) k = (k-odds (step x) k)+1 by omega,
        Nat.pow_succ]
    grind
  · next he =>
    have ho : x%2 = 1 := by omega
    rw [ho, show k+1-(1+odds (step x) k) = k-odds (step x) k by omega, Nat.pow_add]
    grind

theorem branch_inj {I : Finset ℕ} (h : ∀ x ∈ I, ∀ y ∈ I, x%2=y%2) :
    Set.InjOn step (I : Set ℕ) := by
  intro x hx y hy e
  have := h x hx y hy
  unfold step at e
  split at e <;> split at e <;> omega

theorem sep_step {I : Finset ℕ} {k : ℕ} (s : sep (k+1) I)
    (h : ∀ x ∈ I, ∀ y ∈ I, x%2=y%2) : sep k (I.image step) := by
  intro a ha b hb gt eq
  obtain ⟨x,hx,rfl⟩ := mem_image.mp ha
  obtain ⟨y,hy,rfl⟩ := mem_image.mp hb
  have par := h x hx y hy
  have xy : y < x := by unfold step at gt; split at gt <;> split at gt <;> omega
  apply s x hx y hy xy
  have dvd : 2^(k+1) ∣ 2*(step x-step y) := by
    rw [Nat.pow_succ, Nat.mul_comm (2^k)]
    exact Nat.mul_dvd_mul_left _ eq
  by_cases g : x%2=0
  · have a : 2*(step x-step y) = x-y := by
      have b : y%2=0 := by omega
      simp [step,g,b]; omega
    rwa [a] at dvd
  · have a : 2*(step x-step y) = 3*(x-y) := by
      have b : y%2≠0 := by omega
      simp [step,g,b]; omega
    rw [a] at dvd
    exact ((by decide : Nat.Coprime 2 3).pow_left _).dvd_of_dvd_mul_left dvd

theorem moment {k : ℕ} {I : Finset ℕ} (s : sep k I) :
    ∑ x ∈ I, mass k x ≤ 5^k := by
  induction k generalizing I with
  | zero =>
    have c : I.card ≤ 1 := by
      apply card_le_one.mpr
      intro x hx y hy
      rcases Nat.lt_trichotomy x y with e|e|e
      · exact False.elim (s y hy x hx e (by simp))
      · exact e
      · exact False.elim (s x hx y hy e (by simp))
    simpa [mass,odds] using c
  | succ k ih =>
    let E := I.filter fun x => x%2=0
    let O := I.filter fun x => ¬x%2=0
    have aux (J : Finset ℕ) (u : J ⊆ I) (p : ∀ x ∈ J, ∀ y ∈ J, x%2=y%2) :
        ∑ x ∈ J, mass k (step x) ≤ 5^k := by
      have a : sep (k+1) J := fun x hx y hy => s x (u hx) y (u hy)
      have b := ih (sep_step a p)
      rwa [sum_image (branch_inj p)] at b
    have e := aux E (filter_subset _ _) (by
      intro x hx y hy
      exact (mem_filter.mp hx).2.trans (mem_filter.mp hy).2.symm)
    have o := aux O (filter_subset _ _) (by
      intro x hx y hy
      have a : ¬x%2=0 := (mem_filter.mp hx).2
      have b : ¬y%2=0 := (mem_filter.mp hy).2
      omega)
    have e' : ∑ x ∈ E, mass (k+1) x = 2 * ∑ x ∈ E, mass k (step x) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro x hx
      rw [mass_step, ite_eq_left (mem_filter.mp hx).2]
    have o' : ∑ x ∈ O, mass (k+1) x = 3 * ∑ x ∈ O, mass k (step x) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro x hx
      rw [mass_step, ite_eq_right (mem_filter.mp hx).2]
    have m : (∑ x ∈ E, mass (k+1) x) + (∑ x ∈ O, mass (k+1) x) =
         ∑ x ∈ I, mass (k+1) x :=
      sum_filter_add_sum_filter_not I _ _
    rw [← m, e',o', Nat.pow_succ]
    omega

theorem large_bound {k q : ℕ} {I : Finset ℕ} (s : sep k I)
    (h : ∀ x ∈ I, q ≤ odds x k) :
    I.card * (3^q * 2^(k-q)) ≤ 5^k := by
  calc
    _ = ∑ _ ∈ I, 3^q * 2^(k-q) := by rw [sum_const,Nat.nsmul_eq_mul]
    _ ≤ ∑ x ∈ I, mass k x := by
      apply sum_le_sum
      intro x hx
      have a := h x hx
      have b := odds_le x k
      have c := Nat.pow_le_pow_left (by decide : 2 ≤ 3) (odds x k-q)
      have d := Nat.mul_le_mul_right (2^(k-odds x k)) c
      have e := Nat.mul_le_mul_left (3^q) d
      rw [← Nat.pow_add, show odds x k-q+(k-odds x k) = k-q by omega,
          ← Nat.mul_assoc, ← Nat.pow_add, Nat.add_sub_of_le a] at e
      exact e
    _ ≤ 5^k := moment s

/-- The normalized affine correction is always smaller than one source period. -/
theorem gross (x k : ℕ) :
    2^k*walk x k < 3^(odds x k)*(x+2^k) := by
  induction k with
  | zero => simp [walk,odds]
  | succ i ih =>
    rw [odds, walk, Nat.pow_add 3, Nat.pow_succ, Nat.mul_assoc (2^i)]
    have pos : (1:ℕ) ≤ 3^(odds x i) := Nat.pow_pos (by decide)
    have p := Nat.mul_le_mul_right (2^i) pos
    by_cases e : walk x i % 2 = 0
    · have d : 2*step (walk x i) = walk x i := by simp [step,e]; omega
      rw [d, e, Nat.pow_zero, Nat.mul_one]
      exact ih.trans_le (Nat.mul_le_mul_left _ (by omega))
    · have d : 2*step (walk x i) = 3*walk x i + 1 := by simp [step,e]; omega
      have f : walk x i % 2 = 1 := by omega
      rw [d, f, Nat.pow_one]
      grind

def interval (b k : ℕ) (I : Finset ℕ) :=
  ∀ x ∈ I, b ≤ x ∧ x < b+2^k

theorem sep_interval {b k : ℕ} {I : Finset ℕ} (w : interval b k I) : sep k I := by
  intro x hx y hy xy d
  have a := w x hx
  have c := w y hy
  have e := Nat.le_of_dvd (by omega : 0 < x-y) d
  omega

theorem located {x k b : ℕ} (h : b ≤ x ∧ x < b+2^k) :
    3^(odds x k)*(b/2^k) ≤ walk x k ∧
    walk x k < 3^(odds x k)*(b/2^k+3) := by
  have p : 0 < 2^k := Nat.pow_pos (by decide)
  have b0 := Nat.mod_add_div b (2^k)
  have b1 := Nat.mod_lt b p
  constructor
  · apply Nat.le_of_mul_le_mul_left _ p
    have g := Nat.mul_le_mul_left (3^(odds x k)) (show 2^k*(b/2^k) ≤ x by omega)
    simp only [←Nat.mul_assoc] at g ⊢
    rw [Nat.mul_comm (2^k) (3^(odds x k))]
    exact g.trans (lower x k)
  · apply Nat.lt_of_mul_lt_mul_left (a := 2^k)
    have g := Nat.mul_le_mul_left (3^(odds x k))
      (show x+2^k ≤ 2^k*(b/2^k+3) by rw [Nat.mul_add]; omega)
    have e := (gross x k).trans_le g
    grind

theorem few_pairs {b k q : ℕ} {I : Finset ℕ} (w : interval b k I)
    (low : ∀ x ∈ I, odds x k ≤ q) :
    (I.image (pair k)).card ≤ (3*3^q)*(q+1) := by
  let domain := range (3*3^q) ×ˢ range (q+1)
  let f (p : ℕ × ℕ) := (p.1 + 3^p.2 * (b/2^k), p.2)
  have h : I.image (pair k) ⊆ domain.image f := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
    obtain ⟨a,e⟩ := located (w x hx)
    rw [Nat.mul_add] at e
    have r := low x hx
    have s := Nat.pow_le_pow_right (by decide : 0 < 3) r
    refine mem_image.mpr ⟨(walk x k - 3^(odds x k)*(b/2^k), odds x k), ?_, ?_⟩
    · apply mem_product.mpr
      exact ⟨mem_range.mpr (by dsimp; omega), mem_range.mpr (Nat.lt_succ_of_le r)⟩
    · exact Prod.ext (Nat.sub_add_cancel a) rfl
  have e := (card_le_card h).trans card_image_le
  simpa only [domain, card_product, card_range] using e

theorem forces_drop {x k q : ℕ} (hx : k < x) (separate : 2*3^q < 2^k)
    (low : odds x k ≤ q) : ¬ stuck k x := by
  intro a
  have p : 0 < x := by omega
  have h := upper p hx.le a
  have u := Nat.mul_le_mul_left (2^k) (a k (Nat.le_refl _))
  have c := Nat.mul_le_mul (Nat.pow_le_pow_right (by decide : 0 < 3) low)
    (show x+k ≤ 2*x by omega)
  have v := Nat.mul_lt_mul_of_pos_right separate p
  grind

/-- Weight cutoff and the remaining short, low-count family. -/
theorem cutoff {B : ℕ → Prop} {k q b : ℕ} (bound : 2*3^q < 2^k)
    (I : Finset ℕ) (w : interval b k I) (marks : ∀ x ∈ I, marked B x) :
    ∃ L : Finset ℕ, I.card ≤ k+1 + 5^k / (3^q*2^(k-q)) + L.card ∧
      (L.image (pair k)).card ≤ (3*3^q)*(q+1) ∧
      (∀ x ∈ L, k < x ∧ ∃ t ≤ k, reaches B x t) := by
  classical
  let J := I.filter fun x => q ≤ odds x k
  let L := I \ (range (k+1) ∪ J)
  have sub : L ⊆ I := fun _ h => (mem_sdiff.mp h).1
  have low : ∀ x ∈ L, odds x k ≤ q := by
    intro x hx
    have h := mem_sdiff.mp hx
    by_contra! e
    exact h.2 (mem_union_right _ (mem_filter.mpr ⟨h.1,e.le⟩))
  have a : J.card ≤ 5^k / (3^q*2^(k-q)) := by
    apply (Nat.le_div_iff_mul_le (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide)))).mpr
    apply large_bound
    · exact sep_interval (b:=b) (fun x hx => w x (mem_filter.mp hx).1)
    · exact fun _ hx => (mem_filter.mp hx).2
  have short : ∀ x ∈ L, k < x ∧ ∃ t ≤ k, reaches B x t := by
    intro x hx
    have h := mem_sdiff.mp hx
    have l : k < x := by
      by_contra! c
      exact h.2 (mem_union_left _ (mem_range.mpr (Nat.lt_succ_of_le c)))
    obtain ⟨t, ht⟩ := marks x h.1
    refine ⟨l, t, ?_, ht⟩
    by_contra! u
    exact forces_drop l bound (low x hx) (fun j hj => ht.2 j (by omega))
  have inside : I ⊆ (range (k+1) ∪ J) ∪ L := by
    intro x hx
    by_cases e : x ∈ range (k+1) ∪ J
    · exact mem_union_left _ e
    · exact mem_union_right _ (mem_sdiff.mpr ⟨hx,e⟩)
  have e := (card_le_card inside).trans (card_union_le _ _)
  have g := card_union_le (range (k+1)) J
  rw [card_range] at g
  exact ⟨L,by omega,few_pairs (b:=b) (fun x hx => w x (sub hx)) low,short⟩

/-- Explicit inequality for marked minima, with any admissible cutoff q. -/
theorem count {B : ℕ → Prop} (hB : Spine B) {k q b : ℕ}
    (bound : 2*3^q < 2^k)
    (I : Finset ℕ) (w : interval b k I) (marks : ∀ x ∈ I, marked B x) :
    I.card ≤ k+1 + 5^k / (3^q*2^(k-q)) + (3*3^q)*(q+1)*((k+1)*(k+1)) := by
  obtain ⟨L,inc,pairs,short⟩ := cutoff bound I w marks
  have c := fast_bound hB (Nat.le_refl k) L L (fun _ h => h) short
  exact inc.trans (Nat.add_le_add_left (c.trans (Nat.mul_le_mul_right _ pairs)) _)

theorem cutoffConstants {t : ℕ} (ht : 0 < t) :
    2*3^(39*t) < 2^(64*t) ∧
    5^(64*t) / (3^(39*t)*2^(64*t-39*t)) ≤ 4060000000000000000^t ∧
    3^(39*t) ≤ 4060000000000000000^t := by
  have bound : 2*3^(39*t) < 2^(64*t) := by
    rw [Nat.pow_mul, Nat.pow_mul]
    have h1 : (2:ℕ) ≤ 2^t := by
      simpa using (Nat.pow_le_pow_right (by decide : 0 < 2) (show 1 ≤ t by omega))
    exact (Nat.mul_le_mul_right _ h1).trans_lt
      (by rw [← Nat.mul_pow]; exact Nat.pow_lt_pow_left (by decide) (by omega))
  have large : 5^(64*t) / (3^(39*t)*2^(64*t-39*t)) ≤ 4060000000000000000^t := by
    apply Nat.div_le_of_le_mul
    rw [show 64*t-39*t = 25*t by omega, Nat.pow_mul, Nat.pow_mul, Nat.pow_mul,
        ← Nat.mul_pow, ← Nat.mul_pow]
    exact Nat.pow_le_pow_left (by decide) _
  have small : 3^(39*t) ≤ 4060000000000000000^t := by
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  exact ⟨bound,large,small⟩

/-- With k=64t we can replace both exponential bases by 4.06·10^18,
which is less than 2^61.82. -/
theorem uniform {B : ℕ → Prop} (hB : Spine B) {b t : ℕ} (ht : 0 < t)
    (I : Finset ℕ) (w : interval b (64*t) I) (marks : ∀ x ∈ I, marked B x) :
    I.card ≤ 64*t+1 + 4060000000000000000^t +
      3*4060000000000000000^t*(39*t+1)*((64*t+1)*(64*t+1)) := by
  obtain ⟨bound,large,small⟩ := cutoffConstants ht
  exact (count hB bound I w marks).trans (Nat.add_le_add (Nat.add_le_add_left large _)
    (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 3 small))))

end Kepler.Marked
#print axioms Kepler.Marked.moment
#print axioms Kepler.Marked.few_pairs
#print axioms Kepler.Marked.count
#print axioms Kepler.Marked.uniform
