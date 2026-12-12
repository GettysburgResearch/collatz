import PumpWindows
/-! No sequence of bounded-error max-plus removal stages on
binary parity windows can cover avoidance of 1 modulo 8. -/

namespace OrdinaryDescent.Pump.Word

theorem q_ones (n : ℕ) (p : W) : q (O n++p)=n+q p := by
  induction n with
  | zero => simp [O]
  | succ n ih =>
    change q (O n++p)+1=n+1+q p
    omega

theorem expanding {g : ℕ} {w : W} (hw : Core g w) :
    ∃ p : W, Tile p ∧ w <:+: p ∧ 0<q p ∧ 2^p.length*2^g<3^q p := by
  obtain ⟨_,s,t,h⟩ := hw
  let n := (2^(s.length+g)+1)*2
  refine ⟨O n++s, (Tile.ones _).join t,h.trans List.infix_append_right,?_,?_⟩
  · rw [q_ones]
    have ht : 0 < 2^(s.length+g) := Nat.pow_pos (by decide)
    unfold n
    omega
  · have d := separate (a:=2) (b:=3) (n:=n) (m:=2^(s.length+g)+1)
      (by decide) (by decide) le_rfl
    have l : (O n++s).length=n+s.length := by simp [O]
    rw [l,q_ones, ←pow_add,add_assoc, pow_add 2 n,mul_comm (2^n)]
    have a := Nat.pow_le_pow_right (by decide : 0<3) (Nat.le_add_right n (q s))
    have hp : 0<2^n := Nat.pow_pos (by decide)
    rw [add_mul,one_mul] at d
    omega

def padded (V : ℕ → ℤ) (g x : ℕ) := V (2^g*x)

theorem even {V : ℕ → ℤ} {g : ℕ} (hg : 3≤g) (weak : Weak V g)
    (u : ℕ) (hu : 1≤u) : padded V g u ≤ padded V g (2*u)+((0:ℕ):ℤ) := by
  have amt : 2^3 ≤ 2^g := Nat.pow_le_pow_right (by decide) hg
  have hi := amt.trans (Nat.le_mul_of_pos_right _ (Nat.mul_pos (by decide : 0<2) (show 0<u from hu)))
  have cc : Core g (bits g (2^g*(2*u))) :=
    ⟨bitlen _ _,Z g,Tile.zeros (by omega),by rw [zero_bits]⟩
  have v := weak _ (by omega) cc
  have e : T (2^g*(2*u))=2^g*u := by
    rw [show 2^g*(2*u)=2*(2^g*u) by ring]
    simp [T,odd]
  rw [e] at v
  simpa only [padded, Nat.cast_zero, add_zero] using v

theorem one_stage {V : ℕ → ℤ} {g : ℕ} (hg : 3≤g) (env : Envelope (padded V g))
    (weak : Weak V g) {w : W} (hw : Core g w) (strict : Strict V g w) : False := by
  obtain ⟨p,tile,sub,hq,grow⟩ := expanding hw
  have h0 : 0<2^p.length*2^g := Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  refine affine (padded V g) _ _ (C p) 1 0 env h0 grow ⟨q p,hq,rfl⟩
    (unit_mul (two_unit _) (two_unit _)) (cout p hq) (even hg weak) ?_
  intro x y hx eq
  have hxp : 0<3^(q p)*x := Nat.mul_pos (Nat.pow_pos (by decide)) hx
  have hy : 0<y := by
    by_contra! h
    rw [show y=0 by omega,mul_zero] at eq
    omega
  have hit : trace p x (2^g*y) := legal (by rw [←mul_assoc]; exact eq)
  have large : 2 < 2^g*y := lt_of_lt_of_le (by decide : 2<2^3)
    ((Nat.pow_le_pow_right (by decide : 0<2) hg).trans (Nat.le_mul_of_pos_right _ hy))
  apply fall_strict weak strict (by omega) hw.1 (joins (zeros g x) hit) large
  · rw [zero_bits]
    exact ((Tile.zeros (by omega)).join tile).join (Tile.zeros (by omega))
  · exact sub.trans List.infix_append_right

/-- Assign each allowed window the index of its removing stage. Every
earlier stage must be weak on this window, and that stage strict. -/
theorem staged {g : ℕ} (hg : 3≤g) (index : W → ℕ) (V : ℕ → ℕ → ℤ)
    (env : ∀ i, Envelope (padded (V i) g))
    (weak : ∀ x, 1<x → x%8≠1 → ∀ i, i≤index (bits g x) → V i (T x) ≤ V i x)
    (strict : ∀ x, 1<x → x%8≠1 →
       V (index (bits g x)) (T x)+1 ≤ V (index (bits g x)) x) : False := by
  classical
  have z : Core g (Z g) :=
    ⟨by simp [Z],Z g,Tile.zeros (by omega),List.infix_refl _⟩
  let P (i : ℕ) := ∃ w, Core g w ∧ index w=i
  have h : ∃ i, P i := ⟨_,Z g,z,rfl⟩
  obtain ⟨w,hw,e⟩ := Nat.find_spec h
  refine one_stage hg (env (Nat.find h)) ?_ hw ?_
  · intro x hx hh
    exact weak x hx (kept hg hh) _ (Nat.find_min' h ⟨_,hh,rfl⟩)
  · intro x hx eq
    have cc := strict x hx (kept hg (eq.symm ▸ hw))
    rwa [eq,e] at cc

theorem no_max_plus_stages {g : ℕ} (hg : 3≤g) (index : W → ℕ) (V : ℕ → ℕ → ℤ)
    (Q : ℕ → Type) [∀ i, Fintype (Q i)]
    (readers : ∀ i, Machine (Q i) (padded (V i) g))
    (floor : ∀ i x, Unit x → 0 ≤ padded (V i) g x)
    (weak : ∀ x, 1<x → x%8≠1 → ∀ i, i≤index (bits g x) → V i (T x) ≤ V i x)
    (strict : ∀ x, 1<x → x%8≠1 →
       V (index (bits g x)) (T x)+1 ≤ V (index (bits g x)) x) : False :=
  staged hg index V (fun i => (readers i).envelope (floor i)) weak strict

#print axioms expanding
#print axioms one_stage
#print axioms staged
#print axioms no_max_plus_stages
end OrdinaryDescent.Pump.Word
