import Std
/-!
The integer certificate for four legal words with the parity of the
next four letters prescribed adaptively. The counters i and j record
how many words currently end with zero or one consecutive ones.
The other 4-i-j words have two trailing ones and must use bit zero.
-/

namespace Seven

def F : Nat → Nat → Nat
  | 0,0 => 3240941108
  | 1,0 => 15617719422
  | 2,0 => 114947319378
  | 3,0 => 820830112174
  | 4,0 => 10000000000001
  | 0,1 => 5054497863
  | 1,1 => 33608915163
  | 2,1 => 259559830291
  | 3,1 => 2536254776983
  | 0,2 => 16689544562
  | 1,2 => 100438039372
  | 2,2 => 954771904832
  | 0,3 => 49881082384
  | 1,3 => 348173801485
  | 0,4 => 220817820922
  | _,_ => 0

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

def sumTo (f : Nat → Nat) : Nat → Nat
  | 0 => f 0
  | n+1 => sumTo f n + f (n+1)

def price (i j e u v : Nat) :=
  if (u+v)%2=e then choose i u * choose j v * 19^(u+v) else 0

def transfer (i j e : Nat) (f : Nat → Nat → Nat) : Nat :=
  sumTo (fun u => sumTo (fun v => price i j e u v * f (4-(u+v)) u) j) i

def test : Bool := (List.range 5).all fun i => (List.range (5-i)).all fun j =>
  decide (0 < F i j ∧ transfer i j 0 F ≤ 3086 * F i j ∧
                      transfer i j 1 F ≤ 3086 * F i j)

set_option maxHeartbeats 3000000 in
theorem table : test = true := by decide +kernel

theorem certified {i j : Nat} (h : i+j ≤ 4) :
    0 < F i j ∧ transfer i j 0 F ≤ 3086 * F i j ∧
                transfer i j 1 F ≤ 3086 * F i j := by
  have ht := table
  unfold test at ht
  have a := List.all_eq_true.mp ht i (List.mem_range.mpr (by omega))
  exact of_decide_eq_true (List.all_eq_true.mp a j (List.mem_range.mpr (by omega)))

private theorem sum_le {f g : Nat → Nat} {m k : Nat}
    (h : ∀ t, t ≤ m → f t ≤ k * g t) : sumTo f m ≤ k * sumTo g m := by
  induction m with
  | zero => exact h _ (by omega)
  | succ m ih =>
    rw [sumTo,sumTo,Nat.mul_add]
    exact Nat.add_le_add (ih (fun t ht => h t (by omega))) (h _ (by omega))

theorem transfer_le {f : Nat → Nat → Nat} {k : Nat}
    (h : ∀ a b, a+b ≤ 4 → f a b ≤ k * F a b)
    (i j e : Nat) (valid : i+j ≤ 4) : transfer i j e f ≤ k * transfer i j e F := by
  apply sum_le
  intro u hu
  apply sum_le
  intro v hv
  rw [Nat.mul_left_comm k]
  exact Nat.mul_le_mul_left _ (h _ _ (by omega))

/-- At each node take the larger of the two possible XOR prescriptions.
Descendant nodes may make fresh decisions. -/
def worst : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | n+1,i,j => max (transfer i j 0 (worst n)) (transfer i j 1 (worst n))

theorem adaptive (n i j : Nat) (h : i+j ≤ 4) :
    worst n i j ≤ 3086^n * F i j := by
  induction n generalizing i j with
  | zero => simp [worst]; have := (certified h).1; omega
  | succ n ih =>
    obtain ⟨_,h₀,h₁⟩ := certified h
    rw [worst,Nat.pow_succ,Nat.mul_assoc]
    exact Nat.max_le.mpr ⟨(Nat.le_trans (transfer_le ih _ _ 0 h) (Nat.mul_le_mul_left _ h₀)),
                 (Nat.le_trans (transfer_le ih _ _ 1 h) (Nat.mul_le_mul_left _ h₁))⟩

set_option exponentiation.threshold 100000 in
set_option maxHeartbeats 3000000 in
theorem constants :
    8392^3 ≥ 8392^2*1000 + 19*8392*1000^2 + 19^2*1000^3 ∧
    8392^1000 < 2^3070 * 1000^1000 ∧
    3086^1000 < 2^11592 ∧ 2^42479 < 19^10000 ∧
    3^6309 < 2^10000 ∧ 3^1000 < 2^1585 ∧ 2^1500 < 3^1000 ∧
    2*3070*400000 + 65*11592*100000 <
      67*6309*42479*4 + 14951*400000 := by decide +kernel

end Seven
#print axioms Seven.table
#print axioms Seven.adaptive
#print axioms Seven.constants
