import Std

/-!
# A single valuation total for each endpoint

Only natural numbers. No asymptotics, real constants, or measured
probabilities are used. At the first dyadic crossing of the affine
height, every eligible endpoint forces the full clock total.
-/
namespace Collatz.Trits

/-- Rational Bernoulli bound on a short block. -/
private theorem shortBlock (b n : Nat) :
    (b+1)^n * b ≤ b^n * b + (b+1)^n * n := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      (b+1)^(n+1) * b
        = (b+1)^n * b * b + (b+1)^n * b := by rw [Nat.pow_succ]; grind
      _ ≤ (b^n * b + (b+1)^n * n) * b + (b+1)^n * b :=
        Nat.add_le_add_right (Nat.mul_le_mul_right b ih) _
      _ ≤ b^(n+1) * b + (b+1)^(n+1) * (n+1) := by
        rw [Nat.pow_succ, Nat.pow_succ]; grind

/-- Upper one-sided estimate of a power difference. -/
private theorem powUpper (x d n : Nat) :
    (x+d)^(n+1) ≤ x^(n+1) + (n+1)*(x+d)^n*d := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hx := Nat.mul_le_mul_right d (Nat.pow_le_pow_left (Nat.le_add_right x d) (n+1))
    calc
      (x+d)^(n+1+1)
        ≤ (x^(n+1) + (n+1)*(x+d)^n*d) * (x+d) := by
          rw [Nat.pow_succ]; exact Nat.mul_le_mul_right _ ih
      _ = x^(n+1+1) + (n+1)*(x+d)^(n+1)*d + x^(n+1)*d := by
        rw [Nat.pow_succ x (n+1), Nat.pow_succ (x+d) n]; grind
      _ ≤ x^(n+1+1) + (n+1+1)*(x+d)^(n+1)*d := by grind

/-- Lower one-sided estimate of a power difference. -/
private theorem powLower (x d n : Nat) :
    x^(n+1) + (n+1)*x^n*d ≤ (x+d)^(n+1) := by
  induction n with
  | zero => simp
  | succ n ih =>
    calc
      x^(n+1+1) + (n+1+1)*x^(n+1)*d
        ≤ (x^(n+1) + (n+1)*x^n*d) * (x+d) := by
          rw [Nat.pow_succ x (n+1), Nat.pow_succ x n]; grind
      _ ≤ (x+d)^(n+1+1) := by
          rw [Nat.pow_succ (x+d) (n+1)]; exact Nat.mul_le_mul_right _ ih

private theorem rising (a b c d n : Nat)
    (low : (n+1)*b ≤ c+d) (diff : a+d=b) :
    a * (c+d)^(n+1) ≤ b * c^(n+1) := by
  have hh := Nat.mul_le_mul_left b (powUpper c d n)
  have hl := Nat.mul_le_mul_right ((c+d)^n*d) low
  have hv : b * ((n+1)*(c+d)^n*d) ≤ d*(c+d)^(n+1) := by
    rw [Nat.pow_succ]; grind
  rw [Nat.mul_add] at hh
  have key : b * (c+d)^(n+1) = a * (c+d)^(n+1) + d*(c+d)^(n+1) := by
    rw [← diff, Nat.add_mul]
  omega

private theorem falling (a b c d n : Nat)
    (high : c ≤ (n+1)*a) (diff : a+d=b) :
    b * c^(n+1) ≤ a * (c+d)^(n+1) := by
  have hh := Nat.mul_le_mul_left a (powLower c d n)
  have hl := Nat.mul_le_mul_right (c^n*d) high
  have hv : d*c^(n+1) ≤ a * ((n+1)*c^n*d) := by
    rw [Nat.pow_succ]; grind
  rw [Nat.mul_add] at hh
  rw [← diff, Nat.add_mul]
  omega

