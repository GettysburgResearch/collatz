import Std

/-!
Finite exact transport behind EXTENSION.md. The affine maps use
the shortcut convention on signed integers. The last theorem covers
arbitrary signed aggregate digits, so it also covers tensor powers
and the alternating tensors used for the opposite trace.
-/

namespace Collatz.Extension

theorem cancelThree (n : Nat) (x : Int) (h : (2 : Int)^n ∣ 3*x) :
    (2 : Int)^n ∣ x := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ, Int.mul_comm] at h ⊢
    rcases h with ⟨t, ht⟩
    rw [Int.mul_assoc] at ht
    have he : x = 2 * (x/2) := by omega
    have hh : (2 : Int)^n ∣ 3*(x/2) := ⟨t, by omega⟩
    rcases ih _ hh with ⟨v, hv⟩
    exact ⟨v, by rw [Int.mul_assoc, ← hv, ← he]⟩

theorem cancelThreePow (n k : Nat) (x : Int)
    (h : (2 : Int)^n ∣ 3^k*x) : (2 : Int)^n ∣ x := by
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [Int.pow_succ, Int.mul_comm (3^k), Int.mul_assoc] at h
    exact ih (cancelThree n _ h)

theorem pull (n k : Nat) (X A B : Int) :
    3^k*X + 2^n*A = 2^n*B ↔
    ∃ z : Int, X = 2^n*z ∧ 3^k*z + A = B := by
  constructor
  · intro h
    have hdiv : (2 : Int)^n ∣ 3^k*X :=
      ⟨B-A, by rw [Int.mul_sub]; omega⟩
    obtain ⟨z, hz⟩ := cancelThreePow _ _ _ hdiv
    refine ⟨z, hz, ?_⟩
    rw [hz, Int.mul_left_comm, ← Int.mul_add] at h
    exact Int.eq_of_mul_eq_mul_left (Int.pow_ne_zero (by decide)) h
  · rintro ⟨z, hz, h⟩
    rw [hz, Int.mul_left_comm, ← Int.mul_add, h]

def grade : List Bool → Nat
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

def digit : List Bool → Int
  | [] => 0
  | false :: w => 2 * digit w
  | true :: w => 3^(grade w) + 2 * digit w

def walk : List Bool → Int → Int → Prop
  | [], x, y => x = y
  | false :: w, x, y => x % 2 = 0 ∧ walk w (x/2) y
  | true :: w, x, y => x % 2 = 1 ∧ walk w ((3*x+1)/2) y

theorem affine_iff (w : List Bool) (x y : Int) :
    3^(grade w)*x + digit w = 2^w.length*y ↔ walk w x y := by
  induction w generalizing x with
  | nil => simp [grade, digit, walk]
  | cons e w ih =>
    rw [List.length_cons, Int.pow_succ, Int.mul_comm (2^w.length), Int.mul_assoc 2]
    cases e
    · rw [grade, digit, walk]
      have key := pull 1 (grade w) x (digit w) (2^w.length*y)
      simp only [Int.pow_one, ih] at key
      rw [key]
      constructor
      · rintro ⟨z, hz, h⟩
        exact ⟨by omega, by rwa [show x/2 = z by omega]⟩
      · rintro ⟨h, hv⟩
        exact ⟨x/2, by omega, hv⟩
    · rw [grade, digit, walk, Int.pow_succ, Int.mul_assoc,
          ← Int.add_assoc]
      have heq : 3^(grade w)*(3*x) + 3^(grade w) = 3^(grade w)*(3*x+1) := by
        rw [Int.mul_add, Int.mul_one]
      rw [heq]
      have key := pull 1 (grade w) (3*x+1) (digit w) (2^w.length*y)
      simp only [Int.pow_one, ih] at key
      rw [key]
      constructor
      · rintro ⟨z, hz, h⟩
        exact ⟨by omega, by rwa [show (3*x+1)/2 = z by omega]⟩
      · rintro ⟨h, hv⟩
        exact ⟨(3*x+1)/2, by omega, hv⟩

theorem sign (w : List Bool) (x y : Int) (h : walk w x y) :
    (x ≤ 0 → y ≤ 0) ∧ (x < 0 → y < 0) := by
  induction w generalizing x with
  | nil => simp [walk] at h; omega
  | cons e w ih =>
    cases e <;> rw [walk] at h <;> have ht := ih _ h.2 <;> omega

theorem digit_bounds (w : List Bool) :
    0 ≤ digit w ∧ (0 < grade w → 0 < digit w) := by
  induction w with
  | nil => simp [digit, grade]
  | cons e w ih =>
    have hp : (0 : Int) < 3^grade w := Int.pow_pos (by decide)
    cases e <;> rw [digit, grade] <;> omega

