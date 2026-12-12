import PumpWord

namespace OrdinaryDescent.Pump.Word

/-- Blocks of ones and runs of zeros of length at least two. -/
inductive Tile : W → Prop where
  | nil : Tile []
  | one {p} : Tile p → Tile (true::p)
  | two {p} : Tile p → Tile (false::false::p)
  | three {p} : Tile p → Tile (false::false::false::p)

theorem Tile.join {p s} (h : Tile p) (t : Tile s) : Tile (p++s) := by
  induction h with
  | nil => exact t
  | one _ ih => exact .one ih
  | two _ ih => exact .two ih
  | three _ ih => exact .three ih

theorem Tile.zeros {g : ℕ} (hg : 2≤g) : Tile (Z g) := by
  match g with
  | 0 | 1 => omega
  | 2 => exact .two .nil
  | 3 => exact .three .nil
  | n+4 => exact .two (Tile.zeros (g:=n+2) (by omega))
termination_by g

theorem Tile.ones (g : ℕ) : Tile (O g) := by
  induction g with
  | zero => exact .nil
  | succ g ih => exact .one ih

theorem Tile.no101 {p} (h : Tile p) : ∀ l r : W, p ≠ l++[true,false,true]++r := by
  induction h with
  | nil =>
    intro l r
    cases l <;> simp
  | one a ih =>
    intro l r e
    cases l with
    | nil =>
      simp at e
      subst_vars
      cases a
    | cons b l => exact ih l r (List.cons.inj e).2
  | two _ ih =>
    rintro (_|⟨b,_|⟨c,l⟩⟩) r e
    · cases e
    · cases e
    · exact ih l r (List.cons.inj (List.cons.inj e).2).2
  | three _ ih =>
    rintro (_|⟨b,_|⟨c,_|⟨d,l⟩⟩⟩) r e
    · cases e
    · cases e
    · cases e
    · exact ih l r (List.cons.inj (List.cons.inj (List.cons.inj e).2).2).2

def Core (g : ℕ) (w : W) :=
  w.length=g ∧ ∃ p, Tile p ∧ w <:+: p

theorem kept {g x : ℕ} (hg : 3≤g) (h : Core g (bits g x)) : x%8≠1 := by
  obtain ⟨_,p,t,l,r,e⟩ := h
  obtain ⟨k,rfl⟩ : ∃ k, g=k+3 := ⟨g-3,by omega⟩
  intro hx
  have a : odd x=true := by unfold odd; simp; omega
  have b : odd (T x)=false := by unfold T; rw [a]; simp [odd]; omega
  have c : odd (T (T x))=true := by
    rw [T,b,T,a]
    simp [odd]
    omega
  rw [bits,bits,bits,a,b,c] at e
  apply t.no101 l (bits k (T (T (T x)))++r)
  simpa only [List.append_assoc,List.cons_append,List.nil_append] using e.symm

theorem consecutive (g x : ℕ) :
    bits (g+1) x=bits g x++[odd ((T^[g]) x)] := by
  induction g generalizing x with
  | zero => rfl
  | succ g ih =>
    rw [Function.iterate_succ_apply]
    change odd x::bits (g+1) (T x) = odd x::(bits g (T x)++[odd ((T^[g]) (T x))])
    rw [ih]

theorem decomp {p : W} {x y : ℕ} (tr : trace p x y) (g : ℕ) :
    ∃ q, p++bits g y=bits g x++q := by
  induction p generalizing x g with
  | nil => change x=y at tr; subst x; exact ⟨[],by simp⟩
  | cons b p ih =>
    cases g with
    | zero => exact ⟨_,rfl⟩
    | succ g =>
      obtain ⟨q,e⟩ := ih tr.2 g
      refine ⟨q++[odd ((T^[g]) y)],?_⟩
      rw [consecutive g y]
      change b::(p++(bits g y++[odd ((T^[g]) y)])) =
        odd x::(bits g (T x)++(q++[odd ((T^[g]) y)]))
      rw [tr.1,←List.append_assoc,e,List.append_assoc]

theorem future {x y g : ℕ} {p : W} (h : trace p x y) :
    bits g x <:+: p++bits g y := by
  obtain ⟨q,e⟩ := decomp h g
  exact ⟨[],q,by simpa using e.symm⟩

def Weak (V : ℕ → ℤ) (g : ℕ) :=
  ∀ x, 1<x → Core g (bits g x) → V (T x) ≤ V x

theorem fall {g x y : ℕ} {V : ℕ → ℤ} {p : W} (weak : Weak V g)
    (h : trace p x y) (large : 2<y)
    (sub : ∃ w, Tile w ∧ p++bits g y <:+: w) : V y ≤ V x := by
  induction p generalizing x with
  | nil => change x=y at h; subst x; exact le_rfl
  | cons b p ih =>
    obtain ⟨w,t,s⟩ := sub
    have a := weak x (by have := stays h large; omega)
      ⟨bitlen _ _,w,t,(future h).trans s⟩
    have e : p++bits g y <:+: (b::p)++bits g y :=
      List.infix_cons (List.infix_refl _)
    exact (ih h.2 ⟨w,t,e.trans s⟩).trans a

def Strict (V : ℕ → ℤ) (g : ℕ) (w : W) :=
  ∀ x, 1<x → bits g x=w → V (T x)+1 ≤ V x

theorem fall_strict {g x y : ℕ} {V : ℕ → ℤ} {p w : W} (weak : Weak V g)
    (strong : Strict V g w) (hg : 0<g) (hw : w.length=g)
    (h : trace p x y) (large : 2<y)
    (t : Tile (p++bits g y)) (s : w <:+: p) : V y+1 ≤ V x := by
  obtain ⟨l,r,rfl⟩ := s
  rw [List.append_assoc] at h
  obtain ⟨a,ha,hb⟩ := cuts h
  obtain ⟨b,hc,_⟩ := cuts hb
  have win : bits g a=w := hw ▸ bits_head hc
  have hx := stays hb large
  have s1 := strong a (by omega) win
  have pfx : l++bits g a <:+: l++w++r++bits g y := by
    rw [win]
    exact List.infix_append_left.trans List.infix_append_left
  have s2 := fall weak ha hx ⟨_,t,pfx⟩
  cases w with
  | nil => simp at hw; omega
  | cons c w =>
    have rest : trace (w++r) (T a) y := hb.2
    have sub : (w++r)++bits g y <:+: l++(c::w)++r++bits g y := by
      simp only [List.append_assoc,List.cons_append]
      exact (List.infix_cons (List.infix_refl _)).trans List.infix_append_right
    have s3 := fall weak rest large ⟨_,t,sub⟩
    omega

#print axioms kept
#print axioms fall_strict
end OrdinaryDescent.Pump.Word
