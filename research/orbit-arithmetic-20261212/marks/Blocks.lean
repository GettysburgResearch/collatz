import Sharp

/-!
The repeated divisor construction for arbitrary affine blocks.
The final inequality applies to every squarefree divisor r.
-/
namespace OrbitSharp

def S (w : List ℕ) := 3^w.length
def B (w : List ℕ) := 2^w.sum

theorem slope (v w : List ℕ) : S (v ++ w) = S v * S w := by
  simp [S, pow_add]

theorem den (v w : List ℕ) : B (v ++ w) = B v * B w := by
  simp [B, pow_add]

theorem affine (v w : List ℕ) :
    C (v ++ w) = S w * C v + B v * C w := by
  induction v with
  | nil => simp [C, B]
  | cons a v ih =>
    rw [List.cons_append, C, ih, C]
    simp only [S, B, List.length_append, List.sum_cons, pow_add]
    ring

/-- Increase the last letter by two. -/
def raiseLast : List ℕ → List ℕ
  | [] => []
  | [a] => [a+2]
  | a :: b :: v => a :: raiseLast (b :: v)

theorem raising (v : List ℕ) (hv : v ≠ []) :
    (raiseLast v).length = v.length ∧ (raiseLast v).sum = v.sum + 2 ∧
    C (raiseLast v) = C v := by
  induction v with
  | nil => contradiction
  | cons a v ih =>
    cases v with
    | nil => simp [raiseLast, C]
    | cons b v =>
      obtain ⟨l, s, c⟩ := ih (by simp)
      rw [raiseLast]
      constructor
      · rw [List.length_cons, List.length_cons, l]
      constructor
      · rw [List.sum_cons, List.sum_cons, s, Nat.add_assoc]
      · rw [C, C, l, c]

def triple (v : List ℕ) := raiseLast v ++ v ++ v

theorem triple_factor (v : List ℕ) (hv : v ≠ []) :
    C (triple v) = C v * (S v + 2 * B v)^2 := by
  obtain ⟨_, s, c⟩ := raising v hv
  have b : B (raiseLast v) = 4 * B v := by
    rw [B, s, pow_add, B]
    ring
  rw [triple, affine, affine, den, c, b]
  ring

def five (u : List ℕ) := u ++ u ++ u ++ u ++ u

theorem five_slope (v : List ℕ) :
    S (five v) = S v ^ 5 ∧ B (five v) = B v ^ 5 := by
  simp only [five, slope, den]
  constructor <;> ring

theorem five_c (v : List ℕ) :
    C (five v) = C v * (S v ^ 4 + S v ^ 3 * B v + S v ^ 2 * B v ^ 2 +
                                  S v * B v ^ 3 + B v ^ 4) := by
  simp only [five, affine, den]
  ring

def powerFive (u : List ℕ) : ℕ → List ℕ
  | 0 => u
  | m+1 => five (powerFive u m)

theorem five_div (u : List ℕ) (m : ℕ) (s : S u % 5 = 1) (b : B u % 5 = 1) :
    S (powerFive u m) % 5 = 1 ∧ B (powerFive u m) % 5 = 1 ∧
    5^m ∣ C (powerFive u m) := by
  induction m with
  | zero => exact ⟨s, b, by simp⟩
  | succ m ih =>
    let v := powerFive u m
    obtain ⟨hs, hb, hd⟩ := ih
    rw [powerFive, (five_slope v).1, (five_slope v).2, five_c, pow_succ 5]
    refine ⟨?_, ?_, Nat.mul_dvd_mul hd ?_⟩
    · rw [Nat.pow_mod, hs]
    · rw [Nat.pow_mod, hb]
    · obtain ⟨a, ha⟩ : ∃ a, S v = 5*a+1 := ⟨S v / 5, by change S v % 5 = 1 at hs; omega⟩
      obtain ⟨d, hd'⟩ : ∃ d, B v = 5*d+1 := ⟨B v / 5, by change B v % 5 = 1 at hb; omega⟩
      change 5 ∣ S v ^ 4 + S v ^ 3 * B v + S v ^ 2 * B v ^ 2 + S v * B v ^ 3 + B v ^ 4
      rw [ha, hd']
      refine ⟨1 + 10*a + 10*d + 50*a^2 + 50*a*d + 50*d^2 +
        125*(a^3+a^2*d+a*d^2+d^3+a^4+a^3*d+a^2*d^2+a*d^3+d^4), ?_⟩
      ring

theorem strip_one {r a b : ℕ} (ha : 0 < a) (hb : 0 < b) (dv : r ∣ a^2*b)
    (sf : ∀ t : ℕ, t^2 ∣ r → t = 1) : r ∣ a*b := by
  apply sqfree_dvd_square (by positivity) _ sf
  rw [show (a*b)^2 = a^2*b*b by ring]
  exact Nat.dvd_mul_right_of_dvd dv _

theorem strip_five {r k m : ℕ} (hk : 0 < k) (dv : r ∣ 5^m*k)
    (sf : ∀ t : ℕ, t^2 ∣ r → t = 1) : r ∣ 5*k := by
  induction m with
  | zero =>
    rw [pow_zero, one_mul] at dv
    exact Nat.dvd_mul_left_of_dvd dv _
  | succ m ih =>
    cases m with
    | zero => exact dv
    | succ m =>
      rw [show 5^(m+1+1)*k = 5^2*(5^m*k) by ring] at dv
      have ht := strip_one (by decide) (by positivity) dv sf
      apply ih
      rw [show 5^(m+1)*k = 5*(5^m*k) by ring]
      exact ht

theorem gain {m r A D : ℕ} (ha : 0 < A) (hd : 0 < D) (f : 5^m ∣ A)
    (dv : r ∣ A*D^2) (sf : ∀ t : ℕ, t^2 ∣ r → t = 1) :
    D * (5^m)^3 * r^3 ≤ 125 * A * (A*D^2)^2 := by
  obtain ⟨k, hk⟩ := f
  rw [mul_comm] at dv
  have h := strip_one hd ha dv sf
  rw [hk, mul_comm D, mul_assoc] at h
  have hp : 0 < k := by
    by_contra! he
    rw [show k=0 by omega, mul_zero] at hk
    omega
  have hr : r ≤ 5*(k*D) := Nat.le_of_dvd (by positivity) (strip_five (by positivity) h sf)
  calc
    D * (5^m)^3 * r^3 ≤ D * (5^m)^3 * (5*(k*D))^3 :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hr _)
    _ = 125 * A * (A*D^2)^2 := by rw [hk]; ring

#print axioms triple_factor
#print axioms five_div
#print axioms gain
end OrbitSharp
