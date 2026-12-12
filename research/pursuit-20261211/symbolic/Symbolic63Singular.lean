import Symbolic63Meshes

/-!
Range compression for synchronized mesh labels.
The cost a is the number of elapsed halvings, including initial and final
halvings to odd states.  The target y is any label unchanged by stripping an
initial factor two.  D is a positive odd denominator and N divides D.
-/
namespace Symbolic63.Singular

structure Strip (a y : Nat → Nat) : Prop where
  elapsed : ∀ p, 0<p → a (2*p) = a p + 1
  target : ∀ p, 0<p → y (2*p) = y p

open Symbolic63.Meshes

/-- Strip leading powers of two, then take n odd departures ending
    on the mesh of odd denominator E. -/
def finish (E n p s y : Nat) : Prop :=
  ∃ b x g, x%2=1 ∧ p=2^b*x ∧ (g : List Nat).length=n ∧
    via E x g y ∧ s=b+g.sum

theorem finish_unique {E n p s y t z : Nat}
    (v : finish E n p s y) (w : finish E n p t z) : s=t ∧ y=z := by
  obtain ⟨b,x,g,ox,hx,hg,vg,rfl⟩ := v
  obtain ⟨c,u,h,ou,hu,hh,vh,rfl⟩ := w
  obtain ⟨rfl,rfl⟩ := factor_unique b c x u ox ou (hx.symm.trans hu)
  obtain ⟨rfl,rfl⟩ := deterministic (hg.trans hh.symm) vg vh
  simp

