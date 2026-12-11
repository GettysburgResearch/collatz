import Direct63Band

/-!
# Exact clocks of returns to the dyadic section

Both elapsed clocks refer to the same ordinary walk. The lower-floor
hypothesis is automatic on any positive trajectory missing 1.
-/

namespace Direct63

/-- A shortcut trajectory with exactly q odd and a total departures. -/
inductive Timed : Nat → Nat → Nat → Nat → Prop
  | here (n : Nat) : Timed n 0 0 n
  | step {n q a y : Nat} (h : Timed n q a y) :
      Timed n (q + y%2) (a+1) (T y)

theorem Timed.walk {n q a y : Nat} (h : Timed n q a y) : Walk n q y := by
  induction h with
  | here => exact Walk.here _
  | step _ ih => exact ih.step

theorem Walk.timed {n q y : Nat} (h : Walk n q y) : ∃ a, Timed n q a y := by
  induction h with
  | here => exact ⟨0, Timed.here _⟩
  | step _ ih => obtain ⟨a,v⟩ := ih; exact ⟨a+1,v.step⟩

theorem Timed.trans {n q a y r b z : Nat} (h : Timed n q a y) (v : Timed y r b z) :
    Timed n (q+r) (a+b) z := by
  induction v with
  | here => exact h
  | step _ ih => rw [← Nat.add_assoc, ← Nat.add_assoc a]; exact ih.step

theorem Timed.odd_le {n q a y : Nat} (h : Timed n q a y) : q ≤ a := by
  induction h with
  | here => exact Nat.le_refl _
  | step _ ih => omega

theorem Timed.bounds {n q a y B t : Nat} (h : Timed n q a y) (f : Floor B n t)
    (ht : q ≤ t) : 3^q*n ≤ 2^a*y ∧ 2^a*y*B^q ≤ (3*B+1)^q*n := by
  induction h with
  | here => simp
  | @step r b x w ih =>
    obtain ⟨lo,hi⟩ := ih (by omega)
    by_cases hp : x%2=0
    · have hx : 2*T x = x := by unfold T; split <;> omega
      rw [hp, Nat.add_zero, Nat.pow_succ, Nat.mul_assoc, hx]
      exact ⟨lo,hi⟩
    · have ho : x%2=1 := by omega
      have hx : 2*T x = 3*x+1 := by unfold T; split <;> omega
      have fx : B ≤ x := f (by omega) w.walk
      rw [ho, Nat.pow_succ 2 b, Nat.mul_assoc, hx]
      constructor
      · calc
          _ = 3*(3^r*n) := by rw [Nat.pow_succ]; ac_rfl
          _ ≤ 3*(2^b*x) := Nat.mul_le_mul_left _ lo
          _ = 2^b*(3*x) := by ac_rfl
          _ ≤ _ := Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
      · have aux : (3*x+1)*B ≤ (3*B+1)*x := by
          rw [Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.one_mul]
          exact Nat.add_le_add (Nat.le_of_eq (by ac_rfl)) fx
        calc
          _ = (2^b*B^r)*((3*x+1)*B) := by rw [Nat.pow_succ B r]; ac_rfl
          _ ≤ (2^b*B^r)*((3*B+1)*x) := Nat.mul_le_mul_left _ aux
          _ = (3*B+1)*(2^b*x*B^r) := by ac_rfl
          _ ≤ (3*B+1)*((3*B+1)^r*n) := Nat.mul_le_mul_left _ hi
          _ = _ := by rw [Nat.pow_succ (3*B+1) r]; ac_rfl

/-- The octave k of a section point is part of this predicate. -/
def Slice (k x : Nat) : Prop := x%2=1 ∧ 2^k ≤ x ∧ 64*x < 65*2^k

theorem Slice.section {k x : Nat} (h : Slice k x) : Section 64 x :=
  ⟨h.1,k,h.2⟩

theorem Slice.pos {k x : Nat} (h : Slice k x) : 0 < x :=
  Nat.lt_of_lt_of_le (Nat.pow_pos (by decide)) h.2.1

def ReachesOne (n : Nat) : Prop := ∃ j, Walk n j 1

