import Branch

/-!
Finite parts of TRANSPORT.md, using only Std.
* Interpolation of integer polynomials on a translated grid, including
  arbitrary composite moduli. The multiplier is a convenient nonoptimal one.
* Transport between two stabilized kernels.
The rank and asymptotic steps of the argument are written proofs.
-/

namespace Collatz.Gaps.Transport

/-- Coefficients are in increasing degree order. -/
def val : List Int → Int → Int
  | [], _ => 0
  | a :: p, x => a + x * val p x

/-- Coefficients of the synthetic quotient by X-y. -/
def synth : List Int → Int → List Int
  | [], _ => []
  | [_], _ => []
  | _ :: b :: p, y => val (b :: p) y :: synth (b :: p) y

theorem synth_len (p : List Int) (y : Int) :
    (synth p y).length = p.length - 1 := by
  induction p with
  | nil => rfl
  | cons a p ih =>
    cases p with
    | nil => rfl
    | cons b p => simp only [synth,List.length_cons,ih]; omega

theorem synth_eval (p : List Int) (x y : Int) :
    val p x - val p y = (x-y) * val (synth p y) x := by
  induction p with
  | nil => simp [val,synth]
  | cons a p ih =>
    cases p with
    | nil => simp [val,synth]
    | cons b p =>
      rw [synth]
      change (a+x*val (b::p) x) - (a+y*val (b::p) y) =
        (x-y)*(val (b::p) y + x * val (synth (b::p) y) x)
      grind

private theorem regain {M Z : Int} (p : List Int) (y : Int)
    (h : M ∣ Z * val p y)
    (g : ∀ a ∈ synth p y, M ∣ Z * a) : ∀ a ∈ p, M ∣ Z * a := by
  induction p with
  | nil => simp
  | cons a p ih =>
    cases p with
    | nil => simpa [val] using h
    | cons b p =>
      rw [synth] at g
      have hb := g (val (b::p) y) (by simp)
      have ha : M ∣ Z * a := by
        have hh := Int.dvd_sub h (Int.dvd_mul_of_dvd_right (b:=y) hb)
        rw [val, show Z * (a + y * val (b::p) y) - y * (Z * val (b::p) y) =
          Z * a by grind] at hh
        exact hh
      intro t ht
      rcases List.mem_cons.mp ht with ht | ht
      · exact ht.symm ▸ ha
      · exact ih hb (fun z hz => g z (List.mem_cons_of_mem _ hz)) t ht

def fac : Nat → Int
  | 0 => 1
  | n+1 => fac n * (n+1 : Nat)

private theorem fac_dvd {n j : Nat} (h : j ≤ n) : ((j+1 : Nat) : Int) ∣ fac (n+1) := by
  induction n generalizing j with
  | zero => have : j = 0 := by omega
            subst j
            simp
  | succ n ih =>
    rw [fac]
    by_cases hj : j = n+1
    · rw [hj]
      exact Int.dvd_mul_of_dvd_right (Int.dvd_refl _)
    · exact Int.dvd_mul_of_dvd_left (ih (by omega))

def loss : Nat → Int
  | 0 => 1
  | n+1 => loss n * fac (n+1)

theorem univ {M Z : Int} (D : Nat) (p : List Int) (x : Int)
    (l : p.length ≤ D+1) (h : ∀ j : Nat, j ≤ D → M ∣ Z * val p (x+j)) :
    ∀ a ∈ p, M ∣ loss D * Z * a := by
  induction D generalizing Z p x with
  | zero =>
    cases p with
    | nil => simp
    | cons a p =>
      have : p = [] := by simpa using l
      subst p
      simpa [val,loss] using h 0 (by omega)
  | succ n ih =>
    apply regain p x
    · have hh := h 0 (by omega)
      rw [Int.mul_assoc]
      exact Int.dvd_mul_of_dvd_right (by simpa using hh)
    · have ql : (synth p x).length ≤ n+1 := by rw [synth_len]; omega
      rw [loss, Int.mul_assoc (loss n)]
      apply ih _ (x+1) ql
      intro j hj
      have hh := Int.dvd_sub (h (j+1) (by omega)) (h 0 (by omega))
      rw [← Int.mul_sub,show x+(0:Nat)=x by simp,synth_eval] at hh
      have hc : M ∣ ((j+1:Nat):Int) * (Z * val (synth p x) (x+1+j)) := by
        rw [show x+↑(j+1:Nat)-x = ↑(j+1:Nat) by omega,
            show x+↑(j+1:Nat)=x+1+j by omega,
            ← Int.mul_assoc, Int.mul_comm Z, Int.mul_assoc] at hh
        exact hh
      obtain ⟨s,hs⟩ := fac_dvd hj
      rw [hs, show ((↑(j+1:Nat) : Int) * s) * Z * val (synth p x) (x+1+j) =
        s * (↑(j+1:Nat) * (Z * val (synth p x) (x+1+j))) by ac_rfl]
      exact Int.dvd_mul_of_dvd_right hc