theorem strip_of_finish {a y : Nat → Nat} {E n : Nat}
    (h : ∀ p, 0<p → finish E n p (a p) (y p)) : Strip a y := by
  have both : ∀ p, 0<p → a (2*p)=a p+1 ∧ y (2*p)=y p := by
    intro p hp
    apply finish_unique (h (2*p) (by omega))
    obtain ⟨b,x,g,ox,hx,hg,vg,hs⟩ := h p hp
    refine ⟨b+1,x,g,ox,?_,hg,vg,by omega⟩
    rw [Nat.pow_succ',Nat.mul_assoc,← hx]
  exact ⟨fun p hp => (both p hp).1,fun p hp => (both p hp).2⟩

def matched (a y : Nat → Nat) (D p : Nat) : Prop :=
  a (p+D)=a p ∧ y (p+D)=y p

def label (a y : Nat → Nat) (N p z w : Nat) : Prop :=
  y p=z ∧ 2^(a p)*w%N = p%N

private theorem half {N x v : Nat} (odd : N%2=1) (eq : 2*x%N=2*v%N) :
    x%N=v%N := by
  have e := congrArg (fun n => (N/2+1)*n%N) eq
  have e' : (N/2+1)*2=1*N+1 := by omega
  rw [Nat.mul_mod_mod,Nat.mul_mod_mod,← Nat.mul_assoc,← Nat.mul_assoc,e'] at e
  simpa only [Nat.add_mul,Nat.one_mul,Nat.mul_add_mod] using e

theorem label_unique {a y : Nat → Nat} {N p z w z' w' : Nat} (odd : N%2=1)
    (h : label a y N p z w) (h' : label a y N p z' w') :
    z=z' ∧ w%N=w'%N := by
  refine ⟨h.1.symm.trans h'.1, ?_⟩
  have eq := h.2.trans h'.2.symm
  generalize a p=n at eq
  induction n with
  | zero => simpa using eq
  | succ n ih =>
    rw [Nat.pow_succ',Nat.mul_assoc,Nat.mul_assoc] at eq
    exact ih (half odd eq)

theorem strip_label {a y : Nat → Nat} (h : Strip a y) {N p z w : Nat}
    (odd : N%2=1) (hp : 0<p) (e : label a y N (2*p) z w) :
    label a y N p z w := by
  obtain ⟨hz,hw⟩ := e
  rw [h.target _ hp] at hz
  rw [h.elapsed _ hp,Nat.pow_succ',Nat.mul_assoc] at hw
  exact ⟨hz,half odd hw⟩

theorem shift_label {a y : Nat → Nat} {N D p z w : Nat} (dvd : N ∣ D)
    (m : matched a y D p) :
    label a y N (p+D) z w ↔ label a y N p z w := by
  have e : (p+D)%N=p%N := by
    obtain ⟨q,rfl⟩ := dvd
    rw [Nat.add_comm,Nat.mul_add_mod]
  simp only [label,m.1,m.2,e]

/-- Every attained joint label on the base interval has an odd witness
    at which the translated clocks or final targets disagree. -/
theorem witness {a y : Nat → Nat} (h : Strip a y) {N D p z w : Nat}
    (odd : N%2=1) (od : D%2=1) (dvd : N ∣ D) (hp : 0<p) (le : p≤D)
    (e : label a y N p z w) :
    ∃ q, 0<q ∧ q≤D ∧ q%2=1 ∧ ¬matched a y D q ∧ label a y N q z w := by
  by_cases op : p%2=1
  · by_cases m : matched a y D p
    · have pos : 0<(p+D)/2 := by omega
      have d : 2*((p+D)/2)=p+D := by omega
      have ee : label a y N (2*((p+D)/2)) z w := by
        rw [d]
        exact (shift_label dvd m).mpr e
      exact witness h odd od dvd pos (by omega) (strip_label h odd pos ee)
    · exact ⟨p,hp,le,op,m,e⟩
  · have pos : 0<p/2 := by omega
    have ee : label a y N (2*(p/2)) z w := by rw [show 2*(p/2)=p by omega]; exact e
    exact witness h odd od dvd pos (by omega) (strip_label h odd pos ee)
termination_by a p
decreasing_by
  · have he := h.elapsed _ pos
    rw [d,m.1] at he
    omega
  · have he := h.elapsed _ pos
    rw [show 2*(p/2)=p by omega] at he
    omega

theorem reduce {a y : Nat → Nat} {N D p z w : Nat} (dvd : N ∣ D)
    (e : label a y N p z w) (j : Nat)
    (all : ∀ i<j, matched a y D (p+i*D)) :
    label a y N (p+j*D) z w := by
  induction j with
  | zero => simpa
  | succ j ih =>
    rw [Nat.succ_mul,← Nat.add_assoc]
    exact (shift_label dvd (all j (by omega))).mpr (ih fun i hi => all i (by omega))

/-- A reverse step at denominator D keeps the normalized label modulo N.
    This is the finite compatibility used to obtain an inverse limit. -/
theorem project {N D p q a s w : Nat} (dvd : N ∣ D)
    (e : p+D=2^a*q) (h : 2^(a+s)*w%N=p%N) (odd : N%2=1) :
    2^s*w%N=q%N := by
  have eq : 2^a*(2^s*w)%N=2^a*q%N := by
    rw [← Nat.mul_assoc,← Nat.pow_add,h,← e]
    obtain ⟨j,rfl⟩ := dvd
    rw [Nat.add_comm p,Nat.mul_add_mod]
  clear h e
  induction a with
  | zero => simpa using eq
  | succ a ih =>
    rw [Nat.pow_succ',Nat.mul_assoc,Nat.mul_assoc] at eq
    exact ih (half odd eq)


/-- A tie in two raw clocks beyond their common cut forces
    one of two integer predictions to fail whenever the two
    desired (elapsed, terminal) labels differ. -/
theorem common_prediction {a y : Nat → Nat} {p q b : Nat}
    (diff : a p≠a q ∨ y p≠y q)
    (m : Nat → Nat → Prop)
    (good : ∀ v w, m v w → a v=a w ∧ y v=y w) :
    (p≠b ∧ ¬m p b) ∨ (q≠b ∧ ¬m q b) := by
  by_cases h : a p=a b ∧ y p=y b
  · right
    constructor
    · intro e
      rw [e] at diff
      exact diff.elim (fun u => u h.1) (fun u => u h.2)
    · intro g
      obtain ⟨h₁,h₂⟩ := good _ _ g
      exact diff.elim (fun u => u (h.1.trans h₁.symm)) (fun u => u (h.2.trans h₂.symm))
  · left
    exact ⟨fun e => h (by rw [e]; simp), fun g => h (good _ _ g)⟩

/-- A bounded jump prevents the order of two raw odd-count
    processes from changing without an exact crossing. -/
theorem no_crossings {f g : Nat → Nat} {N : Nat}
    (sf : ∀ i, f i ≤ f (i+1) ∧ f (i+1) ≤ f i+1)
    (sg : ∀ i, g i ≤ g (i+1) ∧ g (i+1) ≤ g i+1)
    (ne : ∀ i, N≤i → f i≠g i)
    (start : f N<g N) : ∀ i, N≤i → f i<g i := by
  intro i hi
  induction hi with
  | refl => exact start
  | @step j h ih =>
    have hf := sf j
    have hg := sg j
    change f (j+1)<g (j+1)
    have hne := ne (j+1) (Nat.le.step h)
    omega

/-- Translating the order of counts into the order of their
    respective first passage times. -/
theorem first_order {f g : Nat → Nat} {N n t u : Nat}
    (order : ∀ i, N≤i → f i<g i)
    (ht : N≤t) (hit : f t=n)
    (gu : g u=n) (first : ∀ i<u, g i<n) : u<t := by
  have e := order t ht
  by_cases h : t<u
  · have x := first t h
    omega
  · have hne : u≠t := by intro h; rw [h] at gu; omega
    omega

/-- Each representative of a residue after one doubling is
    below D or is obtained by subtracting exactly D. -/
theorem double_once {a y : Nat → Nat} {D p q : Nat}
    (strip : Strip a y) (hp : 0<p) (lp : p≤D) (hq : 0<q) (lq : q≤D)
    (cong : (2*p)%D=q%D) (ok : matched a y D q) :
    a q=a p+1 ∧ y q=y p := by
  have c : q=2*p ∨ q+D=2*p := by
    by_cases low : 2*p≤D
    · have hn := Nat.mod_eq_of_lt (show 2*p-1<D by omega)
      have hq' := Nat.mod_eq_of_lt (show q-1<D by omega)
      have e : (2*p-1+D)%D=(q-1+D)%D := by
        rw [show 2*p-1+D=2*p+(D-1) by omega,show q-1+D=q+(D-1) by omega]
        rw [← Nat.mod_add_mod,cong,Nat.mod_add_mod]
      rw [Nat.add_mod_right,Nat.add_mod_right,hn,hq'] at e
      omega
    · have e : (2*p-1+D)%D=(q-1+D)%D := by
        rw [show 2*p-1+D=2*p+(D-1) by omega,show q-1+D=q+(D-1) by omega]
        rw [← Nat.mod_add_mod,cong,Nat.mod_add_mod]
      rw [Nat.add_mod_right,Nat.add_mod_right,
          Nat.mod_eq_sub_mod (show 2*p-1≥D by omega),
          Nat.mod_eq_of_lt (show 2*p-1-D<D by omega),
          Nat.mod_eq_of_lt (show q-1<D by omega)] at e
      omega
  rcases c with c|c
  · exact c.symm ▸ And.intro (strip.elapsed p hp) (strip.target p hp)
  · have e := ok.1
    have f := ok.2
    rw [c,strip.elapsed _ hp] at e
    rw [c,strip.target _ hp] at f
    exact ⟨e.symm,f.symm⟩

/-- Angular shifts of size at most t can be checked at once,
    using successful adjacent comparisons along a doubling path. -/
theorem shifts {a y : Nat → Nat} {D t : Nat} {v : Nat → Nat}
    (strip : Strip a y) (bounds : ∀ i≤t, 0<v i ∧ v i≤D)
    (step : ∀ i<t, (2*v i)%D=v (i+1)%D)
    (ok : ∀ i<t, matched a y D (v (i+1))) :
    ∀ j≤t, a (v j)=a (v 0)+j ∧ y (v j)=y (v 0) := by
  intro j hj
  induction j with
  | zero => simp
  | succ j ih =>
    have low : j<t := by omega
    have d := double_once strip (bounds j (by omega)).1 (bounds j (by omega)).2
      (bounds (j+1) hj).1 (bounds (j+1) hj).2 (step j low) (ok j low)
    obtain ⟨h,f⟩ := ih (by omega)
    rw [h,f] at d
    exact d

end Symbolic63.Singular

#print axioms Symbolic63.Singular.finish_unique
#print axioms Symbolic63.Singular.strip_of_finish
#print axioms Symbolic63.Singular.label_unique
#print axioms Symbolic63.Singular.strip_label
#print axioms Symbolic63.Singular.shift_label
#print axioms Symbolic63.Singular.witness
#print axioms Symbolic63.Singular.reduce
#print axioms Symbolic63.Singular.project
#print axioms Symbolic63.Singular.common_prediction
#print axioms Symbolic63.Singular.no_crossings
#print axioms Symbolic63.Singular.first_order
#print axioms Symbolic63.Singular.double_once
#print axioms Symbolic63.Singular.shifts
