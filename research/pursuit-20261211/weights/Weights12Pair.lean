import Std

/-!
Finite arithmetic for the block estimate (11) in PROFILE_ENERGY.md.
All counts use the lower and upper intercept numerators before division.
-/
namespace Weights12.Pair

def T (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def walk (x : Nat) : Nat → Nat
  | 0 => x
  | i+1 => T (walk x i)

def Q (x : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => Q x i + walk x i % 2

def B (x : Nat) : Nat → Nat
  | 0 => 0
  | i+1 => 3^(walk x i % 2)*B x i + 2^i*(walk x i % 2)

theorem step (x : Nat) : 2*T x = 3^(x%2)*x + x%2 := by
  by_cases h : x%2=0
  · simp [T, h]; omega
  · have hx : x%2=1 := by omega
    simp [T, hx]; omega

theorem affine (x i : Nat) :
    2^i * walk x i = 3^(Q x i)*x + B x i := by
  induction i with
  | zero => simp [walk, Q, B]
  | succ i ih =>
    rw [walk, B, Q, Nat.pow_add, Nat.pow_succ, Nat.mul_assoc, step]
    grind

theorem same_mod {x y z p a b : Nat} (h : x+z+p*a=y+z+p*b) : x%p=y%p := by
  refine Nat.mod_eq_mod_iff.mpr ⟨a,b,?_⟩
  rw [Nat.mul_comm a, Nat.mul_comm b]
  omega

theorem same_quot_mod {x y p : Nat} (h : x/p=y/p) (g : x%p=y%p) : x=y := by
  have hx := Nat.div_add_mod x p
  have hy := Nat.div_add_mod y p
  rw [h,g] at hx
  omega

theorem same_input_le {x y a p : Nat} (ha : p.Coprime a)
    (h : a*x%p=a*y%p) (he : x≤y) (hy : y<p) : x=y := by
  have hmod : (a*(y-x))%p=0 := by
    have hm : (a*(y-x)) % p = 0 % p := by
      obtain ⟨k,l,g⟩ := Nat.mod_eq_mod_iff.mp h
      refine Nat.mod_eq_mod_iff.mpr ⟨l,k,?_⟩
      rw [Nat.mul_sub]
      have := Nat.mul_le_mul_left a he
      omega
    simpa using hm
  have hd := ha.dvd_of_dvd_mul_left (Nat.dvd_of_mod_eq_zero hmod)
  have := Nat.eq_zero_of_dvd_of_lt hd (by omega)
  omega

theorem same_input {x y a p : Nat} (ha : p.Coprime a)
    (h : a*x%p=a*y%p) (hx : x<p) (hy : y<p) : x=y := by
  rcases Nat.le_total x y with he|he
  · exact same_input_le ha h he hy
  · exact (same_input_le ha h.symm he hx).symm

/-- Fixed counts, a fixed pair of output residues, and bounded intercepts.
For the application, M = 2^i, D = 2^l, g = 3^G and A = 3^q. -/
structure Witness (M D g K A C U V x u v : Nat) : Prop where
  inside : x < M*D
  low : u ≤ K*M
  high : v ≤ K*M
  first : ∃ a, A*x+u = M*U + (M*D)*a
  second : ∃ b, g*(A*x)+C+v = M*V + (M*D)*b

def residual (M g K V u v : Nat) := g*u + K*M + M*V - v

def rows (g K D : Nat) := (3*g*K)/D + 1
def width (M K g : Nat) := K*M/g + 1

def code (M D g K V u v : Nat) :=
  residual M g K V u v / (M*D) * width M K g + v/g

section
variable {M D g K A C U V x y u v u' v' : Nat}

theorem fixed_residual (w : Witness M D g K A C U V x u v) :
    residual M g K V u v % (M*D) = (g*(M*U)+C+K*M)%(M*D) := by
  obtain ⟨a,ha⟩ := w.first
  obtain ⟨b,hb⟩ := w.second
  have hr : residual M g K V u v + v = g*u + K*M + M*V :=
    Nat.sub_add_cancel (by have := w.high; omega)
  refine Nat.mod_eq_mod_iff.mpr ⟨b,g*a,?_⟩
  grind

theorem code_lt (w : Witness M D g K A C U V x u v)
    (hm : 0<M) (hd : 0<D) (hg : D≤g) (hk : 0<K) (hv : V<D) :
    code M D g K V u v < rows g K D * width M K g := by
  have ha : K*M ≤ g*(K*M) := Nat.le_mul_of_pos_left _ (by omega)
  have hb : M*V ≤ g*(K*M) := by
    calc
      _ ≤ M*g := Nat.mul_le_mul_left M (by omega)
      _ ≤ K*(M*g) := Nat.le_mul_of_pos_left _ hk
      _ = _ := by ac_rfl
  have hc : g*u ≤ g*(K*M) := Nat.mul_le_mul_left _ w.low
  have hr : residual M g K V u v ≤ M*(3*g*K) := by
    unfold residual
    rw [show M*(3*g*K) = 3*(g*(K*M)) by ac_rfl]
    omega
  have hq : residual M g K V u v / (M*D) ≤ 3*g*K/D := by
    apply (Nat.le_div_iff_mul_le hd).mpr
    apply Nat.le_of_mul_le_mul_left _ hm
    calc
      _ = residual M g K V u v / (M*D) * (M*D) := by ac_rfl
      _ ≤ residual M g K V u v := Nat.div_mul_le_self _ _
      _ ≤ _ := hr
  have hv' : v/g < width M K g := Nat.lt_succ_of_le (Nat.div_le_div_right w.high)
  unfold code rows
  rw [Nat.succ_mul]
  exact Nat.add_lt_add_of_le_of_lt (Nat.mul_le_mul_right _ hq) hv'

theorem code_injective (w : Witness M D g K A C U V x u v)
    (z : Witness M D g K A C U V y u' v')
    (hg : 0<g) (hp : (M*D).Coprime A)
    (he : code M D g K V u v = code M D g K V u' v') : x=y := by
  have hv : v/g < width M K g := Nat.lt_succ_of_le (Nat.div_le_div_right w.high)
  have hv' : v'/g < width M K g := Nat.lt_succ_of_le (Nat.div_le_div_right z.high)
  unfold code at he
  have hc := congrArg (fun n => n % width M K g) he
  rw [Nat.mul_comm _ (width M K g), Nat.mul_add_mod,
    Nat.mul_comm _ (width M K g), Nat.mul_add_mod, Nat.mod_eq_of_lt hv,
    Nat.mod_eq_of_lt hv'] at hc
  rw [hc] at he
  have hq := Nat.eq_of_mul_eq_mul_right (show 0<width M K g from Nat.succ_pos _)
    (Nat.add_right_cancel he)
  have hr := same_quot_mod hq ((fixed_residual w).trans (fixed_residual z).symm)
  have hu : g*u+v'=g*u'+v := by
    unfold residual at hr
    have := w.high
    have := z.high
    omega
  have hvv : v = v' := by
    apply same_quot_mod hc
    exact (same_mod (z:=0) (a:=u') (b:=u) (by omega))
  subst v'
  have huu := Nat.eq_of_mul_eq_mul_left hg (Nat.add_right_cancel hu)
  subst u'
  obtain ⟨a,ha⟩ := w.first
  obtain ⟨b,hb⟩ := z.first
  apply same_input hp _ w.inside z.inside
  exact same_mod (z:=u) (a:=b) (b:=a) (by omega)

end

theorem map_nodup (f : Nat → Nat) (l : List Nat) (hl : l.Nodup)
    (h : ∀ x ∈ l, ∀ y ∈ l, f x=f y → x=y) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at hl
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hx
      obtain ⟨y,hy,he⟩ := List.mem_map.mp hx
      have := h x (by simp) y (by simp [hy]) he.symm
      exact hl.1 (by rw [this]; exact hy)
    · apply ih hl.2
      intro a ha b hb
      exact h a (by simp [ha]) b (by simp [hb])

theorem cells_le {M D g K : Nat} (hd : 0<D) (hg : D≤g) (hm : g≤M) (hk : 0<K) :
    D*(rows g K D * width M K g) ≤ 8*K^2*M := by
  have hD : D ≤ g*K := Nat.le_trans hg (Nat.le_mul_of_pos_right _ hk)
  have hG : g ≤ K*M := Nat.le_trans hm (Nat.le_mul_of_pos_left _ hk)
  have h1 : rows g K D * D ≤ 4*g*K := by
    unfold rows
    rw [Nat.succ_mul]
    have := Nat.div_mul_le_self (3*g*K) D
    rw [Nat.mul_assoc 4, Nat.mul_assoc 3] at *
    omega
  have h2 : width M K g * g ≤ 2*(K*M) := by
    unfold width
    rw [Nat.succ_mul]
    have := Nat.div_mul_le_self (K*M) g
    omega
  apply Nat.le_of_mul_le_mul_right _ (show 0<g by omega)
  calc
    _ = (rows g K D * D) * (width M K g * g) := by ac_rfl
    _ ≤ 4*g*K * (2*(K*M)) := Nat.mul_le_mul h1 h2
    _ = _ := by grind

theorem count_witnesses {M D g K A C U V : Nat}
    (u v : Nat → Nat) (l : List Nat) (hl : l.Nodup)
    (h : ∀ x ∈ l, Witness M D g K A C U V x (u x) (v x))
    (hd : 0<D) (hg : D≤g) (hm : g≤M) (hk : 0<K) (hv : V<D)
    (hp : (M*D).Coprime A) :
    D*l.length ≤ 8*K^2*M := by
  let f := fun x => code M D g K V (u x) (v x)
  have hf : (l.map f).Nodup := map_nodup f l hl (by
    intro x hx y hy
    exact code_injective (h x hx) (h y hy) (by omega) hp)
  have hs : l.map f ⊆ List.range (rows g K D * width M K g) := by
    intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    exact List.mem_range.mpr (code_lt (h x hx) (by omega) hd hg hk hv)
  have he := hf.length_le_of_subset hs
  rw [List.length_map, List.length_range] at he
  exact Nat.le_trans (Nat.mul_le_mul_left D he) (cells_le hd hg hm hk)

/-- One specified pair of count slices and one prescribed pair of terminal residues. -/
def test (i l q r h c K U V x : Nat) : Bool :=
  let y := 3^h*x+c
  decide (Q x i = q ∧ Q y i = r ∧
          B x i ≤ K*2^i ∧ B y i ≤ K*2^i ∧
          walk x i % 2^l = U ∧ walk y i % 2^l = V)

def population (i l q r h c K U V : Nat) :=
  ((List.range (2^i*2^l)).filter (test i l q r h c K U V)).length

theorem checked_pair {i l q r h c K U V G : Nat}
    (hG : q+G=h+r) (hl : 2^l≤3^G) (hi : 3^G≤2^i) (hk : 0<K)
    (hv : V<2^l) :
    2^l * population i l q r h c K U V ≤ 8*K^2*2^i := by
  unfold population
  apply count_witnesses (A:=3^q) (g:=3^G) (C:=3^r*c) (U:=U)
      (fun x => B x i) (fun x => B (3^h*x+c) i) _
      (List.Nodup.sublist (List.filter_sublist) List.nodup_range) _
      (Nat.two_pow_pos _) hl hi hk hv
  · rw [← Nat.pow_add]
    exact Nat.Coprime.pow _ _ (by decide : Nat.Coprime 2 3)
  intro x hx
  obtain ⟨hx,ht⟩ := List.mem_filter.mp hx
  simp only [test, decide_eq_true_eq] at ht
  obtain ⟨hq,hr,hu,hv',ha,hb⟩ := ht
  refine ⟨List.mem_range.mp hx, hu, hv', ?_, ?_⟩
  · refine ⟨walk x i / 2^l, ?_⟩
    rw [← hq, ← affine, ← ha, Nat.mul_assoc (2^i) (2^l),
        ← Nat.mul_add, Nat.mod_add_div]
  · refine ⟨walk (3^h*x+c) i / 2^l, ?_⟩
    rw [← hb, Nat.mul_assoc (2^i) (2^l), ← Nat.mul_add, Nat.mod_add_div, affine, hr]
    rw [← Nat.mul_assoc (3^G), ← Nat.pow_add, Nat.add_comm G, hG,
        Nat.pow_add]
    grind

end Weights12.Pair

#print axioms Weights12.Pair.affine
#print axioms Weights12.Pair.fixed_residual
#print axioms Weights12.Pair.code_injective
#print axioms Weights12.Pair.count_witnesses
#print axioms Weights12.Pair.checked_pair