private theorem endpoints {m r : Nat} (hm : 0 < m) (lo : m ≤ r) (hi : r ≤ 2*m) :
    m * (48*m)^32 < 2*r * (48*m - r)^32 := by
  by_cases h : 33*r ≤ 48*m
  · have f := rising m r (48*m-r) (r-m) 31 (by omega) (by omega)
    rw [show 48*m-r+(r-m) = 47*m by omega] at f
    have c : 48^32 < 2*47^32 := by decide
    have p := Nat.mul_lt_mul_of_pos_left
      (Nat.mul_lt_mul_of_pos_right c (Nat.pow_pos (n := 32) hm)) hm
    rw [Nat.mul_pow, Nat.mul_assoc]
    rw [Nat.mul_pow] at f
    exact Nat.lt_of_lt_of_le (by simpa only [Nat.mul_assoc] using p)
      (by simpa only [Nat.mul_assoc, Nat.mul_left_comm m 2] using Nat.mul_le_mul_left 2 f)
  · have f := falling r (2*m) (46*m) (2*m-r) 31 (by omega) (by omega)
    rw [show 46*m+(2*m-r) = 48*m-r by omega] at f
    have c : 48^32 < 4*46^32 := by decide
    have p := Nat.mul_lt_mul_of_pos_left
      (Nat.mul_lt_mul_of_pos_right c (Nat.pow_pos (n := 32) hm)) hm
    rw [Nat.mul_pow]
    rw [Nat.mul_pow] at f
    have q := Nat.mul_le_mul_left 2 f
    exact Nat.lt_of_lt_of_le (by
      rw [Nat.mul_assoc 4, Nat.mul_left_comm m 4] at p
      simpa only [Nat.mul_assoc, show 4 = 2*2 by decide] using p)
      (by simpa only [Nat.mul_assoc] using q)

private theorem scaled {m n : Nat} (hm : 0 < m) (lo : 2*m ≤ 32*n) (hi : 32*n ≤ 4*m) :
    m * (3*m)^32 < 32*n * (3*m-n)^32 := by
  have h := endpoints (r := 16*n) hm (by omega) (by omega)
  rw [show 48*m = 16*(3*m) by omega,
      show 16*(3*m)-16*n = 16*(3*m-n) by omega,
      show 2*(16*n) = 32*n by omega, Nat.mul_pow 16, Nat.mul_pow 16,
      Nat.mul_left_comm m (16^32), Nat.mul_left_comm (32*n) (16^32)] at h
  exact Nat.lt_of_mul_lt_mul_left h

private theorem comparison {m n : Nat} (hm : 0 < m) (lo : 2*m ≤ 32*n) (hi : 32*n ≤ 4*m) :
    m * (3*m+1)^(32*n) < 32*n * (3*m)^(32*n) := by
  have b : (3*m+1)^n * (3*m-n) ≤ (3*m)^n * (3*m) := by
    have aux := shortBlock (3*m) n
    have q : 3*m = 3*m-n+n := by omega
    conv at aux => lhs; rhs; rw [q]
    rw [Nat.mul_add] at aux
    omega
  have h := Nat.pow_le_pow_left b 32
  rw [Nat.mul_pow, Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm n 32] at h
  apply Nat.lt_of_mul_lt_mul_right (a := (3*m)^32)
  calc
    m * (3*m+1)^(32*n) * (3*m)^32
        = (3*m+1)^(32*n) * (m * (3*m)^32) := by ac_rfl
    _ < (3*m+1)^(32*n) * (32*n * (3*m-n)^32) :=
      Nat.mul_lt_mul_of_pos_left (scaled hm lo hi) (Nat.pow_pos (by omega))
    _ = 32*n * ((3*m+1)^(32*n) * (3*m-n)^32) := Nat.mul_left_comm _ _ _
    _ ≤ 32*n * ((3*m)^(32*n) * (3*m)^32) := Nat.mul_le_mul_left _ h
    _ = 32*n * (3*m)^(32*n) * (3*m)^32 := by ac_rfl

def shortcut (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1) / 2

def orbit (x : Nat) : Nat → Nat
  | 0 => x
  | k+1 => orbit (shortcut x) k

private def Bad (x : Nat) : Prop := 0 < x ∧ ∀ i, orbit x i ≠ 1

private theorem bad_next {x : Nat} (h : Bad x) : Bad (shortcut x) := by
  refine ⟨?_, fun i => h.2 (i+1)⟩
  have := h.1
  unfold shortcut
  split <;> omega

private theorem oddBad {x : Nat} (h : Bad x) :
    ∃ a y, Bad y ∧ y % 2 = 1 ∧ 2^a * y = x := by
  induction x using Nat.strongRecOn with
  | ind x ih =>
    by_cases even : x % 2 = 0
    · have hx : shortcut x = x / 2 := ite_eq_left even
      have H : shortcut x < x := by rw [hx]; exact Nat.div_lt_self h.1 (by decide)
      obtain ⟨a,y,p,q,e⟩ := ih _ H (bad_next h)
      refine ⟨a+1,y,p,q,?_⟩
      rw [Nat.pow_succ, Nat.mul_right_comm, e, hx]
      omega
    · exact ⟨0,x,h,by omega,by simp⟩