theorem floor_of_missing {n : Nat} (hn : 0 < n) (hm : ¬ReachesOne n) (t : Nat) :
    Floor 2048 n t := by
  intro j y _ w
  by_cases hl : 2048 ≤ y
  · exact hl
  · obtain ⟨i,_,v⟩ := small_converges (w.pos hn) (by omega)
    exact False.elim (hm ⟨j+i,w.trans v⟩)

private theorem unscale {a p y : Nat} (hy : y%2=1)
    (lo : 2^p ≤ 2^a*y) (hi : 64*(2^a*y) < 65*2^p) :
    ∃ l, a+l=p ∧ Slice l y := by
  obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le (exp_le (D:=64) (by decide) (by omega) hi)
  rw [hl,Nat.pow_add] at lo hi
  refine ⟨l,hl.symm,hy,Nat.le_of_mul_le_mul_left lo (Nat.pow_pos (by decide)),?_⟩
  apply cancel_left (a:=2^a)
  calc
    _ = 64*(2^a*y) := by ac_rfl
    _ < 65*(2^a*2^l) := hi
    _ = _ := by ac_rfl

private theorem upper_step {F A Y k p q : Nat}
    (hA : F*A < 65*2^k) (hu : Y*2048^q ≤ 6145^q*A)
    (hb : 64*6145^q ≤ F*2^p*2048^q) :
    64*Y < 65*2^(k+p) := by
  apply cancel_right (a:=2048^q)
  calc
    _ = 64*(Y*2048^q) := by ac_rfl
    _ ≤ 64*(6145^q*A) := Nat.mul_le_mul_left _ hu
    _ = (64*6145^q)*A := by ac_rfl
    _ ≤ (F*2^p*2048^q)*A := Nat.mul_le_mul_right _ hb
    _ = (2^p*2048^q)*(F*A) := by ac_rfl
    _ < (2^p*2048^q)*(65*2^k) :=
      Nat.mul_lt_mul_of_pos_left hA (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide)))
    _ = _ := by rw [Nat.pow_add]; ac_rfl

/-- If the 41-odd-step endpoint is below the next specified power after
    clearing its elapsed halvings, take 12 further odd steps. This gate
    need not pick the earliest return. -/
theorem return_gate {n k : Nat} (hn : Slice k n) (f : Floor 2048 n 53) :
    ∃ y a l : Nat, Slice l y ∧
      ((Timed n 41 a y ∧ a+l=k+65) ∨ (Timed n 53 a y ∧ a+l=k+84)) := by
  obtain ⟨y,_,w,hy,_,_⟩ := block hn.pos f (q:=41) (by decide)
  obtain ⟨a,u⟩ := w.timed
  have hu : 2^a*y*2048^41 ≤ 6145^41*n := (u.bounds f (by decide)).2
  by_cases h : 2^(k+65) ≤ 2^a*y
  · have hi := upper_step (p:=65) hn.2.2 hu (by decide +kernel)
    obtain ⟨l,hl,hs⟩ := unscale (hy (by decide)) h hi
    exact ⟨y,a,l,hs,Or.inl ⟨u,hl⟩⟩
  · have f' : Floor 2048 y 12 := f.after w (u:=12) (by decide)
    obtain ⟨z,_,v,hz,_,_⟩ := block (w.pos hn.pos) f' (q:=12) (by decide)
    obtain ⟨b,v'⟩ := v.timed
    have h53 : Timed n 53 (a+b) z := u.trans v'
    have lo : 2^(k+84) ≤ 2^(a+b)*z := by
      calc
        _ = 2^84*2^k := by rw [Nat.pow_add]; ac_rfl
        _ ≤ 3^53*n := Nat.mul_le_mul (by decide +kernel) hn.2.1
        _ ≤ _ := (h53.bounds f (by decide)).1
    have hv : 2^b*z*2048^12 ≤ 6145^12*y := (v'.bounds f' (by decide)).2
    have hw : 2^(a+b)*z*2048^12 ≤ 6145^12*(2^a*y) := by
      calc
        _ = 2^a*(2^b*z*2048^12) := by rw [Nat.pow_add]; ac_rfl
        _ ≤ 2^a*(6145^12*y) := Nat.mul_le_mul_left _ hv
        _ = _ := by ac_rfl
    have ht : 65*(2^a*y) < 65*2^(k+65) :=
      Nat.mul_lt_mul_of_pos_left (by omega) (by decide)
    have hi := upper_step (p:=19) ht hw (by decide +kernel)
    rw [Nat.add_assoc] at hi
    obtain ⟨l,hl,hs⟩ := unscale (hz (by decide)) lo hi
    exact ⟨z,a+b,l,hs,Or.inr ⟨h53,hl⟩⟩

