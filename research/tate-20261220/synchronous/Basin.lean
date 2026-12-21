import synchronous.Existence

/-! Comparison with the two phases of the trivial cycle. -/
open IncomingClock
namespace Synchronous

def Converges (x : ℕ) := ∃ t, E t x = 1
def Collatz := ∀ x, 0 < x → Converges x

theorem t1 : T 1 = 2 := rfl
theorem t2 : T 2 = 1 := rfl

theorem evenStep (a n : ℕ) :
    E (n+1) (2*a) = E n a ∧ L (n+1) (2*a) = 2*L n a := by
  have e : T (2*a) = a := by unfold T; split <;> omega
  simp only [L,E,Q,e,show 2*a%2 = 0 by omega, zero_add]
  exact ⟨True.intro,by ring⟩

theorem oddStep {z : ℕ} (ho : z%2 = 1) (n : ℕ) :
    L (n+1) z = 3^(Q n (T z))*(3*z) ∧
    2*L n (T z) = L (n+1) z + 3^Q n (T z) := by
  have e : 2*T z = 3*z+1 := by unfold T; split <;> omega
  unfold L
  rw [Q,ho,pow_add,pow_one]
  constructor
  · ring
  · rw [Nat.mul_left_comm 2, e]; ring

theorem growth {x : ℕ} (hx : 2 < x) (n : ℕ) :
    9*L n (T x) ≤ 5*L (n+1) x := by
  rcases show x%2 = 0 ∨ x%2 = 1 by omega with h|h
  · obtain ⟨a,rfl⟩ : ∃ a, x = 2*a := ⟨x/2,by omega⟩
    rw [(evenStep a n).2, show T (2*a) = a by unfold T; split <;> omega]
    omega
  · have a := (oddStep h n).2
    have b : 9*3^Q n (T x) ≤ L (n+1) x := by
      rw [(oddStep h n).1,Nat.mul_comm 9]
      exact Nat.mul_le_mul_left _ (by omega)
    omega

theorem phase (n : ℕ) : E n 1 ≠ E n 2 := by
  induction n with
  | zero => decide
  | succ n ih => rw [E,E,t1,t2]; exact Ne.symm ih

theorem cycleGap (n : ℕ) :
    (∀ x, 0 < x → E n x = E n 1 → x = 1 ∨ 4*L n 1 ≤ 3*L n x) ∧
    (∀ x, 0 < x → E n x = E n 2 → x = 2 ∨ 6*L n 2 ≤ 5*L n x) := by
  induction n with
  | zero => exact ⟨fun _ _ e => Or.inl e,fun _ _ e => Or.inl e⟩
  | succ n ih =>
    have l1 : 2*L (n+1) 1 = 3*L n 2 := by
      rw [(oddStep (z:=1) rfl n).1,t1,L]
      ring
    have l2 : L (n+1) 2 = 2*L n 1 := (evenStep 1 n).2
    constructor
    · intro x hx h
      by_cases u : x = 1
      · exact Or.inl u
      have h2 : x ≠ 2 := fun he => phase _ (h.symm.trans (by rw [he]))
      have g := growth (x:=x) (by omega) n
      rw [E,E,t1] at h
      rcases ih.2 (T x) (epos 1 hx) h with e|e
      · have xx : x = 4 := by unfold T at e; split at e <;> omega
        have a : L (n+1) x = 2*L n 2 := by rw [xx]; exact (evenStep 2 n).2
        omega
      · omega
    · intro x hx h
      by_cases u : x = 2
      · exact Or.inl u
      have h1 : x ≠ 1 := fun he => phase _ ((show E (n+1) 1 = E (n+1) x by rw [he]).trans h)
      have g := growth (x:=x) (by omega) n
      rw [E,E,t2] at h
      rcases ih.1 (T x) (epos 1 hx) h with e|e
      · unfold T at e; split at e <;> omega
      · omega

theorem trivial : Permanent 1 ∧ Permanent 2 := by
  constructor
  · intro n
    refine ⟨by decide,?_⟩
    intro z hz he
    rcases (cycleGap n).1 z (by omega) he with h|h
    · rw [h]
    · omega
  · intro n
    refine ⟨by decide,?_⟩
    intro z hz he
    rcases (cycleGap n).2 z (by omega) he with h|h
    · rw [h]
    · omega

theorem cycleAt (n : ℕ) : E n 1 = 1 ∨ E n 2 = 1 := by
  induction n with
  | zero => exact Or.inl rfl
  | succ n ih => rw [E,E,t1,t2]; exact ih.symm

theorem basin {x : ℕ} (hx : Permanent x) (h : Converges x) : x = 1 ∨ x = 2 := by
  obtain ⟨t,ht⟩ := h
  rcases cycleAt t with e|e
  · exact Or.inl (uniqueWin (hx t) (trivial.1 t) (ht.trans e.symm))
  · exact Or.inr (uniqueWin (hx t) (trivial.2 t) (ht.trans e.symm))

theorem eventuallyUnit (x : ℕ) (hx : 0 < x) : ∃ i, E i x % 3 ≠ 0 := by
  obtain ⟨i,hi⟩ := seesOdd x hx
  refine ⟨i+1,?_⟩
  rw [(splitClock i 1 x).1,E,E]
  unfold T
  split <;> omega

theorem carryConvergence {x y t : ℕ} (e : E t x = E t y) (h : Converges y) : Converges x := by
  obtain ⟨k,hk⟩ := h
  refine ⟨k+t*2,?_⟩
  rw [extendMeet e (show t ≤ k+t*2 by omega), (splitClock _ _ _).1,hk]
  exact ret (x:=1) (p:=2) rfl t

theorem reduction : Collatz ↔ ∀ x, Permanent x → x = 1 ∨ x = 2 := by
  constructor
  · intro h x hx
    have hp := (hx 0).1
    exact basin hx (h x (by omega))
  · intro h x hx
    obtain ⟨i,hi⟩ := eventuallyUnit x hx
    obtain ⟨y,t,hy,ey⟩ := existsPermanent hi
    have yc : Converges y := by
      rcases h y hy with e|e
      · exact ⟨0,e⟩
      · exact ⟨1,by rw [e]; rfl⟩
    obtain ⟨k,hk⟩ := carryConvergence ey.symm yc
    exact ⟨i+k,by rw [(splitClock i k x).1,hk]⟩

#print axioms reduction
end Synchronous