private structure FloorPath (m : Nat) where
  x : Nat → Nat
  a : Nat → Nat
  initial : x 0 = m
  odd : ∀ i, x i % 2 = 1
  floor : ∀ i, m ≤ x i
  gap : ∀ i, 0 < a i
  step : ∀ i, 2^(a i) * x (i+1) = 3*x i+1

private theorem getPath {m : Nat} (hm : Bad m) (least : ∀ x, Bad x → m ≤ x) :
    Nonempty (FloorPath m) := by
  let Y := {y // Bad y ∧ y % 2 = 1}
  have odds : m % 2 = 1 := by
    have h := least _ (bad_next hm)
    have := hm.1
    unfold shortcut at h
    split at h <;> omega
  have step : ∀ z : Y, ∃ p : Nat × Y, 0 < p.1 ∧ 2^p.1 * p.2.val = 3*z.val+1 := by
    intro z
    obtain ⟨a,y,b,o,e⟩ := oddBad (bad_next z.property.1)
    refine ⟨(a+1,⟨y,b,o⟩), Nat.succ_pos _, ?_⟩
    change 2^(a+1) * y = 3*z.val+1
    have ho := z.property.2
    rw [Nat.pow_succ, Nat.mul_right_comm, e, shortcut, ite_eq_right (by omega)]
    omega
  let f (z : Y) := Classical.choose (step z)
  let init : Y := ⟨m,hm,odds⟩
  let states (i : Nat) : Y := Nat.rec init (fun _ z => (f z).2) i
  exact ⟨⟨fun i => (states i).val, fun i => (f (states i)).1, rfl,
    fun i => (states i).property.2, fun i => least _ (states i).property.1,
    fun i => (Classical.choose_spec (step (states i))).1,
    fun i => (Classical.choose_spec (step (states i))).2⟩⟩

private theorem leastExists {P : Nat → Prop} {n : Nat} (h : P n) :
    ∃ m, m ≤ n ∧ P m ∧ ∀ k, P k → m ≤ k := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases p : ∀ k, P k → n ≤ k
    · exact ⟨n, Nat.le_refl _, h, p⟩
    · have aux : ∃ k, P k ∧ k < n := by
        apply Classical.byContradiction
        intro q; apply p; intro k hk
        exact Nat.le_of_not_gt (fun r => q ⟨k,hk,r⟩)
      obtain ⟨k,hk,lt⟩ := aux
      obtain ⟨m,le,hm,minim⟩ := ih k lt hk
      exact ⟨m, Nat.le_trans le (Nat.le_of_lt lt), hm, minim⟩

private theorem above32 {m : Nat} (hm : Bad m) : 32 < m := by
  have table : ∀ v : Fin 32,
      orbit (v.val+1) 80 = 1 ∨ orbit (v.val+1) 81 = 1 := by decide +kernel
  apply Nat.lt_of_not_ge
  intro h
  have hpos := hm.1
  have q := table ⟨m-1,by omega⟩
  simp only [Nat.sub_add_cancel hpos] at q
  exact q.elim (hm.2 80) (hm.2 81)

/-- With gaps in reverse chronological order, charge(w) =
    Σᵢ 3^(i−1) 2^(t−Lᵢ), where t is the sum of the gaps. -/
def charge : List Nat → Nat
  | [] => 0
  | _ :: w => 2^w.sum + 3*charge w

namespace FloorPath
variable {m : Nat} (P : FloorPath m)

private def gaps : Nat → List Nat
  | 0 => []
  | i+1 => P.a i :: gaps i

private def clock (i : Nat) : Nat := (P.gaps i).sum

private def X (i : Nat) : Nat := 2^(P.clock i) * P.x i

private theorem X0 : P.X 0 = m := by simp [X, clock, gaps, P.initial]

private theorem recX (i : Nat) : P.X (i+1) = 3 * P.X i + 2^(P.clock i) := by
  have h : P.clock (i+1) = P.a i + P.clock i := by simp [clock, gaps]
  unfold X
  rw [h, Nat.pow_add, Nat.mul_right_comm, P.step]; grind

private theorem length (i : Nat) : (P.gaps i).length = i := by
  induction i with
  | zero => rfl
  | succ i ih => simp [gaps, ih]

private theorem positive (i : Nat) : ∀ a ∈ P.gaps i, 0 < a := by
  induction i with
  | zero => simp [gaps]
  | succ i ih =>
    intro a ha
    rw [gaps, List.mem_cons] at ha
    exact ha.elim (fun h => h ▸ P.gap i) (ih a)

private theorem clockBound (i : Nat) : i ≤ P.clock i := by
  induction i with
  | zero => exact Nat.zero_le _
  | succ i ih =>
    have h : P.clock (i+1) = P.a i + P.clock i := by simp [clock, gaps]
    have := P.gap i; omega

private theorem address (i : Nat) : P.X i = 3^i * m + charge (P.gaps i) := by
  induction i with
  | zero => simp [X0, gaps, charge]
  | succ i ih =>
    rw [recX, ih, gaps, charge, Nat.pow_succ]
    unfold clock; grind

private theorem bound (i : Nat) :
    P.X i * m^i ≤ m * (3*m+1)^i := by
  induction i with
  | zero => simp [X0]
  | succ i ih =>
    have h : P.X (i+1) * m ≤ P.X i * (3*m+1) := by
      rw [recX]
      have v : 2^(P.clock i) * m ≤ P.X i :=
        Nat.mul_le_mul_left _ (P.floor i)
      grind
    calc
      P.X (i+1) * m^(i+1)
          = P.X (i+1) * m * m^i := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ P.X i * (3*m+1) * m^i := Nat.mul_le_mul_right _ h
      _ = P.X i * m^i * (3*m+1) := by ac_rfl
      _ ≤ m * (3*m+1)^i * (3*m+1) := Nat.mul_le_mul_right _ ih
      _ = m * (3*m+1)^(i+1) := by rw [Nat.pow_succ]; ac_rfl

private theorem increasing {i j : Nat} (lt : i < j) :
    P.X i * 3^j < P.X j * 3^i := by
  induction j with
  | zero => omega
  | succ j ih =>
    have v : P.X i * 3^j ≤ P.X j * 3^i :=
      if eq : i = j then eq ▸ Nat.le_refl _ else Nat.le_of_lt (ih (by omega))
    rw [recX, Nat.pow_succ 3 j, Nat.add_mul]
    have pos : 0 < 2^(P.clock j) * 3^i :=
      Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
    calc
      P.X i * (3^j * 3) = P.X i * 3^j * 3 := by ac_rfl
      _ ≤ P.X j * 3^i * 3 := Nat.mul_le_mul_right _ v
      _ = 3 * P.X j * 3^i := by ac_rfl
      _ < _ := Nat.lt_add_of_pos_right pos

/-- At the first dyadic g with V_g=X_g/3^g < g, strict monotonicity
    forces V_g > g/2. The crossing exists below 4m. -/
private theorem crossing (hm : 32 < m) :
    ∃ g, (∃ e, g = 2^e) ∧ m < g ∧ g < 4*m ∧
      g*3^g < 2*P.X g ∧ P.X g < g*3^g := by
  let j := (2*m-1).log2+1
  have lo : 2*m ≤ 2^j := by
    have := Nat.lt_log2_self (n := 2*m-1); unfold j; omega
  have hi : 2^j < 4*m := by
    have := Nat.log2_self_le (n := 2*m-1) (by omega)
    unfold j; rw [Nat.pow_succ]; omega
  have j5 : 5 ≤ j := by
    apply Nat.le_of_not_gt
    intro u
    have aux : 2^j < 32 := Nat.pow_lt_pow_right (by decide) u
    omega
  let n := 2^(j-5)
  have hn : 2^j = 32*n := by
    change 2^j = 2^5*2^(j-5)
    rw [← Nat.pow_add, Nat.add_sub_of_le j5]
  have found : P.X (2^j) < 2^j*3^(2^j) := by
    have b := P.bound (2^j)
    rw [hn] at lo hi b ⊢
    have c := comparison (m := m) (by omega) lo (Nat.le_of_lt hi)
    have v := Nat.lt_of_le_of_lt b c
    rw [Nat.mul_pow, ← Nat.mul_assoc] at v
    exact Nat.lt_of_mul_lt_mul_right v
  obtain ⟨e,ej,hit,first⟩ :=
    leastExists (P := fun k => P.X (2^k) < 2^k*3^(2^k)) found
  let g := 2^e
  have hmg : m < g := by
    have v : 3^g*m ≤ P.X g := by rw [address]; omega
    rw [Nat.mul_comm] at v
    exact Nat.lt_of_mul_lt_mul_right (Nat.lt_of_le_of_lt v hit)
  have hg : g < 4*m :=
    Nat.lt_of_le_of_lt (Nat.pow_le_pow_right (by decide) ej) hi
  refine ⟨g,⟨e,rfl⟩,hmg,hg,?_,hit⟩
  cases e with
  | zero => simp [g] at hmg; omega
  | succ e =>
    let d := 2^e
    have dg : d*2 = g := (Nat.pow_succ 2 e).symm
    have prev : d*3^d ≤ P.X d :=
      Nat.le_of_not_gt (fun h => Nat.not_succ_le_self e (first e h))
    have up := P.increasing (i := d) (j := g) (by omega)
    apply Nat.lt_of_mul_lt_mul_right (a := 3^d)
    calc
      g*3^g * 3^d = 2*(d*3^d*3^g) := by rw [← dg]; ac_rfl
      _ ≤ 2*(P.X d*3^g) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ prev)
      _ < 2*(P.X g*3^d) := Nat.mul_lt_mul_of_pos_left up (by decide)
      _ = 2*P.X g*3^d := by ac_rfl
