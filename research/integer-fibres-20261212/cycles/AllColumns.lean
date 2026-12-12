import EntropyLags
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! Finite algebra used in AllColumns.md. -/
namespace AllColumns
open PolynomialPackets

/-- A class of integer sequences closed under addition and translation
for which the normalized period difference stays in the class. -/
structure Family (q : ℕ) where
  mem : Row → Prop
  add : ∀ {f g}, mem f → mem g → mem (fun i => f i + g i)
  shift : ∀ {f}, mem f → ∀ t, mem (fun i => f (i+t))
  lift : ∀ {f}, mem f → ∃ g, mem g ∧ ∀ i, change q f i = 3 * g i

namespace Family
variable {q : ℕ} (F : Family q) {P R : Row}

/-- Any multiple of the period can be used for the normalized difference. -/
theorem step (hR : F.mem R) (m : ℕ) :
    ∃ T, F.mem T ∧ ∀ i, change (q*(m+1)) R i = 3*T i := by
  induction m with
  | zero => simpa using F.lift hR
  | succ m ih =>
    obtain ⟨T,hT,ht⟩ := ih
    obtain ⟨Z,hZ,hz⟩ := F.lift hR
    refine ⟨fun i => T i + Z (i+q*(m+1)), F.add hT (F.shift hZ _),?_⟩
    intro i
    rw [mul_add (3:ℤ),← ht,← hz]
    unfold change
    rw [Nat.mul_succ q (m+1),← Nat.add_assoc]
    ring

theorem mult (hR : F.mem R) (b : ℕ) :
    ∃ T, F.mem T ∧ ∀ i, change (q*3^b) R i = 3*T i := by
  have hp : 0 < (3:ℕ)^b := by positivity
  obtain ⟨m,h⟩ := Nat.exists_eq_succ_of_ne_zero hp.ne'
  rw [h]
  exact F.step hR m

theorem divisible (hR : F.mem R) (b i : ℕ) : (3:ℤ) ∣ change (q*3^b) R i := by
  obtain ⟨T,_,ht⟩ := F.mult hR b
  exact ⟨_,ht i⟩

/-- The normalized change at a tripled stride agrees with the
previous normalized change modulo three. -/
theorem triple {a b : ℕ} (hR : F.mem R)
    (h : ∀ i, change (q*3^b) P i = 3^a * R i) :
    ∃ T, F.mem T ∧ (∀ i, (3:ℤ) ∣ T i - R i) ∧
      ∀ i, change (q*3^(b+1)) P i = 3^(a+1)*T i := by
  obtain ⟨Z,hZ,hz⟩ := F.mult hR b
  let d := q*3^b
  let T (i : ℕ) := R i + (Z i + Z i) + Z (i+d)
  refine ⟨T,F.add (F.add hR (F.add hZ hZ)) (F.shift hZ d),?_,?_⟩
  · intro i
    have ht := F.divisible hZ b i
    unfold T d
    unfold change at ht
    omega
  · intro i
    have eq : R i+R (i+d)+R (i+d+d) = 3*T i := by
      have e := hz i
      have e' := hz (i+d)
      unfold T d
      unfold change d at *
      omega
    have bigger : change (q*3^(b+1)) P i =
        change d P i + change d P (i+d) + change d P (i+d+d) := by
      rw [pow_succ,← Nat.mul_assoc]
      change change (d*3) P i = _
      unfold change
      rw [show i+d+d+d = i+d*3 by omega]
      ring
    have he : ∀ i, change d P i = 3^a * R i := h
    rw [bigger,he,he,he,← mul_add,← mul_add,eq,pow_succ]
    ring

theorem normalized {a : ℕ} (hR : F.mem R)
    (h : ∀ i, change q P i = 3^a*R i) (b : ℕ) :
    ∃ T, F.mem T ∧ (∀ i, (3:ℤ) ∣ T i - R i) ∧
      ∀ i, change (q*3^b) P i = 3^(a+b)*T i := by
  induction b with
  | zero => exact ⟨R,hR,by simp,by simpa⟩
  | succ b ih =>
    obtain ⟨T,hT,ht,et⟩ := ih
    obtain ⟨S,hS,hs,es⟩ := F.triple hT et
    refine ⟨S,hS,fun i => ?_,es⟩
    exact (show (3:ℤ) ∣ S i - R i by have := hs i; have := ht i; omega)

