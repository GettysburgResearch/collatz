import Std

/-!
Finite arithmetic for Independent12Exponential and Independent12Separated.
Words here are lists of positive gaps in *reverse* (last departure first)
order. No existence of an infinite ordinary word is assumed or proved.
-/

namespace Independent12.Competition

def shortcut (x : Nat) := if x % 2 = 0 then x / 2 else (3*x+1)/2

def walk (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => shortcut (walk x n)

def clock : List Nat → Nat
  | [] => 0
  | g :: u => g + clock u

def offset : List Nat → Nat
  | [] => 0
  | _ :: u => 3 * offset u + 2 ^ clock u

/-- Exact consecutive odd arrivals. Each factor of two in a gap is removed. -/
def Visit : List Nat → Nat → Nat → Prop
  | [], x, y => x = y
  | g :: u, x, y => ∃ z, Visit u x z ∧ z % 2 = 1 ∧ y % 2 = 1 ∧
                            0 < g ∧ 3 * z + 1 = 2^g * y

theorem walk_add (x n m : Nat) : walk x (n+m) = walk (walk x n) m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [Nat.add_succ, walk, ih, walk]

theorem walk_halve (n y : Nat) : walk (2 ^ n * y) n = y := by
  induction n with
  | zero => simp [walk]
  | succ n ih =>
    rw [Nat.add_comm n, walk_add, Nat.add_comm 1 n,
      Nat.pow_succ, show 2^n * 2 * y = 2 * (2^n * y) by grind]
    have : walk (2 * (2^n * y)) 1 = 2^n * y := by
      simp [walk, shortcut]
    rw [this, ih]

theorem walk_gap {x g y : Nat} (hx : x % 2 = 1) (hg : 0 < g)
    (h : 3*x+1 = 2^g * y) : walk x g = y := by
  cases g with
  | zero => omega
  | succ n =>
    have ht : walk x 1 = 2^n * y := by
      rw [walk, walk, shortcut, ite_eq_right (by omega), h, Nat.pow_succ]
      rw [show 2^n * 2 * y = (2^n * y) * 2 by grind, Nat.mul_div_cancel _ (by decide)]
    rw [Nat.add_comm n, walk_add, ht, walk_halve]

theorem Visit.walk_eq {x y : Nat} {u : List Nat} (h : Visit u x y) :
    walk x (clock u) = y := by
  induction u generalizing y with
  | nil => exact h
  | cons g u ih =>
    obtain ⟨z,hz,ho,_,hg,he⟩ := h
    rw [clock, Nat.add_comm, walk_add, ih hz]
    exact walk_gap ho hg he

theorem Visit.affine {x y : Nat} {u : List Nat} (h : Visit u x y) :
    2 ^ clock u * y = 3 ^ u.length * x + offset u := by
  induction u generalizing y with
  | nil => simp [clock, offset, show x = y from h]
  | cons g u ih =>
    obtain ⟨z,hz,_,_,_,he⟩ := h
    rw [clock, Nat.pow_add, offset, List.length_cons, Nat.pow_succ]
    calc
      _ = 2 ^ clock u * (2 ^ g * y) := by grind
      _ = 3 * (2 ^ clock u * z) + 2 ^ clock u := by rw [← he]; grind
      _ = _ := by rw [ih hz]; grind

theorem Visit.outer {x y : Nat} {p s : List Nat} (h : Visit (p ++ s) x y) :
    ∃ z, Visit p z y := by
  induction p generalizing y with
  | nil => exact ⟨y,rfl⟩
  | cons g p ih =>
    obtain ⟨z,hz,ho,hy,hg,he⟩ := h
    obtain ⟨t,ht⟩ := ih hz
    exact ⟨t,z,ht,ho,hy,hg,he⟩

/-- Inverse prefixes of w, including w, have multiplier at most a/b. -/
def Cap (a b : Nat) (w : List Nat) : Prop :=
  ∀ (p s : List Nat), w = p ++ s → p ≠ [] → b * 3 ^ p.length ≤ a * 2 ^ clock p

theorem Cap.tail {a b g : Nat} {w : List Nat} (h : Cap a b (g :: w)) :
    Cap (a * 2 ^ g) (3*b) w := by
  intro p s he _
  have hk := h (g :: p) s (by simp [he]) (by simp)
  rw [clock, Nat.pow_add, List.length_cons, Nat.pow_succ] at hk
  simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hk

theorem Cap.offset_le {a b : Nat} {w : List Nat} (h : Cap a b w) :
    3 * b * offset w ≤ w.length * a * 2 ^ clock w := by
  induction w generalizing a b with
  | nil => simp [offset]
  | cons g w ih =>
    have hk := h [g] w rfl (by simp)
    simp only [List.length_singleton, Nat.pow_one, clock, Nat.add_zero] at hk
    have ht := ih h.tail
    rw [offset, List.length_cons, clock, Nat.pow_add]
    calc
      _ = 3 * (3*b) * offset w + b * 3 * 2 ^ clock w := by grind
      _ ≤ w.length * (a * 2^g) * 2 ^ clock w + a * 2^g * 2 ^ clock w :=
        Nat.add_le_add ht (Nat.mul_le_mul_right _ hk)
      _ = _ := by grind

theorem Cap.endpoint_le {a b x y : Nat} {w : List Nat} (h : Cap a b w)
    (hw : w ≠ []) (hv : Visit w x y) :
    3 * b * y ≤ a * (3*x + w.length) := by
  have hc := h w [] (by simp) hw
  have hm := Nat.mul_le_mul_right (3*x) hc
  apply Nat.le_of_mul_le_mul_left (c := 2 ^ clock w) _ (Nat.pow_pos (by decide))
  calc
    _ = 3 * b * (2 ^ clock w * y) := by grind
    _ = b * 3 ^ w.length * (3*x) + 3*b*offset w := by rw [hv.affine]; grind
    _ ≤ a * 2 ^ clock w * (3*x) + w.length * a * 2 ^ clock w :=
      Nat.add_le_add hm h.offset_le
    _ = _ := by grind

/-- All competing arrivals at y with at most as many gaps as u and
a different final gap lose a factor of at least D in multiplier. -/
def Separated (D y : Nat) (u : List Nat) : Prop :=
  ∀ (v : List Nat) (z : Nat), Visit v z y → v ≠ [] → v.length ≤ u.length →
    v.head? ≠ u.head? → (2 ^ clock u * D) * 3 ^ v.length ≤ 3 ^ u.length * 2 ^ clock v

theorem Separated.cap {D y z : Nat} {u v : List Nat} (h : Separated D y u)
    (hv : Visit v z y) (hlen : v.length ≤ u.length) (hd : v.head? ≠ u.head?) :
    Cap (3 ^ u.length) (2 ^ clock u * D) v := by
  intro p s he hp
  subst v
  obtain ⟨t,ht⟩ := hv.outer
  apply h p t ht hp
  · simp only [List.length_append] at hlen
    omega
  · cases p with
    | nil => contradiction
    | cons g p => exact hd

/-- Integer form of the competing-source bound (2), valid even
if the trajectory is not assumed simple. -/
theorem higher_source {D x y z : Nat} {u v : List Nat} (h : Separated D y u)
    (hu : Visit u x y) (hv : Visit v z y) (hne : v ≠ [])
    (hlen : v.length ≤ u.length) (hd : v.head? ≠ u.head?) :
    3 * D * x ≤ 3 * z + v.length := by
  have ht := (h.cap hv hlen hd).endpoint_le hne hv
  apply Nat.le_of_mul_le_mul_left (c := 3 ^ u.length) _ (Nat.pow_pos (by decide))
  calc
    _ = 3 * D * (3 ^ u.length * x) := by grind
    _ ≤ 3 * D * (3 ^ u.length * x + offset u) :=
      Nat.mul_le_mul_left _ (Nat.le_add_right _ _)
    _ = 3 * (2 ^ clock u * D) * y := by rw [←hu.affine]; grind
    _ ≤ _ := ht

theorem odd_powers {g k x y : Nat} (hx : x % 2 = 1) (hy : y % 2 = 1)
    (h : 2^g * x = 2^k * y) : g = k ∧ x = y := by
  induction g generalizing k with
  | zero =>
    cases k with
    | zero => simpa using h
    | succ k =>
      rw [Nat.pow_zero, Nat.one_mul, Nat.pow_succ,
        show 2^k * 2 * y = 2 * (2^k * y) by grind] at h
      omega
  | succ g ih =>
    cases k with
    | zero =>
      rw [Nat.pow_zero, Nat.one_mul, Nat.pow_succ,
        show 2^g * 2 * x = 2 * (2^g * x) by grind] at h
      omega
    | succ k =>
      rw [Nat.pow_succ, Nat.pow_succ,
        show 2^g * 2 * x = 2 * (2^g * x) by grind,
        show 2^k * 2 * y = 2 * (2^k * y) by grind] at h
      obtain ⟨hk,hxy⟩ := ih (Nat.mul_left_cancel (by decide) h)
      exact ⟨congrArg Nat.succ hk, hxy⟩

theorem Visit.unique {u v : List Nat} {x y z : Nat} (hu : Visit u x y)
    (hv : Visit v x z) (hlen : u.length = v.length) : u = v ∧ y = z := by
  induction u generalizing v y z with
  | nil =>
    cases v with
    | nil => exact ⟨rfl, (show x = y from hu).symm.trans hv⟩
    | cons _ _ => simp at hlen
  | cons g u ih =>
    cases v with
    | nil => simp at hlen
    | cons k v =>
      obtain ⟨s,hs,_,hy,_,he⟩ := hu
      obtain ⟨t,ht,_,hz,_,hf⟩ := hv
      simp only [List.length_cons, Nat.add_right_cancel_iff] at hlen
      obtain ⟨rfl,rfl⟩ := ih hs ht hlen
      obtain ⟨rfl,rfl⟩ := odd_powers hy hz (he.symm.trans hf)
      exact ⟨rfl,rfl⟩

/-- The spacing in normalized offsets V is at least one at fixed clock,
length and terminal odd state. The common denominator is 3^length. -/
theorem offset_spacing {x y z : Nat} {u v : List Nat}
    (hu : Visit u x y) (hv : Visit v z y)
    (hlen : u.length = v.length) (hc : clock u = clock v) (hne : u ≠ v) :
    offset u + 3 ^ u.length ≤ offset v ∨ offset v + 3 ^ u.length ≤ offset u := by
  have hne' : x ≠ z := by
    intro hx
    subst z
    exact hne (hu.unique hv hlen).1
  have h := hu.affine
  rw [hc, hv.affine, ← hlen] at h
  rcases Nat.lt_or_gt_of_ne hne' with ht|ht
  · right
    have he := Nat.mul_le_mul_left (3 ^ u.length) (show x+1 ≤ z from ht)
    rw [Nat.mul_add,Nat.mul_one] at he
    omega
  · left
    have he := Nat.mul_le_mul_left (3 ^ u.length) (show z+1 ≤ x from ht)
    rw [Nat.mul_add,Nat.mul_one] at he
    omega

/-- Lift both endpoints while retaining the exact same gaps. -/
theorem Visit.lift {u : List Nat} {x y : Nat} (h : Visit u x y) (k : Nat) :
    Visit u (x + 2 * k * 2 ^ clock u) (y + 2 * k * 3 ^ u.length) := by
  induction u generalizing k y with
  | nil => simpa [Visit, clock] using h
  | cons g u ih =>
    obtain ⟨s,hs,ho,hy,hg,he⟩ := h
    refine ⟨s + 2 * (k * 2^g) * 3 ^ u.length, ?_, ?_, ?_, hg, ?_⟩
    · rw [clock,Nat.pow_add,
          show 2*k*(2^g*2^clock u) = 2*(k*2^g)*2^clock u by grind]
      exact ih hs _
    · rw [Nat.mul_assoc 2]
      omega
    · rw [Nat.mul_assoc 2]
      omega
    · rw [List.length_cons, Nat.pow_succ]
      calc
        _ = (3*s+1) + 3 * (2 * (k * 2^g) * 3 ^ u.length) := by grind
        _ = _ := by rw [he]; grind

/-- The multiplier comparison holds in every ordinary realization of
every physical prefix having at least N gaps. -/
def Controlled (N : Nat) (u : List Nat) : Prop :=
  ∀ (p w : List Nat), u = p ++ w → N ≤ w.length →
    ∀ (x y : Nat), Visit w x y → Separated 2 y w

theorem Controlled.tail {N g : Nat} {u : List Nat} (h : Controlled N (g :: u)) :
    Controlled N u := by
  intro p w he
  exact h (g :: p) w (by simp [he])

theorem Separated.common_gap {u v : List Nat} {x y z : Nat} (hu : Visit u x y)
    (hv : Visit v z y) (su : Separated 2 y u) (sv : Separated 2 y v)
    (hlen : u.length = v.length) : u.head? = v.head? := by
  apply Classical.byContradiction
  intro hne
  have hpu : u ≠ [] := by
    intro h
    subst u
    have : v = [] := List.eq_nil_of_length_eq_zero hlen.symm
    exact hne (by rw [this])
  have hpv : v ≠ [] := by
    intro h
    subst v
    exact hpu (List.eq_nil_of_length_eq_zero hlen)
  have a := su v z hv hpv (Nat.le_of_eq hlen.symm) (Ne.symm hne)
  have b := sv u x hu hpu (Nat.le_of_eq hlen) hne
  rw [show 2^clock u*2*3^v.length = 2*(3^v.length*2^clock u) by grind] at a
  rw [show 2^clock v*2*3^u.length = 2*(3^u.length*2^clock v) by grind] at b
  have hp : 0 < 3^u.length * 2^clock v :=
    Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  omega

/-- Recovery of the last k gaps by mutual exclusion and cancellation. -/
theorem common_arrival {u v : List Nat} {x y z N k : Nat}
    (hu : Visit u x y) (hv : Visit v z y)
    (cu : Controlled N u) (cv : Controlled N v)
    (hlen : u.length = v.length) (hk : k+N ≤ u.length+1) :
    u.take k = v.take k := by
  induction k generalizing u v y with
  | zero => simp
  | succ k ih =>
    cases u with
    | nil =>
      have : v = [] := List.eq_nil_of_length_eq_zero hlen.symm
      rw [this]
    | cons g u =>
      cases v with
      | nil => simp at hlen
      | cons j v =>
        have ht := Separated.common_gap hu hv
          (cu [] _ rfl (by omega) x y hu) (cv [] _ rfl (by omega) z y hv) hlen
        simp only [List.head?_cons, Option.some.injEq] at ht
        subst j
        obtain ⟨s,hs,_,_,_,he⟩ := hu
        obtain ⟨t,ht',_,_,_,hf⟩ := hv
        have : s = t := by omega
        subst t
        simp only [List.length_cons] at hlen hk
        rw [List.take_succ_cons, List.take_succ_cons,
          ih hs ht' cu.tail cv.tail (by omega) (by omega)]

/-- Equal trits at depth n suffice. For odd endpoints in increasing
order, congruence modulo 3^n is the same as a difference 2k·3^n. -/
theorem common_cylinder {u v : List Nat} {x y z N k m : Nat}
    (hu : Visit u x y) (hv : Visit v z (y + 2*m*3^u.length))
    (cu : Controlled N u) (cv : Controlled N v)
    (hlen : u.length = v.length) (hk : k+N ≤ u.length+1) :
    u.take k = v.take k :=
  common_arrival (hu.lift m) hv cu cv hlen hk

#print axioms Visit.walk_eq
#print axioms Visit.affine
#print axioms Cap.offset_le
#print axioms higher_source
#print axioms offset_spacing
#print axioms Visit.lift
#print axioms common_cylinder

end Independent12.Competition
