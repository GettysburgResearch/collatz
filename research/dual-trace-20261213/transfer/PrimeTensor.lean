import Std

/-!
Arithmetic of the Frobenius-reduced tensor graph in PRIME.md.

A predicate S contains the vertices of a closed walk. To force
divisibility at 2 it suffices to have one successor in S, and at 3
it suffices to have one predecessor in S. The interval argument is
stated after an arbitrary number of blocks and with arbitrary integer
lifts. It does not formalize the finite-field exponential sum estimate.
-/

namespace Collatz.PrimeTensor

private theorem raiseDivisor {p a : Int} (hp : p ≠ 0)
    (ha : ∀ x : Int, p ∣ a*x → p ∣ x) (k : Nat) (x : Int)
    (hd : p^k ∣ a*x) : p^k ∣ x := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ'] at hd ⊢
    have hx := ha x (Int.dvd_trans (Int.dvd_mul_right p (p^k)) hd)
    obtain ⟨y, hy⟩ := hx
    rw [hy, Int.mul_left_comm] at hd
    obtain ⟨z, hz⟩ := ih y (Int.dvd_of_mul_dvd_mul_left hp hd)
    exact ⟨z, by rw [hy, hz, Int.mul_assoc]⟩

private theorem clearUnit {p a : Int} (hp : p ≠ 0)
    (ha : ∀ x : Int, p ∣ a*x → p ∣ x) (k r : Nat) (x : Int)
    (hd : p^k ∣ a^r*x) : p^k ∣ x := by
  induction r with
  | zero => simpa using hd
  | succ r ih =>
    rw [Int.pow_succ', Int.mul_assoc] at hd
    exact ih (raiseDivisor hp ha _ _ hd)

private theorem powDvd {i j : Nat} (p : Int) (h : i ≤ j) : p^i ∣ p^j := by
  have he := Int.pow_add p i (j-i)
  rw [show i+(j-i) = j by omega] at he
  exact ⟨_, he⟩

private theorem allDivisible {p a b : Int} {e : Nat} {S : Int → Prop}
    (hb : p ∣ b) (ha : ∀ (k : Nat) (x : Int), p^k ∣ a*x → p^k ∣ x)
    (edge : ∀ x, S x → ∃ y c, S y ∧ a*x = b*y + p^e*c) :
    ∀ x, S x → p^e ∣ x := by
  suffices ∀ i : Nat, i ≤ e → ∀ x, S x → p^i ∣ x from this e (by omega)
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    intro hi x hx
    obtain ⟨y, c, hy, he⟩ := edge x hx
    apply ha
    rw [he]
    have hd : p^(i+1) ∣ b*y := by
      obtain ⟨u, hu⟩ := hb
      obtain ⟨v, hv⟩ := ih (by omega) y hy
      refine ⟨u*v, ?_⟩
      rw [hu, hv, Int.pow_succ']
      simp only [Int.mul_comm, Int.mul_assoc, Int.mul_left_comm]
    exact Int.dvd_add hd (Int.dvd_mul_of_dvd_left (powDvd p hi))

theorem atTwo {q n e : Nat} {S : Int → Prop} (hn : 0 < n)
    (outgoing : ∀ x, S x → ∃ y c, S y ∧ 2^n*y = 3^q*x + 2^e*c) :
    ∀ x, S x → (2 : Int)^e ∣ x := by
  have he : (2 : Int) ∣ 2^n := by
    simpa using powDvd 2 (show 1 ≤ n by omega)
  apply allDivisible (a := 3^q) he
  · intro k x
    exact clearUnit (a := 3) (by decide) (by intro y h; omega) k q x
  · intro x hx
    obtain ⟨y,c,hy,hd⟩ := outgoing x hx
    exact ⟨y,-c,hy,by rw [Int.mul_neg]; omega⟩

theorem atThree {q n e : Nat} {S : Int → Prop} (hq : 0 < q)
    (incoming : ∀ y, S y → ∃ x c, S x ∧ 2^n*y = 3^q*x + 3^e*c) :
    ∀ y, S y → (3 : Int)^e ∣ y := by
  have he : (3 : Int) ∣ 3^q := by
    simpa using powDvd 3 (show 1 ≤ q by omega)
  apply allDivisible (a := 2^n) he _ incoming
  intro k x
  exact clearUnit (a := 2) (by decide) (by intro y h; omega) k n x

/-- The scaled representative h lies strictly inside the indicated
cell of the B-partition, with the index congruence from (5). -/
theorem missingInterval {A B C M r t u h x y : Int}
    (unit : ∀ v : Int, B ∣ M*v → B ∣ v) (hB : 0 < B)
    (hr : 0 < r) (hrM : r < M) (hh : 0 ≤ h) (hhM : h < M)
    (liftX : x = r + M*t) (liftH : B*h = r + M*u)
    (transport : A*x + M*C = B*y) :
    0 ≤ u ∧ u < B ∧ M*u < B*h ∧ B*h < M*(u+1) ∧ B ∣ A*(u-t)-C := by
  have hM : 0 < M := by omega
  have hlo : 0 ≤ u := by
    by_cases hneg : u ≤ -1
    · have hm := Int.mul_le_mul_of_nonneg_left hneg (show 0 ≤ M by omega)
      rw [Int.mul_neg_one] at hm
      have := Int.mul_nonneg (show 0 ≤ B by omega) hh
      omega
    · omega
  have hhi : u < B := by
    by_cases hge : B ≤ u
    · have hm := Int.mul_le_mul_of_nonneg_left hge (show 0 ≤ M by omega)
      rw [Int.mul_comm M B] at hm
      have := Int.mul_lt_mul_of_pos_left hhM hB
      omega
    · omega
  refine ⟨hlo,hhi,by omega,by rw [Int.mul_add, Int.mul_one]; omega,?_⟩
  apply unit
  refine ⟨A*h-y, ?_⟩
  have h1 := congrArg (fun v : Int => A*v) liftH
  rw [liftX] at transport
  simp only [Int.mul_add, Int.mul_sub, Int.mul_comm, Int.mul_left_comm] at h1 transport ⊢
  omega

end Collatz.PrimeTensor
