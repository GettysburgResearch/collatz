import Std

/-!
Arithmetic for two uses of powers of three in FINITE_ENTROPY.
The signed shortcut map is used so that subtraction of offsets is exact.
No results about probability or entropy are assumed or proved in this file.
-/
namespace AdaptiveExponent

def step (x : Int) : Int :=
  if x % 2 = 0 then x / 2 else (3*x+1) / 2

def parities : Nat → Int → List Int
  | 0, _ => []
  | k+1, x => x % 2 :: parities k (step x)

theorem oddThree (k : Nat) : (3:Int)^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Int.pow_succ, Int.mul_emod, ih]; decide

theorem oddProduct {x y : Int} (hx : x % 2 = 1) (hy : y % 2 = 1) :
    (x*y)%2 = 1 := by
  rw [Int.mul_emod, hx, hy]; decide

private theorem cancelOdd (k : Nat) (a b : Int) (ha : a%2 = 1)
    (h : (2:Int)^k ∣ a*b) : (2:Int)^k ∣ b := by
  induction k generalizing b with
  | zero => simp
  | succ k ih =>
    rw [Int.pow_succ, Int.mul_comm _ 2] at h ⊢
    have hb : (2:Int) ∣ b := by
      have hd := Int.dvd_trans (Int.dvd_mul_right 2 ((2:Int)^k)) h
      have he := Int.emod_eq_zero_of_dvd hd
      rw [Int.mul_emod,ha] at he
      simp at he
      exact Int.dvd_of_emod_eq_zero he
    obtain ⟨c,rfl⟩ := hb
    rw [show a*(2*c)=2*(a*c) by grind] at h
    exact Int.mul_dvd_mul_left 2 (ih c (Int.dvd_of_mul_dvd_mul_left (by decide) h))

/-- Cancel an integer factor at the cost of a known bound on its valuation. -/
theorem lose (r k : Nat) (a b : Int) (ha : ¬ (2:Int)^r ∣ a)
    (h : (2:Int)^(r+k) ∣ a*b) : (2:Int)^k ∣ b := by
  induction r generalizing a with
  | zero => simp at ha
  | succ r ih =>
    by_cases even : (2:Int) ∣ a
    · obtain ⟨c,rfl⟩ := even
      have hc : ¬ (2:Int)^r ∣ c := by
        intro bad
        apply ha
        rw [Int.pow_succ, Int.mul_comm _ 2]
        exact Int.mul_dvd_mul_left 2 bad
      apply ih c hc
      rw [Nat.succ_add, Int.pow_succ, Int.mul_comm _ 2, Int.mul_assoc] at h
      exact Int.dvd_of_mul_dvd_mul_left (by decide) h
    · have odd : a%2 = 1 := by omega
      apply cancelOdd k a b odd
      apply Int.dvd_trans _ h
      rw [Int.pow_add]
      apply Int.dvd_mul_left

/-- The signed starting residue can be read from its exact parity tape. -/
theorem parityResidue (k : Nat) (x y : Int) (h : parities k x = parities k y) :
    (2:Int)^k ∣ x-y := by
  induction k generalizing x y with
  | zero => simp
  | succ k ih =>
    simp only [parities, List.cons.injEq] at h
    have hd := Int.mul_dvd_mul_left 2 (ih _ _ h.2)
    rw [Int.pow_succ, Int.mul_comm _ 2]
    by_cases hx : x%2=0
    · rw [show x-y=2*(step x-step y) by unfold step; split <;> split <;> omega]
      exact hd
    · rw [Int.mul_comm 2, ← Int.pow_succ]
      apply cancelOdd (k+1) 3 (x-y) (by decide)
      rw [Int.pow_succ, Int.mul_comm _ 2, Int.mul_sub,
        show 3*x-3*y=2*(step x-step y) by unfold step; split <;> split <;> omega]
      exact hd

/-- A half-period moves an odd exponent by exactly half the modulus.
    The first case is 3² = 1+8. -/