theorem residues {a i : ℕ} (hR : F.mem R)
    (h : ∀ i, change q P i = 3^a*R i) (hi : ¬(3:ℤ) ∣ R i)
    (b : ℕ) (v w : Fin 8) (hw : v < w) :
    Separated (a+b) (P (i+q*3^b*w.val)) (P (i+q*3^b*v.val)) := by
  obtain ⟨T,hT,ht,et⟩ := F.normalized hR h b
  let d := q*3^b
  let j := i+d*v.val
  have ps := F.divisible hT b
  have sj : (3:ℤ) ∣ T j - T i := (walk et ps i v.val).choose_spec.2.2
  have hj : ¬(3:ℤ) ∣ T j := by have := ht i; omega
  have hiw : i+q*3^b*w.val = j+d*(w.val-v.val) := by
    unfold j d
    rw [Nat.add_assoc, ← Nat.mul_add, Nat.add_sub_cancel' hw.le]
  rw [hiw]
  by_cases hdiv : (3:ℤ) ∣ ((w.val-v.val:ℕ):ℤ)
  · let u := (w.val-v.val)/3
    have hu : w.val-v.val = 3*u := by unfold u; omega
    have uunit : ¬(3:ℤ) ∣ (u:ℤ) := by omega
    obtain ⟨Z,hZ,hz,ez⟩ := F.triple hT et
    have hjz : ¬(3:ℤ) ∣ Z j := by have := hz j; omega
    obtain ⟨x,hx,hxu⟩ := walk_unit ez (F.divisible hZ (b+1)) j u hjz uunit
    rw [hu, ← Nat.mul_assoc,show d*3=q*3^(b+1) by unfold d; ring]
    rw [pow_succ (3:ℤ) (a+b)] at hx
    exact ⟨3*x, hx.trans (mul_assoc _ _ _), by omega⟩
  · obtain ⟨x,hx,hxu⟩ := walk_unit et ps j (w.val-v.val) hj hdiv
    exact ⟨x,hx,by omega⟩

/-- The class is imposed only on the normalized stride difference.
The underlying row may be an arbitrary antiderivative. -/
theorem interior {a i M N : ℕ} (X : Pairs N M) (hn : a+4 ≤ N)
    (size : i+63*q < M) (hR : F.mem R)
    (h : ∀ i, change q P i = 3^a*R i)
    (model : ∀ j < M, (3:ℤ)^N ∣ X.D 0 j - P j) : (3:ℤ) ∣ R i := by
  by_contra bad
  obtain ⟨b,hb,h1,h2⟩ := X.triangle a hn
  let J (w : Fin 8) := i+q*3^b*w.val
  have good (w : Fin 8) : J w < M := by
    have hp3 : (3:ℕ)^b ≤ 9 := Nat.pow_le_pow_right (by decide) hb
    have hx := Nat.mul_le_mul (Nat.mul_le_mul_left q hp3) (show w.val ≤ 7 by omega)
    unfold J
    omega
  refine X.no_eight (by omega) h1 h2 J good ?_
  intro v w hv
  apply EntropyLags.change_representatives (by omega : a+b+2 ≤ N)
      _ (model _ (good w)) (model _ (good v))
  exact F.residues hR h bad b v w hv
end Family


/-- A finite support ending at b forces all b+1 translates
to participate independently. Here any relation with a first
nonzero index i is contradicted by evaluation at b-i. -/
theorem last_support {b i : ℕ} (f c : ℕ → ℚ)
    (h : f b ≠ 0) (h' : ∀ j, b < j → f j = 0) (hi : i ≤ b)
    (ci : c i ≠ 0) (c' : ∀ j, j < i → c j = 0) :
    ∑ j ∈ Finset.range (b+1), c j * f (b-i+j) ≠ 0 := by
  rw [Finset.sum_eq_single i]
  · rw [Nat.sub_add_cancel hi]
    exact mul_ne_zero ci h
  · intro j _ hj
    rcases hj.lt_or_gt with a|a
    · simp [c' j a]
    · rw [h' _ (by omega),mul_zero]
  · intro bad
    exact False.elim (bad (Finset.mem_range.mpr (by omega)))

/-- At and after the sum of the two last minimizing indices
only their own pair can realize the minimum combined weight.
The coefficient weights may already include a linear tilt. -/
theorem last_weight {A B i j : ℕ} (u v : ℕ → ℚ)
    (hu : ∀ k, u A ≤ u k) (hv : ∀ k, v B ≤ v k)
    (hu' : ∀ k, A < k → u A < u k)
    (hv' : ∀ k, B < k → v B < v k)
    (h : A+B ≤ i+j) (hne : i ≠ A ∨ j ≠ B) :
    u A + v B < u i + v j := by
  have hor : A < i ∨ B < j := by omega
  rcases hor with a|a
  · exact add_lt_add_of_lt_of_le (hu' i a) (hv j)
  · exact add_lt_add_of_le_of_lt (hu i) (hv' j a)

/-- Normalization with a rational slope n/d is integral at every
step and periodic in the time phase. -/
theorem normalize_step {n d i j w : ℕ} (hd : 0 < d) (h : n*i ≤ d*w) :
    n*(j+i)/d ≤ n*j/d + w ∧
    n*(j+d)/d = n*j/d+n := by
  constructor
  · rw [Nat.mul_add]
    have he := Nat.div_le_div_right (Nat.add_le_add_left h (n*j)) (c:=d)
    simpa [Nat.add_mul_div_left _ _ hd] using he
  · rw [Nat.mul_add,Nat.mul_comm n d,Nat.add_mul_div_left _ _ hd]

/-- Removing the ultimate signed digits on a residue class preserves
the seven allowed numerators of the triangle. -/
theorem erase_digit {x y b c : ℤ}
    (hx : -1 ≤ x ∧ x ≤ 1) (hy : -1 ≤ y ∧ y ≤ 1)
    (hb : b=0 ∨ b=x) (hc : c=0 ∨ c=y)
    (old : 3*x+2*y ≠ 1 ∧ 3*x+2*y ≠ -1) :
    -1 ≤ x-b ∧ x-b ≤ 1 ∧ -1 ≤ y-c ∧ y-c ≤ 1 ∧
    (3*(x-b)+2*(y-c)) % 9 ≠ 1 ∧ (3*(x-b)+2*(y-c)) % 9 ≠ 8 := by
  rcases hb with rfl|rfl <;> rcases hc with rfl|rfl <;> omega

#print axioms Family.interior
#print axioms last_support
#print axioms last_weight
#print axioms normalize_step
#print axioms erase_digit
end AllColumns
