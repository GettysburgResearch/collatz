import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
Exact prefix transfer for WINDOW.md. In particular the terminal interval
is the same with and without a source class, and the modulus in that
class becomes the original one times a power of three. No comparison
of probability measures is assumed in these arithmetic results.
-/

namespace OrdinaryWindow

def step (x : ℕ) := if x % 2 = 0 then x/2 else 3*(x/2)+2

def run : ℕ → ℕ → ℕ
  | 0, x => x
  | p+1, x => run p (step x)

def grade : ℕ → ℕ → ℕ
  | 0, _ => 0
  | p+1, x => grade p (step x) + x%2

def bits : ℕ → ℕ → List ℕ
  | 0, _ => []
  | p+1, x => x%2 :: bits p (step x)

theorem step_lift (x z : ℕ) : step (x+2*z) = step x + 3^(x%2)*z := by
  have hx : x%2 = 0 ∨ x%2 = 1 := by omega
  rcases hx with hx | hx <;> simp [step,hx] <;> omega

theorem lift (p r z : ℕ) :
    bits p (r+2^p*z) = bits p r ∧
    grade p (r+2^p*z) = grade p r ∧
    run p (r+2^p*z) = run p r + 3^(grade p r)*z := by
  induction p generalizing r z with
  | zero => simp [bits,grade,run]
  | succ p ih =>
    rw [show 2^(p+1)*z = 2*(2^p*z) by ring]
    have hp : (r+2*(2^p*z))%2 = r%2 := by omega
    have h := ih (step r) (3^(r%2)*z)
    simp only [bits,grade,run,hp,step_lift]
    rw [show 3^(r%2)*(2^p*z) = 2^p*(3^(r%2)*z) by ring]
    simp only [h.1,h.2.1,h.2.2,pow_add,mul_assoc,and_self]

