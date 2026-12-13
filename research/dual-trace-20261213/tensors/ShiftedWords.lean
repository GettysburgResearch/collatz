import Std

/-! Finite arithmetic for SHIFTED_WORDS.md. We use natural numbers
after clearing both denominators. The dimension arguments are written. -/
namespace ShiftedWords

def grade : List Bool → Nat
  | [] => 0
  | b :: w => grade w + b.toNat

def mark : List Bool → Nat
  | [] => 0
  | b :: w => 2 * mark w + 3 ^ grade w * b.toNat

theorem odd_pow (d : Nat) : 3^d % 2 = 1 := by
  rw [Nat.pow_mod]
  simp

theorem grade_le (w : List Bool) : grade w ≤ w.length := by
  induction w with
  | nil => simp [grade]
  | cons b w ih =>
    cases b <;> simp [grade] <;> omega

/-- Given the length, grade and cleared input, at most one word and
one ordinary output solve the affine equation. -/
theorem one_pair (u v : List Bool) (x y z : Nat)
    (hl : u.length = v.length) (hg : grade u = grade v)
    (hy : 2^u.length * y = x + mark u)
    (hz : 2^v.length * z = x + mark v) : u = v ∧ y = z := by
  induction u generalizing v x with
  | nil =>
    cases v with
    | nil => simp [mark] at hy hz; simp [hy,hz]
    | cons => simp at hl
  | cons a u ih =>
    cases v with
    | nil => simp at hl
    | cons b v =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      simp only [List.length_cons,Nat.pow_succ',Nat.mul_assoc,mark] at hy hz
      have h : a = b := by
        have hu := odd_pow (grade u)
        have hv := odd_pow (grade v)
        cases a <;> cases b <;> simp_all only [Bool.toNat_false,
          Bool.toNat_true, Nat.mul_zero, Nat.mul_one] <;> omega
      subst b
      simp only [grade,Nat.add_right_cancel_iff] at hg
      rw [← hg] at hz
      have h' := ih v ((x + 3 ^ grade u * a.toNat) / 2) hl hg
          (by omega) (by omega)
      exact ⟨by rw [h'.1], h'.2⟩

/-- On adjacent successful dates the cleared displacement doubles
even if we allow a fresh, independent word at the next date. -/
theorem no_carry {m n r s : Nat} (hm : n ≤ 3*m)
    (hr : 3*r < m) (hs : 3*s < n) (hc : s % m = 2 * r % m) :
    s = 2 * r := by
  rw [Nat.mod_eq_of_lt (by omega : s < m),
      Nat.mod_eq_of_lt (by omega : 2*r < m)] at hc
  exact hc

theorem run (m r : Nat → Nat) (n : Nat)
    (hm : ∀ j, j < n → m (j+1) ≤ 3 * m j)
    (hs : ∀ j, j ≤ n → 3 * r j < m j)
    (hc : ∀ j, j < n → r (j+1) % m j = 2 * r j % m j) :
    r n = 2 ^ n * r 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have a := no_carry (hm n (by omega)) (hs n (by omega))
      (hs (n+1) (by omega)) (hc n (by omega))
    have b := ih (by intro j hj; exact hm j (by omega))
        (by intro j hj; exact hs j (by omega))
        (by intro j hj; exact hc j (by omega))
    rw [a,b,Nat.pow_succ',Nat.mul_assoc]

def step (a : Nat) := if a % 2 = 0 then a/2 else (3*a+1)/2

def count : Nat → Nat → Nat
  | _, 0 => 0
  | a, k+1 => count (step a) k + a % 2

/-- If the cleared displacement is a multiple of 2^k, the grade can
only differ from the anchor count on k steps by the untested suffix. -/
theorem anchored (k a y s : Nat) (w : List Bool) (hk : k ≤ w.length)
    (hy : 2^w.length * y = 3^grade w*a + 2^k*s + mark w) :
    count a k ≤ grade w ∧ grade w ≤ count a k + (w.length-k) := by
  induction k generalizing a w with
  | zero => simpa [count] using grade_le w
  | succ k ih =>
    cases w with
    | nil => simp at hk
    | cons b w =>
      simp only [List.length_cons, Nat.succ_le_succ_iff] at hk
      simp only [List.length_cons,grade,mark,Nat.pow_add 3] at hy
      simp only [Nat.pow_succ',Nat.mul_assoc 2] at hy
      let val := 3 ^ b.toNat * a + b.toNat
      have h : 2 * (2^w.length * y) =
          3^grade w * val + 2*(2^k*s) + 2*mark w := by
        unfold val
        rw [Nat.mul_add,←Nat.mul_assoc (3^grade w) (3^b.toNat) a]
        omega
      have he : (3^grade w * val) % 2 = 0 := by omega
      rw [Nat.mul_mod,odd_pow] at he
      have hv : val % 2 = 0 := by simpa using he
      have hb : b.toNat = a % 2 ∧ val = 2 * step a := by
        cases b <;> simp [val,step] at hv ⊢ <;> split <;> omega
      rw [hb.2] at h
      rw [Nat.mul_left_comm (3^grade w) 2] at h
      have hh := ih (step a) w hk (by omega)
      simp only [List.length_cons,grade,count]
      omega
/-- A whole run of k consecutive extensions incurs at most its
starting date of uncertainty in the terminal grade. -/
theorem run_grade (m r : Nat → Nat) (k a y : Nat) (w : List Bool)
    (hk : k ≤ w.length)
    (hm : ∀ j, j < k → m (j+1) ≤ 3 * m j)
    (hs : ∀ j, j ≤ k → 3 * r j < m j)
    (hc : ∀ j, j < k → r (j+1) % m j = 2 * r j % m j)
    (hy : 2^w.length * y = 3^grade w*a + r k + mark w) :
    count a k ≤ grade w ∧ grade w ≤ count a k + (w.length-k) := by
  rw [run m r k hm hs hc] at hy
  exact anchored k a y (r 0) w hk hy
end ShiftedWords

#print axioms ShiftedWords.one_pair
#print axioms ShiftedWords.no_carry
#print axioms ShiftedWords.run
#print axioms ShiftedWords.anchored
#print axioms ShiftedWords.run_grade
