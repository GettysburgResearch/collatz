import Std

namespace CollatzEditCover.DyadicCountedSibling

/-- A physical shortcut trajectory. The equations fix the parity of each source. -/
inductive Path : List Bool → Nat → Nat → Prop where
  | nil (x : Nat) : Path [] x x
  | even {w : List Bool} {z b : Nat} (h : Path w z b) :
      Path (false :: w) (2*z) b
  | odd {w : List Bool} {x z b : Nat} (eq : 3*x+1=2*z) (h : Path w z b) :
      Path (true :: w) x b

def grade : List Bool → Nat
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

/-- A simultaneous dyadic source and ternary target lift of a true word. -/
theorem lift {w : List Bool} {x b : Nat} (p : Path w x b) (k : Nat) :
    Path w (x+2^w.length*k) (b+3^(grade w)*k) := by
  induction p generalizing k with
  | nil x => simp [grade, Path.nil]
  | @even w z b p ih =>
    have hp := Path.even (ih k)
    simpa [grade, Nat.pow_succ, Nat.mul_add, Nat.mul_assoc, Nat.mul_comm,
      Nat.mul_left_comm] using hp
  | @odd w x z b e p ih =>
    have hp := ih (3*k)
    have he : 3*(x + 2^(w.length+1)*k)+1 = 2*(z+2^w.length*(3*k)) := by
      rw [Nat.pow_succ]
      grind
    simpa [grade, Nat.pow_succ, Nat.mul_assoc] using Path.odd he hp

theorem initial_zeros {w : List Bool} {x b : Nat} (p : Path w x b) (j : Nat) :
    Path (List.replicate j false ++ w) (2^j*x) b := by
  induction j with
  | zero => simpa using p
  | succ j ih =>
    simpa [List.replicate_succ, Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm,
      Nat.mul_left_comm] using Path.even ih

theorem append {u v : List Bool} {x y z : Nat} (p : Path u x y) (q : Path v y z) :
    Path (u ++ v) x z := by
  induction p with
  | nil => simpa using q
  | even p ih => exact Path.even (ih q)
  | odd eq p ih => exact Path.odd eq (ih q)

/-- The two words in the dyadic envelope really reach the common target.
    The multiple-of-order condition provides k via 2^j*b=b+3^a*k. -/
theorem rotated_pair {w : List Bool} {x b j k : Nat} (p : Path w x b)
    (eq : b+3^(grade w)*k = 2^j*b) :
    Path (List.replicate j false ++ w) (2^j*x) b ∧
    Path (w ++ List.replicate j false) (x+2^w.length*k) b := by
  refine ⟨initial_zeros p j, ?_⟩
  have up := lift p k
  rw [eq] at up
  have down : Path (List.replicate j false) (2^j*b) b := by
    simpa using initial_zeros (Path.nil b) j
  exact append up down

/-- A bounded one-step excess stays bounded after division by the dyadic scale. -/
theorem finite_envelope_bound (m : Nat → Nat) (b : Nat)
    (step : ∀ i, m (i+1) ≤ 2*m i+b) (j : Nat) :
    m j+b ≤ 2^j*(m 0+b) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hn := step j
    rw [Nat.pow_succ]
    grind

#print axioms lift
#print axioms rotated_pair
#print axioms finite_envelope_bound

end CollatzEditCover.DyadicCountedSibling
