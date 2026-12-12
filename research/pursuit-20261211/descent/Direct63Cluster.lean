import Std

/-!
If rational approximants to a collection of positive rationals are
accurate enough, equal products (after bounded integer scaling) remain
equal. Only natural-number products are used, including in the
approximation tests. No assumptions about irrationality are involved.
-/

namespace Direct63.Cluster

structure Datum where
  x : Nat
  d : Nat
  p : Nat
  q : Nat

def prod (L : List Datum) (f : Datum → Nat) := (L.map f).prod

def close (A B u : Nat) : Prop := A ≤ B + u ∧ B ≤ A + u

theorem mulClose {A B u : Nat} (h : close A B u) (c : Nat) :
    close (c*A) (c*B) (c*u) := by
  unfold close at *
  constructor
  · simpa only [Nat.mul_add] using Nat.mul_le_mul_left c h.1
  · simpa only [Nat.mul_add] using Nat.mul_le_mul_left c h.2

theorem triangle {a b c u v : Nat} (h : close a b u) (g : close b c v) :
    close a c (u+v) := by
  unfold close at *
  omega

theorem bound (B : Nat) (L : List Datum) (f g : Datum → Nat)
    (h : ∀ a ∈ L, f a ≤ B * g a) :
    prod L f ≤ B^L.length * prod L g := by
  induction L with
  | nil => simp [prod]
  | cons a L ih =>
    have h1 := h a (List.mem_cons_self)
    have h2 := ih (fun b hb => h b (List.mem_cons_of_mem _ hb))
    have hm := Nat.mul_le_mul h1 h2
    simp only [prod, List.map_cons, List.prod_cons, List.length_cons, Nat.pow_succ]
    unfold prod at hm
    grind

structure Good (K B : Nat) (a : Datum) : Prop where
  positive : 0 < a.d
  den : a.q ≤ B
  num : a.p ≤ B
  size : a.x * a.q ≤ B * a.d
  err : close (K*(a.x*a.q)) (K*(a.d*a.p)) a.d

theorem telescope (K B : Nat) (L : List Datum)
    (h : ∀ a ∈ L, Good K B a) :
    close (K*B*(prod L Datum.x * prod L Datum.q))
          (K*B*(prod L Datum.d * prod L Datum.p))
          (L.length*B^L.length*prod L Datum.d) := by
  induction L with
  | nil => simp [prod, close]
  | cons a L ih =>
    have h1 := h a (List.mem_cons_self)
    have h2 := fun b (hb : b ∈ L) => h b (List.mem_cons_of_mem a hb)
    have p := bound B L Datum.p (fun _ => 1)
      (fun b hb => by simpa using (h2 b hb).num)
    have u : prod L (fun _ => 1) = 1 := by
      clear h h2 p ih
      induction L <;> simp_all [prod]
    rw [u, Nat.mul_one] at p
    have g1 := mulClose (ih h2) (a.x*a.q)
    have g2 := mulClose h1.err (B*prod L Datum.d*prod L Datum.p)
    rw [show (a.x * a.q) * (K*B*(prod L Datum.d * prod L Datum.p)) =
       B * prod L Datum.d * prod L Datum.p * (K * (a.x*a.q)) by grind] at g1
    have g := triangle g1 g2
    have len := Nat.mul_le_mul_right (L.length*B^L.length*prod L Datum.d) h1.size
    have num := Nat.mul_le_mul_left (B*prod L Datum.d) p
    have num' := Nat.mul_le_mul_right a.d num
    simp only [prod, List.map_cons, List.prod_cons, List.length_cons, Nat.pow_succ]
    unfold prod at g len num'
    unfold close at *
    grind

theorem denominator (K B : Nat) (L : List Datum)
    (h : ∀ a ∈ L, Good K B a) : 0 < prod L Datum.d ∧ prod L Datum.q ≤ B^L.length := by
  induction L with
  | nil => simp [prod]
  | cons a L ih =>
    have h1 := h a List.mem_cons_self
    have h2 := ih (fun b hb => h b (List.mem_cons_of_mem a hb))
    constructor
    · exact Nat.mul_pos h1.positive h2.1
    · rw [List.length_cons, Nat.pow_succ, Nat.mul_comm]
      exact Nat.mul_le_mul h1.den h2.2

theorem cancelClose {u v x w : Nat} (h : close (u*x) (u*w) v) (small : v < u) :
    x = w := by
  rcases Nat.lt_trichotomy x w with l | e | g
  · have t := Nat.mul_le_mul_left u l
    rw [Nat.mul_succ] at t
    unfold close at h
    omega
  · exact e
  · have t := Nat.mul_le_mul_left u g
    rw [Nat.mul_succ] at t
    unfold close at h
    omega

theorem rigidity (K B A a b n : Nat) (L R : List Datum)
    (h : ∀ x ∈ L, Good K B x) (g : ∀ x ∈ R, Good K B x)
    (hl : L.length = n) (hr : R.length = n)
    (ha : a ≤ A) (hb : b ≤ A)
    (small : 2*A*n*B^n*B^n < K*B)
    (eq : a*prod L Datum.x*prod R Datum.d = b*prod R Datum.x*prod L Datum.d) :
    a*prod L Datum.p*prod R Datum.q = b*prod R Datum.p*prod L Datum.q := by
  have l := mulClose (telescope K B L h) (a*prod R Datum.q*prod R Datum.d)
  have r := mulClose (telescope K B R g) (b*prod L Datum.q*prod L Datum.d)
  rw [hl] at l
  rw [hr] at r
  have dl := denominator K B L h
  have dr := denominator K B R g
  rw [hl] at dl
  rw [hr] at dr
  have side := congrArg (fun u => u*K*B*prod L Datum.q*prod R Datum.q) eq
  have left := Nat.mul_le_mul_right (prod R Datum.d * n * B^n * prod L Datum.d)
      (Nat.mul_le_mul ha dr.2)
  have right := Nat.mul_le_mul_right (prod L Datum.d * n * B^n * prod R Datum.d)
      (Nat.mul_le_mul hb dl.2)
  have short := Nat.mul_lt_mul_of_pos_right small (Nat.mul_pos dl.1 dr.1)
  apply cancelClose (u := K*B*(prod L Datum.d * prod R Datum.d)) (small := short)
  unfold close at *
  grind

end Direct63.Cluster

#print axioms Direct63.Cluster.telescope
#print axioms Direct63.Cluster.rigidity