private theorem grade_bound {p q : Nat} (hq : q ≤ 53)
    (hi : 64*2^p*2048^q < 65*6145^q) : p < 107 := by
  have hm := Nat.pow_le_pow_left (show 6145 ≤ 4*2048 by decide) q
  rw [Nat.mul_pow] at hm
  have ht : 64*2^p < 64*2^107 := by
    apply cancel_right (a:=2048^q)
    calc
      _ < 65*6145^q := hi
      _ ≤ 65*(4^q*2048^q) := Nat.mul_le_mul_left _ hm
      _ = 65*4^q*2048^q := by ac_rfl
      _ ≤ 65*4^53*2048^q := Nat.mul_le_mul_right _
        (Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) hq))
      _ ≤ _ := Nat.mul_le_mul_right _ (by decide +kernel)
  by_cases h : 107 ≤ p
  · exact False.elim (Nat.not_lt_of_ge (Nat.pow_le_pow_right (by decide) h) (cancel_left ht))
  · omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem finite_grades : ∀ q : Fin 54, ∀ p : Fin 107, 0 < q.val →
    64 * 3^q.val < 65 * 2^p.val →
    64*2^p.val*2048^q.val < 65*6145^q.val →
    (q.val=12 ∧ p.val=19) ∨ (q.val=41 ∧ p.val=65) ∨ (q.val=53 ∧ p.val=84) := by
  decide +kernel

/-- Classifies *every* return with odd clock in [1,53], hence the first
    positive return whenever the finite floor condition holds. -/
theorem short_returns {n y k l q a : Nat} (hn : Slice k n) (hy : Slice l y)
    (w : Timed n q a y) (hq : 0 < q) (ht : q ≤ 53) (f : Floor 2048 n 53) :
    (q=12 ∧ a+l=k+19) ∨ (q=41 ∧ a+l=k+65) ∨ (q=53 ∧ a+l=k+84) := by
  obtain ⟨lo,hi⟩ := w.bounds f ht
  have hlo : 64*3^q * 2^k < 65*2^(a+l) := by
    calc
      _ = 64*(3^q*2^k) := by ac_rfl
      _ ≤ 64*(3^q*n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hn.2.1)
      _ ≤ 64*(2^a*y) := Nat.mul_le_mul_left _ lo
      _ = 2^a*(64*y) := by ac_rfl
      _ < 2^a*(65*2^l) := Nat.mul_lt_mul_of_pos_left hy.2.2 (Nat.pow_pos (by decide))
      _ = _ := by rw [Nat.pow_add]; ac_rfl
  have hpk : k ≤ a+l := by
    by_cases he : k ≤ a+l
    · exact he
    · have hg : 3^1 ≤ 3^q := Nat.pow_le_pow_right (by decide) hq
      have hr : 65*2^(a+l) ≤ 64*3^q*2^k := Nat.mul_le_mul (by omega)
        (Nat.pow_le_pow_right (by decide) (by omega))
      exact False.elim (Nat.not_lt_of_ge hr hlo)
  obtain ⟨p,hp⟩ := Nat.exists_eq_add_of_le hpk
  have hlp : 64*3^q < 65*2^p := by
    rw [hp,Nat.pow_add] at hlo
    apply cancel_right (a:=2^k)
    calc
      _ < 65*(2^k*2^p) := hlo
      _ = _ := by ac_rfl
  have hup : 64*2^p*2048^q < 65*6145^q := by
    apply cancel_right (a:=2^k)
    calc
      _ = 64*(2^(k+p)*2048^q) := by rw [Nat.pow_add]; ac_rfl
      _ = 64*(2^a*2^l*2048^q) := by rw [← hp,Nat.pow_add]
      _ ≤ 64*(2^a*y*2048^q) := Nat.mul_le_mul_left _
          (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hy.2.1))
      _ ≤ 64*(6145^q*n) := Nat.mul_le_mul_left _ hi
      _ = 6145^q*(64*n) := by ac_rfl
      _ < 6145^q*(65*2^k) := Nat.mul_lt_mul_of_pos_left hn.2.2 (Nat.pow_pos (by decide))
      _ = _ := by ac_rfl
  have he := finite_grades ⟨q,by omega⟩ ⟨p,grade_bound ht hup⟩ hq hlp hup
  rcases he with ⟨hq1,hp1⟩ | ⟨hq2,hp2⟩ | ⟨hq3,hp3⟩
  · exact Or.inl ⟨hq1,hp.trans (congrArg (k+·) hp1)⟩
  · exact Or.inr (Or.inl ⟨hq2,hp.trans (congrArg (k+·) hp2)⟩)
  · exact Or.inr (Or.inr ⟨hq3,hp.trans (congrArg (k+·) hp3)⟩)


