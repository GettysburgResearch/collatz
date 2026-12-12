import Window

/-!
Finite high-path arguments for PRESSURE.md §§5–6. The coalescence
statements keep both paths above an arbitrary floor. The bound for
equal dates and odd counts uses only inequalities in natural numbers.
-/

namespace OrdinaryMinima

open OrdinaryWindow

theorem append (a b x : ℕ) : run (a+b) x = run b (run a x) := by
  induction a generalizing x with
  | zero => simp [run]
  | succ a ih => simp only [Nat.succ_add, run, ih]

theorem grade_append (a b x : ℕ) :
    grade (a+b) x = grade a x + grade b (run a x) := by
  induction a generalizing x with
  | zero => simp [grade, run]
  | succ a ih =>
    simp only [Nat.succ_add, grade, run, ih]
    omega

theorem run_pos (i : ℕ) {x : ℕ} (hx : 0 < x) : 0 < run i x := by
  induction i generalizing x with
  | zero => exact hx
  | succ i ih =>
    apply ih
    unfold step
    split <;> omega

def Above (u i x : ℕ) : Prop := ∀ k ≤ i, u ≤ run k x

def Meet (u x y i j : ℕ) : Prop :=
  Above u i x ∧ Above u j y ∧ run i x = run j y

/-- A least meeting partner bounds every state on both witnessing paths. -/
theorem least_barrier {x y i j G : ℕ} (hx : 0 < x) (hy : 0 < y)
    (hi : i ≤ G) (hj : j ≤ G) (he : run i x = run j y)
    (hmin : ∀ z, 0 < z → ∀ a ≤ G, ∀ b ≤ G, run a x = run b z → y ≤ z) :
    Meet y x y i j := by
  refine ⟨?_, ?_, he⟩
  · intro k hk
    exact hmin _ (run_pos k hx) k (by omega) 0 (by omega) rfl
  · intro k hk
    apply hmin _ (run_pos k hy) i hi (j-k) (by omega)
    rw [← append, Nat.add_sub_of_le hk, he]

theorem meet_symm {u x y i j : ℕ} (h : Meet u x y i j) :
    Meet u y x j i := ⟨h.2.1, h.1, h.2.2.symm⟩

theorem extend {u x y i j k : ℕ} (h : Meet u x y i j)
    (hy : Above u k y) (hlt : j ≤ k) :
    Meet u x y (i+(k-j)) k := by
  refine ⟨?_, hy, ?_⟩
  · intro a ha
    by_cases hm : a ≤ i
    · exact h.1 a hm
    · rw [← Nat.add_sub_of_le (by omega : i ≤ a), append,
          h.2.2, ← append]
      exact hy _ (by omega)
  · rw [append, h.2.2, ← append, Nat.add_sub_of_le hlt]

