import Std

/-!
Arithmetic of the reverse scan in GAPS. Two possible fresh runs have the
same terminal exponent and the same lifted numerator at their left ends.
Matching pair sums and carries in the preceding block restrict the difference
of the two fresh counts. No probability or asymptotic theorem is assumed.
-/

namespace CarryScan

private theorem lower {j k : Nat} {x : Int} (h : j ≤ k)
    (p : (2 : Int)^k ∣ x) : (2 : Int)^j ∣ x := by
  apply Int.dvd_trans _ p
  have d := Int.natCast_dvd_natCast.mpr (Nat.pow_dvd_pow 2 h)
  simpa using d

private theorem cancelOdd (k : Nat) {x g : Int} (odd : ¬ 2 ∣ g)
    (d : (2 : Int)^k ∣ x*g) : (2 : Int)^k ∣ x := by
  have h : Nat.Coprime 2 g.natAbs := by
    have : ¬ (2 : Nat) ∣ g.natAbs := by
      intro t
      apply odd
      apply Int.natAbs_dvd_natAbs.mp
      exact t
    rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_rec, show g.natAbs % 2 = 1 by omega]
    exact Nat.gcd_one_left _
  apply Int.natAbs_dvd_natAbs.mp
  have p := Int.natAbs_dvd_natAbs.mpr d
  rw [Int.natAbs_pow, Int.natAbs_mul] at p
  rw [Int.natAbs_pow]
  exact (h.pow_left k).dvd_of_dvd_mul_right p

theorem cancelOneBit (k : Nat) {x g : Int} (low : ¬ 4 ∣ g)
    (d : (2 : Int)^(k+1) ∣ x*g) : (2 : Int)^k ∣ x := by
  by_cases even : 2 ∣ g
  · obtain ⟨a, rfl⟩ := even
    have odd : ¬ 2 ∣ a := by omega
    apply cancelOdd k odd
    rw [Int.pow_succ, Int.mul_comm _ 2, Int.mul_left_comm x 2] at d
    exact Int.dvd_of_mul_dvd_mul_left (by decide : (2 : Int) ≠ 0) d
  · exact cancelOdd k even (lower (by omega) d)

private theorem periodic (e : Nat) : 3^e % 16 = 3^(e%4) % (16 : Nat) := by
  have eq : (3^4)^(e/4) % 16 = (1 : Nat) := by
    rw [Nat.pow_mod]
    change (1 : Nat)^(e/4) % 16 = 1
    rw [Nat.one_pow]
  conv => lhs; rw [← Nat.div_add_mod e 4, Nat.pow_add, Nat.pow_mul, Nat.mul_mod, eq]
  simp

private theorem residues (e : Nat) :
    ((8 : Int) ∣ 3^e-1 → 2 ∣ e) ∧
    ((16 : Int) ∣ 3^e-1 → 4 ∣ e) ∧
    (2 ∣ e → ¬ (4 : Int) ∣ 3^e+1) := by
  have h := periodic e
  rw [show (3 : Int) = ((3 : Nat) : Int) by rfl, ← Int.natCast_pow]
  have t : e%4 = 0 ∨ e%4 = 1 ∨ e%4 = 2 ∨ e%4 = 3 := by omega
  rcases t with t | t | t | t <;> rw [t] at h <;> simp at h <;> omega

theorem orderThree (k e : Nat) (d : (2 : Int)^(k+3) ∣ 3^e-1) :
    2^(k+1) ∣ e := by
  induction k generalizing e with
  | zero => exact (residues e).1 d
  | succ k ih =>
    have m : (16 : Int) ∣ 3^e-1 := lower (j := 4) (by omega) d
    have h := (residues e).2.1 m
    obtain ⟨a, ha⟩ : 2 ∣ e := by omega
    have ae : 2 ∣ a := by omega
    have f : (2 : Int)^(k+3+1) ∣ (3^a-1)*(3^a+1) := by
      rw [Int.sub_mul, Int.one_mul, Int.mul_add, Int.mul_one,
        show (3 : Int)^a*3^a+3^a-(3^a+1) = 3^a*3^a-1 by omega,
        ← Int.pow_add, show a+a = e by omega]
      exact d
    have g := ih a (cancelOneBit (k+3) ((residues a).2.2 ae) f)
    rw [Nat.pow_succ, Nat.mul_comm _ 2, ha]
    exact Nat.mul_dvd_mul_left _ g

private theorem powFour (i : Nat) : (4 : Int)^i = 2^(2*i) := by
  induction i with
  | zero => rfl
  | succ i ih =>
    rw [Int.pow_succ, ih, show 2*(i+1) = 2*i+2 by omega, Int.pow_add]
    rfl

theorem reverseStart {u v z : Int} {b : Nat}
    (step : v = 4*u+3^b*z) (rev : ¬ 4 ∣ z) : ¬ 4 ∣ v := by
  intro d
  apply rev
  have odd : ¬ (2 : Int) ∣ 3^b := by
    intro dv
    have q := Int.natAbs_dvd_natAbs.mpr dv
    rw [Int.natAbs_pow] at q
    have cop : Nat.Coprime 2 (3^b) :=
      (show Nat.Coprime 2 3 from by decide).pow_right b
    have f : 2 ∣ (1 : Nat) :=
      cop.dvd_of_dvd_mul_right (by rw [Nat.one_mul]; exact q)
    omega
  apply cancelOdd 2 odd
  rw [Int.mul_comm]
  change (4 : Int) ∣ 3^b*z
  omega

