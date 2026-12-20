import synchronous.Packing

/-! Finite path scores and the gain from the inhomogeneous term. -/
open IncomingClock Finset
namespace Synchronous

def L (n x : ℕ) := 3^Q n x * x

def Wins (n x : ℕ) : Prop :=
  x%3 ≠ 0 ∧ ∀ z : ℕ, z%3 ≠ 0 → E n z = E n x → L n x ≤ L n z

def Permanent (x : ℕ) : Prop := ∀ n, Wins n x

theorem lpos {x : ℕ} (n : ℕ) (hx : 0 < x) : 0 < L n x := by
  unfold L
  positivity

theorem epos {x : ℕ} (n : ℕ) (hx : 0 < x) : 0 < E n x := by
  induction n generalizing x with
  | zero => exact hx
  | succ n ih =>
    rw [E]
    apply ih
    unfold T
    split <;> omega

theorem extendMeet {a b t : ℕ} (h : E t a = E t b) {n : ℕ} (hn : t ≤ n) :
    E n a = E n b := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [(splitClock t u a).1,(splitClock t u b).1,h]

theorem extendLt {a b t : ℕ} (h : E t a = E t b) (lt : L t a < L t b)
    {n : ℕ} (hn : t ≤ n) : L n a < L n b := by
  obtain ⟨u,rfl⟩ := Nat.exists_eq_add_of_le hn
  unfold L at *
  rw [(splitClock t u a).2,(splitClock t u b).2, h, add_comm (Q t a), add_comm (Q t b),
    pow_add, pow_add, Nat.mul_assoc, Nat.mul_assoc]
  exact Nat.mul_lt_mul_of_pos_left lt (by positivity)

theorem scoreUnique {a b t u : ℕ} (ha : a%3 ≠ 0) (hb : b%3 ≠ 0)
    (eq : L t a = L u b) : a = b := by
  have aux (x y p q : ℕ) (hp : p ≤ q) (hx : x%3 ≠ 0)
      (h : 3^p*x = 3^q*y) : x = y := by
    obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le hp
    rw [pow_add, Nat.mul_assoc] at h
    have e := Nat.eq_of_mul_eq_mul_left (by positivity) h
    cases j with
    | zero => simpa using e
    | succ j => rw [pow_succ',Nat.mul_assoc] at e; omega
  rcases le_total (Q t a) (Q u b) with h|h
  · exact aux _ _ _ _ h ha eq
  · exact (aux _ _ _ _ h hb eq.symm).symm

theorem uniqueWin {a b t : ℕ} (ha : Wins t a) (hb : Wins t b)
    (h : E t a = E t b) : a = b :=
  scoreUnique ha.1 hb.1 (le_antisymm (ha.2 b hb.1 h.symm) (hb.2 a ha.1 h))

noncomputable def phi (x : ℕ) : ℝ :=
    Real.log ((2 * (T x : ℝ)) / (3^(x%2) * (x:ℝ)))

noncomputable def gain (n y : ℕ) : ℝ := ∑ i ∈ range n, phi (E i y)

theorem phiEven (x : ℕ) (he : x%2 = 0) : phi x = 0 := by
  by_cases hx : x = 0
  · simp [phi,hx]
  have heq : 2*(T x:ℝ) = (x:ℝ) := by
    exact_mod_cast show 2*T x = x by unfold T; rw [if_pos he]; omega
  unfold phi
  rw [heq,he,pow_zero,one_mul,div_self (by exact_mod_cast hx), Real.log_one]

theorem phiOdd (x : ℕ) (ho : x%2 = 1) :
    phi x = Real.log (1+1/(3*(x:ℝ))) := by
  have h : 0 < x := by omega
  have heq : 2*(T x:ℝ) = 3*(x:ℝ)+1 := by
    exact_mod_cast show 2*T x = 3*x+1 by unfold T; split <;> omega
  unfold phi
  rw [heq,ho,pow_one,add_div,div_self (by positivity)]

theorem phiPos (x : ℕ) (ho : x%2 = 1) : 0 < phi x := by
  have h : 0 < x := by omega
  rw [phiOdd x ho]
  exact Real.log_pos (by have : 0 < 1/(3*(x:ℝ)) := by positivity
                         linarith)

theorem phiNonneg (x : ℕ) : 0 ≤ phi x := by
  rcases show x%2 = 0 ∨ x%2 = 1 by omega with h|h
  · rw [phiEven x h]
  · exact (phiPos x h).le

theorem phiBound (x : ℕ) : phi x ≤ (1:ℝ)/x := by
  rcases show x%2 = 0 ∨ x%2 = 1 by omega with h|h
  · rw [phiEven x h]
    positivity
  · have hp : 0 < x := by omega
    rw [phiOdd x h]
    refine (Real.log_le_sub_one_of_pos (by positivity)).trans ?_
    rw [add_sub_cancel_left]
    exact one_div_le_one_div_of_le (by positivity) (by linarith [(Nat.cast_nonneg (α:=ℝ) x)])

theorem gainFormula (n x : ℕ) (hx : 0 < x) :
    gain n x = n * Real.log 2 + Real.log (E n x) - Real.log (L n x) := by
  induction n with
  | zero => simp [gain, E, L, Q]
  | succ n ih =>
    have he := epos n hx
    have ht : 0 < T (E n x) := epos 1 he
    have hl := lpos n hx
    have hs : L (n+1) x = 3^((E n x)%2) * L n x := by
      unfold L
      rw [(splitClock n 1 x).2]
      simp only [Q, add_zero]
      rw [Nat.add_comm,pow_add,Nat.mul_assoc]
    have es : E (n+1) x = T (E n x) := (splitClock n 1 x).1
    rw [gain,sum_range_succ, ← gain, ih, phi, hs, es, Nat.cast_succ, Nat.cast_mul, Nat.cast_pow,
      Nat.cast_ofNat, Real.log_div (by positivity) (by positivity),
      Real.log_mul (by norm_num) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_mul (by positivity) (by positivity)]
    ring

theorem gainBeats {x y n : ℕ} (hx : 0 < x) (hy : 0 < y)
    (h : E n y = E n x) (lt : L n y < L n x) : gain n x < gain n y := by
  rw [gainFormula n x hx, gainFormula n y hy, h]
  have a := Real.log_lt_log (x := (L n y:ℝ)) (y := (L n x:ℝ))
      (by exact_mod_cast lpos n hy) (by exact_mod_cast lt)
  linarith

theorem gainMono (x : ℕ) {m n : ℕ} (h : m ≤ n) : gain m x ≤ gain n x :=
  sum_le_sum_of_subset_of_nonneg (range_mono h) (fun _ _ _ => phiNonneg _)

theorem gainOne (x : ℕ) : gain 1 x = phi x := by simp [gain,E]

theorem gainTail (y n m : ℕ) (hy : Simple y n) (h : ∀ i < n, 32^m ≤ E i y) :
    gain n y ≤ 6000*r^m := by
  refine le_trans ?_ (tailBound y n m hy)
  unfold gain tail
  refine sum_le_sum fun i hi => ?_
  rw [if_pos (h i (mem_range.mp hi))]
  exact phiBound _

theorem gainBound (y n : ℕ) (hp : 0 < y) (hy : Simple y n) :
    gain n y ≤ 6000 := by
  have a := gainTail y n 0 hy (fun i _ => by simpa using epos i hp)
  simpa using a

end Synchronous
