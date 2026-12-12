import Decode
/-!
Initial parity as a boundary atom of the exact reverse gap sum.
After retaining a suffix of length r containing d ones, the average
initial sign on the remaining n positions has an exact centered form.
-/
namespace Parity
open Decode Fiber

theorem odd_power (q : Nat) : 3^q % 2 = 1 := by
  induction q with
  | zero => rfl
  | succ q ih =>
    rw [Nat.pow_succ]
    omega

theorem even_power (t : Nat) (p : 0 < t) : 2^t % 2 = 0 := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t ≠ 0)
  rw [Nat.pow_succ]
  omega

theorem odd_num (g : List Nat) (h : ∀ a ∈ g, 0 < a) (ne : g ≠ []) :
    num g % 2 = 1 := by
  induction g with
  | nil => contradiction
  | cons a g ih =>
    rw [num]
    cases g with
    | nil => rfl
    | cons b g =>
      have hb := h b (by simp)
      have he := even_power (b::g).sum (by simp; omega)
      have ho := ih (fun c hc => h c (by simp [hc])) (by simp)
      omega

theorem first_bit {Y x t q y c : Nat} {g : List Nat}
    (h : Path Y x t q y c) (hg : good t q c g) (ht : 0 < t) :
    x%2 = 1 ↔ g.sum = t := by
  obtain ⟨pos,len,le,hc⟩ := hg
  have af := congrArg (fun a => a%2) (affine h)
  simp only [Nat.add_mod (3^q*x) c,Nat.mul_mod (2^t) y 2,
    Nat.mul_mod (3^q) x 2, even_power t ht, odd_power, Nat.zero_mul,
    Nat.one_mul,Nat.mod_mod] at af
  by_cases e : g.sum = t
  · have nn : g ≠ [] := by intro z; simp [z] at e; omega
    rw [hc,e,Nat.sub_self,Nat.pow_zero,Nat.one_mul,odd_num _ pos nn] at af
    omega
  · have p : 0 < t-g.sum := by omega
    rw [hc,Nat.mul_mod (2^(t-g.sum)),even_power _ p,Nat.zero_mul] at af
    omega

-- Pascal recursion, including a zero count outside the support.
def count : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => count n k + count n (k+1)

theorem left (n : Nat) : count n 0 = 1 := by cases n <;> rfl

theorem balance (n k : Nat) :
    ((k:Int)+1)*count (n+1) (k+1) = ((n:Int)+1)*count n k := by
  induction n generalizing k with
  | zero =>
    cases k <;> rfl
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [left] at h
      have z : count (n+1+1) 1 = count (n+1) 0 + count (n+1) 1 := rfl
      simp [z,left,h,Int.add_comm]
    | succ k =>
      have h := ih k
      have g := ih (k+1)
      rw [count]
      simp only [Int.natCast_add, Int.natCast_one] at h g ⊢
      have s : count (n+1) (k+1) = count n k + count n (k+1) := rfl
      rw [s] at h ⊢
      grind

-- For j>0 the negative words are exactly those counted with one fewer one.
theorem sign_sum (n j : Nat) :
    ((n:Int)+1)*(count (n+1) (j+1) - 2*count n j) =
      ((n:Int)+1-2*((j:Int)+1))*count (n+1) (j+1) := by
  have h := balance n j
  grind

-- Cross-multiply the error bound for replacing the conditional score
-- (n-2j)/n by (t-2q)/t. Here t=n+r and q=j+d.
theorem centering (n j r d : Int) (hj : 0 ≤ j) (hn : j ≤ n)
    (hd : 0 ≤ d) (hr : d ≤ r) :
    -2*n*r ≤ (n+r)*(n-2*j)-n*((n+r)-2*(j+d)) ∧
    (n+r)*(n-2*j)-n*((n+r)-2*(j+d)) ≤ 2*n*r := by
  have a := Int.mul_le_mul_of_nonneg_left hr (show 0 ≤ n by omega)
  have b := Int.mul_le_mul_of_nonneg_right hn (show 0 ≤ r by omega)
  have c := Int.mul_nonneg (show 0 ≤ n by omega) hd
  have e := Int.mul_nonneg hj (show 0 ≤ r by omega)
  grind

end Parity
#print axioms Parity.first_bit
#print axioms Parity.sign_sum
#print axioms Parity.centering
