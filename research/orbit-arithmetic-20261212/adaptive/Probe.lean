import Std

/-!
An affine probe on a binary path can be read at any earlier cut.
The label need only be invariant on ordinary inputs above a given floor.
-/
namespace AdaptiveProbe

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1) / 2

def run (n : Nat) : Nat → Nat
  | 0 => n
  | i+1 => run (step n) i

def odds (n : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => odds (step n) i + n%2

theorem affine_step (i m b : Nat) :
    step (2^(i+1)*m+b) = 2^i*(3^(b%2)*m) + step b := by
  rw [Nat.pow_succ, Nat.mul_right_comm _ 2, Nat.mul_comm _ 2]
  unfold step
  rcases Nat.mod_two_eq_zero_or_one b with hb|hb
  · rw [ite_eq_left (by omega : (2*(2^i*m)+b)%2=0), ite_eq_left hb, hb, Nat.pow_zero, Nat.one_mul]
    omega
  · rw [ite_eq_right (by omega : (2*(2^i*m)+b)%2≠0), ite_eq_right (by omega : b%2≠0), hb, Nat.pow_one]
    rw [show 2^i*(3*m)=3*(2^i*m) by exact Nat.mul_left_comm _ _ _]
    omega

theorem affine (i m b : Nat) :
    run (2^i*m+b) i = 3^odds b i*m + run b i := by
  induction i generalizing m b with
  | zero => simp [run,odds]
  | succ i ih =>
      rw [run, affine_step, ih, odds, Nat.pow_add, Nat.mul_assoc, run]

variable {C : Type}
def above (floor : Nat) (f : Nat → C) : Prop :=
  ∀ n, floor ≤ n → f (step n) = f n

theorem label_lift {floor : Nat} {f : Nat → C} (hf : above floor f)
    (i m b : Nat) (hm : floor ≤ m) :
    f (2^i*m+b) = f (3^odds b i*m + run b i) := by
  induction i generalizing m b with
  | zero => simp [run,odds]
  | succ i ih =>
      have hx : floor ≤ 2^(i+1)*m+b := by
        exact Nat.le_trans hm (Nat.le_trans (Nat.le_mul_of_pos_left m (by exact Nat.pow_pos (by decide)))
          (Nat.le_add_right _ _))
      have hm' : floor ≤ 3^(b%2)*m :=
        Nat.le_trans hm (Nat.le_mul_of_pos_left m (Nat.pow_pos (by decide)))
      rw [← hf _ hx, affine_step, ih _ _ hm', odds, Nat.pow_add, Nat.mul_assoc, run]

def path (w : Nat → Bool) (x : Nat) : Nat → Nat
  | 0 => x
  | i+1 => 2*path w x i + (w i).toNat

def tail (w : Nat → Bool) (k : Nat) : Nat → Bool := fun i => w (k+i)

theorem split (w : Nat → Bool) (k i x : Nat) :
    path w x (k+i) = 2^i * path w x k + path (tail w k) 0 i := by
  induction i with
  | zero => simp [path]
  | succ i ih =>
      rw [Nat.add_succ,path,ih,path,Nat.pow_succ]
      unfold tail
      simp only [Nat.mul_add, Nat.add_assoc]
      rw [Nat.mul_comm (2^i) 2,Nat.mul_assoc]

theorem path_lb (w : Nat → Bool) (x k : Nat) : x ≤ path w x k := by
  induction k with
  | zero => exact Nat.le_refl _
  | succ k ih => rw [path]; omega

def low (a b : Nat) (w : Nat → Bool) (i : Nat) : Nat :=
  a*path w 0 i + b

def key (a b : Nat) (w : Nat → Bool) (i : Nat) : Nat × Nat :=
  (3^odds (low a b w i) i * a, run (low a b w i) i)

theorem read {floor : Nat} {f : Nat → C} (hf : above floor f)
    (w : Nat → Bool) {x : Nat} (hx : floor ≤ x)
    {a : Nat} (ha : 0 < a) (b k i : Nat) :
    f (a*path w x (k+i)+b) =
    f ((key a b (tail w k) i).1 * path w x k + (key a b (tail w k) i).2) := by
  rw [split, Nat.mul_add, Nat.mul_left_comm, Nat.add_assoc]
  have hm : floor ≤ a*path w x k := Nat.le_trans hx
    (Nat.le_trans (path_lb w x k) (Nat.le_mul_of_pos_left _ ha))
  rw [label_lift hf i _ _ hm]
  simp only [key,low,Nat.mul_assoc]

theorem no_conflict {floor : Nat} {f : Nat → C} (hf : above floor f)
    (w : Nat → Bool) {x : Nat} (hx : floor ≤ x)
    {a c : Nat} (ha : 0 < a) (hc : 0 < c) (b d k i j : Nat)
    (h : key a b (tail w k) i = key c d (tail w k) j) :
    f (a*path w x (k+i)+b) = f (c*path w x (k+j)+d) := by
  rw [read hf w hx ha, read hf w hx hc, h]

end AdaptiveProbe

#print axioms AdaptiveProbe.affine
#print axioms AdaptiveProbe.label_lift
#print axioms AdaptiveProbe.read
#print axioms AdaptiveProbe.no_conflict
