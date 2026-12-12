import Cells

/-!
# Putting different stopping times on one finite affine family

This is the integer step in INDEPENDENCE §2. The count and time may
both depend on the initial state. The incidences and the join tests
are finite hypotheses. No random tape is attached to a fixed start.
-/

namespace MarkClocks
open OrdinaryWindow Arrival

structure Cell where
  time : ℕ
  base : ℕ
  width : ℕ
  spread : ℕ
  carry : ℕ
  anchor : ℕ

def scale (c : Cell) (e g : ℕ) : ℕ := 2^e * (3^g*c.anchor)

def cost (c : Cell) (e g : ℕ) : ℕ := 2^e * (3^g*c.width) + c.carry

/-- The physical state is in the cell at the reference slope.
The carry bound is imposed at the actual stopping date. -/
structure Lands (c : Cell) (x t e g : ℕ) : Prop where
  clock : t + e = c.time
  count : grade t x = c.base + g
  span : e ≤ c.spread
  range : g ≤ c.spread
  lo : 2^c.time*c.anchor ≤ 3^c.base*x
  hi : 3^c.base*x ≤ 2^c.time*(c.anchor+c.width)
  error : 2^t * run t x ≤ 3^(grade t x)*x + 2^t*c.carry

theorem representation {c : Cell} {x t e g : ℕ} (h : Lands c x t e g) :
    ∃ i ≤ cost c e g, run t x = i + scale c e g := by
  have lo := Nat.mul_le_mul_left (3^g) h.lo
  have hi := Nat.mul_le_mul_left (3^g) h.hi
  have low := floor_bound t x
  have up := h.error
  rw [← h.clock, pow_add] at lo hi
  rw [h.count, pow_add] at low up
  have eq : 3^g*(3^c.base*x) = 3^c.base*3^g*x := by ring
  have eq' : 3^g*(2^t*2^e*c.anchor) = 2^t*scale c e g := by
    unfold scale
    ring
  rw [eq,eq'] at lo
  rw [eq] at hi
  have l : scale c e g ≤ run t x :=
    Nat.le_of_mul_le_mul_left (lo.trans low) (by positivity)
  have u : run t x ≤ scale c e g + cost c e g := by
    apply Nat.le_of_mul_le_mul_left _ (by positivity : 0 < 2^t)
    apply up.trans
    calc
      _ ≤ 3^g*(2^t*2^e*(c.anchor+c.width)) + 2^t*c.carry :=
          Nat.add_le_add_right hi _
      _ = _ := by unfold scale cost; ring
  exact ⟨run t x - scale c e g, by omega, by omega⟩

def arm (c : Cell) (e g i : ℕ) : ℕ :=
  run e i + 3^(grade e i+g)*c.anchor

theorem align (c : Cell) (e g i : ℕ) :
    run e (i+scale c e g) = arm c e g i ∧
    grade e (i+scale c e g) = grade e i := by
  have h := (lift e i (3^g*c.anchor)).2
  unfold arm scale
  rw [h.1,h.2,pow_add,mul_assoc]
  exact ⟨rfl,rfl⟩

/-- One finite test on the anchor's low bits suffices for all clock choices. -/
def Joins (c : Cell) (H y : ℕ) : Prop :=
  ∀ e ≤ c.spread, ∀ g ≤ c.spread, ∀ i ≤ cost c e g,
    run H (arm c e g i) = y

theorem same_date {c : Cell} {x t e g H y : ℕ}
    (h : Lands c x t e g) (j : Joins c H y) : run (c.time+H) x = y := by
  obtain ⟨i,hi,hr⟩ := representation h
  rw [run_add, ← h.clock, run_add, hr, (align c e g i).1]
  exact j e h.span g h.range i hi

/-- Include the effective grade, allowing the test to be made
once for every lift of a single binary residue. -/
def JoinsAt (c : Cell) (H y q : ℕ) : Prop :=
  ∀ e ≤ c.spread, ∀ g ≤ c.spread, ∀ i ≤ cost c e g,
    run H (arm c e g i) = y ∧
    grade H (arm c e g i) + (grade e i+g) = q

theorem test_on_lifts {c : Cell} {H y q : ℕ} (j : JoinsAt c H y q) (z : ℕ) :
    JoinsAt {c with anchor := c.anchor+2^H*z} H (y+3^q*z) q := by
  intro e he g hg i hi
  have h := j e he g hg i hi
  have a : arm {c with anchor := c.anchor+2^H*z} e g i =
      arm c e g i + 2^H*(3^(grade e i+g)*z) := by
    simp only [arm]
    ring
  rw [a]
  have l := (lift H (arm c e g i) (3^(grade e i+g)*z)).2
  rw [l.1,l.2,h.1,← mul_assoc,← pow_add,h.2]
  exact ⟨rfl,rfl⟩

theorem safe_prefix {M x h : ℕ} (guardBound : 2^h*M < x) :
    ∀ j < h, M < run j x := by
  intro j hj
  have m := Nat.mul_le_mul_right M (Nat.pow_le_pow_right (by decide : 0 < 2) hj.le)
  have l : x ≤ 2^j * run j x :=
    (Nat.le_mul_of_pos_left x (by positivity : 0 < 3^(grade j x))).trans (floor_bound j x)
  exact Nat.lt_of_mul_lt_mul_left ((m.trans_lt guardBound).trans_le l)

theorem label_path {α : Type} (f : ℕ → α) {M : ℕ}
    (inv : ∀ x > M, f (step x) = f x) {x t : ℕ}
    (safe : ∀ j < t, M < run j x) : f (run t x) = f x := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [(last t x).1, inv _ (safe t (by omega))]
    exact ih (fun j hj => safe j (by omega))

/-- A genuine starting mark equals the common terminal one even if
low states can violate the invariance rule. -/
theorem mark {α : Type} (f : ℕ → α) {M : ℕ}
    (inv : ∀ x > M, f (step x) = f x)
    {c : Cell} {x t e g H y : ℕ} (h : Lands c x t e g)
    (before : ∀ j < t, 2^j*M < 3^(grade j x)*x)
    (after : 2^(e+H)*M < scale c e g)
    (j : Joins c H y) : f x = f y := by
  have safe : ∀ i < t, M < run i x := by
    intro i hi
    exact Nat.lt_of_mul_lt_mul_left ((before i hi).trans_le (floor_bound i x))
  obtain ⟨i,_,hr⟩ := representation h
  have b : 2^(e+H)*M < run t x := by omega
  have l := same_date h j
  rw [← h.clock, Nat.add_assoc, run_add] at l
  rw [← l, label_path f inv (safe_prefix b), label_path f inv safe]

#print axioms representation
#print axioms align
#print axioms same_date
#print axioms test_on_lifts
#print axioms mark

end MarkClocks