/-- All choices c,d ≥ 0 give vanishing sums on the opposite side. -/
theorem opposite (w : List Bool) (h : 0 < grade w) (c d : Int)
    (hc : 0 ≤ c) (hd : 0 ≤ d) :
    ¬ (2^w.length*c + 3^(grade w)*d) ∣ digit w := by
  rintro ⟨m, hm⟩
  have hz := (digit_bounds w).2 h
  have hnonneg : 0 ≤ (2 : Int)^w.length*c + 3^(grade w)*d :=
    Int.add_nonneg (Int.mul_nonneg (Int.pow_nonneg (by decide)) hc)
      (Int.mul_nonneg (Int.pow_nonneg (by decide)) hd)
  have hpos : 0 < m := by
    by_cases hbad : m ≤ 0
    · have := Int.mul_nonpos_of_nonneg_of_nonpos hnonneg hbad
      omega
    · omega
  have hp := Int.mul_nonneg hc (Int.le_of_lt hpos)
  have hq := Int.mul_nonneg hd (Int.le_of_lt hpos)
  rw [Int.add_mul, Int.mul_assoc, Int.mul_assoc] at hm
  have hw : walk w (-(d*m)) (c*m) := by
    rw [← affine_iff, Int.mul_neg]
    omega
  have hs := sign _ _ _ hw
  have hcm : c*m = 0 := by omega
  have hdm : d*m = 0 := by omega
  rw [hcm, hdm, Int.mul_zero, Int.mul_zero] at hm
  omega

theorem oddThird (k : Nat) : (3 : Int)^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Int.pow_succ]; omega

/-- No two same-length, same-grade words alias modulo the binary modulus. -/
theorem uniqueDigit (u v : List Bool) (h : u.length = v.length)
    (hg : grade u = grade v) (hd : (2 : Int)^u.length ∣ digit u - digit v) : u = v := by
  induction u generalizing v with
  | nil => simpa using h.symm
  | cons e u ih =>
    cases v with
    | nil => simp at h
    | cons f v =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      rw [List.length_cons, Int.pow_succ, Int.mul_comm] at hd
      rcases hd with ⟨a, ha⟩
      rw [Int.mul_assoc] at ha
      have hod := oddThird (grade u)
      have hve := oddThird (grade v)
      cases e <;> cases f <;> rw [digit, digit] at ha <;> rw [grade, grade] at hg
      · exact congrArg (List.cons false) (ih v h hg ⟨a, by omega⟩)
      · omega
      · omega
      · have he : grade u = grade v := by omega
        rw [he] at ha
        exact congrArg (List.cons true) (ih v h he ⟨a, by omega⟩)

theorem uniqueCompletion (u v : List Bool) (h : u.length = v.length)
    (hg : grade u = grade v) (A : Int)
    (hu : (2 : Int)^u.length ∣ A + digit u)
    (hv : (2 : Int)^u.length ∣ A + digit v) : u = v := by
  have heq : (A + digit u) - (A + digit v) = digit u - digit v := by omega
  apply uniqueDigit u v h hg
  rw [← heq]
  exact Int.dvd_sub hu hv

def aggregate (n q : Nat) : List Int → Int
  | [] => 0
  | c :: v => ((3 : Int)^q)^v.length*c + 2^n * aggregate n q v

def route (n q : Nat) : List Int → Int → Int → Prop
  | [], x, y => x = y
  | c :: v, x, y => ∃ z : Int, 3^q*x + c = 2^n*z ∧ route n q v z y

theorem transport (n q : Nat) (v : List Int) (x y : Int) :
    ((3 : Int)^q)^v.length*x + aggregate n q v = (2^n)^v.length*y ↔
      route n q v x y := by
  induction v generalizing x with
  | nil => simp [aggregate, route]
  | cons c v ih =>
    rw [List.length_cons, Int.pow_succ, Int.pow_succ, aggregate, route,
      Int.mul_assoc, ← Int.add_assoc, ← Int.mul_add, Int.mul_comm ((2^n)^v.length),
      Int.mul_assoc (2^n), ← Int.pow_mul]
    rw [pull]
    simp only [Int.pow_mul, ih]

def reaches : Nat → Nat → Bool
  | 0, x => x == 1
  | t+1, x =>
    x == 1 || reaches t (if x % 2 == 0 then x/2 else (3*x+1)/2)

/- This is the entire small-input computation for the 5/8 threshold. -/
set_option maxRecDepth 4096 in
set_option maxHeartbeats 1000000 in
theorem small : (List.range 32).all (fun k => reaches 80 (k+1)) = true := by
  decide

/-- Multiplying by 3+1/33 on five odd departures cannot match eight halvings. -/
theorem slopeCheck : (100 : Nat)^5 < 2^8 * 33^5 := by decide

/-- (2 lambda^23)^8 < 1 with lambda = (4/3) (3/5)^(5/8). -/
theorem thinningCheck : (2 : Nat)^8 * (4^8 * 3^5)^23 < (3^8 * 5^5)^23 := by
  decide

end Collatz.Extension
