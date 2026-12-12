import Std

/-!
Counting collisions in a product of binary and ternary alphabets.
For a frequency vector A on the words and U the constant vector one, write
f, g, h for the difference histograms of AA, AU, UU respectively. The
unweighted slices of the incidence relation have constant size d.
The mixed identity is obtained by rearranging four summation variables.
-/

namespace Spread
variable {α : Type}

def dot (keys : List α) (f g : α → Nat) : Nat :=
  (keys.map (fun x => f x * g x)).sum

theorem young (x y : Nat) : 2*x*y ≤ x*x + y*y := by
  rcases Nat.le_total x y with h | h
  · obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le h
    rw [ha]
    grind
  · obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le h
    rw [ha]
    grind

theorem cross (keys : List α) (f g : α → Nat) (a b : Nat) :
    2*a*b*dot keys f g ≤ a*a*dot keys g g + b*b*dot keys f f := by
  induction keys with
  | nil => simp [dot]
  | cons x keys ih =>
    have h := young (a*g x) (b*f x)
    simp only [dot,List.map_cons,List.sum_cons] at ih ⊢
    grind

theorem cauchy (keys : List α) (f g : α → Nat) :
    dot keys f g ^ 2 ≤ dot keys f f * dot keys g g := by
  induction keys with
  | nil => simp [dot]
  | cons x keys ih =>
    have h := cross keys f g (f x) (g x)
    simp only [dot,List.map_cons,List.sum_cons] at h ih ⊢
    grind

/--
M is total input mass and L is the size of the product alphabet.
The dot products below are taken over all possible differences.
-/
theorem energy (keys : List α) (f g h : α → Nat) (M L d : Nat)
    (hd : 0 < d)
    (mixed : dot keys g g = dot keys f h)
    (slice : dot keys g h = M*d)
    (size : dot keys h h = L*d) :
    d*M^4 ≤ L^3*dot keys f f := by
  have a := cauchy keys g h
  have b := cauchy keys f h
  rw [mixed, slice, size] at a
  rw [size] at b
  have t := Nat.le_trans (Nat.mul_le_mul a a)
    (show (dot keys f h*(L*d))*(dot keys f h*(L*d)) ≤
      (dot keys f f*(L*d))*(L*d)^2 by
       have c := Nat.mul_le_mul_right ((L*d)^2) b
       grind)
  apply Nat.le_of_mul_le_mul_left _ (show 0 < d^3 by exact Nat.pow_pos hd)
  grind

variable {β : Type}

def tot (l : List α) (a : α → Nat) := (l.map a).sum

theorem scale (l : List α) (a : α → Nat) (c : Nat) :
    c*tot l a = tot l (fun x => c*a x) := by
  induction l with
  | nil => simp [tot]
  | cons x l ih =>
    simp only [tot,List.map_cons,List.sum_cons,Nat.mul_add] at ih ⊢
    rw [ih]

theorem add (l : List α) (a b : α → Nat) :
    tot l (fun x => a x+b x) = tot l a + tot l b := by
  induction l with
  | nil => simp [tot]
  | cons x l ih =>
    simp only [tot,List.map_cons,List.sum_cons] at ih ⊢
    omega

theorem swap (l : List α) (k : List β) (f : α → β → Nat) :
    tot l (fun x => tot k (f x)) = tot k (fun y => tot l (fun x => f x y)) := by
  induction l with
  | nil =>
    have z : tot k (fun _ => 0) = 0 := by
      induction k <;> simp_all [tot]
    exact z.symm
  | cons x l ih =>
    change tot k (f x) + tot l (fun z => tot k (f z)) =
      tot k (fun y => f x y + tot l (fun z => f z y))
    rw [ih,add]

theorem same (l : List α) {a b : α → Nat} (h : ∀ x, a x = b x) :
    tot l a = tot l b := by rw [funext h]

variable [DecidableEq β]

def hist (l : List α) (D : α → α → β) (a b : α → Nat) (v : β) :=
  tot l (fun x => tot l (fun y => a x * b y * if D x y = v then 1 else 0))

def complete (k : List β) (D : α → α → β) :=
  ∀ x y, tot k (fun v => if D x y = v then 1 else 0) = 1

