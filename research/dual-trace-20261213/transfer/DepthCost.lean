import Std

/-! The depth charge in LIFTS.md. Read a walk in the natural
direction for 2 and in reverse for 3. The local premise on depth
is the denominator inequality for p^h y - u x, u a unit.
The coefficient estimate and determinant expansion are on paper. -/
namespace DepthCost

def total (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | j+1 => total f j + f j

theorem localBound (x y h v : Nat) (hu : x ≤ max v (y-h)) :
    min h y + x ≤ v + y := by
  omega

theorem chain (d v : Nat → Nat) (h n : Nat)
    (step : ∀ i, i<n → d i ≤ max (v i) (d (i+1)-h)) :
    total (fun i => min h (d (i+1))) n + d 0 ≤ total v n + d n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    have a := ih (fun i hi => step i (by omega))
    have b := localBound _ _ _ _ (step n (by omega))
    simp only [total]
    omega

theorem closed (d v : Nat → Nat) (h n : Nat)
    (step : ∀ i, i<n → d i ≤ max (v i) (d (i+1)-h)) (hd : d n=d 0) :
    total (fun i => min h (d (i+1))) n ≤ total v n := by
  have a := chain d v h n step
  omega

def cut (d : Nat → Nat) (n j : Nat) :=
  total (fun i => if d (i+1) ≤ j then 1 else 0) n

theorem cutZero (d : Nat → Nat) (n : Nat) :
    total (fun i => min 0 (d (i+1))) n = 0 := by
  induction n <;> simp_all [total]

theorem oneMore (d : Nat → Nat) (n h : Nat) :
    total (fun i => min (h+1) (d (i+1))) n + cut d n h =
      total (fun i => min h (d (i+1))) n + n := by
  unfold cut
  induction n with
  | zero => simp [total]
  | succ n ih =>
    simp only [total]
    split <;> omega

theorem cuts (d cap : Nat → Nat) (h n : Nat)
    (bound : ∀ j, j<h → cut d n j ≤ cap j) :
    total (fun j => n - cap j) h ≤ total (fun i => min h (d (i+1))) n := by
  induction h with
  | zero => simp [total]
  | succ h ih =>
    have a := ih (fun j hj => bound j (by omega))
    have b := oneMore d n h
    have c := bound h (by omega)
    have e : cut d n h ≤ n := by
      clear a b c bound ih
      unfold cut
      induction n with
      | zero => simp [total]
      | succ n ih =>
        rw [total]
        split <;> omega
    rw [total]
    omega

theorem polygon (d cap v : Nat → Nat) (h n : Nat)
    (bound : ∀ j, j<h → cut d n j ≤ cap j)
    (step : ∀ i, i<n → d i ≤ max (v i) (d (i+1)-h)) (hd : d n=d 0) :
    total (fun j => n - cap j) h ≤ total v n :=
  Nat.le_trans (cuts d cap h n bound) (closed d v h n step hd)

def T (x : Nat) := if x % 2 = 0 then x/2 else (3*x+1)/2
def visit (x : Nat) : Nat → Bool
  | 0 => x==1
  | n+1 => (x==1) || visit (T x) n

theorem floorCheck :
    (∀ x : Fin 32, x.val ≠ 0 → visit x.val 100 = true) ∧ 100^5 < 2^8*33^5 := by
  decide +kernel

end DepthCost