/-- Nested lists give integer polynomials in d variables. -/
def Polynomial : Nat → Type
  | 0 => Int
  | d+1 => List (Polynomial d)

def width (D : Nat) : (d : Nat) → Polynomial d → Prop
  | 0, _ => True
  | d+1, p => (p : List (Polynomial d)).length ≤ D+1 ∧
     ∀ q, List.Mem q p → width D d q

def coeffs (P : Int → Prop) : (d : Nat) → Polynomial d → Prop
  | 0, a => P a
  | d+1, p => ∀ q, List.Mem q p → coeffs P d q

def tail (x : Nat → Int) (i : Nat) : Int := x (i+1)

def evaluate : (d : Nat) → Polynomial d → (Nat → Int) → Int
  | 0, a, _ => a
  | d+1, p, x =>
    val ((p : List (Polynomial d)).map (fun q => evaluate d q (tail x))) (x 0)

/-- Each variable ranges over D+1 consecutive integer arguments. -/
def Grid (D d : Nat) (origin x : Nat → Int) : Prop :=
  ∀ i < d, origin i ≤ x i ∧ x i ≤ origin i+D

def prepend (a : Int) (x : Nat → Int) : Nat → Int
  | 0 => a
  | i+1 => x i

theorem grid {M : Int} (D d : Nat) (p : Polynomial d) (origin : Nat → Int)
    (degree : width D d p) (Z : Int)
    (obs : ∀ x, Grid D d origin x → M ∣ Z * evaluate d p x) :
    coeffs (fun a => M ∣ loss D ^ d * Z * a) d p := by
  induction d generalizing Z origin with
  | zero =>
    simpa [coeffs,evaluate] using obs origin (by intro i hi; omega)
  | succ d ih =>
    change List (Polynomial d) at p
    change p.length ≤ D+1 ∧ ∀ q ∈ p, width D d q at degree
    change ∀ q ∈ p, coeffs (fun a => M ∣ loss D ^ (d+1) * Z * a) d q
    intro q hq
    rw [Int.pow_succ, Int.mul_assoc (loss D ^ d)]
    apply ih q (tail origin) (degree.2 q hq) (loss D * Z)
    intro x hx
    have hobs : ∀ j : Nat, j ≤ D →
        M ∣ Z * val (p.map (fun r => evaluate d r x)) (origin 0 + j) := by
      intro j hj
      apply obs (prepend (origin 0+j) x)
      intro i hi
      cases i with
      | zero => simp only [prepend]; omega
      | succ i => exact hx i (by omega)
    exact univ D _ (origin 0) (by rw [List.length_map]; exact degree.1)
      hobs _ (List.mem_map_of_mem hq)

/-- An operational form of the coefficient gcd hypothesis.
For primitive coefficients one may use G=1. -/
def ContentBound (M G : Int) (d : Nat) (p : Polynomial d) : Prop :=
  ∀ z : Int, coeffs (fun a => M ∣ z*a) d p → M ∣ z*G

theorem obstruction {M G Z : Int} {D d : Nat} {p : Polynomial d}
    (origin : Nat → Int) (degree : width D d p) (content : ContentBound M G d p)
    (small : ¬ M ∣ loss D ^ d * Z * G) :
    ∃ x, Grid D d origin x ∧ ¬ M ∣ Z * evaluate d p x := by
  apply Classical.byContradiction
  intro he
  apply small
  apply content
  apply grid D d p origin degree Z
  intro x hx
  exact Classical.byContradiction (fun hn => he ⟨x,hx,hn⟩)


/-- A family of compatible coordinate changes and marked tests.
The tests do not have to be linear for the transport identity. -/
structure Action (E : Type) where
  go : Nat → Nat → E → E
  comp : ∀ i j k v, go j k (go i j v) = go i k v
  unit : ∀ i v, go i i v = v
  marked : Nat → Prop
  check : Nat → E → Prop

def Close (h i j : Nat) : Prop := i ≤ j+h ∧ j ≤ i+h

namespace Action
variable {E : Type} (A : Action E)

def kernel (h i : Nat) (v : E) : Prop :=
  ∀ j, Close h i j → A.marked j → A.check j (A.go i j v)

def Stable (h n i : Nat) : Prop :=
  ∀ v, A.kernel h i v → A.kernel n i v

private theorem advance {h n i j : Nat} (s : A.Stable h n i)
    (r : Nat) (near : Close r i j) (size : h+r ≤ n)
    (v : E) (hv : A.kernel h i v) :
    A.kernel h j (A.go i j v) := by
  intro k hk mk
  rw [A.comp]
  apply s v hv k _ mk
  unfold Close at *
  omega

