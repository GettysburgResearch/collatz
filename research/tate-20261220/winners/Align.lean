import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! Test for strict loss of an inverse intercept, with both paths on the
same raw clock. No probability or infinite-time claim is used. -/
namespace IncomingClock

def T (x : ℕ) := if x%2 = 0 then x/2 else (3*x+1)/2
def E : ℕ → ℕ → ℕ
  | 0, x => x
  | t+1, x => E t (T x)
def Q : ℕ → ℕ → ℕ
  | 0, _ => 0
  | t+1, x => x%2 + Q t (T x)

theorem splitClock (t u x : ℕ) :
    E (t+u) x = E u (E t x) ∧ Q (t+u) x = Q t x + Q u (E t x) := by
  induction t generalizing x with
  | zero => simp [E, Q]
  | succ t ih =>
    rw [Nat.succ_add, E, E, Q, Q, (ih (T x)).1, (ih (T x)).2, Nat.add_assoc]
    exact ⟨rfl, rfl⟩

theorem evenClock (k x : ℕ) :
    E k (2^k*x) = x ∧ Q k (2^k*x) = 0 := by
  induction k with
  | zero => simp [E, Q]
  | succ k ih =>
    rw [pow_succ', Nat.mul_assoc, E, Q, show T (2*(2^k*x)) = 2^k*x by unfold T; split <;> omega]
    simp [ih.1, ih.2]

theorem unitOut (k x : ℕ) (hx : x%3 ≠ 0) : (E k x)%3 ≠ 0 := by
  induction k generalizing x with
  | zero => exact hx
  | succ k ih =>
    rw [E]
    apply ih
    unfold T
    split <;> omega

theorem below (k x z : ℕ) (h : z < 2^k*x) : E k z < 3^(Q k z)*x := by
  induction k generalizing x z with
  | zero => simpa [E, Q] using h
  | succ k ih =>
    rw [pow_succ', Nat.mul_assoc] at h
    rw [E, Q, Nat.add_comm, pow_add, Nat.mul_assoc]
    apply ih
    have he : z%2 = 0 ∨ z%2 = 1 := by omega
    rcases he with he | he
    · simp only [he, pow_zero, Nat.one_mul, T, if_pos]
      omega
    · rw [he, pow_one, Nat.mul_left_comm]
      unfold T
      split <;> omega

theorem linear (k z : ℕ) : 3^(Q k z)*z ≤ 2^k*E k z := by
  induction k generalizing z with
  | zero => simp [E, Q]
  | succ k ih =>
    rw [E, Q, Nat.add_comm, pow_add, pow_succ', Nat.mul_assoc, Nat.mul_assoc]
    have a : 3^(z%2)*z ≤ 2*T z := by
      have he : z%2 = 0 ∨ z%2 = 1 := by omega
      rcases he with he | he <;> rw [he] <;> simp only [pow_zero, pow_one, T] <;> split <;> omega
    exact (Nat.mul_le_mul_left _ a).trans (by
      rw [Nat.mul_left_comm]
      exact Nat.mul_le_mul_left 2 (ih (T z)))

theorem predOne (w : ℕ) (hw : w%3 ≠ 0) :
    ∃ b z : ℕ, b ≤ 4 ∧ z%3 ≠ 0 ∧ z%2 = 1 ∧ E b z = w ∧ Q b z = 1 := by
  have h : ∃ a : ℕ, a ≤ 3 ∧ (2*(2^a*w)-1)/3%3 ≠ 0 ∧
      (2*(2^a*w)-1)/3%2 = 1 ∧ 3*((2*(2^a*w)-1)/3)+1 = 2*(2^a*w) := by
    have hc : w%9=1 ∨ w%9=2 ∨ w%9=4 ∨ w%9=5 ∨ w%9=7 ∨ w%9=8 := by omega
    rcases hc with h|h|h|h|h|h
    · exact ⟨1, by simp only [Nat.pow_succ, pow_zero]; omega⟩
    · exact ⟨0, by simp only [pow_zero]; omega⟩
    · exact ⟨1, by simp only [Nat.pow_succ, pow_zero]; omega⟩
    · exact ⟨2, by simp only [Nat.pow_succ, pow_zero]; omega⟩
    · exact ⟨3, by simp only [Nat.pow_succ, pow_zero]; omega⟩
    · exact ⟨0, by simp only [pow_zero]; omega⟩
  obtain ⟨a, ha, hu, ho, he⟩ := h
  let z := (2*(2^a*w)-1)/3
  have ht : T z = 2^a*w := by
    change z%2 = 1 at ho
    change 3*z+1 = 2*(2^a*w) at he
    unfold T
    split <;> omega
  refine ⟨a+1,z,by omega,hu,ho,?_,?_⟩
  · rw [E, ht, (evenClock a w).1]
  · rw [Q, ht, (evenClock a w).2, Nat.add_zero]
    exact ho

theorem prepend (j w : ℕ) (hw : w%3 ≠ 0) :
    ∃ k z : ℕ, k ≤ 4*j ∧ z%3 ≠ 0 ∧ (0 < j → z%2 = 1) ∧ E k z = w ∧ Q k z = j := by
  induction j generalizing w with
  | zero =>
    exact ⟨0,w,by omega,hw,by omega,rfl,rfl⟩
  | succ j ih =>
    obtain ⟨b,u,hb,hu,hou,he,hq⟩ := predOne w hw
    obtain ⟨k,z,hk,hz,ho,hez,hqz⟩ := ih u hu
    refine ⟨k+b,z,by omega,hz,?_,?_,?_⟩
    · intro _
      by_cases h : 0 < j
      · exact ho h
      · have hk0 : k = 0 := by omega
        rw [hk0, E] at hez
        exact hez.symm ▸ hou
    · rw [(splitClock _ _ _).1, hez, he]
    · rw [(splitClock _ _ _).2, hqz, hez, hq]

theorem strip (A w : ℕ) (hw : w%3 ≠ 0) (hp : 0 < Q A w) :
    ∃ B z : ℕ, z%3 ≠ 0 ∧ z%2 = 1 ∧ E B z = E A w ∧ Q B z = Q A w ∧
       2^A*z = 2^B*w := by
  induction A generalizing w with
  | zero => simp [Q] at hp
  | succ a ih =>
    by_cases h : w%2 = 0
    · rw [Q, h, Nat.zero_add] at hp
      have hw' : (T w)%3 ≠ 0 := unitOut 1 w hw
      obtain ⟨b,z,hz,ho,he,hq,hh⟩ := ih (T w) hw' hp
      refine ⟨b,z,hz,ho,he,?_,?_⟩
      · rw [Q, h, Nat.zero_add, hq]
      · rw [pow_succ', Nat.mul_assoc, hh, Nat.mul_left_comm]
        have e : 2*T w = w := by simp only [T, h, if_true]; omega
        rw [e]
    · exact ⟨a+1,w,hw,by omega,rfl,rfl,rfl⟩

def loses (x A : ℕ) : Prop :=
  ∃ B z : ℕ, z%3 ≠ 0 ∧ z%2 = 1 ∧ E B z = E A x ∧ Q B z = Q A x ∧
    2^A*z < 2^B*x

def collision (x A : ℕ) : Prop :=
  ∃ w j : ℕ, w%3 ≠ 0 ∧ E A w = E A x ∧ j + Q A w = Q A x ∧ w < 3^j*x

theorem aligned (x A : ℕ) (hp : 0 < Q A x) :
    loses x A ↔ collision x A := by
  have powPos : 0 < 2^A := Nat.pow_pos (by omega)
  constructor
  · rintro ⟨B,z,hz,_,he,hq,hs⟩
    rcases Nat.le_total A B with h|h
    · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
      rw [Nat.add_comm] at hk
      subst B
      rw [pow_add, Nat.mul_comm (2^k), Nat.mul_assoc] at hs
      rw [(splitClock _ _ _).1] at he
      rw [(splitClock _ _ _).2] at hq
      exact ⟨E k z, Q k z, unitOut k z hz, he, hq,
        below k x z (Nat.lt_of_mul_lt_mul_left hs)⟩
    · obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le h
      rw [Nat.add_comm] at hk
      subst A
      rw [pow_add, Nat.mul_comm (2^k), Nat.mul_assoc] at hs
      refine ⟨2^k*z,0,?_,?_,?_,?_⟩
      · intro hc
        have hd : ∀ i : ℕ, 2^i*z%3 ≠ 0 := by
          intro i
          induction i with
          | zero => simpa using hz
          | succ i ih => rw [pow_succ', Nat.mul_assoc]; omega
        exact hd k hc
      · rw [(splitClock k B _).1, (evenClock k z).1, he]
      · rw [(splitClock k B (2^k*z)).2, (evenClock k z).1, (evenClock k z).2,
          Nat.zero_add, Nat.zero_add, hq]
      · rw [pow_zero, Nat.one_mul]
        exact Nat.lt_of_mul_lt_mul_left hs
  · rintro ⟨w,j,hw,he,hq,hs⟩
    by_cases h : j = 0
    · subst j
      rw [Nat.zero_add] at hq
      rw [pow_zero, Nat.one_mul] at hs
      obtain ⟨b,z,hz,ho,het,hqt,hh⟩ := strip A w hw (by omega)
      refine ⟨b,z,hz,ho,het.trans he,hqt.trans hq,?_⟩
      rw [hh]
      exact Nat.mul_lt_mul_of_pos_left hs (Nat.pow_pos (by omega))
    · obtain ⟨k,z,_,hz,ho,hez,hqz⟩ := prepend j w hw
      refine ⟨k+A,z,hz,ho (by omega),?_,?_,?_⟩
      · rw [(splitClock k A z).1, hez, he]
      · rw [(splitClock k A z).2, hqz, hez, hq]
      · have bound := linear k z
        rw [hqz, hez] at bound
        have s := bound.trans_lt (Nat.mul_lt_mul_of_pos_left hs (Nat.pow_pos (by omega)))
        rw [Nat.mul_left_comm (2^k)] at s
        rw [pow_add, Nat.mul_comm (2^k), Nat.mul_assoc]
        exact Nat.mul_lt_mul_of_pos_left (Nat.lt_of_mul_lt_mul_left s) powPos

#print axioms aligned
end IncomingClock