theorem collapse (k : List β) (D : α → α → β) (all : complete k D)
    (x y : α) (b : β → Nat) :
    tot k (fun v => (if D x y = v then 1 else 0)*b v) = b (D x y) := by
  calc
    _ = tot k (fun v => b (D x y) * if D x y = v then 1 else 0) := by
      apply same
      intro v
      by_cases h : D x y = v <;> simp [h]
    _ = _ := by rw [← scale,all,Nat.mul_one]

theorem expand (l : List α) (k : List β) (D : α → α → β) (all : complete k D)
    (a b : α → Nat) (c : β → Nat) :
    dot k (hist l D a b) c =
      tot l (fun x => tot l (fun y => a x * b y * c (D x y))) := by
  change tot k (fun v => hist l D a b v * c v) = _
  simp only [hist,Nat.mul_comm (tot _ _) (c _),scale]
  rw [swap k l]
  apply same
  intro x
  rw [swap k l]
  apply same
  intro y
  calc
    _ = tot k (fun v => a x*b y*((if D x y = v then 1 else 0)*c v)) := by
      apply same
      intro v
      grind
    _ = _ := by rw [← scale, collapse _ _ all]

def one (_ : α) : Nat := 1

theorem bilinear (l : List α) (k : List β) (D : α → α → β)
    (all : complete k D)
    (sym : ∀ x y z w, D x y = D z w ↔ D x z = D y w)
    (a : α → Nat) :
    dot k (hist l D a one) (hist l D a one) =
      dot k (hist l D a a) (hist l D one one) := by
  rw [expand _ _ _ all,expand _ _ _ all]
  apply same
  intro x
  simp only [hist,one,Nat.mul_one,scale]
  rw [swap l l]
  apply same
  intro z
  apply same
  intro y
  apply same
  intro w
  have e : (D z w = D x y) ↔ (D y w = D x z) := by
    rw [eq_comm, sym x y, eq_comm]
  simp [e,Nat.mul_assoc]

theorem mass (l : List α) (k : List β) (D : α → α → β)
    (all : complete k D) (d : Nat)
    (regular : ∀ x, tot l (fun y => hist l D one one (D x y)) = d)
    (a : α → Nat) :
    dot k (hist l D a one) (hist l D one one) = tot l a * d := by
  rw [expand _ _ _ all, Nat.mul_comm (tot l a), scale]
  apply same
  intro x
  simp only [one,Nat.mul_one]
  rw [← scale,Nat.mul_comm]
  rw [regular x]

theorem minimum (l : List α) (k : List β) (D : α → α → β)
    (all : complete k D)
    (sym : ∀ x y z w, D x y = D z w ↔ D x z = D y w)
    (d : Nat) (hd : 0 < d)
    (regular : ∀ x, tot l (fun y => hist l D one one (D x y)) = d)
    (a : α → Nat) :
    d*(tot l a)^4 ≤ (tot l one)^3 * dot k (hist l D a a) (hist l D a a) :=
  energy k _ _ _ _ _ d hd (bilinear l k D all sym a)
    (mass l k D all d regular a) (mass l k D all d regular one)

-- For one alphabet the differences are encoded by ordered pairs,
-- using a common diagonal symbol for zero. For a fixed first input
-- x there are a solutions with x=y and a-1 further solutions with x≠y.
def hit (x y z w : Nat) : Nat :=
  if (x = y ∧ z = w) ∨ (x = z ∧ y = w) then 1 else 0

def sliceCount (a x : Nat) :=
  ((List.range a).map fun y =>
    ((List.range a).map fun z =>
      ((List.range a).map fun w => hit x y z w).sum).sum).sum

theorem letters :
    sliceCount 2 0 = 3 ∧ sliceCount 2 1 = 3 ∧
    sliceCount 3 0 = 5 ∧ sliceCount 3 1 = 5 ∧ sliceCount 3 2 = 5 := by
  decide +kernel

set_option exponentiation.threshold 100000 in
set_option maxHeartbeats 5000000 in
theorem margin :
    2^15849 < 3^10000 ∧ 3^10000 < 2^15850 ∧ 2^23219 < 5^10000 ∧
    (1700*14151 + 4151*(3*15850-23219))*1000 < 790*15849*10000 ∧
    827*790 < 654*1000 ∧ 3*827*790 + 40*1000 < 2*1000*1000 := by
  decide +kernel

end Spread

#print axioms Spread.minimum
#print axioms Spread.letters
#print axioms Spread.margin