private theorem cut {n y q a c : Nat} (hn : 0 < n) (w : Timed n q a y)
    (f : Floor 2048 n 53) (ht : q ≤ 53)
    (hlo : 2^c ≤ 3^q) (hhi : 6145^q < 2^(c+1)*2048^q) :
    y < n ↔ c < a := by
  obtain ⟨lo,hi⟩ := w.bounds f ht
  constructor
  · intro hlt
    by_cases ha : c < a
    · exact ha
    · have h1 : 2^a*n ≤ 2^a*y := Nat.le_trans
        (Nat.mul_le_mul_right n (Nat.le_trans
          (Nat.pow_le_pow_right (by decide) (by omega)) hlo)) lo
      exact False.elim (Nat.not_lt_of_ge h1 (Nat.mul_lt_mul_of_pos_left hlt
        (Nat.pow_pos (by decide))))
  · intro ha
    apply cancel_left (a:=2^a*2048^q)
    calc
      _ = 2^a*y*2048^q := by ac_rfl
      _ ≤ 6145^q*n := hi
      _ < 2^(c+1)*2048^q*n := Nat.mul_lt_mul_of_pos_right hhi hn
      _ ≤ _ := Nat.mul_le_mul_right _
        (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) ha))

/-- Exact descent test for all short returns. -/
theorem descends_iff {n y k l q a : Nat} (hn : Slice k n) (hy : Slice l y)
    (w : Timed n q a y) (hq : 0 < q) (ht : q ≤ 53) (f : Floor 2048 n 53) :
    y < n ↔ (q=12 ∧ 19<a) ∨ (q=41 ∧ 64<a) ∨ (q=53 ∧ 84<a) := by
  rcases short_returns hn hy w hq ht f with ⟨rfl,_⟩ | ⟨rfl,_⟩ | ⟨rfl,_⟩
  · simpa using cut (c:=19) hn.pos w f ht (by decide +kernel) (by decide +kernel)
  · simpa using cut (c:=64) hn.pos w f ht (by decide +kernel) (by decide +kernel)
  · simpa using cut (c:=84) hn.pos w f ht (by decide +kernel) (by decide +kernel)

/-- One edge is a genuine return after either 41 or 53 odd departures.
    G is the sum of the adjusted grades, not a physical clock. -/
inductive ReturnPath : Nat → Nat → Nat → Nat → Nat → Nat → Nat → Prop
  | here {n k : Nat} (h : Slice k n) : ReturnPath n k 0 0 0 n k
  | short {n k q a g y l z b m : Nat} (past : ReturnPath n k q a g y l)
      (w : Timed y 41 b z) (hz : Slice m z) (e : b+m=l+65) :
      ReturnPath n k (q+41) (a+b) (g+65) z m
  | long {n k q a g y l z b m : Nat} (past : ReturnPath n k q a g y l)
      (w : Timed y 53 b z) (hz : Slice m z) (e : b+m=l+84) :
      ReturnPath n k (q+53) (a+b) (g+84) z m