theorem transport {h n i j : Nat} (si : A.Stable h n i) (sj : A.Stable h n j)
    (r : Nat) (near : Close r i j) (size : h+r ≤ n) (v : E) :
    A.kernel h i v ↔ A.kernel h j (A.go i j v) := by
  constructor
  · exact A.advance si r near size v
  · intro hv
    have h' := A.advance sj r ⟨near.2,near.1⟩ size _ hv
    rwa [A.comp,A.unit] at h'

/-- Two records with common endpoints give a stabilizer at the target. -/
theorem stabilizer {h n i j i' j' : Nat}
    (si : A.Stable h n i) (sj : A.Stable h n j)
    (si' : A.Stable h n i') (sj' : A.Stable h n j')
    (r : Nat) (near : Close r i j) (near' : Close r i' j') (size : h+r ≤ n)
    (source : ∀ v, A.kernel h i v ↔ A.kernel h i' v)
    (target : ∀ v, A.kernel h j v ↔ A.kernel h j' v) (v : E) :
    A.kernel h j v ↔ A.kernel h j (A.go i' j' (A.go j i v)) := by
  calc
    A.kernel h j v ↔ A.kernel h i (A.go j i v) :=
      A.transport sj si r ⟨near.2,near.1⟩ size v
    _ ↔ A.kernel h i' (A.go j i v) := source _
    _ ↔ A.kernel h j' (A.go i' j' (A.go j i v)) :=
      A.transport si' sj' r near' size _
    _ ↔ A.kernel h j (A.go i' j' (A.go j i v)) := (target _).symm

end Action


open Branch

/-- One label per coordinate, recording the sum of offsets over a list
of launches with the same odd count on the current piece. -/
structure Piece where
  len : Nat
  odds : Nat
  offset : Nat

def Matches (p : Piece) (xs : List Nat) : Prop :=
  (∀ x ∈ xs, q (word x p.len) = p.odds) ∧
  p.offset = (xs.map (fun x => B (word x p.len))).sum

def after (p : Piece) (xs : List Nat) : List Nat :=
  xs.map (fun x => iter x p.len)

theorem combine (p : Piece) (xs : List Nat) (h : Matches p xs) :
    2^p.len * (after p xs).sum = 3^p.odds * xs.sum + p.offset := by
  rw [h.2]
  have hh := h.1
  clear h
  induction xs with
  | nil => simp [after]
  | cons a xs ih =>
    have hp := ih (fun x hx => hh x (by simp [hx]))
    unfold after at *
    simp only [List.map_cons,List.sum_cons,Nat.mul_add]
    rw [affine,hh a (by simp),hp]
    omega

def Record : List Piece → List Nat → Prop
  | [], _ => True
  | p::ps, xs => Matches p xs ∧ Record ps (after p xs)

def duration : List Piece → Nat
  | [] => 0
  | p::ps => p.len + duration ps

private theorem ordered {xs ys : List Nat} {ps : List Piece}
    (x : Record ps xs) (y : Record ps ys) (h : ys.sum ≤ xs.sum) :
    2^(duration ps) ∣ xs.sum - ys.sum := by
  induction ps generalizing xs ys with
  | nil => simp [duration]
  | cons p ps ih =>
    obtain ⟨hx,hxs⟩ := x
    obtain ⟨hy,hys⟩ := y
    have hx' := combine p xs hx
    have hy' := combine p ys hy
    have le : (after p ys).sum ≤ (after p xs).sum := by
      apply Nat.le_of_mul_le_mul_left _ (show 0<2^p.len from Nat.pow_pos (by decide))
      rw [hx',hy']
      exact Nat.add_le_add_right (Nat.mul_le_mul_left _ h) _
    have hd := Nat.mul_dvd_mul_left (2^p.len) (ih hxs hys le)
    rw [← Nat.pow_add,Nat.mul_sub,hx',hy',Nat.add_sub_add_right,← Nat.mul_sub] at hd
    exact (Nat.Coprime.pow _ _ (show Nat.Coprime 2 3 by decide)).dvd_of_dvd_mul_left hd

/-- Equal lists of piece records fix the low bits of the sum of launches. -/
theorem collision {xs ys : List Nat} {ps : List Piece}
    (x : Record ps xs) (y : Record ps ys) :
    xs.sum % 2^(duration ps) = ys.sum % 2^(duration ps) := by
  rcases Nat.le_total ys.sum xs.sum with h | h
  · obtain ⟨t,ht⟩ := ordered x y h
    rw [show xs.sum = ys.sum + 2^(duration ps)*t by omega, Nat.add_mul_mod_self_left]
  · obtain ⟨t,ht⟩ := ordered y x h
    rw [show ys.sum = xs.sum + 2^(duration ps)*t by omega, Nat.add_mul_mod_self_left]

end Collatz.Gaps.Transport
