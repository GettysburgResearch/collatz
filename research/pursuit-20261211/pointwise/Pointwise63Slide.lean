import Std

/-!
Fixed absolute bands on an ordinary odd trajectory with unbounded
halving counts. The proof uses a sliding sum of consecutive counts
and the powers of two modulo a fixed power of three.
-/

namespace Pointwise63Slide

/-- Consecutive positive odd states and the exact numbers of divisions
by two after applying the odd numerator 3x+1. -/
structure OddPath (x e : Nat → Nat) : Prop where
  positive : ∀ i, 0 < x i
  odd : ∀ i, x i % 2 = 1
  coast : ∀ i, 0 < e i
  step : ∀ i, 2^(e i)*x (i+1) = 3*x i+1

/-- The low position j and the high position j+len-1 are in the closed
band [A,B], and the corresponding len-bit integer is w. -/
def Hit (x A B len w : Nat) : Prop :=
  ∃ j, A ≤ j ∧ j+len ≤ B+1 ∧ x / 2^j % 2^len = w

/-! ### Doubling through the units modulo powers of three -/

theorem ternary_lift (n : Nat) :
    ∃ u, 2^(2*3^n) = 1+3^(n+1)*u ∧ u%3=1 := by
  induction n with
  | zero => exact ⟨1,by decide,by decide⟩
  | succ n ih =>
    obtain ⟨u,eq,hu⟩ := ih
    refine ⟨u+3^(n+1)*u^2+3^(n+1)*3^n*u^3,?_,?_⟩
    · rw [Nat.pow_succ 3 n, ← Nat.mul_assoc 2, Nat.pow_mul 2 _ 3, eq]
      rw [Nat.pow_succ 3 (n+1),Nat.pow_succ 3 n]
      grind
    · rw [Nat.pow_succ' (m:=3) (n:=n)]
      rw [show u+3*3^n*u^2+3*3^n*3^n*u^3 =
        u+3*(3^n*u^2+3^n*3^n*u^3) by grind, Nat.add_mul_mod_self_left,hu]

theorem update {p d u r : Nat} (hp : 0 < p) (div : 3 ∣ p)
    (hd : d=1+p*u) (hu : u%3=1) :
    d*r%p = r%p ∧ d*r%3 = r%3 ∧
    d*r/p%3 = (r/p+r)%3 := by
  have e : d*r = r + p*(u*r) := by rw [hd]; grind
  rw [e, Nat.add_mul_mod_self_left, Nat.add_mul_div_left _ _ hp]
  have h : u*r%3=r%3 := by rw [Nat.mul_mod,hu,Nat.one_mul,Nat.mod_mod]
  refine ⟨rfl,?_,?_⟩
  · obtain ⟨k,hk⟩ := div
    rw [hk,Nat.mul_assoc 3,Nat.add_mul_mod_self_left]
  · rw [Nat.add_mod, h,Nat.add_mod_mod,Nat.mod_add_mod]

theorem next_digit {p d u r z : Nat} (hp : 0 < p) (div : 3 ∣ p)
    (hd : d=1+p*u) (hu : u%3=1) (unit : r%3 ≠ 0)
    (same : r%p=z%p) :
    ∃ j, j<3 ∧ d^j*r%(p*3) = z%(p*3) := by
  obtain ⟨e₁,m₁,t₁⟩ := update (r:=r) hp div hd hu
  obtain ⟨e₂,_,t₂⟩ := update (r:=d*r) hp div hd hu
  have lift (v : Nat) (h : v%p=z%p) (h' : v/p%3=z/p%3) :
      v%(p*3)=z%(p*3) := by
    rw [Nat.mod_mul,Nat.mod_mul (x:=z),h,h']
  by_cases a : r/p%3=z/p%3
  · exact ⟨0,by decide,by simpa using lift r same a⟩
  by_cases b : d*r/p%3=z/p%3
  · exact ⟨1,by decide,by simpa using lift _ (e₁.trans same) b⟩
  have c : d*(d*r)/p%3=z/p%3 := by
    rw [Nat.add_mod] at t₁ t₂
    rw [m₁,t₁] at t₂
    have h : ∀ a b c : Fin 3, b.val≠0 → a.val≠c.val → (a.val+b.val)%3≠c.val → ((a.val+b.val)%3+b.val)%3=c.val := by decide
    rw [t₂]
    apply h ⟨r/p%3,by omega⟩ ⟨r%3,by omega⟩ ⟨z/p%3,by omega⟩ unit a
    exact fun e => b (t₁.trans e)
  refine ⟨2,by decide,?_⟩
  rw [Nat.pow_two,Nat.mul_assoc d d]
  exact lift _ (e₂.trans (e₁.trans same)) c

theorem unit_grid (n y z : Nat) (hy : y%3≠0) (hz : z%3≠0) :
    ∃ i, i < 2*3^n ∧ 2^i*y%3^(n+1) = z%3^(n+1) := by
  induction n with
  | zero =>
    by_cases h : y%3=z%3
    · exact ⟨0,by decide,by simpa using h⟩
    · exact ⟨1,by decide,by change 2*y%3=z%3; omega⟩
  | succ n ih =>
    obtain ⟨i,hi,e⟩ := ih
    obtain ⟨u,hu,hmod⟩ := ternary_lift n
    have hy' : 2^i*y%3≠0 := by
      intro h
      have d := Nat.dvd_of_mod_eq_zero h
      have c : Nat.Coprime 3 2 := by decide
      exact hy (Nat.dvd_iff_mod_eq_zero.mp ((c.pow_right i).dvd_of_dvd_mul_left d))
    obtain ⟨j,hj,eq⟩ := next_digit (Nat.pow_pos (by decide : 0<3))
      (Nat.div_pow_of_pos 3 (n+1) (by omega)) hu hmod hy' e
    refine ⟨2*3^n*j+i,?_,?_⟩
    · have le := Nat.mul_le_mul_left (2*3^n) (show j ≤ 2 by omega)
      rw [Nat.pow_succ 3 n]
      omega
    · rw [Nat.pow_add,Nat.pow_mul 2 _ j,Nat.mul_assoc,Nat.pow_succ 3 (n+1)]
      exact eq


/-! ### Reading the word from a fixed rational grid -/

theorem interior_unit {V W w : Nat} (wp : 0 < W) (large : 4*W ≤ V)
    (hw : w < W) :
    ∃ z, z<V ∧ z%3≠0 ∧ V*w < W*z ∧ W*z < V*(w+1) := by
  let a := V*w/W
  have h : W*a ≤ V*w := Nat.mul_div_le _ _
  have h' : V*w < W*a+W := by
    have h0 := Nat.lt_div_mul_add (a:=V*w) wp
    rw [Nat.mul_comm _ W] at h0
    exact h0
  have z : ∃ z, a+1≤z ∧ z≤a+2 ∧ z%3≠0 := by
    by_cases b : (a+1)%3 = 0
    · exact ⟨a+2,by omega,by omega,by omega⟩
    · exact ⟨a+1,by omega,by omega,b⟩
  obtain ⟨z,hz,hz',unit⟩ := z
  have zl := Nat.mul_le_mul_left W hz
  have zu := Nat.mul_le_mul_left W hz'
  rw [Nat.mul_add,Nat.mul_one] at zl
  rw [Nat.mul_add] at zu
  have upper : W*z < V*(w+1) := by rw [Nat.mul_add,Nat.mul_one]; omega
  have zV : z<V := by
    apply Nat.lt_of_mul_lt_mul_left (a:=W)
    rw [Nat.mul_comm W V]
    exact Nat.lt_of_lt_of_le upper (Nat.mul_le_mul_left _ hw)
  exact ⟨z,zV,unit,by omega,upper⟩

/-- A positive offset below the available bit of precision cannot
move a grid point out of the designated word. -/
theorem read_word {V W z w t x E J C : Nat}
    (hv : 0 < V) (he : 0 < E)
    (eq : V*E*x+E*C = (E*J)*(V*(W*t)+W*z))
    (lower : V*w < W*z) (upper : W*z < V*(w+1))
    (err : E*C < E*J) (hw : w<W) : x/J%W=w := by
  have hp := Nat.mul_pos hv he
  have lo : (W*t+w)*J ≤ x := by
    apply Nat.le_of_mul_le_mul_left _ hp
    have h := Nat.mul_le_mul_left (E*J) (show V*w+1 ≤ W*z by omega)
    have f : V*E*((W*t+w)*J)+E*J ≤ (E*J)*(V*(W*t)+W*z) := by
      calc
        _ = (E*J)*(V*(W*t))+(E*J)*(V*w+1) := by grind
        _ ≤ (E*J)*(V*(W*t))+(E*J)*(W*z) := Nat.add_le_add_left h _
        _ = _ := (Nat.mul_add _ _ _).symm
    rw [Nat.mul_assoc V E x] at eq
    rw [Nat.mul_assoc V E x]
    omega
  have hi : x < (W*t+w+1)*J := by
    apply Nat.lt_of_mul_lt_mul_left (a:=V*E)
    have jl : 0 < E*J := by omega
    have h := Nat.mul_lt_mul_of_pos_left upper jl
    calc
      _ ≤ V*E*x+E*C := Nat.le_add_right _ _
      _ = (E*J)*(V*(W*t)+W*z) := eq
      _ = (E*J)*(V*(W*t))+(E*J)*(W*z) := Nat.mul_add _ _ _
      _ < (E*J)*(V*(W*t))+(E*J)*(V*(w+1)) := Nat.add_lt_add_left h _
      _ = _ := by grind
  rw [Nat.div_eq_of_lt_le lo hi,Nat.mul_add_mod,Nat.mod_eq_of_lt hw]

theorem physical_hit {x y C n k s i len w z A B : Nat}
    (eq : 2^s*y = 3^(n+1)*x+C)
    (grid : 2^i*(2^(s-k)*y)%3^(n+1)=z)
    (lo : 3^(n+1)*w < 2^len*z)
    (hi : 2^len*z < 3^(n+1)*(w+1))
    (hw : w < 2^len)
    (err : 2^i*2^len*C < 2^k)
    (ha : A+i+len ≤ k) (hb : k ≤ B+1) (hs : k≤s) :
    Hit x A B len w := by
  let t := 2^i*(2^(s-k)*y)/3^(n+1)
  let j := k-(i+len)
  have repr : 2^i*(2^(s-k)*y)=3^(n+1)*t+z := by
    rw [← grid]
    exact (Nat.div_add_mod _ _).symm
  have kj : 2^i*2^len*2^j=2^k := by
    rw [← Nat.pow_add, ← Nat.pow_add, Nat.add_sub_of_le (by omega : i+len≤k)]
  have ks : 2^k*2^(s-k)=2^s := by rw [← Nat.pow_add, Nat.add_sub_of_le hs]
  refine ⟨j,by unfold j; omega,by unfold j; omega,?_⟩
  apply read_word (t:=t) (C:=C) (V:=3^(n+1)) (E:=2^i*2^len)
    (Nat.pow_pos (by decide)) (Nat.mul_pos (Nat.two_pow_pos _) (Nat.two_pow_pos _))
    _ lo hi (by rw [kj]; exact err) hw
  calc
    _ = (2^i*2^len)*(3^(n+1)*x+C) := by rw [Nat.mul_add]; ac_rfl
    _ = (2^i*2^len)*(2^s*y) := by rw [eq]
    _ = 2^k*(2^len*(2^i*(2^(s-k)*y))) := by rw [← ks]; ac_rfl
    _ = _ := by rw [repr,kj,Nat.mul_add (2^len)]; ac_rfl


/-! ### The division clock and its elementary height bound -/

def span (e : Nat → Nat) (i : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => span e i n + e (i+n)

theorem span_shift (e : Nat → Nat) (i n : Nat) :
    span e i (n+1) = e i + span e (i+1) n := by
  induction n with
  | zero => simp [span]
  | succ n ih =>
    rw [span,ih,span.eq_2 e (i+1) n, Nat.add_assoc]
    rw [show i+(n+1)=i+1+n by omega]

theorem suffix_le (e : Nat → Nat) {i j n k : Nat}
    (left : i≤j) (right : j+k=i+n) : span e j k ≤ span e i n := by
  induction n generalizing i with
  | zero =>
    have hk : k=0 := by omega
    simp [hk,span]
  | succ n ih =>
    by_cases h : i=j
    · have hk : k=n+1 := by omega
      simp [h,hk]
    rw [span_shift]
    exact Nat.le_trans (ih (by omega : i+1≤j) (by omega)) (Nat.le_add_left _ _)

theorem seed_bound {x e : Nat → Nat} (path : OddPath x e) (i n : Nat) :
    2^(span e i n)*x (i+n) ≤ 2^(2*n)*x i := by
  induction n with
  | zero => simp [span]
  | succ n ih =>
    have h : 3*x (i+n)+1 ≤ 4*x (i+n) := by
      have p := path.positive (i+n)
      omega
    calc
      _ = 2^(span e i n)*(3*x (i+n)+1) := by
        rw [span,Nat.pow_add,Nat.mul_assoc,← Nat.add_assoc i n 1,path.step]
      _ ≤ 2^(span e i n)*(4*x (i+n)) := Nat.mul_le_mul_left _ h
      _ = 4*(2^(span e i n)*x (i+n)) := by ac_rfl
      _ ≤ 4*(2^(2*n)*x i) := Nat.mul_le_mul_left _ ih
      _ = 2^(2*(n+1))*x i := by
        rw [show 2*(n+1)=2*n+2 by omega,Nat.pow_add]
        change _ = 2^(2*n)*4*x i
        ac_rfl

/-- Some later n-coast sum is small, or else one gets an infinite
strictly decreasing sequence of positive integers. -/
theorem seed {x e : Nat → Nat} (path : OddPath x e) (n N : Nat) :
    ∃ i, N ≤ i ∧ span e i n ≤ 2*n := by
  suffices h : ∀ z i, x i=z → ∃ j, i ≤ j ∧ span e j n ≤ 2*n from h _ N rfl
  intro z
  induction z using Nat.strongRecOn with
  | ind z ih =>
    intro i e'
    by_cases k : span e i n ≤ 2*n
    · exact ⟨i,Nat.le_refl _,k⟩
    have h : x (i+n)<x i := by
      apply Nat.lt_of_mul_lt_mul_left (a:=2^(2*n))
      have g := Nat.pow_lt_pow_right (by decide : 1<2) (Nat.lt_of_not_ge k)
      exact Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_right g (path.positive _))
        (seed_bound path i n)
    obtain ⟨j,hj,b⟩ := ih (x (i+n)) (by omega) (i+n) rfl
    exact ⟨j,by omega,b⟩

theorem unit_end {x e : Nat → Nat} (path : OddPath x e) (i : Nat) :
    x (i+1)%3≠0 := by
  intro h
  have e' := path.step i
  have a := congrArg (· % 3) e'
  rw [Nat.mul_mod,h] at a
  omega

theorem odd_affine {x e : Nat → Nat} (path : OddPath x e) (i n : Nat) :
    ∃ C, 2^(span e i (n+1))*x (i+(n+1)) = 3^(n+1)*x i+C ∧
      C ≤ 2^(span e i n)*3^(n+1) := by
  induction n with
  | zero => exact ⟨1,by simpa [span] using path.step i,by simp [span]⟩
  | succ n ih =>
    obtain ⟨C,eq,b⟩ := ih
    refine ⟨3*C + 2^(span e i (n+1)),?_,?_⟩
    · rw [span.eq_2 e i (n+1),Nat.pow_add,Nat.mul_assoc,
        ← Nat.add_assoc i (n+1) 1,path.step,Nat.mul_add,
        Nat.mul_left_comm (2^(span e i (n+1))) 3,eq,Nat.mul_one,
        Nat.pow_succ 3 (n+1),Nat.mul_add]
      ac_rfl
    · have le : 2^(span e i n+1) ≤ 2^(span e i (n+1)) := by
        apply Nat.pow_le_pow_right (by decide)
        rw [span.eq_2 e i n]
        have h := path.coast (i+n)
        omega
      have p : 2 ≤ 3^(n+1+1) :=
        Nat.le_trans (show 2≤3^1 by decide) (Nat.pow_le_pow_right (by decide) (by omega))
      have t := Nat.mul_le_mul_right (3^(n+1+1)) le
      rw [Nat.pow_succ 2, Nat.mul_right_comm _ 2] at t
      have c : 3*C ≤ 2^(span e i n)*3^(n+1+1) := by
        calc
          _ ≤ 3*(2^(span e i n)*3^(n+1)) := Nat.mul_le_mul_left _ b
          _ = _ := by rw [Nat.pow_succ 3 (n+1)]; ac_rfl
      have h := Nat.mul_le_mul_left (2^(span e i (n+1))) p
      omega


/-! ### An obstructed crossing bounds every later coast -/

/-- The constants are deliberately generous. -/
def testCount (n : Nat) : Nat := 2*3^n
def margin (n len : Nat) : Nat := testCount n + len + 2*(n+1)+1
def level (n len A : Nat) : Nat := A + testCount n + len + 2*n
def width (n len : Nat) : Nat := level n len 0 + (n+1)*margin n len

/-- Crossing the absolute level in a sufficiently long last coast
forces the word in the initial odd state of this group. -/
theorem crossing {x e : Nat → Nat} (path : OddPath x e)
    {n len w A B i : Nat} (large : 4*2^len ≤ 3^(n+1)) (hw : w<2^len)
    (wide : level n len A ≤ B+1)
    (before : span e i n+margin n len ≤ B+1)
    (coast : margin n len ≤ e (i+n))
    (after : level n len A ≤ span e i (n+1)) :
    Hit (x i) A B len w := by
  let p := span e i n
  let s := span e i (n+1)
  let k := min s (B+1)
  have k₁ : p + margin n len ≤ k := by
    unfold p k s
    rw [span.eq_2 e i n]
    omega
  have k₂ : level n len A ≤ k := by unfold k s; omega
  have k₃ : k ≤ s := Nat.min_le_left _ _
  have k₄ : k ≤ B+1 := Nat.min_le_right _ _
  let y := x (i+(n+1))
  have hy : y%3≠0 := by
    unfold y
    rw [← Nat.add_assoc]
    exact unit_end path _
  have hz : 2^(s-k)*y%3≠0 := by
    intro h
    have c : Nat.Coprime 3 2 := by decide
    exact hy (Nat.dvd_iff_mod_eq_zero.mp
      ((c.pow_right (s-k)).dvd_of_dvd_mul_left (Nat.dvd_of_mod_eq_zero h)))
  obtain ⟨z,zv,zu,lo,hi⟩ := interior_unit (Nat.two_pow_pos _) large hw
  obtain ⟨j,hj,grid⟩ := unit_grid n _ _ hz zu
  rw [Nat.mod_eq_of_lt zv] at grid
  obtain ⟨C,eq,b⟩ := odd_affine path i n
  have bound : C ≤ 2^p*2^(2*(n+1)) := by
    apply Nat.le_trans b
    apply Nat.mul_le_mul_left
    rw [Nat.pow_mul]
    exact Nat.pow_le_pow_left (by decide) _
  have err : 2^j*2^len*C < 2^k := by
    calc
      _ ≤ 2^j*2^len*(2^p*2^(2*(n+1))) := Nat.mul_le_mul_left _ bound
      _ = 2^(j+len+(p+2*(n+1))) := by rw [Nat.pow_add,Nat.pow_add,Nat.pow_add]
      _ < _ := Nat.pow_lt_pow_right (by decide) (by
        unfold margin testCount at k₁
        omega)
  exact physical_hit eq grid lo hi hw err (by
    unfold level testCount at k₂
    omega) k₄ k₃

/-- Every suffix of the preceding n-coast window lies below its
own affine bound. This invariant handles arbitrarily many small
increments without allowing an accumulated drift. -/
def Safe (e : Nat → Nat) (i n Q U : Nat) : Prop :=
  ∀ j k, i ≤ j → j+k=i+n → span e j k ≤ Q+k*U

theorem safe_start {e : Nat → Nat} {i n Q : Nat} (U : Nat)
    (h : span e i n ≤ Q) : Safe e i n Q U := by
  intro j k left right
  exact Nat.le_trans (suffix_le e left right) (Nat.le_trans h (Nat.le_add_right _ _))

theorem safe_step {e : Nat → Nat} {i n Q U : Nat}
    (h : Safe e i n Q U) (rule : U ≤ e (i+n) → span e i (n+1) < Q) :
    Safe e (i+1) n Q U := by
  by_cases big : U ≤ e (i+n)
  · apply safe_start
    have b := rule big
    rw [span_shift] at b
    omega
  intro j k left right
  cases k with
  | zero => simp [span]
  | succ k =>
    have h' := h j k (by omega) (by omega)
    rw [span,show j+k=i+n by omega, Nat.succ_mul]
    omega

theorem trapped {x e : Nat → Nat} (path : OddPath x e)
    {n len w A B : Nat} (large : 4*2^len ≤ 3^(n+1)) (hw : w<2^len)
    (wide : A + width n len ≤ B)
    {N : Nat} (miss : ∀ j, N ≤ j → ¬ Hit (x j) A B len w) :
    ∃ K, ∀ j, K ≤ j → e j < level n len A + margin n len := by
  obtain ⟨i,hi,small⟩ := seed path n N
  have w' : level n len A + n*margin n len + margin n len ≤ B := by
    unfold width level at *
    rw [Nat.add_mul, Nat.one_mul] at wide
    omega
  have all (t : Nat) : Safe e (i+t) n (level n len A) (margin n len) := by
    induction t with
    | zero => exact safe_start _ (by rw [Nat.add_zero]; unfold level; omega)
    | succ t ih =>
      rw [← Nat.add_assoc]
      apply safe_step ih
      intro coast
      have before := ih (i+t) n (by omega) rfl
      apply Nat.lt_of_not_ge
      intro after
      apply miss (i+t) (by omega)
      exact crossing path large hw (by omega) (by omega) coast after
  refine ⟨i+n,?_⟩
  intro j hj
  obtain ⟨t,ht⟩ := Nat.exists_eq_add_of_le hj
  have e' : j=i+t+n := by omega
  rw [e']
  by_cases c : margin n len ≤ e (i+t+n)
  · have before := all t (i+t) n (by omega) rfl
    have f : span e (i+t) (n+1) < level n len A := by
      apply Nat.lt_of_not_ge
      intro after
      exact miss (i+t) (by omega) (crossing path large hw (by omega) (by omega) c after)
    rw [span] at f
    omega
  omega

/-- Every fixed binary word recurs in each absolute band of this
fixed width if the ordinary halving counts are unbounded. -/
theorem unbounded_recurrence {x e : Nat → Nat} (path : OddPath x e)
    (unbounded : ∀ N L, ∃ j, N ≤ j ∧ L ≤ e j)
    {len w : Nat} (hw : w<2^len) (A N : Nat) :
    ∃ j, N ≤ j ∧ Hit (x j) A (A+width (len+1) len) len w := by
  have large : 4*2^len ≤ 3^(len+1+1) := by
    calc
      _ = 2^(len+1+1) := by rw [Nat.pow_succ 2 (len+1),Nat.pow_succ 2 len]; omega
      _ ≤ _ := Nat.pow_le_pow_left (by decide) _
  apply Classical.byContradiction
  intro bad
  have miss : ∀ j, N ≤ j → ¬ Hit (x j) A (A+width (len+1) len) len w :=
    fun j hj h => bad ⟨j,hj,h⟩
  obtain ⟨K,hK⟩ := trapped path large hw (Nat.le_refl _) miss
  obtain ⟨j,hj,he⟩ := unbounded K (level (len+1) len A + margin (len+1) len)
  exact Nat.not_lt_of_ge he (hK j hj)


/-! ### The bounded-coast branch, conditional on the finite window test -/

/-- U is a high multiple within 2^a of the integer D*x. -/
def Rounded (D a b x U : Nat) : Prop :=
  D*x ≤ 2^b*U+2^a ∧ 2^b*U ≤ D*x+2^a

theorem rounded_step {D a b x y U V s E : Nat}
    (lim : s≤E) (step : 2^s*y=3*x+1)
    (wide : D+(3+2^E)*2^a < 2^b)
    (hx : Rounded D a b x U) (hy : Rounded D a b y V) :
    2^s*V=3*U := by
  have bound : D+(3+2^s)*2^a < 2^b := by
    have h := Nat.mul_le_mul_right (2^a)
      (Nat.pow_le_pow_right (by decide : 0<2) lim)
    rw [Nat.add_mul] at wide ⊢
    omega
  rw [Nat.add_mul] at bound
  obtain ⟨hx₁,hx₂⟩ := hx
  obtain ⟨hy₁,hy₂⟩ := hy
  have q := Nat.mul_le_mul_left (2^s) hy₁
  have p := Nat.mul_le_mul_left (2^s) hy₂
  rw [Nat.mul_add, Nat.mul_left_comm _ D, step, Nat.mul_add D, Nat.mul_one,
      Nat.mul_left_comm D 3, Nat.mul_left_comm _ (2^b)] at p q
  apply Nat.le_antisymm
  · apply Nat.le_of_lt_succ
    apply Nat.lt_of_mul_lt_mul_left (a:=2^b)
    rw [Nat.mul_succ,Nat.mul_left_comm _ 3]
    omega
  · apply Nat.le_of_lt_succ
    apply Nat.lt_of_mul_lt_mul_left (a:=2^b)
    rw [Nat.mul_succ,Nat.mul_left_comm _ 3]
    omega

theorem rounded_divisibility {x e : Nat → Nat} (path : OddPath x e)
    {D a b E : Nat} (bounded : ∀ i, e i ≤ E)
    (wide : D+(3+2^E)*2^a < 2^b)
    {i U : Nat} (u : Rounded D a b (x i) U)
    (tail : ∀ j, i ≤ j → ∃ V, Rounded D a b (x j) V)
    (t : Nat) : 2^t ∣ U := by
  induction t generalizing i U with
  | zero => simp
  | succ t ih =>
    obtain ⟨V,hv⟩ := tail (i+1) (by omega)
    have h := rounded_step (bounded i) (path.step i) wide u hv
    have c : Nat.Coprime 2 3 := by decide
    apply (c.pow_left (t+1)).dvd_of_dvd_mul_left
    rw [← h,Nat.pow_succ' (m:=2) (n:=t)]
    exact Nat.mul_dvd_mul (Nat.div_pow_of_pos 2 _ (path.coast i))
      (ih hv (fun j hj => tail j (by omega)))

/-- Given the finite test implication explained in the written note,
an escaping physical path with a fixed coast bound has a hit
arbitrarily late. -/
theorem bounded_recurrence_of_rounding {x e : Nat → Nat} (path : OddPath x e)
    (escaping : ∀ H, ∃ i, ∀ j, i ≤ j → H ≤ x j)
    {A B len w D a b E H : Nat} (bounded : ∀ i, e i ≤ E)
    (wide : D+(3+2^E)*2^a < 2^b)
    (test : ∀ i, H ≤ x i → (∀ j, i ≤ j → ¬Hit (x j) A B len w) →
      ∃ U, 0<U ∧ Rounded D a b (x i) U)
    (N : Nat) : ∃ j, N ≤ j ∧ Hit (x j) A B len w := by
  obtain ⟨K,hK⟩ := escaping H
  apply Classical.byContradiction
  intro bad
  have good (i : Nat) (hi : K+N≤i) :=
    test i (hK _ (by omega)) (fun j hj h => bad ⟨j,by omega,h⟩)
  obtain ⟨U,pu,hu⟩ := good (K+N) (Nat.le_refl _)
  have div : 2^U ∣ U := by
    apply rounded_divisibility path bounded wide hu
    intro j hj
    obtain ⟨V,_,hv⟩ := good j hj
    exact ⟨V,hv⟩
  exact Nat.not_lt_of_ge (Nat.le_of_dvd pu div) Nat.lt_two_pow_self

end Pointwise63Slide

#print axioms Pointwise63Slide.unit_grid
#print axioms Pointwise63Slide.crossing
#print axioms Pointwise63Slide.trapped
#print axioms Pointwise63Slide.unbounded_recurrence
#print axioms Pointwise63Slide.bounded_recurrence_of_rounding