theorem ReturnPath.audit {n k q a g y l : Nat} (v : ReturnPath n k q a g y l) :
    Timed n q a y ∧ Slice l y ∧ a+l=k+g := by
  induction v with
  | here h => exact ⟨Timed.here _,h,by omega⟩
  | short _ w hz _ ih => exact ⟨ih.1.trans w,hz,by omega⟩
  | long _ w hz _ ih => exact ⟨ih.1.trans w,hz,by omega⟩

theorem ReturnPath.extend {n k q a g y l : Nat} (v : ReturnPath n k q a g y l)
    (hm : ¬ReachesOne n) :
    ∃ r b h z m, q+41 ≤ r ∧ r ≤ q+53 ∧ ReturnPath n k r b h z m := by
  obtain ⟨w,hy,_⟩ := v.audit
  have hmy : ¬ReachesOne y := by
    rintro ⟨i,u⟩
    exact hm ⟨_,w.walk.trans u⟩
  obtain ⟨z,b,m,hz,h⟩ := return_gate hy (floor_of_missing hy.pos hmy 53)
  rcases h with ⟨u,e⟩ | ⟨u,e⟩
  · exact ⟨q+41,_,_,_,_,by omega,by omega,v.short u hz e⟩
  · exact ⟨q+53,_,_,_,_,by omega,by omega,v.long u hz e⟩

/-- Arbitrarily long paths of these two return types from a fixed
    nonconvergent section point. -/
theorem long_paths {n k : Nat} (hn : Slice k n) (hm : ¬ReachesOne n) (t : Nat) :
    ∃ q a g y l, 41*t ≤ q ∧ q ≤ 53*t ∧ ReturnPath n k q a g y l := by
  induction t with
  | zero => exact ⟨0,_,_,_,_,by omega,by omega,ReturnPath.here hn⟩
  | succ t ih =>
    obtain ⟨q,_,_,_,_,_,_,v⟩ := ih
    obtain ⟨r,b,h,z,m,_,_,u⟩ := v.extend hm
    exact ⟨r,b,h,z,m,by omega,by omega,u⟩

/-- If the total shortcut clock exceeds the adjusted grade, the path
    ends in a strictly lower octave. -/
theorem ReturnPath.drop {n k q a g y l : Nat} (v : ReturnPath n k q a g y l)
    (h : g < a) : l < k := by
  have he := v.audit.2.2
  omega

def LowExit (y : Nat) : Prop :=
  ∃ i z, i ≤ 53 ∧ Walk y i z ∧ z < 2048

def DropsOrExits (k n : Nat) : Prop :=
  ∃ q a g y l, ReturnPath n k q a g y l ∧ (g < a ∨ LowExit y)

/-- A sufficient global descent condition. Only a lower octave or an
    explicitly bounded final low exit is accepted. The premise is open. -/
theorem convergence_of_drops (h : ∀ k n, Slice k n → DropsOrExits k n)
    {N : Nat} (hN : 0 < N) : ReachesOne N := by
  have aux : ∀ k n, Slice k n → ReachesOne n := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro n hn
      obtain ⟨q,a,g,y,l,v,hv⟩ := h k n hn
      obtain ⟨w,hy,_⟩ := v.audit
      rcases hv with hg | ⟨i,z,_,u,hz⟩
      · obtain ⟨j,u⟩ := ih l (v.drop hg) y hy
        exact ⟨q+j,w.walk.trans u⟩
      · obtain ⟨j,_,r⟩ := small_converges (u.pos hy.pos) hz
        exact ⟨_,w.walk.trans (u.trans r)⟩
  obtain ⟨j,y,_,w,ho,k,hk⟩ := hit64 hN
  obtain ⟨i,u⟩ := aux k y ⟨ho,hk⟩
  exact ⟨_,w.trans u⟩

end Direct63

#print axioms Direct63.return_gate
#print axioms Direct63.descends_iff
#print axioms Direct63.long_paths
#print axioms Direct63.convergence_of_drops
