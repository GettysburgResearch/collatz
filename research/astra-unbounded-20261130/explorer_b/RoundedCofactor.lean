import Std

namespace RoundedCofactor

def step (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

def run (n : Nat) : Nat → Nat
  | 0 => n
  | k + 1 => step (run n k)

/-- Taking the rounded quotient after native prefix cancellation. -/
theorem quotientLift (p c a z : Nat) (hp : 0 < p) :
    (p * (3^a*z) + c) / p = 3^a*z + c/p :=
  Nat.mul_add_div hp _ _

/-- The discarded remainder is fixed on an ordinary cofactor cylinder. -/
theorem remainderLift (p c a z : Nat) :
    (c + p * (3^a*z)) % p = c % p :=
  Nat.add_mul_mod_self_left _ _ _

theorem standardRun (k : Nat) : run 1 k = 1 ∨ run 1 k = 2 := by
  induction k with
  | zero => exact Or.inl rfl
  | succ k ih =>
    rcases ih with h | h <;> simp [run, h, step]

/-- A physical merger with the quotient on the terminal positive interval
gives a concrete subsequent visit to one. -/
theorem terminalInterval (p n q i j : Nat) (lo : p ≤ n) (hi : n < 2*p)
    (hmeet : run q i = run (n / p) j) : ∃ t, run q t = 1 := by
  have hq : n / p = 1 := Nat.div_eq_of_lt_le (by simpa using lo) hi
  rw [hq] at hmeet
  rcases standardRun j with h | h
  · exact ⟨i, hmeet.trans h⟩
  · exact ⟨i+1, by simp [run, hmeet, h, step]⟩

theorem positiveRun (q i : Nat) (hq : 0 < q) : 0 < run q i := by
  induction i with
  | zero => exact hq
  | succ i ih =>
    simp only [run, step]
    split <;> omega

/-- The same physical merger is impossible as soon as the floor is zero. -/
theorem noZeroQuotient (p n q i j : Nat) (hn : n < p) (hq : 0 < q) :
    run q i ≠ run (n / p) j := by
  have hz (k : Nat) : run 0 k = 0 := by
    induction k with
    | zero => rfl
    | succ k ih => simp [run, ih, step]
  rw [Nat.div_eq_of_lt hn, hz]
  exact Nat.ne_of_gt (positiveRun q i hq)

#print axioms quotientLift
#print axioms remainderLift
#print axioms standardRun
#print axioms terminalInterval
#print axioms positiveRun
#print axioms noZeroQuotient

end RoundedCofactor

namespace RoundedCofactor

def grade (q : Nat) : Nat → Nat
  | 0 => 0
  | t + 1 => grade q t + run q t % 2

/-- In either of two consecutive clock positions there is a one-to-two
straight landing for the first ternary multiple above the dyadic threshold. -/
theorem twoDateWindow (n v : Nat) (lo : 2^n ≤ v) (hi : v < 3*2^n) :
    (2^n ≤ v ∧ v < 2^(n+1)) ∨
    (2^(n+1) ≤ v ∧ v < 2^((n+1)+1)) := by
  simp only [Nat.pow_succ]
  omega

/-- A high physical departure pays at most a factor (3H+1)/H on an odd
step, apart from its compulsory halving. -/
theorem highDeparture (H x : Nat) (hx : H ≤ x) :
    2 * H^(x%2) * step x ≤ (3*H+1)^(x%2) * x := by
  by_cases he : x%2 = 0
  · simp [he, step]
    omega
  · have ho : x%2 = 1 := by omega
    have hs : 2*((3*x+1)/2) = 3*x+1 := by omega
    simp only [ho, Nat.pow_one, step, Nat.one_ne_zero, ite_false]
    calc
      2*H*((3*x+1)/2) = H*(2*((3*x+1)/2)) := by ac_rfl
      _ = H*(3*x+1) := by rw [hs]
      _ ≤ (3*H+1)*x := by grind

theorem highPrefix (H q t : Nat) (hh : ∀ i, i < t → H ≤ run q i) :
    2^t * H^(grade q t) * run q t ≤ (3*H+1)^(grade q t)*q := by
  induction t with
  | zero => simp [grade, run]
  | succ t ih =>
    let x := run q t
    let g := grade q t
    let e := x%2
    have h1 : 2*H^e*step x ≤ (3*H+1)^e*x :=
      highDeparture _ _ (hh t (by omega))
    have ht : 2^t*H^g*x ≤ (3*H+1)^g*q :=
      ih (fun i hi => hh i (by omega))
    change 2^(t+1)*H^(g+e)*step x ≤ (3*H+1)^(g+e)*q
    rw [Nat.pow_succ, Nat.pow_add, Nat.pow_add]
    calc
      2^t*2*(H^g*H^e)*step x = (2^t*H^g)*(2*H^e*step x) := by ac_rfl
      _ ≤ (2^t*H^g)*((3*H+1)^e*x) := Nat.mul_le_mul_left _ h1
      _ = (3*H+1)^e*(2^t*H^g*x) := by ac_rfl
      _ ≤ (3*H+1)^e*((3*H+1)^g*q) := Nat.mul_le_mul_left _ ht
      _ = _ := by ac_rfl

/-- A cleared, entirely integer certificate that a prefix already
visited the independently verified floor. -/
theorem visitsCertifiedFloor (H q t : Nat) (hH : 0 < H)
    (cert : q*(3*H+1)^(grade q t) ≤ 2^t*H^(grade q t+1)) :
    ∃ i, i ≤ t ∧ run q i ≤ H := by
  apply Classical.byContradiction
  intro h
  have above (i : Nat) (hi : i ≤ t) : H < run q i :=
    Nat.lt_of_not_ge (fun low => h ⟨i, hi, low⟩)
  have hp := highPrefix H q t (fun i hi => Nat.le_of_lt (above i (by omega)))
  have pos : 0 < 2^t*H^(grade q t) := Nat.mul_pos (Nat.pow_pos (by decide))
    (Nat.pow_pos hH)
  have hlt := Nat.mul_lt_mul_of_pos_left (above t (Nat.le_refl _)) pos
  rw [Nat.pow_succ, ← Nat.mul_assoc] at cert
  rw [Nat.mul_comm q] at cert
  omega

/-- A rational lower escape correction of 97/100 at the verified floor
forces an integral gap of at least 45 at a quotient-one landing. -/
theorem escapeGapNumeral : 100*3^44 < 97*(2^70) := by decide

#print axioms twoDateWindow
#print axioms highDeparture
#print axioms highPrefix
#print axioms visitsCertifiedFloor
#print axioms escapeGapNumeral

end RoundedCofactor

namespace RoundedCofactor

theorem powerSwap (a b c : Nat) : (a^b)^c = (a^c)^b := by
  rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm b c]

