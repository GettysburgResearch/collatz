import Std

/-!
A moving error bound for fixed binary positions and a harmonic-weight
estimate on the resulting finite decomposition. The finite rounding test
and the decomposition for actual paths are proved in ADAPTIVE_WINDOW.md.
-/

namespace AdaptiveWindow

/-- Consecutive raw clocks between odd dates, in terms of the exponents. -/
def clock (e : Nat → Nat) (i : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => clock e i n + e (i+n)

theorem clock_head (e : Nat → Nat) (i n : Nat) :
    clock e i (n+1) = e i + clock e (i+1) n := by
  induction n with
  | zero => simp [clock]
  | succ n ih =>
    rw [clock, ih, clock.eq_2 e (i+1) n, Nat.add_assoc]
    rw [show i+(n+1)=i+1+n by omega]

/-- Absolute error at most 2^a in rounding D*x to the multiple 2^b U. -/
def Near (D b x U a : Nat) : Prop :=
  D*x ≤ 2^b*U + 2^a ∧ 2^b*U ≤ D*x + 2^a

theorem match_edge {D b x y U V s a c L : Nat}
    (h : 2^s*y=3*x+1) (hx : Near D b x U a) (hy : Near D b y V c)
    (left : a≤L) (right : s+c≤L) (sep : D+4*2^L<2^b) :
    2^s*V=3*U := by
  have h₁ := Nat.pow_le_pow_right (by decide : 0<2) left
  have h₂ := Nat.pow_le_pow_right (by decide : 0<2) right
  rw [Nat.pow_add] at h₂
  obtain ⟨ha,hb⟩ := hx
  obtain ⟨hc,hd⟩ := hy
  have hu := Nat.mul_le_mul_left (2^s) hc
  have hv := Nat.mul_le_mul_left (2^s) hd
  rw [Nat.mul_add,Nat.mul_left_comm _ D,h,Nat.mul_add D,Nat.mul_one,
    Nat.mul_left_comm D 3,Nat.mul_left_comm _ (2^b)] at hu hv
  apply Nat.le_antisymm
  · apply Nat.le_of_lt_succ
    apply Nat.lt_of_mul_lt_mul_left (a:=2^b)
    rw [Nat.mul_succ,Nat.mul_left_comm _ 3]
    omega
  · apply Nat.le_of_lt_succ
    apply Nat.lt_of_mul_lt_mul_left (a:=2^b)
    rw [Nat.mul_succ,Nat.mul_left_comm _ 3]
    omega

theorem join {x e : Nat → Nat} {D b a E M i h : Nat}
    (path : ∀ j, 2^(e j)*x (j+1)=3*x j+1)
    (limit : ∀ j, i≤j → j≤i+h → clock e j (M+1)≤E)
    (sep : D+4*2^(a+E)<2^b)
    (test : ∀ j, i≤j → j≤i+h → ∃ U, 0<U ∧ Near D b (x j) U (a+clock e j M)) :
    ∃ U V, 0<U ∧ 0<V ∧ Near D b (x i) U (a+clock e i M) ∧
      Near D b (x (i+h)) V (a+clock e (i+h) M) ∧
      2^(clock e i h)*V = 3^h*U := by
  obtain ⟨U,hU,hx⟩ := test i (by omega) (by omega)
  have chain (t : Nat) (ht : t≤h) :
      ∃ V, 0<V ∧ Near D b (x (i+t)) V (a+clock e (i+t) M) ∧
        2^(clock e i t)*V = 3^t*U := by
    induction t with
    | zero => exact ⟨U,hU,hx,by simp [clock]⟩
    | succ t ih =>
      obtain ⟨V,hV,hy,he⟩ := ih (by omega)
      obtain ⟨W,hW,hz⟩ := test (i+t+1) (by omega) (by omega)
      have h₁ := limit (i+t) (by omega) (by omega)
      have h₂ := h₁
      rw [clock] at h₁
      rw [clock_head] at h₂
      have hs := match_edge (path (i+t)) hy hz (by omega) (by omega) sep
      refine ⟨W,hW,hz,?_⟩
      rw [clock,Nat.pow_add,Nat.mul_assoc,hs,Nat.mul_left_comm _ 3,he,Nat.pow_succ']
      exact (Nat.mul_assoc _ _ _).symm
  obtain ⟨V,hV,hy,he⟩ := chain h (Nat.le_refl _)
  exact ⟨U,V,hU,hV,hx,hy,he⟩

/-- Choose a=A+a₀ and E=A+E₀. One copy of E suffices in the exponent. -/
theorem separation {D A a₀ E₀ b : Nat} (hD : D≤2^a₀)
    (hb : 2*A+a₀+E₀+3≤b) :
    D+4*2^(A+a₀+(A+E₀))<2^b := by
  let c:=A+a₀+(A+E₀)
  have hu := Nat.pow_le_pow_right (by decide : 0<2) (show a₀≤c by unfold c;omega)
  have hv := Nat.pow_le_pow_right (by decide : 0<2) (show c+3≤b by unfold c;omega)
  rw [Nat.pow_add] at hv
  have := Nat.two_pow_pos c
  change D+4*2^c < 2^b
  omega

theorem length_bound {D b x U V t h a : Nat}
    (hU : 0<U) (hu : Near D b x U a) (he : 2^t*V=3^h*U)
    (hl : 2^a≤x) (hd : D<2^b) : t≤x.log2 := by
  have hc := ((show Nat.Coprime 2 3 by decide).pow_left t).pow_right h
  have hh := hc.dvd_of_dvd_mul_left (show 2^t∣3^h*U from ⟨V,he.symm⟩)
  have hs := Nat.le_of_dvd hU hh
  have hp := Nat.mul_le_mul_right x hd
  rw [Nat.succ_mul] at hp
  have hk := hu.2
  have hx : U≤x := Nat.le_of_mul_le_mul_left (by omega : 2^b*U≤2^b*x) (Nat.two_pow_pos b)
  exact (Nat.le_log2 (by omega : x≠0)).mpr (Nat.le_trans hs hx)

#print axioms join
#print axioms separation
#print axioms length_bound
end AdaptiveWindow
namespace AdaptiveWindow

/-- Integer form of a harmonic number, with each summand scaled by H. -/
def bank (H : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => bank H k + H/(k+1)

def mass (L : Nat → Nat) (H i : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass L H i k + H/(2 * L (i+k))

theorem mass_append (L : Nat → Nat) (H i n k : Nat) :
    mass L H i (n+k) = mass L H i n + mass L H (i+n) k := by
  induction k with
  | zero => simp [mass]
  | succ k ih =>
    rw [← Nat.add_assoc n k 1, mass, ih, mass.eq_2 L H (i+n),
      Nat.add_assoc, Nat.add_assoc i n]

theorem bank_mono (H : Nat) {a b : Nat} (h : a≤b) :
    bank H a ≤ bank H b := by
  induction b with
  | zero => rw [show a=0 by omega];exact Nat.le_refl _
  | succ b ih =>
    by_cases ha : a=b+1
    · rw [ha];exact Nat.le_refl _
    · rw [bank]
      exact Nat.le_trans (ih (by omega)) (Nat.le_add_right _ _)

theorem bank_increase (H : Nat) {a b : Nat} (h : a≤2*b+1) :
    bank H a ≤ bank H b + H := by
  have hu (k : Nat) : bank H (b+k) ≤ bank H b + k*(H/(b+1)) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [← Nat.add_assoc, bank, Nat.succ_mul]
      have := Nat.div_le_div_left (a:=H) (show b+1≤b+k+1 by omega) (by omega)
      omega
  have h₁ := bank_mono H (show a≤b+(b+1) by omega)
  have h₂ := hu (b+1)
  have h₃ := Nat.mul_div_le H (b+1)
  omega

theorem bank_drop (H : Nat) {a b : Nat} (h : b≤a) :
    bank H b + (a-b)*(H/a) ≤ bank H a := by
  have hu (k : Nat) (hk : b+k≤a) :
      bank H b + k*(H/a) ≤ bank H (b+k) := by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [← Nat.add_assoc, bank, Nat.succ_mul]
      have h₁ := Nat.div_le_div_left (a:=H) (show b+k+1≤a by omega) (by omega)
      have h₂ := ih (by omega)
      omega
  have hh := hu (a-b) (by omega)
  rwa [Nat.add_sub_of_le h] at hh

/-- L records bit lengths along a raw shortcut path. -/
structure Pace (L : Nat → Nat) : Prop where
  down : ∀ i k, L i ≤ L (i+k) + k
  up : ∀ i k, L (i+k) ≤ L i + k

theorem mass_window {L : Nat → Nat} (H i n a : Nat)
    (h : ∀ t<n, a≤2*L (i+t)) (ha : 0<a) : mass L H i n ≤ n*(H/a) := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    rw [mass, Nat.succ_mul n]
    exact Nat.add_le_add (ih (by intro t ht; exact h t (by omega)))
      (Nat.div_le_div_left (h n (by omega)) ha)

theorem mass_front {L : Nat → Nat} (pace : Pace L) (H i n : Nat)
    (hn : n≤L i) :
    mass L H i n + bank H (L i - n) ≤ bank H (L i) := by
  induction n with
  | zero => simp [mass]
  | succ n ih =>
    have ha := pace.down i n
    have hu := Nat.div_le_div_left (a:=H) (show L i-n≤2*L (i+n) by omega) (by omega)
    have hv := ih (by omega)
    have he : bank H (L i-n)=bank H (L i-(n+1))+H/(L i-n) := by
      rw [show L i-n=L i-(n+1)+1 by omega]
      rw [bank]
    rw [mass]
    omega

theorem short_piece {L : Nat → Nat} (pace : Pace L) (H i n : Nat)
    (hn : n≤L i) :
    mass L H i n + 2 * bank H (L (i+n)) ≤ 2 * bank H (L i) + 3*H := by
  let k:=min n (L (i+n)/2)
  let p:=n-k
  have he : p+k=n := by unfold p k;omega
  have hi := pace.up i n
  have h₁ := bank_increase H (show L (i+n)≤2*L i+1 by omega)
  have h₂ := bank_increase H (show L (i+n)≤2*(L i-p)+1 by unfold p k; omega)
  have h₃ := mass_front pace H i p (by omega)
  have h₄ : mass L H (i+p) k ≤ H := by
    by_cases hk : k=0
    · simp [hk,mass]
    have hx : ∀ t<k, k≤2*L (i+p+t) := by
      intro t ht
      have hh := pace.up (i+p+t) (k-t)
      rw [show i+p+t+(k-t)=i+n by omega] at hh
      have : k≤L (i+n)/2 := Nat.min_le_right _ _
      omega
    exact Nat.le_trans (mass_window H (i+p) k k hx (by omega)) (Nat.mul_div_le _ _)
  have hs := mass_append L H i p k
  rw [he] at hs
  omega

theorem down_piece {L : Nat → Nat} (pace : Pace L) (H i n : Nat)
    (hn : 2*n≤L i) (hp : 0<L i) (fall : 2*L (i+n) + n ≤ 2*L i) :
    mass L H i n + 2 * bank H (L (i+n)) ≤ 2 * bank H (L i) := by
  have hu := mass_window (L:=L) H i n (L i) (by
    intro t ht
    have := pace.down i t
    omega) hp
  have hv := bank_drop H (show L (i+n)≤L i by omega)
  have hw := Nat.mul_le_mul_right (H/L i) (show n≤2*(L i-L (i+n)) by omega)
  rw [Nat.mul_assoc] at hw
  omega

end AdaptiveWindow
namespace AdaptiveWindow

/-- Sparse pieces lose at least d/2 bits on every d consecutive raw steps. -/
def Sparse (L : Nat → Nat) (d i n : Nat) : Prop :=
  ∀ t, t+d≤n → 2*L (i+t+d)+d ≤ 2*L (i+t)

theorem sparse_piece {L : Nat → Nat} (pace : Pace L) {d : Nat} (hd : 0<d)
    (floor : ∀ t, 2*d≤L t) (H i n : Nat) (hs : Sparse L d i n) :
    mass L H i n + 2 * bank H (L (i+n)) ≤ 2 * bank H (L i) + 3*H := by
  by_cases hn : n<d
  · exact short_piece pace H i n (by have := floor i;omega)
  have hp : 0<L i := by have := floor i;omega
  have h₁ := down_piece pace H i d (floor i) hp (by simpa using hs 0 (by omega))
  have ht : Sparse L d (i+d) (n-d) := by
    intro t hw
    have hh := hs (d+t) (by omega)
    simpa only [Nat.add_assoc] using hh
  have h₂ := sparse_piece pace hd floor H (i+d) (n-d) ht
  have h₃ := mass_append L H i d (n-d)
  rw [Nat.add_assoc, Nat.add_sub_of_le (by omega : d≤n)] at h₂
  rw [Nat.add_sub_of_le (by omega : d≤n)] at h₃
  omega
termination_by n
decreasing_by omega

/-- A cover by adjacent pieces with no gaps. -/
inductive Cover (L : Nat → Nat) (d i : Nat) : Nat → Nat → Prop
  | nil : Cover L d i 0 0
  | append {n k l : Nat} : Cover L d i n k →
      (l≤L (i+n) ∨ Sparse L d (i+n) l) → Cover L d i (n+l) (k+1)

theorem sum_cover {L : Nat → Nat} (pace : Pace L) {d : Nat} (hd : 0<d)
    (floor : ∀ t, 2*d≤L t) (H : Nat) {i n k : Nat} (cov : Cover L d i n k) :
    mass L H i n + 2*bank H (L (i+n)) ≤ 2*bank H (L i) + 3*k*H := by
  induction cov with
  | nil => simp [mass]
  | @append n k l _ piece ih =>
    have hp : mass L H (i+n) l + 2*bank H (L (i+n+l)) ≤ 2*bank H (L (i+n))+3*H :=
      piece.elim (short_piece pace H (i+n) l) (sparse_piece pace hd floor H (i+n) l)
    rw [mass_append, ←Nat.add_assoc, Nat.mul_succ, Nat.add_mul]
    omega

theorem harmonic {L : Nat → Nat} (pace : Pace L) {d : Nat} (hd : 0<d)
    (floor : ∀ t, 2*d≤L t) (H : Nat) {i n k hits : Nat}
    (cov : Cover L d i n k) (count : k≤4*hits+3) :
    mass L H i n + 2*bank H (L (i+n)) ≤
      2*bank H (L i) + (12*hits+9)*H := by
  have hu := sum_cover pace hd floor H cov
  have hv := Nat.mul_le_mul_right H (show 3*k≤12*hits+9 by omega)
  omega

/-- The bit lengths of consecutive shortcut states move by at most one. -/
theorem integer_pace {x : Nat → Nat}
    (he : ∀ i, x i ≤ 2*x (i+1) ∧ x (i+1) ≤ 2*x i) :
    Pace (fun i => (x i).log2+1) := by
  have basic (a b : Nat)  (h : a≤2*b) : a.log2≤b.log2+1 := by
    by_cases ha : a=0
    · rw [ha]; exact Nat.zero_le _
    have hu := Nat.log2_self_le ha
    have hv := Nat.mul_lt_mul_of_pos_left (Nat.lt_log2_self (n:=b)) (by decide : 0<2)
    rw [←Nat.pow_succ'] at hv
    have hw : 2^a.log2 < 2^(b.log2+1+1) := by omega
    apply Nat.le_of_not_gt; intro hn
    have hx := Nat.pow_le_pow_right (by decide : 0<2)
      (show b.log2+1+1≤a.log2 by omega)
    omega
  constructor
  · intro i k
    induction k with
    | zero => simp
    | succ k ih =>
      have hu := basic _ _ (he (i+k)).1
      rw [← Nat.add_assoc i k]
      omega
  · intro i k
    induction k with
    | zero => simp
    | succ k ih =>
      have hu := basic _ _ (he (i+k)).2
      rw [← Nat.add_assoc i k]
      omega

#print axioms harmonic
#print axioms integer_pace
end AdaptiveWindow
