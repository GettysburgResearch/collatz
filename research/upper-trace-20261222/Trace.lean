import Std

/-!
Integer part of the moving-pole test. There are no real limits here.
p is the slope numerator, d the offset numerator. Large x n b
clears denominators in x + (8/9)^n d/p > b.
-/
namespace UpperTrace

def slope (x : Nat) := if x % 2 = 0 then 1 else 3
def T (x : Nat) := (slope x * x + x % 2) / 2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => T (orbit x n)

def p (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => slope (orbit x n) * p x n

def d (x : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => slope (orbit x n) * d x n + 2^n * (orbit x n % 2)

def Hits (x : Nat) := ∃ t, orbit x t = 1

def Large (x n b : Nat) :=
  b * (9^n * p x n) < 9^n * p x n * x + 8^n * d x n

def Clear (n b : Nat) :=
  ∀ x, 0 < x → x < 2^n → Large x n b

theorem step (x : Nat) : 2 * T x = slope x * x + x % 2 := by
  unfold T slope
  split <;> omega

theorem positive (x : Nat) (hx : 0 < x) (n : Nat) : 0 < orbit x n := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [orbit]
    unfold T slope
    split <;> omega

theorem affine (x n : Nat) : 2^n * orbit x n = p x n * x + d x n := by
  induction n with
  | zero => simp [orbit, p, d]
  | succ n ih =>
    rw [orbit, p, d, Nat.pow_succ, Nat.mul_assoc, step, Nat.mul_add]
    rw [← Nat.mul_assoc, Nat.mul_comm (2^n), Nat.mul_assoc, ih]
    grind

theorem p_pos (x n : Nat) : 0 < p x n := by
  induction n with
  | zero => simp [p]
  | succ n ih =>
    rw [p]
    exact Nat.mul_pos (by unfold slope; split <;> decide) ih

/-- No assumption about the speed of a divergent orbit. -/
theorem missed (x : Nat) (hx : 0 < x) (h : ¬ Hits x) (n : Nat) :
    9^n * (2^n * orbit x n) ≤ 10^n * (p x n * x) := by
  induction n with
  | zero => simp [orbit, p]
  | succ n ih =>
    have hv := positive x hx n
    have hn : orbit x n ≠ 1 := fun he => h ⟨n, he⟩
    have hs : 9 * (2 * T (orbit x n)) ≤ 10 * slope (orbit x n) * orbit x n := by
      rw [step]
      unfold slope
      split <;> omega
    rw [orbit, p, Nat.pow_succ, Nat.pow_succ, Nat.pow_succ]
    calc
      _ = (9^n*2^n) * (9*(2*T (orbit x n))) := by grind
      _ ≤ (9^n*2^n) * (10*slope (orbit x n)*orbit x n) :=
        Nat.mul_le_mul_left _ hs
      _ = 10*slope (orbit x n)*(9^n*(2^n*orbit x n)) := by grind
      _ ≤ 10*slope (orbit x n)*(10^n*(p x n*x)) :=
        Nat.mul_le_mul_left _ ih
      _ = _ := by grind

theorem bounded_atom (x : Nat) (hx : 0 < x) (h : ¬ Hits x) (n : Nat) :
    ¬ Large x n (2*x) := by
  have hd : d x n ≤ 2^n * orbit x n := by rw [affine]; omega
  have hk : 9^n * d x n ≤ 10^n * (p x n * x) :=
    Nat.le_trans (Nat.mul_le_mul_left _ hd) (missed x hx h n)
  have hu : 8^n * d x n ≤ 9^n * p x n * x := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0 < 9) (n := n))
    calc
      _ = 8^n * (9^n * d x n) := by grind
      _ ≤ 8^n * (10^n * (p x n * x)) := Nat.mul_le_mul_left _ hk
      _ = (8*10)^n * (p x n * x) := by rw [Nat.mul_pow]; grind
      _ ≤ (9*9)^n * (p x n * x) := Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) _)
      _ = _ := by rw [Nat.mul_pow]; grind
  unfold Large
  rw [show 2*x*(9^n*p x n) = 2*(9^n*p x n*x) by grind]
  omega

theorem after (x t : Nat) (h : orbit x t = 1) (n : Nat) (hn : t ≤ n) :
    orbit x n = 1 ∨ orbit x n = 2 := by
  induction n with
  | zero =>
    have : t = 0 := by omega
    subst t
    exact Or.inl h
  | succ n ih =>
    by_cases ht : t = n + 1
    · subst t; exact Or.inl h
    rw [orbit]
    rcases ih (by omega) with he | he <;> rw [he] <;> decide

theorem two_steps (x t : Nat) (h : orbit x t = 1) (n : Nat) (hn : t ≤ n) :
    p x (n+2) = 3 * p x n := by
  rw [p, p, orbit]
  rcases after x t h n hn with he | he <;> rw [he] <;> simp [slope, T]

