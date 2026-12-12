import Mathlib.Tactic.Ring

/-!
A finite reduction for actual positive odd transitions. No upper bound
on a gap and no assumption of distinctness. Charges are in quarter bits.
-/
namespace Erasure.Runs

/-- n odd transitions, p total halvings, r positions with an extra halving. -/
inductive Path (x : ℕ) : ℕ → ℕ → ℕ → ℕ → Prop
  | start (hx : 0 < x) (ho : x%2 = 1) : Path x 0 0 0 x
  | next {n p r y z u : ℕ} (prev : Path x n p r y)
      (hz : z%2 = 1) (eq : 2^(1+u)*z = 3*y+1) :
      Path x (n+1) (p+(1+u)) (r+(if u=0 then 0 else 1)) z

structure Term where
  a : ℕ
  b : ℕ
  z : ℕ
  c : ℕ

def Valid (n p : ℕ) (t : Term) : Prop :=
  t.a ≤ p ∧ t.b ≤ n ∧ 0 < t.z ∧ t.z^4 ≤ 2^t.c

def Earlier (t v : Term) : Prop := t.a < v.a ∧ t.b < v.b

def val (n : ℕ) (t : Term) := t.z*2^t.a*3^(n-t.b)

def num (n : ℕ) (l : List Term) := (l.map (val n)).sum

/-- This is the positive special case of the sample in SPANS.
The equation for num has been cleared of denominators by 3^n. -/
def Sample (K n : ℕ) : Prop :=
  ∃ (p : ℕ) (l : List Term), 0 < p ∧ p ≤ 3*n ∧ l.length ≤ K ∧
  (∃ t ∈ l, t.a = 0) ∧ (∀ t ∈ l, Valid n p t) ∧ l.Pairwise Earlier ∧
  (l.map Term.c).sum + n ≤ 4*p ∧ 2^p ∣ num n l

theorem next_num (n : ℕ) (l : List Term) (h : ∀ t ∈ l, t.b ≤ n) :
    num (n+1) l = 3*num n l := by
  induction l with
  | nil => simp [num]
  | cons t l ih =>
    have ht := h t (by simp)
    have he := ih (fun v hv => h v (by simp [hv]))
    change val (n+1) t + num (n+1) l = 3*(val n t + num n l)
    unfold val
    rw [he,show n+1-t.b = n-t.b+1 by omega,pow_succ]
    ring

theorem Path.bound {x n p r y : ℕ} (h : Path x n p r y) :
    0 < y ∧ n ≤ p ∧ 2^p*y ≤ 2^(2*n)*x := by
  induction h with
  | start hx _ => exact ⟨hx,le_rfl,by simp⟩
  | @next n p r y z u _ hz he ih =>
    refine ⟨by omega,by omega,?_⟩
    calc
      _ = 2^p*(3*y+1) := by rw [pow_add,mul_assoc,he]
      _ ≤ 2^p*(4*y) := Nat.mul_le_mul_left _ (by omega)
      _ = 4*(2^p*y) := by ring
      _ ≤ 4*(2^(2*n)*x) := Nat.mul_le_mul_left _ ih.2.2
      _ = _ := by rw [show 2*(n+1) = 2*n+2 by omega,pow_add]; ring

