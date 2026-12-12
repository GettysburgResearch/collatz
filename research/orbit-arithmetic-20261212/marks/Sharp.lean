import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
A family of nested words attaining the obstruction in POWERS.md.
The affine numerator is defined in physical order by stripping the
first letter. The final bound applies to every squarefree divisor.
-/
namespace OrbitSharp

def C : List ℕ → ℕ
  | [] => 0
  | a :: w => 3 ^ w.length + 2 ^ a * C w

def word (n : ℕ) : List ℕ :=
  List.replicate n 2 ++ (4 :: List.replicate (2 * (n+1)) 2)

theorem length_word (n : ℕ) : (word n).length = 3 * (n + 1) := by
  simp [word]
  omega

theorem nested (n k : ℕ) :
    word (n + k) = List.replicate k 2 ++ word n ++ List.replicate (2*k) 2 := by
  have h : 2*(n+k+1) = 2*(n+1)+2*k := by omega
  unfold word
  rw [h, Nat.add_comm n k, List.replicate_add, List.replicate_add]
  simp only [List.append_assoc, List.cons_append]

theorem block (n : ℕ) (w : List ℕ) :
    C (List.replicate n 2 ++ w) + 3 ^ (n + w.length) =
    4 ^ n * (C w + 3 ^ w.length) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.cons_append, C, List.length_append, List.length_replicate,
      Nat.succ_add, pow_succ 3 (n+w.length), pow_succ 4 n]
    linarith

theorem twos (n : ℕ) : C (List.replicate n 2) + 3 ^ n = 4 ^ n := by
  simpa [C] using block n []

theorem factor (n : ℕ) :
    C (word n) = (4^(n+1) - 3^(n+1)) * (2*4^(n+1)+3^(n+1))^2 := by
  have ht := block n (4 :: List.replicate (2*(n+1)) 2)
  change C (word n) + _ = _ at ht
  rw [List.length_cons, List.length_replicate, C, List.length_replicate] at ht
  have h := congrArg (fun i => 4^n * i) (twos (2*(n+1)))
  have hv : 3^(n+1) ≤ 4^(n+1) := Nat.le_of_lt (Nat.pow_lt_pow_left (by decide) (by omega))
  have hd := Nat.sub_add_cancel hv
  have he := congrArg (fun i => i * (2*4^(n+1)+3^(n+1))^2) hd
  rw [pow_add 3 n, pow_succ 3 (2*(n+1)), Nat.mul_comm 2 (n+1), pow_mul 3 (n+1), pow_succ 3 n] at ht
  rw [Nat.mul_comm 2 (n+1), pow_mul 3 (n+1), pow_mul 4 (n+1), pow_succ 3 n, pow_succ 4 n] at h
  rw [pow_succ 3 n, pow_succ 4 n] at he
  rw [pow_succ 3 n, pow_succ 4 n]
  linarith only [ht, h, he]

theorem sqfree_dvd_square {r m : ℕ} (hm : 0 < m) (div : r ∣ m^2)
    (sf : ∀ t : ℕ, t^2 ∣ r → t = 1) : r ∣ m := by
  let g := r.gcd m
  have hg : 0 < g := Nat.gcd_pos_of_pos_right _ hm
  let a := r / g
  let b := m / g
  have hr : g*a = r := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have hb : g*b = m := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have hab : a.Coprime b := Nat.coprime_div_gcd_div_gcd hg
  have hs : a ∣ b^2 * g := by
    apply (Nat.mul_dvd_mul_iff_left hg).mp
    rw [hr, show g * (b^2 * g) = (g*b)^2 by ring, hb]
    exact div
  have ha : a ∣ g := (hab.pow_right 2).dvd_of_dvd_mul_left hs
  have : a = 1 := by
    apply sf
    rw [← hr, sq]
    exact Nat.mul_dvd_mul_right ha _
  rw [← hr, this, mul_one]
  exact Nat.gcd_dvd_right _ _

theorem bound (n r : ℕ) (div : r ∣ C (word n))
    (sf : ∀ t : ℕ, t^2 ∣ r → t = 1) :
    2*r^3 < C (word n)^2 := by
  rw [factor] at div ⊢
  let a := 4^(n+1) - 3^(n+1)
  let b := 2*4^(n+1) + 3^(n+1)
  have ha : 0 < a := Nat.sub_pos_of_lt (Nat.pow_lt_pow_left (by decide) (by omega))
  have hb : 0 < b := by unfold b; positivity
  have hab : 2*a < b := by
    have : 0 < 3^(n+1) := by positivity
    unfold a b
    omega
  change r ∣ a*b^2 at div
  have hr : r ∣ (a*b)^2 := by
    rw [show (a*b)^2 = a*b^2*a by ring]
    exact Nat.dvd_mul_right_of_dvd div _
  have hup : r ≤ a*b := Nat.le_of_dvd (by positivity) (sqfree_dvd_square (by positivity) hr sf)
  calc
    2*r^3 ≤ 2*(a*b)^3 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hup _)
    _ = (2*a)*(a^2*b^3) := by ring
    _ < b*(a^2*b^3) := Nat.mul_lt_mul_of_pos_right hab (by positivity)
    _ = (a*b^2)^2 := by ring

#print axioms nested
#print axioms factor
#print axioms bound
end OrbitSharp
