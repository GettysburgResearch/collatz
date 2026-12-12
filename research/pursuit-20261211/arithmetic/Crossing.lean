import Peak

/-!
Whichever two trajectories are compared, it suffices that the first starts
small, and that the second visits a small value before the last cut.
The bound named `cost` is exactly the external asymptotic input, with
an explicit multiplicative allowance K.
-/

namespace Aligned

theorem Walk.join {x y z j k a b} (u : Walk x y j a) (v : Walk y z k b) :
    Walk x z (j+k) (a+b) := by
  induction u with
  | done => simpa using v
  | step e _ ih =>
    rw [Nat.succ_add, Nat.add_assoc]
    exact .step e (ih v)

theorem Cross.toWalk {b x y a} (u : Cross b x y a) : Walk x y (L b) a := by
  induction u with
  | last e => simpa [L] using Walk.step e (.done _)
  | more e _ ih => exact .step e ih

theorem Row.toWalk {B x y a} (u : Row B x y a) : Walk x y (width B) a := by
  induction u with
  | empty => exact .done _
  | next e _ ih => exact e.toWalk.join ih

private theorem prev_large {x y a} (e : Edge x y a) (h : 3 ≤ y) : 3 ≤ x := by
  cases e with
  | odd _ _ ha he =>
    have hp : 2 ≤ 2^a := Nat.le_self_pow (by omega) _
    have := Nat.mul_le_mul_right y hp
    omega

theorem Walk.growth {x y j a} (u : Walk x y j a) (hy : 3 ≤ y) :
    3^j * 2^a * y ≤ 10^j * x ∧ 3 ≤ x := by
  induction u with
  | done => simp [hy]
  | @step x y z a j d e _ ih =>
    obtain ⟨hg,hl⟩ := ih hy
    have hx := prev_large e hl
    refine ⟨?_,hx⟩
    cases e with
    | odd _ _ _ he =>
      calc
        _ = 3*2^a*(3^j*2^d*z) := by rw [Nat.pow_add 2 a d, Nat.pow_succ 3 j]; ac_rfl
        _ ≤ 3*2^a*(10^j*y) := Nat.mul_le_mul_left _ hg
        _ = 10^j*(3*(2^a*y)) := by ac_rfl
        _ ≤ 10^j*(10*x) := Nat.mul_le_mul_left _ (by omega)
        _ = _ := by rw [Nat.pow_succ]; ac_rfl

private theorem gain (n : Nat) : 2^(n/4)*10^n ≤ 12^n := by
  let k := n/4
  let r := n%4
  have eq : n = 4*k+r := by unfold k r; omega
  change 2^k*10^n ≤ 12^n
  rw [eq, Nat.pow_add, Nat.pow_add, Nat.pow_mul, Nat.pow_mul, ← Nat.mul_assoc,
      ← Nat.mul_pow]
  exact Nat.mul_le_mul (Nat.pow_le_pow_left (by decide) _) (Nat.pow_le_pow_left (by decide) _)

/-- A comparison with an actual visit of the second orbit to y.
No lower bound on the length of either partial lap is needed. -/
theorem crossing {B x X y Y a b t K}
    (first : Row B x X a) (large : 3 ≤ X)
    (second : Walk y Y t b) (recent : t ≤ width B)
    (cost : 3^width B ≤ 2^excess B * X * Y * K) :
    2^(width B / 4) ≤ x * (y+1) * K := by
  let w := width B
  have hx : 3^w * 2^(w+excess B) * X ≤ 10^w * x := by
    have h := (first.toWalk.growth large).1
    exact Nat.le_trans (Nat.mul_le_mul_right _
      (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (row_clock first).1))) h
  have hy : 2^w * Y ≤ 3^w * (y+1) :=
    Nat.le_trans (Nat.mul_le_mul_left _ (Nat.le_succ _)) (peak_early second recent)
  have upper : 12^w ≤ 10^w * (x * (y+1) * K) := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.pow_pos (by decide : 0 < 3) (n := w))
    calc
      _ = (3^w * 2^w * 2^w) * 3^w := by
        rw [show 12 = 3*2*2 by decide, Nat.mul_pow, Nat.mul_pow]
        ac_rfl
      _ ≤ (3^w * 2^w * 2^w) * (2^excess B * X * Y * K) := Nat.mul_le_mul_left _ cost
      _ = (3^w * 2^(w+excess B) * X) * (2^w * Y) * K := by rw [Nat.pow_add]; ac_rfl
      _ ≤ (10^w*x) * (3^w*(y+1)) * K := Nat.mul_le_mul_right _ (Nat.mul_le_mul hx hy)
      _ = _ := by ac_rfl
  apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (by decide : 0 < 10) (n := w))
  exact Nat.le_trans (gain w) (Nat.le_trans upper (Nat.le_of_eq (Nat.mul_comm ..)))

end Aligned

#print axioms Aligned.Walk.growth
#print axioms Aligned.crossing