theorem Path.terms {x n p r y : ℕ} (h : Path x n p r y)
    (b : ℕ) (hx : (x+1)^4 ≤ 2^b) :
    ∃ l : List Term, l.length = r+1 ∧ (∃ t ∈ l, t.a = 0) ∧
      (∀ t ∈ l, Valid n p t) ∧ l.Pairwise Earlier ∧
      (l.map Term.c).sum + 4*n = b + 4*p ∧ num n l = 2^p*(y+1) := by
  induction h with
  | start _ _ =>
    refine ⟨[⟨0,0,x+1,b⟩],rfl,?_,?_,?_,?_,?_⟩
    · simp
    · simpa [Valid] using hx
    · simp
    · simp
    · simp [num,val]
  | @next n p r y z u prev _ he ih =>
    obtain ⟨l,hlen,h0,hv,ho,hc,hs⟩ := ih
    have hv' (t : Term) (ht : t ∈ l) : Valid (n+1) (p+(1+u)) t := by
      obtain ⟨ha,hb,hz,hpow⟩ := hv t ht
      exact ⟨by omega,by omega,hz,hpow⟩
    have hstep := next_num n l (fun t h => (hv t h).2.1)
    rw [hs] at hstep
    have ha : 2^(1+u)*(z+1) = 3*(y+1)+2*(2^u-1) := by
      have hp : 0 < 2^u := Nat.pow_pos (by decide)
      rw [mul_add,he,mul_one,pow_add,pow_one]
      omega
    have hb : 2^(p+(1+u))*(z+1) =
          num (n+1) l + (2^u-1)*2^(p+1) := by
      rw [hstep,pow_add,mul_assoc,ha,pow_succ]
      ring
    by_cases h : u=0
    · refine ⟨l,by simp [h,hlen],h0,hv',ho,by omega,?_⟩
      simpa [h] using hb.symm
    let w : Term := ⟨p+1,n+1,2^u-1,4*u⟩
    have hw : Valid (n+1) (p+(1+u)) w := by
      have hp := Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega : 0 < u)
      simp only [pow_zero] at hp
      refine ⟨by dsimp [w]; omega,le_rfl,by dsimp [w]; omega,?_⟩
      dsimp [w]
      rw [Nat.mul_comm 4 u,pow_mul]
      exact Nat.pow_le_pow_left (Nat.sub_le ..) _
    refine ⟨l ++ [w],by simp [hlen,h],?_,?_,?_,?_,?_⟩
    · obtain ⟨t,ht,ha⟩ := h0
      exact ⟨t,List.mem_append.mpr (Or.inl ht),ha⟩
    · intro t ht
      rcases List.mem_append.mp ht with ht|ht
      · exact hv' t ht
      · exact (List.mem_singleton.mp ht).symm ▸ hw
    · apply List.pairwise_append.mpr
      refine ⟨ho,by simp,?_⟩
      intro t ht v hvv
      obtain rfl := List.mem_singleton.mp hvv
      have hvt := hv t ht
      exact ⟨Nat.lt_succ_of_le hvt.1,Nat.lt_succ_of_le hvt.2.1⟩
    · simp only [List.map_append,List.sum_append,List.map_singleton,List.sum_singleton,w]
      omega
    · rw [hb]
      simp [num,val,w]

theorem interruptions {x n p r y K : ℕ} (h : Path x n p r y)
    (hn : 0 < n) (hx : (x+1)^4 ≤ 2^(3*n)) (good : ¬ Sample K n) :
    K ≤ r := by
  by_contra hk
  obtain ⟨l,hlen,h0,hv,ho,hc,hs⟩ := h.terms (3*n) hx
  have hpx : x ≤ 2^n := by
    by_contra he
    have h1 : 2^(3*n) ≤ 2^(n*4) :=
      Nat.pow_le_pow_right (by decide) (by omega)
    rw [pow_mul 2 n 4] at h1
    have h2 : (2^n)^4 < (x+1)^4 :=
      Nat.pow_lt_pow_left (by omega) (by decide)
    omega
  obtain ⟨hy,hp,he⟩ := h.bound
  have hpp : 2^p ≤ 2^(3*n) := by
    calc
      _ ≤ 2^p*y := Nat.le_mul_of_pos_right _ hy
      _ ≤ 2^(2*n)*x := he
      _ ≤ 2^(2*n)*2^n := Nat.mul_le_mul_left _ hpx
      _ = _ := by rw [← pow_add,show 2*n+n = 3*n by omega]
  have hpn : p ≤ 3*n := by
    by_contra h'
    exact (not_lt_of_ge hpp) (Nat.pow_lt_pow_right (by decide) (by omega))
  exact good ⟨p,l,by omega,hpn,by omega,h0,hv,ho,by omega,⟨y+1,hs⟩⟩

#print axioms Path.terms
#print axioms interruptions
end Erasure.Runs
