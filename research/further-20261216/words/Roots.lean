import Std

/-!
The order constraints in COEFFICIENTS §§3–4 have no solution.
The list of roots is arbitrary, with unrestricted natural multiplicities.
The code checks all individual inequalities directly, including unbounded orders.
The reduction to these constraints is a written argument.
-/
namespace RootObstruction

structure Root where
  a : Nat
  b : Nat
  c : Nat

def d0 (r : Root) : Int := r.a
def d1 (r : Root) : Int := r.b
def d2 (r : Root) : Int := r.c
def left (r : Root) : Int := if r.b > 0 then 1 else 0
def right (r : Root) : Int := if r.c > 0 then 1 else 0
def unequal (r : Root) : Int := if r.b = r.c then 0 else 1
def plus (r : Root) : Int := max 0 (d2 r - d0 r - d1 r)
def minus (r : Root) : Int := max 0 (d0 r + d1 r - d2 r)

def first (r : Root) : Prop :=
  3 ≤ r.a + r.b + r.c ∨ (r.a = 1 ∧ r.b + r.c = 1)

def second (r : Root) : Prop :=
  (r.a = 0 → r.b ≠ r.c + 1 ∧ r.c ≠ r.b + 1 ∧ r.b ≠ r.c + 2 ∧ r.c ≠ r.b + 2) ∧
  (r.a = 1 → r.c ≠ r.b ∧ r.c ≠ r.b + 1) ∧ (r.a = 2 → r.c ≠ r.b)

def third (r : Root) : Prop :=
  r.a + r.b = r.c ∨ 3 + r.a + r.b ≤ r.c ∨ 3 + r.c ≤ r.a + r.b

def total (g : Root → Int) : List Root → Int
  | [] => 0
  | r :: tail => g r + total g tail

def step (u v m n : Int) : Prop :=
  5*n ≥ 2*v + 3*u + 3*m ∨ 8*n ≥ 5*v + 3*u

set_option maxHeartbeats 800000

private theorem oneI00 (r : Root) (hr : first r) :
    9*d0 r + 12*d1 r + 4*d2 r - 9*left r - 11*right r ≥ 0 := by
  unfold first at hr
  simp only [left, right, d0, d1, d2]
  omega

private theorem rowI00 (rs : List Root) (h : ∀ r ∈ rs, first r) :
    9*total d0 rs + 12*total d1 rs + 4*total d2 rs - 9*total left rs - 11*total right rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneI00 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneI01 (r : Root) (hr : first r) :
    9*d0 r + 12*d1 r + 10*d2 r - 14*left r - 17*right r - unequal r ≥ 0 := by
  unfold first at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowI01 (rs : List Root) (h : ∀ r ∈ rs, first r) :
    9*total d0 rs + 12*total d1 rs + 10*total d2 rs - 14*total left rs - 17*total right rs - total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneI01 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneI10 (r : Root) (hr : first r) :
    9*d0 r + 21*d1 r + 4*d2 r - 17*left r - 11*right r - unequal r ≥ 0 := by
  unfold first at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowI10 (rs : List Root) (h : ∀ r ∈ rs, first r) :
    9*total d0 rs + 21*total d1 rs + 4*total d2 rs - 17*total left rs - 11*total right rs - total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneI10 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneI11 (r : Root) (hr : first r) :
    9*d0 r + 21*d1 r + 10*d2 r - 22*left r - 17*right r - 2*unequal r ≥ 0 := by
  unfold first at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowI11 (rs : List Root) (h : ∀ r ∈ rs, first r) :
    9*total d0 rs + 21*total d1 rs + 10*total d2 rs - 22*total left rs - 17*total right rs - 2*total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneI11 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneII00 (r : Root) (hr : second r) :
    6*d0 r + 10*d1 r + 4*d2 r - 3*left r - 11*right r - unequal r ≥ 0 := by
  unfold second at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowII00 (rs : List Root) (h : ∀ r ∈ rs, second r) :
    6*total d0 rs + 10*total d1 rs + 4*total d2 rs - 3*total left rs - 11*total right rs - total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneII00 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneII01 (r : Root) (hr : second r) :
    9*d0 r + 12*d1 r + 10*d2 r - 5*left r - 17*right r - 10*unequal r ≥ 0 := by
  unfold second at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowII01 (rs : List Root) (h : ∀ r ∈ rs, second r) :
    9*total d0 rs + 12*total d1 rs + 10*total d2 rs - 5*total left rs - 17*total right rs - 10*total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneII01 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneII10 (r : Root) (hr : second r) :
    6*d0 r + 16*d1 r + 4*d2 r - 9*left r - 11*right r - unequal r ≥ 0 := by
  unfold second at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowII10 (rs : List Root) (h : ∀ r ∈ rs, second r) :
    6*total d0 rs + 16*total d1 rs + 4*total d2 rs - 9*total left rs - 11*total right rs - total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneII10 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneII11 (r : Root) (hr : second r) :
    9*d0 r + 21*d1 r + 10*d2 r - 13*left r - 17*right r - 11*unequal r ≥ 0 := by
  unfold second at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowII11 (rs : List Root) (h : ∀ r ∈ rs, second r) :
    9*total d0 rs + 21*total d1 rs + 10*total d2 rs - 13*total left rs - 17*total right rs - 11*total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneII11 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIII00 (r : Root) (hr : third r) :
    14*d0 r + 15*d1 r + 6*d2 r - 4*left r - 16*right r - 2*unequal r ≥ 0 := by
  unfold third at hr
  simp only [left, right, unequal, d0, d1, d2]
  omega