/-- Two shortcut steps on the pair give a gain of 256/243. -/
theorem growth (x t : Nat) (h : orbit x t = 1) (n : Nat) (hn : t ≤ n) (k : Nat) :
    (k+1) * (9^(n+2*k) * p x (n+2*k)) ≤
        243 * (9^n * p x n) * 16^(n+2*k) := by
  induction k with
  | zero =>
    simp
    exact Nat.le_trans (Nat.le_mul_of_pos_left _ (by decide : 0 < 243))
      (Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide : 0 < 16)))
  | succ k ih =>
    let D := 9^n * p x n
    let j := n + 2*k
    have hb : n+2*(k+1) = j+2 := by unfold j; omega
    have hj : t ≤ j := by unfold j; omega
    rw [hb, Nat.pow_add 9 j 2, two_steps x t h j hj, Nat.pow_add 16 j 2]
    change (k+1+1) * (9^j * 81 * (3 * p x j)) ≤ 243 * D * (16^j * 256)
    have hi : (k+1) * (9^j * p x j) ≤ 243 * D * 16^j := ih
    have hd : 9^j * p x j ≤ D * 16^j := by
      clear hi ih hb hj
      unfold j D
      induction k with
      | zero =>
        simp only [Nat.mul_zero, Nat.add_zero]
        exact Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide : 0 < 16))
      | succ k ih =>
        have he : n+2*(k+1) = n+2*k+2 := by omega
        rw [he, Nat.pow_add 9 _ 2, two_steps x t h _ (by omega), Nat.pow_add 16 _ 2]
        calc
          _ = (9^(n+2*k)*p x (n+2*k))*243 := by grind
          _ ≤ (9^n*p x n*16^(n+2*k))*256 := Nat.mul_le_mul ih (by decide)
          _ = _ := by grind
    calc
      _ = 243*((k+1)*(9^j*p x j)) + 243*(9^j*p x j) := by grind
      _ ≤ 243*(243*D*16^j) + 243*(D*16^j) :=
        Nat.add_le_add (Nat.mul_le_mul_left _ hi) (Nat.mul_le_mul_left _ hd)
      _ ≤ _ := by grind

theorem eventual_one (x b : Nat) (hx : 0 < x) (h : Hits x) :
    ∃ N, ∀ m ≥ N, Large x m b := by
  obtain ⟨t, ht⟩ := h
  let C := fun n => 243 * (9^n * p x n)
  refine ⟨t+1+2*(b*C t + b*C (t+1)), ?_⟩
  intro m hm
  let k := (m-t)/2
  let n := m - 2*k
  have hk : b*C n ≤ k := by
    have hn : n = t ∨ n = t+1 := by unfold n k; omega
    rcases hn with he | he <;> rw [he] <;> unfold k <;> omega
  have hn : t ≤ n := by unfold n k; omega
  have he : n + 2*k = m := by unfold n k; omega
  have hg := growth x t ht n hn k
  rw [he] at hg
  have hp : 0 < 9^m * p x m := Nat.mul_pos (Nat.pow_pos (by decide)) (p_pos x m)
  have hc : 0 < C n := Nat.mul_pos (by decide)
    (Nat.mul_pos (Nat.pow_pos (by decide)) (p_pos x n))
  have hu : b * (9^m * p x m) < 16^m := by
    apply Nat.lt_of_mul_lt_mul_left (a := C n)
    calc
      _ = b * C n * (9^m * p x m) := by grind
      _ < (k+1) * (9^m * p x m) := Nat.mul_lt_mul_of_pos_right (by omega) hp
      _ ≤ _ := hg
  have hl : 8^m ≤ 9^m := Nat.pow_le_pow_left (by decide) _
  unfold Large
  calc
    _ < 16^m := hu
    _ ≤ 16^m * orbit x m := Nat.le_mul_of_pos_right _ (positive x hx m)
    _ = 8^m*(p x m*x+d x m) := by
      rw [← affine, show 16 = 8*2 by decide, Nat.mul_pow, Nat.mul_assoc]
    _ ≤ _ := by
      rw [Nat.mul_add, ← Nat.mul_assoc]
      exact Nat.add_le_add_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ hl)) _

theorem eventual_clear (h : ∀ x, 0 < x → Hits x) (b : Nat) :
    ∃ N, ∀ n ≥ N, Clear n b := by
  have finite (k : Nat) : ∃ N, ∀ n ≥ N, ∀ x, 0 < x → x ≤ k → Large x n b := by
    induction k with
    | zero => exact ⟨0, by intros; omega⟩
    | succ k ih =>
      obtain ⟨N,hN⟩ := ih
      obtain ⟨M,hM⟩ := eventual_one (k+1) b (by omega) (h _ (by omega))
      refine ⟨N+M, ?_⟩
      intro n hn x hx hk
      by_cases he : x = k+1
      · rw [he]; exact hM n (by omega)
      exact hN n (by omega) x hx (by omega)
  obtain ⟨N,hN⟩ := finite b
  refine ⟨N, ?_⟩
  intro n hn x hx _
  by_cases hb : x ≤ b
  · exact hN n hn x hx hb
  have hp : 0 < 9^n * p x n := Nat.mul_pos (Nat.pow_pos (by decide)) (p_pos x n)
  unfold Large
  have hh := Nat.mul_lt_mul_of_pos_right (show b < x by omega) hp
  rw [Nat.mul_comm x] at hh
  omega

theorem criterion : (∀ x, 0 < x → Hits x) ↔ (∀ b, ∃ n ≥ b, Clear n b) := by
  constructor
  · intro h b
    obtain ⟨N,hN⟩ := eventual_clear h b
    exact ⟨N+b, by omega, hN _ (by omega)⟩
  intro h x hx
  apply Classical.byContradiction
  intro hm
  obtain ⟨n, hn, hc⟩ := h (2*x)
  have hp : n < 2^n := Nat.lt_two_pow_self
  exact bounded_atom x hx hm n (hc x hx (by omega))

end UpperTrace
#print axioms UpperTrace.criterion
