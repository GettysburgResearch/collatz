import PumpAffine

/-! Binary Collatz words. An exact affine equation for the entire
word enforces each individual departure parity. -/
namespace OrdinaryDescent.Pump.Word
abbrev W := List Bool

def odd (n : ℕ) : Bool := n%2 == 1
def T (x : ℕ) := if odd x then (3*x+1)/2 else x/2

def bits : ℕ → ℕ → W
  | 0,_ => []
  | g+1,x => odd x :: bits g (T x)

theorem bitlen (g x : ℕ) : (bits g x).length=g := by
  induction g generalizing x with
  | zero => rfl
  | succ g ih => simp [bits,ih]

def trace : W → ℕ → ℕ → Prop
  | [],x,y => x=y
  | b::p,x,y => odd x=b ∧ trace p (T x) y

def q : W → ℕ
  | [] => 0
  | false::p => q p
  | true::p => q p + 1

def C : W → ℕ
  | [] => 0
  | false::p => 2*C p
  | true::p => 3^(q p) + 2*C p

theorem cout (p : W) (h : 0<q p) : C p%3≠0 := by
  induction p with
  | nil => simp [q] at h
  | cons b p ih =>
    cases b with
    | false =>
      have e := ih h
      exact unit_mul (show Unit 2 by unfold Unit; decide) e
    | true =>
      simp only [C]
      by_cases hq : q p=0
      · have z (w : W) : q w=0 → C w=0 := by
          induction w with
          | nil => simp [C]
          | cons a w hw => cases a <;> simp [q,C]; exact hw
        rw [hq,z p hq]
        decide
      have h3 := Nat.dvd_iff_mod_eq_zero.mp (dvd_pow_self 3 hq)
      have h2 : 2*C p%3≠0 := unit_mul
        (show Unit 2 by unfold Unit; decide) (ih (by omega))
      omega

theorem odd_power (n : ℕ) : 3^n%2=1 := by
  have h : 3 ≡ 1 [MOD 2] := by decide
  have g := h.pow n
  rw [one_pow] at g
  exact g

theorem legal {p : W} {x y : ℕ}
    (h : 2^p.length*y=3^(q p)*x+C p) : trace p x y := by
  induction p generalizing x with
  | nil =>
    simp only [trace]
    simpa [q,C] using h.symm
  | cons b p ih =>
    have e0 (a b : ℕ) (h : 2*a=3^(q p)*b+2*C p) :
        b%2=0 ∧ 2*(b/2)=b := by
      have m : 3^(q p)*b%2=0 := by omega
      rw [Nat.mul_mod, odd_power] at m
      have : b%2=0 := by simpa using m
      omega
    cases b with
    | false =>
      simp only [List.length_cons,q,C,pow_succ' 2,mul_assoc] at h
      obtain ⟨z,r⟩ := e0 _ _ h
      refine ⟨by simp [odd,z],ih ?_⟩
      simp only [T,odd,z,beq_eq_false_iff_ne.mpr (show 0≠(1:ℕ) by decide),Bool.false_eq_true,↓reduceIte]
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0<2)
      rw [h, mul_add,show 2*(3^q p*(x/2))=3^q p*(2*(x/2)) by ring,r]
    | true =>
      have h' : 2*(2^p.length*y)=3^(q p)*(3*x+1)+2*C p := by
        simp only [List.length_cons,q,C,pow_succ' 2,pow_succ 3,mul_assoc] at h
        rw [h]
        ring
      obtain ⟨z,r⟩ := e0 _ _ h'
      have x1 : x%2=1 := by omega
      refine ⟨by simp [odd,x1],ih ?_⟩
      simp [T,odd,x1]
      apply Nat.eq_of_mul_eq_mul_left (by decide : 0<2)
      rw [h',mul_add 2,show 2*(3^q p*((3*x+1)/2))=3^q p*(2*((3*x+1)/2)) by ring,r]

theorem joins {p s : W} {x y z : ℕ} (h : trace p x y) (f : trace s y z) :
    trace (p++s) x z := by
  induction p generalizing x with
  | nil => change x=y at h; subst x; exact f
  | cons _ _ ih => exact ⟨h.1,ih h.2⟩

theorem cuts {p s : W} {x y : ℕ} (h : trace (p++s) x y) :
    ∃ z, trace p x z ∧ trace s z y := by
  induction p generalizing x with
  | nil => exact ⟨x,rfl,h⟩
  | cons _ _ ih =>
    obtain ⟨z,e,f⟩ := ih h.2
    exact ⟨z,⟨h.1,e⟩,f⟩

theorem stays {p : W} {x y : ℕ} (h : trace p x y) (hy : 2<y) : 2<x := by
  induction p generalizing x with
  | nil => change x=y at h; omega
  | cons _ _ ih =>
    have e := ih h.2
    unfold T odd at e
    split at e <;> simp at * <;> omega

def Z (k : ℕ) := List.replicate k false
def O (k : ℕ) := List.replicate k true

theorem zeros (k x : ℕ) : trace (Z k) (2^k*x) x := by
  induction k with
  | zero => simp [Z,trace]
  | succ k ih =>
    have t : T (2*(2^k*x))=2^k*x := by simp [T,odd]
    rw [pow_succ',mul_assoc,show Z (k+1)=false::Z k by simp [Z,List.replicate_succ]]
    exact ⟨by simp [odd],by rw [t]; exact ih⟩

theorem bits_head {p : W} {x y : ℕ} (h : trace p x y) : bits p.length x=p := by
  induction p generalizing x with
  | nil => rfl
  | cons a p ih => simp only [List.length_cons,bits,h.1,ih h.2]

theorem zero_bits (g y : ℕ) : bits g (2^g*y)=Z g := by
  simpa [Z] using bits_head (zeros g y)

#print axioms legal
end OrdinaryDescent.Pump.Word