theorem forwardStart {u v z M N : Int}
    (step : v = 4*u+M*z) (div : 4 ∣ z) (nz : z ≠ 0)
    (small : -M ≤ 2*u ∧ 2*u ≤ M) (size : N ≤ 9*M) :
    2*N ≤ 9*v ∨ 2*N ≤ -(9*v) := by
  have pos : 0 ≤ M := by omega
  rcases (show 4 ≤ z ∨ z ≤ -4 by omega) with l | r
  · have := Int.mul_le_mul_of_nonneg_left l pos
    omega
  · have := Int.mul_le_mul_of_nonneg_left r pos
    omega

theorem zeroRun {d : Nat} {g : Nat → Int}
    (steps : ∀ i, i < d → g (i+1) = 4*g i) :
    g d = 4^d*g 0 := by
  induction d with
  | zero => simp
  | succ d ih =>
    rw [steps d (by omega), ih (fun i h => steps i (by omega)),
        Int.pow_succ, Int.mul_comm _ 4, Int.mul_assoc]

theorem gapPinned {l d : Nat} {G : Int} (low : ¬ 4 ∣ G)
    (hit : (4 : Int)^l ∣ 4^d*G) : l ≤ d := by
  apply Classical.byContradiction
  intro e
  have j : (4 : Int)^(d+1) ∣ 4^d*G := by
    apply Int.dvd_trans _ hit
    have t := Int.natCast_dvd_natCast.mpr (Nat.pow_dvd_pow 4 (show d+1 ≤ l by omega))
    simpa using t
  rw [Int.pow_succ] at j
  have nz : (4 : Int)^d ≠ 0 := by
    have p : 0 < (4 : Nat)^d := Nat.pow_pos (by decide)
    rw [show (4 : Int) = ((4 : Nat) : Int) by rfl, ← Int.natCast_pow]
    omega
  exact low (Int.dvd_of_mul_dvd_mul_left nz j)

/-- An H-transition block, with cumulative counts relative to the start. -/
def Block (H base : Nat) (counts : Nat → Nat) (z g : Nat → Int) : Prop :=
  ∀ i, i < H → g (i+1) = 4*g i + 3^(base+counts i)*z i

theorem compareBlock {H a e : Nat} {counts : Nat → Nat} {z g u : Nat → Int}
    (p : Block H a counts z g) (q : Block H (e+a) counts z u) :
    (4 : Int)^H ∣ 3^e*g H-u H := by
  induction H with
  | zero => simp
  | succ i ih =>
    have l := ih (fun j h => p j (by omega)) (fun j h => q j (by omega))
    have eq : (3 : Int)^e*g (i+1)-u (i+1) = 4*(3^e*g i-u i) := by
      rw [p i (by omega), q i (by omega), Nat.add_assoc e a, Int.pow_add 3 e,
          Int.mul_add, Int.mul_left_comm _ 4, Int.mul_assoc _ _ (z i),
          Int.mul_sub]
      omega
    rw [eq, Int.pow_succ, Int.mul_comm _ 4]
    exact Int.mul_dvd_mul_left 4 l

/-- The two candidate long runs add q₁ and q₂ ones to reach a common
terminal count. Matching observed blocks fix that count modulo 2^(2H-3). -/
theorem recoverCount {H a b q₁ q₂ : Nat} {counts : Nat → Nat} {z g u : Nat → Int}
    (length : 2 ≤ H) (p : Block H a counts z g) (q : Block H b counts z u)
    (endCount : a + q₁ = b + q₂) (ordered : q₂ ≤ q₁)
    (hit : g H = u H) (rev : ¬ 4 ∣ g H) :
    2^(2*H-3) ∣ q₁-q₂ := by
  let e := q₁-q₂
  have base : b = e+a := by unfold e; omega
  rw [base] at q
  have d := compareBlock p q
  rw [powFour, ← hit, show (3 : Int)^e*g H-g H = (3^e-1)*g H by
    rw [Int.sub_mul, Int.one_mul]] at d
  have odd : (2 : Int)^(2*H-1) ∣ 3^e-1 :=
    cancelOneBit _ rev (by rw [show 2*H-1+1 = 2*H by omega]; exact d)
  rw [show 2*H-3 = 2*H-4+1 by omega]
  apply orderThree (2*H-4) e
  rw [show 2*H-4+3 = 2*H-1 by omega]
  exact odd

/-- If the two lists at different frequencies match, their terminal
representatives give precisely the forbidden witness of RELATIVE §2. -/
theorem collision {H base a b : Nat} {counts : Nat → Nat} {z g u : Nat → Int}
    {h h' : Int} (p : Block H base counts z g) (q : Block H base counts z u)
    (pg : (3 : Int)^b ∣ 2^a*g H-h) (pu : (3 : Int)^b ∣ 2^a*u H-h')
    (sg : 2*(g H).natAbs ≤ 3^b) (su : 2*(u H).natAbs ≤ 3^b) :
    ∃ U : Int, 2^(a+2*H) ∣ U ∧ 3^b ∣ U-(h-h') ∧ U.natAbs ≤ 2^a*3^b := by
  have d := compareBlock (e := 0) p (by simpa using q)
  rw [Int.pow_zero, Int.one_mul, powFour] at d
  refine ⟨2^a*(g H-u H), ?_, ?_, ?_⟩
  · rw [Int.pow_add]
    exact Int.mul_dvd_mul_left _ d
  · rw [Int.mul_sub, show (2 : Int)^a*g H-2^a*u H-(h-h') =
                            (2^a*g H-h)-(2^a*u H-h') by omega]
    exact Int.dvd_sub pg pu
  · rw [Int.natAbs_mul, Int.natAbs_pow]
    have tri := Int.natAbs_sub_le (g H) (u H)
    exact Nat.mul_le_mul_left (2^a) (by omega)

#print axioms collision
#print axioms forwardStart
#print axioms reverseStart
#print axioms zeroRun
#print axioms gapPinned
#print axioms compareBlock
#print axioms recoverCount

end CarryScan
