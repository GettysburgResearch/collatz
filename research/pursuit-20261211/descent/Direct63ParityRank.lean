import Std

/-!
Finite ingredients of PARITY_RANK.md.
* A signed relation supported on two adjacent degrees specializes at
  arbitrary values when its evaluations at +1 and -1 vanish.
* A binomial recurrence on the incoming digits transfers to the actual
  odd integers in the presence of the four-term recurrence.
-/

namespace Direct63.ParityRank

def eval (w : List (Int × Nat)) (f : Nat → Int) : Int :=
  (w.map fun p => p.1 * f p.2).sum

def sign (e : Nat) : Int := if e % 2 = 0 then 1 else -1

private theorem combine {l h a b c u v w : Int}
    (hs : u = 1 ∨ u = -1)
    (ht : (v = l ∧ w = u) ∨ (v = h ∧ w = -u))
    (hp : 2*a = (l+h)*b + (l-h)*u*c) (x : Int) :
    2*(x*v+a) = (l+h)*(x*1+b) + (l-h)*u*(x*w+c) := by
  rcases hs with rfl | rfl <;>
    rcases ht with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> grind

theorem evalIdentity {w : List (Int × Nat)} {b : Nat}
    (h : ∀ p ∈ w, p.2 = b ∨ p.2 = b+1) (f : Nat → Int) :
    2 * eval w f =
      (f b + f (b+1)) * eval w (fun _ => 1) +
      (f b - f (b+1)) * sign b * eval w sign := by
  have hs : sign b = 1 ∨ sign b = -1 := by
    unfold sign
    split <;> omega
  have ht : sign (b+1) = - sign b := by
    unfold sign
    split <;> split <;> omega
  induction w with
  | nil => simp [eval]
  | cons p ps ih =>
    have prev := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    have head := h p (by simp)
    simp only [eval, List.map_cons, List.sum_cons] at prev ⊢
    apply combine hs _ prev
    rcases head with he | he
    · exact Or.inl ⟨congrArg f he, congrArg sign he⟩
    · exact Or.inr ⟨congrArg f he, (congrArg sign he).trans ht⟩

theorem signLift {w : List (Int × Nat)} {b : Nat}
    (h : ∀ p ∈ w, p.2 = b ∨ p.2 = b+1)
    (h1 : eval w (fun _ => 1) = 0)
    (hm : eval w sign = 0) (f : Nat → Int) :
    eval w f = 0 := by
  have t := evalIdentity h f
  rw [h1, hm] at t
  omega

def rel (a b c d : Int) (i j k : Nat) (v : Nat → Int) (t : Nat) :=
  a * v t + b * v (t+i) + c * v (t+j) + d * v (t+k)

theorem geometric {v : Nat → Int} {n : Nat}
    (h : ∀ t < n, v (t+1) = 3 * v t) (t : Nat) (ht : t ≤ n) :
    v t = 3^t * v 0 := by
  induction t with
  | zero => simp
  | succ t ih =>
    rw [h t ht, ih (by omega), Int.pow_succ]
    grind

theorem transfer {u v : Nat → Int} {n i j k D : Nat}
    {a b c d H : Int}
    (hu : ∀ t < n, u (t+D) = H * u t)
    (hv : ∀ t < n+D, v (t+1) = 3 * v t + u t)
    (h0 : rel a b c d i j k v 0 = 0)
    (hD : rel a b c d i j k v D = 0)
    (ha : a % 3 ≠ 0)
    (hi : 0 < i) (hj : 0 < j) (hk : 0 < k)
    (hi' : i ≤ n) (hj' : j ≤ n) (hk' : k ≤ n) :
    v D = H * v 0 := by
  let w := fun t => v (t+D) - H * v t
  have step : ∀ t < n, w (t+1) = 3 * w t := by
    intro t ht
    dsimp [w]
    rw [show t+1+D = t+D+1 by omega, hv _ (by omega), hv _ (by omega), hu t ht]
    grind
  have annih : rel a b c d i j k w 0 = 0 := by
    simp only [rel, w, Nat.zero_add] at h0 hD ⊢
    rw [Nat.add_comm i D, Nat.add_comm j D, Nat.add_comm k D]
    grind
  simp only [rel, Nat.zero_add] at annih
  rw [geometric step i hi', geometric step j hj', geometric step k hk'] at annih
  have prod : (a + b*3^i + c*3^j + d*3^k) * w 0 = 0 := by grind
  have nz : (a + b*3^i + c*3^j + d*3^k) ≠ 0 := by
    intro h
    cases i with
    | zero => omega
    | succ i =>
      cases j with
      | zero => omega
      | succ j =>
        cases k with
        | zero => omega
        | succ k =>
          simp only [Int.pow_succ] at h
          have hh : a = 3 * (-(b*3^i+c*3^j+d*3^k)) := by grind
          omega
  have hw := (Int.mul_eq_zero.mp prod).resolve_left nz
  simp only [w, Nat.zero_add] at hw
  omega

/-- U and V upper bounds scaled by ten to the tenth. -/
private def uTop : Nat := 41504*158497 + 16994*100000
private def vTop : Nat := 41504*280736 + 16994*158497

set_option exponentiation.threshold 300000 in
set_option maxHeartbeats 5000000 in
theorem margins :
    2^158496 < 3^100000 ∧ 3^100000 < 2^158497 ∧
    7^100000 < 2^280736 ∧
    1000*uTop < 523*158496*100000 ∧
    10000*uTop*vTop < 3313*158496*100000*(uTop+vTop) ∧
    3*3313 + 3*20 < 10000 ∧ 3*3313 + 20 < 10000 ∧
    3*(4*3313 + 3*20) < 40000 := by
  decide +kernel

end Direct63.ParityRank

#print axioms Direct63.ParityRank.signLift
#print axioms Direct63.ParityRank.transfer

#print axioms Direct63.ParityRank.margins