theorem surplusPower (A B : Nat) (surplus : 7*B ≤ 6*A) :
    7^B ≤ 2^B*3^A := by
  apply (Nat.pow_le_pow_iff_left (n := 6) (by decide)).mp
  calc
    (7^B)^6 = (7^6)^B := powerSwap _ _ _
    _ ≤ (2^6*3^7)^B := Nat.pow_le_pow_left (by decide) _
    _ = (2^B)^6*3^(7*B) := by
      rw [Nat.mul_pow, powerSwap 2 6 B, Nat.pow_mul 3 7 B]
    _ ≤ (2^B)^6*3^(6*A) :=
      Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) surplus)
    _ = (2^B*3^A)^6 := by rw [Nat.mul_comm 6 A, Nat.pow_mul, Nat.mul_pow]

theorem straightPrefix (q t : Nat) : 3^(grade q t)*q ≤ 2^t*run q t := by
  induction t with
  | zero => simp [grade, run]
  | succ t ih =>
    let x := run q t
    let e := x%2
    have h1 : 3^e*x ≤ 2*step x := by
      by_cases he : x%2 = 0
      · simp [e, he, step]
        omega
      · have ho : x%2 = 1 := by omega
        simp [e, ho, step]
        omega
    change 3^(grade q t+e)*q ≤ 2^(t+1)*step x
    rw [Nat.pow_add, Nat.pow_succ]
    calc
      3^(grade q t)*3^e*q = 3^e*(3^(grade q t)*q) := by ac_rfl
      _ ≤ 3^e*(2^t*x) := Nat.mul_le_mul_left _ ih
      _ = 2^t*(3^e*x) := by ac_rfl
      _ ≤ 2^t*(2*step x) := Nat.mul_le_mul_left _ h1
      _ = _ := by ac_rfl

/-- A genuine donor state below twice its multiplier and an explicit
surplus of odd departures already certify convergence of the cofactor.
No empirical floor, global hypothesis, or equality of endpoints is used. -/
theorem surplusForcesOne (p q t : Nat) (hp : 0 < p) (hq : 0 < q)
    (landing : run (p*q) t < 2*p)
    (surplus : 7*grade q t ≤ 6*grade (p*q) t) :
    ∃ i, run q i = 1 := by
  let A := grade (p*q) t
  let B := grade q t
  have hband : 3^A*q < 2^(t+1) := by
    apply (Nat.mul_lt_mul_left hp).mp
    calc
      p*(3^A*q) = 3^A*(p*q) := by ac_rfl
      _ ≤ 2^t*run (p*q) t := straightPrefix _ _
      _ < 2^t*(2*p) := (Nat.mul_lt_mul_left (Nat.pow_pos (by decide))).mpr landing
      _ = p*2^(t+1) := by rw [Nat.pow_succ]; ac_rfl
  have hcert : q*7^B ≤ 2^t*2^(B+1) := by
    calc
      q*7^B ≤ q*(2^B*3^A) := Nat.mul_le_mul_left _ (surplusPower A B surplus)
      _ = 2^B*(3^A*q) := by ac_rfl
      _ ≤ 2^B*2^(t+1) := Nat.mul_le_mul_left _ (Nat.le_of_lt hband)
      _ = _ := by rw [Nat.pow_succ, Nat.pow_succ]; ac_rfl
  obtain ⟨i, _, hlow⟩ := visitsCertifiedFloor 2 q t (by decide) hcert
  have hpos := positiveRun q i hq
  have hc : run q i = 1 ∨ run q i = 2 := by omega
  rcases hc with h | h
  · exact ⟨i, h⟩
  · exact ⟨i+1, by simp [run, h, step]⟩

#print axioms powerSwap
#print axioms surplusPower
#print axioms straightPrefix
#print axioms surplusForcesOne

end RoundedCofactor
