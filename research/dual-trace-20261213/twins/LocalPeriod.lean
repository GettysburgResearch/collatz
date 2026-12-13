import Std

/-! A finite-interval local-phase test. If the forward differences
of U repeat after P steps modulo M, then U repeats after M*P steps.
No extension past the right endpoint is assumed. -/
namespace LocalPeriod

theorem block (U : Nat → Int) (N P : Nat) (m : Int)
    (h : ∀ t, t+P+1 ≤ N →
      m ∣ (U (t+P+1)-U (t+P)) - (U (t+1)-U t))
    (x : Nat) (hx : x+P ≤ N) :
    m ∣ (U (x+P)-U x) - (U P-U 0) := by
  induction x with
  | zero => simp
  | succ x ih =>
    have a := Int.dvd_add (h x (by omega)) (ih (by omega))
    rw [show x.succ+P = x+P+1 by omega]
    obtain ⟨z,e⟩ := a
    refine ⟨z,?_⟩
    omega

theorem blocks (U : Nat → Int) (N P : Nat) (m : Int)
    (h : ∀ t, t+P+1 ≤ N →
      m ∣ (U (t+P+1)-U (t+P)) - (U (t+1)-U t))
    (x k : Nat) (hx : x+k*P ≤ N) :
    m ∣ (U (x+k*P)-U x) - k*(U P-U 0) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.succ_mul, ← Nat.add_assoc] at hx ⊢
    have a := Int.dvd_add (block U N P m h (x+k*P) hx) (ih (by omega))
    rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
    obtain ⟨z,e⟩ := a
    refine ⟨z,?_⟩
    omega

theorem period (U : Nat → Int) (N P M : Nat)
    (h : ∀ t, t+P+1 ≤ N →
      (M : Int) ∣ (U (t+P+1)-U (t+P)) - (U (t+1)-U t))
    (x : Nat) (hx : x+M*P ≤ N) :
    (M : Int) ∣ U (x+M*P)-U x := by
  have a := blocks U N P M h x M hx
  obtain ⟨z,e⟩ := a
  refine ⟨z+(U P-U 0), ?_⟩
  rw [Int.mul_add]
  omega

end LocalPeriod