private theorem rowIII00 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    14*total d0 rs + 15*total d1 rs + 6*total d2 rs - 4*total left rs - 16*total right rs - 2*total unequal rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIII00 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIII01 (r : Root) (hr : third r) :
    18*d0 r + 14*d1 r + 20*d2 r - 33*right r - 5*unequal r - 7*plus r ≥ 0 := by
  unfold third at hr
  simp only [right, unequal, plus, d0, d1, d2]
  omega

private theorem rowIII01 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    18*total d0 rs + 14*total d1 rs + 20*total d2 rs - 33*total right rs - 5*total unequal rs - 7*total plus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIII01 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIII10 (r : Root) (hr : third r) :
    32*d0 r + 75*d1 r + 20*d2 r - 42*left r - 51*right r - 3*plus r ≥ 0 := by
  unfold third at hr
  simp only [left, right, plus, d0, d1, d2]
  omega

private theorem rowIII10 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    32*total d0 rs + 75*total d1 rs + 20*total d2 rs - 42*total left rs - 51*total right rs - 3*total plus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIII10 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIII11 (r : Root) (hr : third r) :
    23*d0 r + 23*d1 r + 30*d2 r - 4*left r - 49*right r - 4*unequal r - 11*plus r ≥ 0 := by
  unfold third at hr
  simp only [left, right, unequal, plus, d0, d1, d2]
  omega

private theorem rowIII11 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    23*total d0 rs + 23*total d1 rs + 30*total d2 rs - 4*total left rs - 49*total right rs - 4*total unequal rs - 11*total plus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIII11 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIV00 (r : Root) (hr : third r) :
    8*d0 r + 8*d1 r + 4*d2 r - 11*right r - 2*minus r ≥ 0 := by
  unfold third at hr
  simp only [right, minus, d0, d1, d2]
  omega

private theorem rowIV00 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    8*total d0 rs + 8*total d1 rs + 4*total d2 rs - 11*total right rs - 2*total minus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIV00 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIV01 (r : Root) (hr : third r) :
    8*d0 r + 5*d1 r + 5*d2 r - left r - 9*right r - 4*unequal r - 2*minus r ≥ 0 := by
  unfold third at hr
  simp only [left, right, unequal, minus, d0, d1, d2]
  omega

private theorem rowIV01 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    8*total d0 rs + 5*total d1 rs + 5*total d2 rs - total left rs - 9*total right rs - 4*total unequal rs - 2*total minus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIV01 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIV10 (r : Root) (hr : third r) :
    8*d0 r + 11*d1 r + 4*d2 r - left r - 11*right r - unequal r - 3*minus r ≥ 0 := by
  unfold third at hr
  simp only [left, right, unequal, minus, d0, d1, d2]
  omega

private theorem rowIV10 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    8*total d0 rs + 11*total d1 rs + 4*total d2 rs - total left rs - 11*total right rs - total unequal rs - 3*total minus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIV10 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

private theorem oneIV11 (r : Root) (hr : third r) :
    8*d0 r + 8*d1 r + 5*d2 r - 4*left r - 9*right r - 4*unequal r - 3*minus r ≥ 0 := by
  unfold third at hr
  simp only [left, right, unequal, minus, d0, d1, d2]
  omega

private theorem rowIV11 (rs : List Root) (h : ∀ r ∈ rs, third r) :
    8*total d0 rs + 8*total d1 rs + 5*total d2 rs - 4*total left rs - 9*total right rs - 4*total unequal rs - 3*total minus rs ≥ 0 := by
  induction rs with
  | nil => simp [total]
  | cons r tail ih =>
    have := oneIV11 r (h r (by simp))
    have htail := ih (fun a ha => h a (by simp [ha]))
    simp only [total]
    omega

theorem impossible (rs : List Root) (m₀ m₁ m₂ : Int)
    (h₀ : 0 ≤ m₀) (h₁ : 0 ≤ m₁) (h₂ : 0 < m₂)
    (a : 5*total d0 rs ≤ 8*m₀) (b : 5*total d2 rs ≤ 8*m₂)
    (u : m₁ ≤ total left rs) (v : m₂ ≤ total right rs) (w : m₁ ≤ total unequal rs)
    (x : step (total d0 rs) (total d1 rs) m₀ m₁)
    (y : step (total d1 rs) (total d2 rs) m₁ m₂)
    (cases : (∀ r ∈ rs, first r) ∨ (∀ r ∈ rs, second r) ∨
      ((∀ r ∈ rs, third r) ∧ (3*m₀ ≤ total plus rs ∨ 3*m₀ ≤ total minus rs))) : False := by
  unfold step at x y
  rcases cases with h|h|⟨h,hp|hp⟩
  · have v00 := rowI00 rs h
    have v01 := rowI01 rs h
    have v10 := rowI10 rs h
    have v11 := rowI11 rs h
    rcases x with x|x <;> rcases y with y|y <;> omega
  · have v00 := rowII00 rs h
    have v01 := rowII01 rs h
    have v10 := rowII10 rs h
    have v11 := rowII11 rs h
    rcases x with x|x <;> rcases y with y|y <;> omega
  · have v00 := rowIII00 rs h
    have v01 := rowIII01 rs h
    have v10 := rowIII10 rs h
    have v11 := rowIII11 rs h
    rcases x with x|x <;> rcases y with y|y <;> omega
  · have v00 := rowIV00 rs h
    have v01 := rowIV01 rs h
    have v10 := rowIV10 rs h
    have v11 := rowIV11 rs h
    rcases x with x|x <;> rcases y with y|y <;> omega

#print axioms impossible
end RootObstruction