theorem bits_mod {p r x : ℕ} (h : bits p x = bits p r) : x ≡ r [MOD 2^p] := by
  induction p generalizing r x with
  | zero => simpa using (Nat.modEq_one (a:=x) (b:=r))
  | succ p ih =>
    simp only [bits,List.cons.injEq] at h
    have hs := ih h.2
    have hu : x/2 ≡ r/2 [MOD 2^p] := by
      by_cases hr : r%2 = 0
      · simpa [step,h.1,hr] using hs
      · have h3 : (2^p).gcd 3 = 1 := (show Nat.Coprime 2 3 from by decide).pow_left p
        apply Nat.ModEq.cancel_left_of_coprime h3
        apply Nat.ModEq.add_right_cancel' 2
        simpa [step,h.1,hr] using hs
    have hm := (hu.mul_left' 2).add (show x%2 ≡ r%2 [MOD 2 * 2^p] from h.1 ▸ Nat.ModEq.rfl)
    rw [show 2*(x/2)+x%2=x by omega, show 2*(r/2)+r%2=r by omega] at hm
    rwa [pow_succ']

def InImage (u v P A G r y : ℕ) : Prop :=
  G*u + P*A ≤ P*y + G*r ∧ P*y + G*r < G*v + P*A

theorem image_param {u v P A G r : ℕ} (hG : 0 < G) (z : ℕ) :
    InImage u v P A G r (A+G*z) ↔ u ≤ r+P*z ∧ r+P*z < v := by
  unfold InImage
  rw [show P*(A+G*z)+G*r = G*(r+P*z)+P*A by ring]
  simp [hG]

theorem image_lift {u v P A G r y : ℕ} (hG : 0 < G) (hr : r < P)
    (hy : InImage u v P A G r y) (he : y ≡ A [MOD G]) :
    ∃ z, y = A+G*z := by
  have hAP : A ≤ y := by
    by_contra! h
    have hle := Nat.mul_le_mul_left P (he.add_le_of_lt h)
    have hlt := Nat.mul_lt_mul_of_pos_left hr hG
    rw [Nat.mul_add, Nat.mul_comm P G] at hle
    have hlo := hy.1
    omega
  exact (Nat.modEq_iff_exists_eq_add hAP).mp he.symm

/-- The forward cylinder with the extra odd class is in bijection with
    an exact arithmetic progression on the changed interval. Uniqueness
    of the preimage follows separately from injectivity on the cylinder. -/
theorem image_iff {m p r : ℕ} (hm : Odd m) (hr : r < 2^p) (t u v y : ℕ) :
    (∃ x, u ≤ x ∧ x < v ∧ bits p x = bits p r ∧
      x ≡ r + 2^p*t [MOD m] ∧ run p x = y) ↔
    InImage u v (2^p) (run p r) (3^(grade p r)) r y ∧
      y ≡ run p r + 3^(grade p r)*t [MOD 3^(grade p r)*m] := by
  have hG : 0 < 3^(grade p r) := by positivity
  constructor
  · rintro ⟨x, hx, hx', hb, hm', rfl⟩
    have hxmod := bits_mod hb
    have hrx : r ≤ x := hxmod.symm.le_of_lt_add (by omega)
    obtain ⟨z,rfl⟩ := (Nat.modEq_iff_exists_eq_add hrx).mp hxmod.symm
    have hz : z ≡ t [MOD m] :=
      Nat.ModEq.cancel_left_of_coprime (hm.coprime_two_right.pow_right p)
        (hm'.add_left_cancel' r)
    rw [(lift p r z).2.2]
    exact ⟨(image_param hG z).mpr ⟨hx,hx'⟩, (hz.mul_left' _).add_left _⟩
  · rintro ⟨hy,he⟩
    have he' : y ≡ run p r [MOD 3^(grade p r)] :=
      (he.of_mul_right m).trans (by simp [Nat.ModEq])
    obtain ⟨z,rfl⟩ := image_lift hG hr hy he'
    have hz : z ≡ t [MOD m] := Nat.ModEq.mul_left_cancel' hG.ne' (he.add_left_cancel' _)
    have hx := (image_param hG z).mp hy
    exact ⟨_, hx.1, hx.2, (lift p r z).1, (hz.mul_left _).add_left _, (lift p r z).2.2⟩

theorem prefix_unique {p x y : ℕ} (hb : bits p x = bits p y)
    (he : run p x = run p y) : x = y := by
  wlog hxy : x ≤ y generalizing x y
  · exact (this hb.symm he.symm (le_of_not_ge hxy)).symm
  obtain ⟨z,rfl⟩ := (Nat.modEq_iff_exists_eq_add hxy).mp (bits_mod hb)
  rw [(lift p x z).2.2] at he
  have hz : z = 0 := by
    by_contra h
    have : 0 < 3^(grade p x)*z := by positivity
    omega
  simp [hz]

theorem run_add (p k x : ℕ) : run (p+k) x = run k (run p x) := by
  induction p generalizing x with
  | zero => simp [run]
  | succ p ih => rw [Nat.succ_add,run,ih,run]

theorem grade_add (p k x : ℕ) :
    grade (p+k) x = grade p x + grade k (run p x) := by
  induction p generalizing x with
  | zero => simp [grade,run]
  | succ p ih => rw [Nat.succ_add,grade,ih,grade,run]; omega

theorem agree_before {p x y : ℕ} (hb : bits p x = bits p y)
    {i : ℕ} (hi : i ≤ p) :
    grade i x = grade i y ∧ (i < p → run i x % 2 = run i y % 2) := by
  induction p generalizing x y i with
  | zero => have : i = 0 := by omega
            simp [this,grade]
  | succ p ih =>
    simp only [bits,List.cons.injEq] at hb
    cases i with
    | zero => simp [run,grade,hb.1]
    | succ i =>
      have ht := ih hb.2 (show i ≤ p by omega)
      simp only [grade,run,hb.1,ht.1,Nat.succ_lt_succ_iff,true_and]
      exact ht.2

theorem agree_after {p h x y : ℕ} (hb : bits p x = bits p y)
    (hg : grade h (run p x) = grade h (run p y))
    (hr : run h (run p x) = run h (run p y)) {i : ℕ} (hi : p+h ≤ i) :
    grade i x = grade i y ∧ run i x = run i y := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hi
  simp only [run_add,grade_add,hr,hg,(agree_before hb (le_refl p)).1,and_self]

/-- Two starts agree on the observable record. D selects raw parity
    observations with their grades. The last two dates contribute a
    grade, then a grade and endpoint. -/
def SameRecord (D : ℕ → Prop) (s j x y : ℕ) : Prop :=
  (∀ i, D i → grade i x = grade i y ∧ run i x % 2 = run i y % 2) ∧
  grade s x = grade s y ∧ grade j x = grade j y ∧ run j x = run j y

theorem same_record {D : ℕ → Prop} {s j p h x y : ℕ}
    (hd : ∀ i, D i → i < p ∨ p+h ≤ i) (hs : s ≤ p ∨ p+h ≤ s)
    (hj : p+h ≤ j)
    (hb : bits p x = bits p y)
    (hg : grade h (run p x) = grade h (run p y))
    (hr : run h (run p x) = run h (run p y)) : SameRecord D s j x y := by
  refine ⟨?_,?_,agree_after hb hg hr hj⟩
  · intro i hi
    rcases hd i hi with he|hl
    · have ht := agree_before hb he.le
      exact ⟨ht.1, ht.2 he⟩
    · have ht := agree_after hb hg hr hl
      exact ⟨ht.1, congrArg (· % 2) ht.2⟩
  · rcases hs with he|hl
    · exact (agree_before hb he).1
    · exact (agree_after hb hg hr hl).1

/-- The event test after conditioning on a prefix factors through the
    two terminal integers in the local progression law, even when the
    grade at s and all future observations are retained. -/
theorem test_factors {D : ℕ → Prop} {s j p h : ℕ}
    (hd : ∀ i, D i → i < p ∨ p+h ≤ i) (hs : s ≤ p ∨ p+h ≤ s)
    (hj : p+h ≤ j) (r : ℕ) (test : ℕ → Prop)
    (htest : ∀ x y, SameRecord D s j x y → (test x ↔ test y)) :
    ∃ F : ℕ → ℕ → Prop, ∀ x, bits p x = bits p r →
      (test x ↔ F (grade h (run p x)) (run h (run p x))) := by
  refine ⟨fun g u => ∃ y, bits p y = bits p r ∧
    grade h (run p y) = g ∧ run h (run p y) = u ∧ test y, ?_⟩
  intro x hx
  constructor
  · intro htx; exact ⟨x,hx,rfl,rfl,htx⟩
  · rintro ⟨y,hy,hg,hr,hty⟩
    exact (htest y x (same_record hd hs hj (hy.trans hx.symm) hg hr)).mp hty

#print axioms test_factors
#print axioms prefix_unique
#print axioms bits_mod
#print axioms lift
#print axioms image_iff

end OrdinaryWindow