theorem exactLift (k : Nat) :
    ∃ u : Int, (3:Int)^(2^(k+1)) = 1+2^(k+3)*u ∧ u%2=1 := by
  induction k with
  | zero => exact ⟨1, by decide, by decide⟩
  | succ k ih =>
    obtain ⟨u,hu,odd⟩ := ih
    refine ⟨u+2^(k+2)*u*u, ?_, ?_⟩
    · rw [Nat.pow_succ 2 (k+1), Int.pow_mul, hu,
        show k.succ+3=k+3+1 by omega, Int.pow_succ 2 (k+3),
        Int.pow_succ 2 (k+2)]
      grind
    · rw [Int.pow_succ 2 (k+1)]
      have h : (2:Int)^(k+1)*2*u*u = 2*(2^(k+1)*u*u) := by grind
      rw [h, Int.add_mul_emod_self_left, odd]

theorem halfShift (k q : Nat) (x : Int) (odd : x%2=1) :
    (x*3^(q+2^(k+1))) % 2^(k+4) =
      (x*3^q+2^(k+3)) % 2^(k+4) := by
  obtain ⟨u,hu,ho⟩ := exactLift k
  have hv := oddProduct (oddProduct odd (oddThree q)) ho
  obtain ⟨v,hv'⟩ : ∃ v : Int, x*3^q*u=1+2*v := ⟨x*3^q*u/2, by omega⟩
  rw [Int.pow_add,hu, Int.pow_succ 2 (k+3)]
  have e : x*(3^q*(1+2^(k+3)*u)) =
      x*3^q+2^(k+3)+(2^(k+3)*2)*v := by
    calc
      _ = x*3^q+2^(k+3)*(x*3^q*u) := by grind
      _ = _ := by rw [hv']; grind
  rw [e,Int.add_mul_emod_self_left]

private theorem period (k t : Nat) :
    (2:Int)^(k+3) ∣ 3^(2^(k+1)*t)-1 := by
  obtain ⟨u,hu,_⟩ := exactLift k
  rw [Int.pow_mul,hu]
  induction t with
  | zero => simp
  | succ t ih =>
    rw [Int.pow_succ _ t]
    obtain ⟨a,ha⟩ := ih
    refine ⟨a + (1+2^(k+3)*u)^t*u, ?_⟩
    rw [Int.mul_add (2^(k+3)) a, ← ha]
    grind

private theorem orderAtOne (k t : Nat)
    (h : (2:Int)^(k+2) ∣ 3^t-1) : 2^k ∣ t := by
  induction k generalizing t with
  | zero => simp
  | succ k ih =>
    have small : (2:Int)^(k+2) ∣ 3^t-1 := by
      apply Int.dvd_trans _ h
      rw [show k.succ+2=k+2+1 by omega, Int.pow_succ 2 (k+2)]
      apply Int.dvd_mul_right
    obtain ⟨m,hm⟩ := ih t small
    rw [hm, Nat.pow_succ]
    apply Nat.mul_dvd_mul_left
    apply Classical.byContradiction
    intro bad
    have odd : m=2*(m/2)+1 := by omega
    have ht : t=2^(k+1)*(m/2)+2^k := by
      calc
        _ = 2^k*(2*(m/2)+1) := by rw [← odd,hm]
        _ = _ := by rw [Nat.pow_succ]; grind
    have hd := Int.dvd_mul_of_dvd_left (c := (3:Int)^(2^k)) (period k (m/2))
    rw [ht,Int.pow_add 3] at h
    have diff := Int.dvd_sub h hd
    rw [show ((3:Int)^(2^(k+1)*(m/2))*3^(2^k)-1) -
        (3^(2^(k+1)*(m/2))-1)*3^(2^k) = 3^(2^k)-1 by grind] at diff
    cases k with
    | zero => exact (by decide : ¬ (2:Int)^3 ∣ 3^(2^0)-1) diff
    | succ j =>
      obtain ⟨u,hu,ho⟩ := exactLift j
      rw [hu, show (1:Int)+2^(j+3)*u-1=2^(j+3)*u by omega,show j.succ.succ+2=j+3+1 by omega,
        Int.pow_succ 2 (j+3)] at diff
      have dv := Int.dvd_of_mul_dvd_mul_left
        (by have hp : (0:Int)<2^(j+3) := Int.pow_pos (by decide); omega) diff
      omega

theorem exponentResidue (k q r : Nat)
    (h : (2:Int)^(k+2) ∣ 3^q-3^r) : q%2^k=r%2^k := by
  have ordered : ∀ a b : Nat, b≤a → (2:Int)^(k+2) ∣ 3^a-3^b →
      a%2^k=b%2^k := by
    intro a b le hd
    obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le le
    rw [Int.pow_add 3, show (3:Int)^b*3^u-3^b=3^b*(3^u-1) by grind] at hd
    obtain ⟨v,hv⟩ := orderAtOne k u (cancelOdd _ _ _ (oddThree _) hd)
    rw [hv,Nat.add_mul_mod_self_left]
  rcases Nat.le_total r q with hle|hle
  · exact ordered q r hle h
  · have hn := Int.dvd_neg.mpr h
    rw [Int.neg_sub] at hn
    exact (ordered r q hle hn).symm

/-- Two distinct short inputs with the same pair of observed parity tapes
    determine the exponent up to the advertised loss, even for different
    initial affine offsets. -/
theorem recover (k r q q' : Nat) (a x x' c c' : Int)
    (different : ¬ (2:Int)^r ∣ a*(x'-x))
    (first : parities (r+(k+2)) (a*3^q*x+c) = parities (r+(k+2)) (a*3^q'*x+c'))
    (second : parities (r+(k+2)) (a*3^q*x'+c) = parities (r+(k+2)) (a*3^q'*x'+c')) :
    q%2^k=q'%2^k := by
  have hd := Int.dvd_sub (parityResidue _ _ _ second) (parityResidue _ _ _ first)
  rw [show (a*3^q*x'+c-(a*3^q'*x'+c'))-(a*3^q*x+c-(a*3^q'*x+c')) =
            a*(x'-x)*(3^q-3^q') by grind] at hd
  exact exponentResidue k q q' (lose _ _ _ _ different hd)


/-- Complete exponent periods annihilate any integer-valued test which
    flips sign under translation by half the modulus. This includes the
    difference of the indicators of any two antipodal residues. -/
theorem zeroPeriod (k s : Nat) (x : Int) (odd : x%2 = 1) (χ : Int → Int)
    (flip : ∀ y : Int, χ ((y+2^(k+3))%2^(k+4)) = -χ (y%2^(k+4))) :
    ((List.range' s (2^(k+2))).map (fun q => χ ((x*3^q)%2^(k+4)))).sum = 0 := by
  let g (q : Nat) := χ ((x*3^q)%2^(k+4))
  have aux (n j : Nat) :
      ((List.range' j n).map g).sum +
      ((List.range' (j+2^(k+1)) n).map g).sum = 0 := by
    induction n generalizing j with
    | zero => simp
    | succ n ih =>
      have hp : g (j+2^(k+1)) = -g j := by
        simp only [g,halfShift k j x odd,flip]
      simp only [List.range'_succ]
      simp only [List.map_cons, List.sum_cons, hp]
      rw [show j+2^(k+1)+1=j+1+2^(k+1) by omega]
      have h := ih (j+1)
      omega
  rw [Nat.pow_succ 2 (k+1), Nat.mul_two, ← List.range'_append_1,
    List.map_append, List.sum_append]
  exact aux _ s

end AdaptiveExponent

#print axioms AdaptiveExponent.recover
#print axioms AdaptiveExponent.halfShift
#print axioms AdaptiveExponent.zeroPeriod