end FloorPath

/-- A positive one-sided endpoint with prescribed total t. -/
structure Window (g y t : Nat) : Prop where
  dyadic : ∃ e, g = 2^e
  large : 64 ≤ g
  odd : y % 2 = 1
  lower : g < 4*y
  upper : y < 3^g
  short : g ≤ t
  long : 2^t < 4*3^g
  left : g*3^g < 2*(2^t * y)
  right : 2^t * y < g*3^g

/-- A finite trit congruence at one chosen clock. -/
def Landing (g y t : Nat) : Prop :=
  ∃ w : List Nat, w.length = g ∧ w.sum = t ∧ (∀ a ∈ w, 0 < a) ∧
    2^t * y % 3^g = charge w % 3^g

private theorem Window.noIncrease {g y t t' : Nat} (h : Window g y t)
    (h' : Window g y t') : ¬ t < t' := by
  intro lt
  have e := Nat.pow_le_pow_right (n := 2) (by decide) lt
  rw [Nat.pow_succ] at e
  have z := Nat.mul_le_mul_right y e
  rw [Nat.mul_right_comm] at z
  have := h.left
  have := h'.right
  omega

theorem Window.unique {g y t t' : Nat} (h : Window g y t)
    (h' : Window g y t') : t = t' := by
  have := h.noIncrease h'
  have := h'.noIncrease h
  omega

theorem obstruction {x : Nat} (hx : 0 < x) (fails : ∀ i, orbit x i ≠ 1) :
    ∃ g y t, Window g y t ∧ Landing g y t := by
  obtain ⟨m,_,bad,least⟩ := leastExists (P := Bad) (n := x) ⟨hx,fails⟩
  have hm := above32 bad
  obtain ⟨P⟩ := getPath bad least
  obtain ⟨g,dy,mg,gm,lo,hi⟩ := P.crossing hm
  have large : 64 ≤ g := by
    obtain ⟨e,eq⟩ := dy
    by_cases he : e < 6
    · have v : 2^e ≤ 32 := Nat.pow_le_pow_right (by decide) (Nat.le_of_lt_succ he)
      omega
    · rw [eq]
      exact Nat.pow_le_pow_right (n := 2) (i := 6) (by decide) (by omega)
  have near : g < 4*P.x g := by have := P.floor g; omega
  have short := P.clockBound g
  have upper : P.x g < 3^g := by
    have gt : g ≤ 2^(P.clock g) :=
      Nat.le_trans short (Nat.le_of_lt Nat.lt_two_pow_self)
    exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt (Nat.mul_le_mul_right _ gt) hi)
  have long : 2^(P.clock g) < 4*3^g := by
    apply Nat.lt_of_mul_lt_mul_right (a := g)
    calc
      2^(P.clock g)*g ≤ 2^(P.clock g)*(4*P.x g) :=
        Nat.mul_le_mul_left _ (Nat.le_of_lt near)
      _ = 4*P.X g := by unfold FloorPath.X; ac_rfl
      _ < 4*(g*3^g) := Nat.mul_lt_mul_of_pos_left hi (by decide)
      _ = 4*3^g*g := by ac_rfl
  refine ⟨g,P.x g,P.clock g,⟨dy,large,P.odd g,near,upper,short,long,lo,hi⟩,
    P.gaps g,P.length g,rfl,P.positive g,?_⟩
  change P.X g % 3^g = _
  rw [P.address, Nat.mul_add_mod]

/-- Conditional only. The universal exclusion used as input is OPEN. -/
theorem singleClockCriterion
    (exclude : ∀ g y t, Window g y t → ¬Landing g y t) :
    ∀ x, 0 < x → ∃ i, orbit x i = 1 := by
  intro x hx
  apply Classical.byContradiction
  intro h
  obtain ⟨g,y,t,w,l⟩ := obstruction hx (fun i eq => h ⟨i,eq⟩)
  exact exclude g y t w l

end Collatz.Trits

#print axioms Collatz.Trits.singleClockCriterion
#print axioms Collatz.Trits.Window.unique