theorem compose {u x y z i j k l : ℕ} (h : Meet u x y i j)
    (h' : Meet u y z k l) :
    ∃ a b, a+b ≤ i+j+k+l ∧ Meet u x z a b := by
  rcases le_total j k with hjk | hkj
  · have m := extend h h'.1 hjk
    exact ⟨_, l, show i+(k-j)+l ≤ i+j+k+l by omega,
      m.1, h'.2.1, m.2.2.trans h'.2.2⟩
  · have m := extend (meet_symm h') h.2.1 hkj
    exact ⟨i, _, show i+(l+(j-k)) ≤ i+j+k+l by omega,
      h.1, m.1, h.2.2.trans m.2.2.symm⟩

inductive Chain (u : ℕ) : ℕ → ℕ → ℕ → Prop
  | edge {x y i j : ℕ} (h : Meet u x y i j) : Chain u x y (i+j)
  | link {x y z a b : ℕ} (h : Chain u x y a) (h' : Chain u y z b) :
      Chain u x z (a+b)

theorem compress {u x y c : ℕ} (h : Chain u x y c) :
    ∃ i j, i+j ≤ c ∧ Meet u x y i j := by
  induction h with
  | edge h => exact ⟨_, _, le_rfl, h⟩
  | link _ _ ih ih' =>
    obtain ⟨i,j,hij,e⟩ := ih
    obtain ⟨k,l,hkl,e'⟩ := ih'
    obtain ⟨a,b,hab,m⟩ := compose e e'
    exact ⟨a,b,by omega,m⟩

def Sync (u t x y : ℕ) : Prop :=
  Meet u x y t t ∧ grade t x = grade t y

theorem sync_extend {u x y t s : ℕ} (h : Sync u t x y)
    (hy : Above u s y) (hle : t ≤ s) : Sync u s x y := by
  constructor
  · simpa only [Nat.add_sub_of_le hle] using extend h.1 hy hle
  · have h' : grade (t+(s-t)) x = grade (t+(s-t)) y := by
      rw [grade_append, grade_append, h.2, h.1.2.2]
    rwa [Nat.add_sub_of_le hle] at h'

theorem sync_symm {u x y t : ℕ} (h : Sync u t x y) :
    Sync u t y x := ⟨meet_symm h.1, h.2.symm⟩

theorem sync_trans {u t s x y z : ℕ} (h : Sync u t x y)
    (h' : Sync u s y z) : Sync u (max t s) x z := by
  rcases le_total t s with hle | hle
  · rw [max_eq_right hle]
    have m := sync_extend h h'.1.1 hle
    exact ⟨⟨m.1.1, h'.1.2.1, m.1.2.2.trans h'.1.2.2⟩, m.2.trans h'.2⟩
  · rw [max_eq_left hle]
    have m := sync_symm (sync_extend (sync_symm h') h.1.2.1 hle)
    exact ⟨⟨h.1.1, m.1.2.1, h.1.2.2.trans m.1.2.2⟩, h.2.trans m.2⟩

inductive SyncChain (u G : ℕ) : ℕ → ℕ → Prop
  | edge {x y t : ℕ} (ht : t ≤ G) (h : Sync u t x y) : SyncChain u G x y
  | link {x y z : ℕ} (h : SyncChain u G x y) (h' : SyncChain u G y z) :
      SyncChain u G x z

theorem sync_compress {u G x y : ℕ} (h : SyncChain u G x y) :
    ∃ t ≤ G, Sync u t x y := by
  induction h with
  | edge ht h => exact ⟨_, ht, h⟩
  | link _ _ ih ih' =>
    obtain ⟨t,ht,e⟩ := ih
    obtain ⟨s,hs,e'⟩ := ih'
    exact ⟨max t s, max_le ht hs, sync_trans e e'⟩

private theorem step_eq (x : ℕ) :
    2 * step x = 3^(x%2)*x + x%2 := by
  rcases show x%2 = 0 ∨ x%2 = 1 by omega with h | h <;>
    simp [step, h] <;> omega

private theorem next_bound {A Q B u K r n : ℕ}
    (ha : A ≤ Q) (hc : 3*u*Q ≤ 3*u*A + n*Q)
    (hk : 3*r ≤ K) (hu : B*u ≤ Q) :
    K*A ≤ K*Q + B*r ∧
    3*u*(K*Q + B*r) ≤ 3*u*(K*A) + (n+1)*(K*Q + B*r) := by
  have hscaled := Nat.mul_le_mul_left K hc
  have hcorr := Nat.mul_le_mul hk hu
  have hmono : n*(K*Q) ≤ n*(K*Q+B*r) :=
    Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
  constructor
  · exact (Nat.mul_le_mul_left _ ha).trans (Nat.le_add_right _ _)
  · nlinarith only [hscaled, hcorr, hmono]

/-- Polynomial bounds for the cumulative deviation from the real slope. -/
theorem high_bound {u n x : ℕ} (h : Above u n x) :
    3^(grade n x)*x ≤ 2^n * run n x ∧
    3*u*(2^n * run n x) ≤
      3*u*(3^(grade n x)*x) + n*(2^n * run n x) := by
  induction n with
  | zero => simp [run, grade]
  | succ n ih =>
    have prev := ih (fun i hi => h i (by omega))
    have hk : 3*(run n x % 2) ≤ 3^(run n x % 2) := by
      rcases show run n x % 2 = 0 ∨ run n x % 2 = 1 by omega with e | e <;>
        simp [e]
    have hu := Nat.mul_le_mul_left (2^n) (h n (by omega))
    have e₁ : 3^(grade (n+1) x)*x =
        3^(run n x % 2)*(3^(grade n x)*x) := by
      rw [grade_append, show grade 1 (run n x) = run n x % 2 by simp [grade],
          pow_add]
      ring
    have e₂ : 2^(n+1) * run (n+1) x =
        3^(run n x % 2)*(2^n * run n x) + 2^n * (run n x % 2) := by
      rw [pow_succ, append, show run 1 (run n x) = step (run n x) by rfl,
          mul_assoc, step_eq]
      ring
    rw [e₁, e₂]
    exact next_bound prev.1 prev.2 hk hu

private theorem width {u t A Q x y : ℕ} (ht : t ≤ 3*u)
    (hx : x ≤ 3*u) (hu : 0 < u) (hA : 0 < A) (hleft : A*x ≤ Q)
    (hright : 3*u*Q ≤ 3*u*(A*y) + t*Q) : x ≤ y+t := by
  have h₁ := Nat.mul_le_mul_left (3*u-t) hleft
  have h₂ : (3*u-t)*Q ≤ 3*u*(A*y) := by
    rw [Nat.sub_mul]
    omega
  have h₃ := h₁.trans h₂
  have h₄ : 3*u*(A*x) = (3*u-t)*(A*x) + t*(A*x) := by
    rw [← Nat.add_mul, Nat.sub_add_cancel ht]
  have h₅ := Nat.mul_le_mul_left (t*A) hx
  apply Nat.le_of_mul_le_mul_left _ (by positivity : 0 < 3*u*A)
  nlinarith only [h₃,h₄,h₅]

/-- The entire synchronized chain lies within the clock radius of either
endpoint in an octave, regardless of how many edges are used. -/
theorem sync_width {u G x y : ℕ} (h : SyncChain u G x y)
    (hu : 0 < u) (hx : x ≤ 3*u) (hG : G ≤ 3*u) : x ≤ y+G := by
  obtain ⟨t,ht,m⟩ := sync_compress h
  have a := (high_bound m.1.1).1
  rw [m.2, m.1.2.2] at a
  have b := (high_bound m.1.2.1).2
  exact (width (ht.trans hG) hx hu (by positivity : 0 < 3^(grade t y)) a b).trans
    (Nat.add_le_add_left ht _)

#print axioms least_barrier
#print axioms compress
#print axioms sync_compress
#print axioms high_bound
#print axioms sync_width

end OrdinaryMinima
