import Std

/-!
Natural-number geometry for the bounded runs of multiplications in slots.cpp.
The integer grid uses half-open cells in each direction. All fraction
comparisons are by cross multiplication.
-/
namespace CapThree

def edge (mesh i : Nat) : Nat := (mesh + i % mesh) * 2 ^ (i / mesh)

def Cell (dx dy i j p q c : Nat) : Prop :=
  edge dx i * p ≤ (32 * dx) * c ∧ (32 * dx) * c < edge dx (i + 1) * p ∧
  edge dy j * q ≤ (16 * dy) * c ∧ (16 * dy) * c < edge dy (j + 1) * q

structure Box where
  il : Nat
  ih : Nat
  jl : Nat
  jh : Nat
  deriving Repr

/- Binary search with the cell count as fuel. For a lower endpoint return
   the last edge at or below it. For an upper endpoint return the first
   edge at or above it. Soundness needs only the two outside inequalities. -/
private def boundary (d den x : Nat) (upper : Bool) : Nat → Nat → Nat → Nat
  | 0, l, h => if upper then h else l
  | fuel+1, l, h =>
    if h ≤ l+1 then if upper then h else l
    else
      let m := (l+h)/2
      let y := edge d m * den
      if (if upper then y < x else y ≤ x) then boundary d den x upper fuel m h
      else boundary d den x upper fuel l m

private def boxOf (dx dy a b c e f g h k : Nat) : Option Box :=
  if edge dx 0 * b ≤ a ∧ c ≤ edge dx (10 * dx) * e ∧
      edge dy 0 * g ≤ f ∧ h ≤ edge dy (9 * dy) * k then
    some ⟨boundary dx b a false (10 * dx) 0 (10 * dx),
          boundary dx e c true (10 * dx) 0 (10 * dx),
          boundary dy g f false (9 * dy) 0 (9 * dy),
          boundary dy k h true (9 * dy) 0 (9 * dy)⟩
  else none

def arc (dx dy i j r : Nat) (last : Bool) : Option Box :=
  let a := edge dx i
  let b := edge dx (i+1)
  let c := edge dy j
  let e := edge dy (j+1)
  if last then
    let l := 4*c - (r-1)*(16*dy)
    let h := 4*e - (r-1)*(16*dy)
    if l = 0 then none else boxOf dx dy (a*l) (4*c) (b*h) (4*e) l (2*r) h (2*r)
  else
    let l := r*a - 32*dx
    let h := r*b - 32*dx
    if l = 0 then none else boxOf dx dy l 2 h 2 (c*l) (r*a) (e*h) (r*b)

theorem edge_pos {dx : Nat} (hd : 0 < dx) (i : Nat) : 0 < edge dx i :=
  Nat.mul_pos (Nat.add_pos_left hd _) (Nat.pow_pos (by decide))

theorem edge_strict {dx : Nat} (hd : 0 < dx) (i : Nat) :
    edge dx i < edge dx (i+1) := by
  have h₁ := Nat.mod_lt i hd
  have h₂ := Nat.mod_add_div i dx
  unfold edge
  by_cases h : i % dx + 1 < dx
  · have hs : (i+1)/dx = i/dx ∧ (i+1)%dx = i%dx+1 :=
      (Nat.div_mod_unique hd).mpr ⟨by omega, h⟩
    rw [hs.1, hs.2]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (Nat.pow_pos (by decide))
  · have hs : (i+1)/dx = i/dx+1 ∧ (i+1)%dx = 0 :=
      (Nat.div_mod_unique hd).mpr ⟨by rw [Nat.mul_add, Nat.mul_one]; omega, hd⟩
    rw [hs.1, hs.2, Nat.pow_succ, Nat.mul_comm (2 ^ (i / dx)), ← Nat.mul_assoc]
    exact Nat.mul_lt_mul_of_pos_right (by omega) (Nat.pow_pos (by decide))

theorem edge_mono {dx : Nat} (hd : 0 < dx) {i j : Nat} (h : i ≤ j) :
    edge dx i ≤ edge dx j := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => exact Nat.le_trans ih (Nat.le_of_lt (edge_strict hd _))


private theorem lower_boundary {d den x : Nat} (n l h : Nat)
    (hl : edge d l * den ≤ x) : edge d (boundary d den x false n l h) * den ≤ x := by
  induction n generalizing l h with
  | zero => exact hl
  | succ n ih =>
    simp only [boundary, Bool.false_eq_true, ↓reduceIte]
    split
    · exact hl
    · split
      · exact ih _ _ ‹_›
      · exact ih _ _ hl

private theorem upper_boundary {d den x : Nat} (n l h : Nat)
    (hh : x ≤ edge d h * den) : x ≤ edge d (boundary d den x true n l h) * den := by
  induction n generalizing l h with
  | zero => exact hh
  | succ n ih =>
    simp only [boundary, ↓reduceIte]
    split
    · exact hh
    · split
      · exact ih _ _ hh
      · exact ih _ _ (Nat.le_of_not_lt ‹_›)

theorem cell_exists {d t p n m : Nat} (hd : 0 < d)
    (lo : edge d n * p ≤ t) (hi : t < edge d m * p) :
    ∃ i, n ≤ i ∧ i < m ∧ edge d i * p ≤ t ∧ t < edge d (i+1) * p := by
  induction m with
  | zero =>
    have h := Nat.mul_le_mul_right p (edge_mono hd (Nat.zero_le n))
    omega
  | succ m ih =>
    by_cases h : edge d m * p ≤ t
    · have hn : n ≤ m := by
        apply Nat.le_of_not_lt
        intro hp
        have hh := Nat.mul_le_mul_right p (edge_mono hd (Nat.succ_le_of_lt hp))
        exact Nat.not_le_of_gt hi (Nat.le_trans hh lo)
      exact ⟨m, hn, Nat.lt_succ_self m, h, hi⟩
    · obtain ⟨i, hi₁, hi₂, hi₃⟩ := ih (Nat.lt_of_not_ge h)
      exact ⟨i, hi₁, Nat.lt_succ_of_lt hi₂, hi₃⟩

private theorem interval {d u t a b c e n : Nat} (hd : 0 < d) (hb : 0 < b)
    (hl : edge d 0 * b ≤ a) (hh : c ≤ edge d n * e)
    (lo : a*u ≤ t*b) (hi : t*e < c*u) :
    ∃ i, boundary d b a false n 0 n ≤ i ∧ i < boundary d e c true n 0 n ∧
      edge d i * u ≤ t ∧ t < edge d (i+1) * u := by
  apply cell_exists hd
  · apply Nat.le_of_mul_le_mul_right _ hb
    rw [Nat.mul_right_comm]
    exact Nat.le_trans (Nat.mul_le_mul_right u (lower_boundary n 0 n hl)) lo
  · apply Nat.lt_of_mul_lt_mul_right (a := e)
    rw [Nat.mul_right_comm (edge d _)]
    exact Nat.lt_of_lt_of_le hi (Nat.mul_le_mul_right u (upper_boundary n 0 n hh))

private theorem box_sound {dx dy a b c e f g h k u v w : Nat} {z : Box}
    (hdx : 0 < dx) (hdy : 0 < dy) (hb : 0 < b) (hg : 0 < g)
    (xlo : a*u ≤ (32*dx)*w*b) (xhi : (32*dx)*w*e < c*u)
    (ylo : f*v ≤ (16*dy)*w*g) (yhi : (16*dy)*w*k < h*v)
    (ha : boxOf dx dy a b c e f g h k = some z) :
    ∃ i j, z.il ≤ i ∧ i < z.ih ∧ z.jl ≤ j ∧ j < z.jh ∧ Cell dx dy i j u v w := by
  unfold boxOf at ha
  split at ha
  · rename_i ht
    obtain ⟨x₀, x₁, y₀, y₁⟩ := ht
    obtain ⟨i, hi₁, hi₂, hi₃⟩ := interval hdx hb x₀ x₁ xlo xhi
    obtain ⟨j, hj₁, hj₂, hj₃⟩ := interval hdy hg y₀ y₁ ylo yhi
    cases ha
    exact ⟨i, j, hi₁, hi₂, hj₁, hj₂, hi₃.1, hi₃.2, hj₃⟩
  · contradiction

/- The primary coordinate changes by solving k*z = t*u + f*w.
   Keep both the bounds on the primary ratio and those on the common
   factor w/z used to transport the other coordinate. -/
private theorem pivot {x y s z u k t f w : Nat} (hk : 0 < k)
    (lo : x*u ≤ s*z) (hi : s*z < y*u) (h : k*z = t*u + f*w) :
    (k*x-t*s)*u ≤ s*w*f ∧ s*w*f < (k*y-t*s)*u ∧
    (k*x-t*s)*z ≤ x*f*w ∧ y*f*w ≤ (k*y-t*s)*z := by
  have l := Nat.mul_le_mul_left k lo
  have r := Nat.mul_lt_mul_of_pos_left hi hk
  rw [Nat.mul_left_comm k s z, h, Nat.mul_add, Nat.mul_left_comm s t,
    Nat.mul_comm f w, ← Nat.mul_assoc s w f] at l r
  have L := Nat.mul_le_mul_left t lo
  have R := Nat.mul_le_mul_left t (Nat.le_of_lt hi)
  rw [Nat.mul_left_comm t x u] at L
  rw [Nat.mul_left_comm t y u] at R
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Nat.sub_mul, Nat.mul_assoc, Nat.mul_assoc]
    omega
  · rw [Nat.sub_mul, Nat.mul_assoc k, Nat.mul_assoc t]
    omega
  · rw [Nat.sub_mul, Nat.mul_assoc k, Nat.mul_left_comm k x z, h, Nat.mul_add,
      Nat.mul_assoc t, Nat.mul_assoc x]
    omega
  · rw [Nat.sub_mul, Nat.mul_assoc k, Nat.mul_left_comm k y z, h, Nat.mul_add,
      Nat.mul_assoc t, Nat.mul_assoc y]
    omega

/- Transport the other coordinate using the last two pivot inequalities. -/
private theorem other {a b d e l h s z u f w : Nat} (hf : 0 < f) (hh : 0 < h)
    (lo : a*(f*u) ≤ s*z) (hi : s*z < b*(f*u))
    (hl : l*z ≤ d*f*w) (hu : e*f*w ≤ h*z) :
    a*l*u ≤ s*w*d ∧ s*w*e < b*h*u := by
  constructor
  · apply Nat.le_of_mul_le_mul_right _ hf
    calc
      a*l*u*f = l*(a*(f*u)) := by ac_rfl
      _ ≤ l*(s*z) := Nat.mul_le_mul_left _ lo
      _ = s*(l*z) := by ac_rfl
      _ ≤ s*(d*f*w) := Nat.mul_le_mul_left _ hl
      _ = s*w*d*f := by ac_rfl
  · apply Nat.lt_of_mul_lt_mul_right (a := f)
    calc
      s*w*e*f = s*(e*f*w) := by ac_rfl
      _ ≤ s*(h*z) := Nat.mul_le_mul_left _ hu
      _ = h*(s*z) := by ac_rfl
      _ < h*(b*(f*u)) := Nat.mul_lt_mul_of_pos_left hi hh
      _ = b*h*u*f := by ac_rfl

/-- A peeled slot moves the scaled rational coordinates into the stated box. -/
theorem arc_sound {dx dy i j r p q c u v w : Nat} {last : Bool} {z : Box}
    (hdx : 0 < dx) (hdy : 0 < dy) (hu : 0 < u) (hv : 0 < v) (hr : 0 < r)
    (hp : p = r*u) (hq : q = 2*v)
    (hc : if last then 2*c = 2*r*w + (r-1)*v else c = 2*w+u)
    (cell : Cell dx dy i j p q c) (ha : arc dx dy i j r last = some z) :
    0 < w ∧ ∃ i' j', z.il ≤ i' ∧ i' < z.ih ∧ z.jl ≤ j' ∧ j' < z.jh ∧
      Cell dx dy i' j' u v w := by
  rw [hp, hq] at cell
  obtain ⟨xlo,xhi,ylo,yhi⟩ := cell
  cases last with
  | false =>
    simp only [arc, Bool.false_eq_true, ↓reduceIte] at hc ha
    split at ha
    · contradiction
    rename_i hl
    rw [← Nat.mul_assoc, Nat.mul_comm _ r] at xlo
    rw [← Nat.mul_assoc (edge dx _), Nat.mul_comm _ r] at xhi
    have hs := pivot (k:=1) (t:=1) (f:=2) (w:=w) (by decide) xlo xhi
      (by rw [hc, Nat.one_mul, Nat.one_mul, Nat.add_comm])
    simp only [Nat.one_mul] at hs
    obtain ⟨xl,xh,ll,lh⟩ := hs
    have hw := Nat.lt_of_lt_of_le (Nat.mul_pos (Nat.pos_of_ne_zero hl) hu) xl
    have hh := Nat.pos_of_mul_pos_right (Nat.lt_of_le_of_lt (Nat.zero_le _) xh)
    obtain ⟨yl,yh⟩ := other (by decide) hh ylo yhi ll lh
    refine ⟨Nat.pos_of_mul_pos_left (Nat.pos_of_mul_pos_right hw), ?_⟩
    exact box_sound hdx hdy (by decide) (Nat.mul_pos hr (edge_pos hdx i)) xl xh yl yh ha
  | true =>
    simp only [arc, ↓reduceIte] at hc ha
    split at ha
    · contradiction
    rename_i hl
    rw [← Nat.mul_assoc, Nat.mul_comm _ 2] at ylo
    rw [← Nat.mul_assoc (edge dy _), Nat.mul_comm _ 2] at yhi
    have hs := pivot (k:=2) (t:=r-1) (f:=2*r) (w:=w) (by decide) ylo yhi
      (by rw [hc, Nat.add_comm])
    simp only [← Nat.mul_assoc 2 2, show 2*2=4 from rfl] at hs
    obtain ⟨yl,yh,ll,lh⟩ := hs
    have hw := Nat.lt_of_lt_of_le (Nat.mul_pos (Nat.pos_of_ne_zero hl) hv) yl
    have hh := Nat.pos_of_mul_pos_right (Nat.lt_of_le_of_lt (Nat.zero_le _) yh)
    have heq (t : Nat) : 2*t*(2*r)*w = 4*t*r*w := by
      rw [show 4=2*2 from rfl]
      ac_rfl
    rw [heq] at ll lh
    obtain ⟨xl,xh⟩ := other hr hh xlo xhi ll lh
    refine ⟨Nat.pos_of_mul_pos_left (Nat.pos_of_mul_pos_right hw), ?_⟩
    exact box_sound hdx hdy (Nat.mul_pos (by decide) (edge_pos hdy j))
      (Nat.mul_pos (by decide) hr) xl xh yl yh ha


/- A valid lower edge permits the subtraction in the peeled value. -/
theorem arc_margin {dx dy i j r p q c u v : Nat} {last : Bool} {z : Box}
    (hdx : 0 < dx) (hdy : 0 < dy) (hu : 0 < u) (hv : 0 < v) (_hr : 0 < r)
    (hp : p = r*u) (hq : q = 2*v)
    (cell : Cell dx dy i j p q c) (ha : arc dx dy i j r last = some z) :
    if last then (r-1)*v ≤ 2*c else u ≤ c := by
  rw [hp, hq] at cell
  obtain ⟨xlo, _, ylo, _⟩ := cell
  cases last with
  | false =>
    simp only [arc, Bool.false_eq_true, ↓reduceIte] at ha ⊢
    split at ha
    · contradiction
    have h : 32*dx < r*edge dx i := by omega
    apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos (by decide : 0 < 32) hdx)
    calc
      (32*dx)*u ≤ (r*edge dx i)*u := Nat.le_of_lt (Nat.mul_lt_mul_of_pos_right h hu)
      _ = edge dx i * (r*u) := by ac_rfl
      _ ≤ (32*dx)*c := xlo
  | true =>
    simp only [arc, ↓reduceIte] at ha ⊢
    split at ha
    · contradiction
    have h : (r-1)*(16*dy) < 4*edge dy j := by omega
    apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos (by decide : 0 < 16) hdy)
    calc
      (16*dy)*((r-1)*v) = (r-1)*(16*dy)*v := by ac_rfl
      _ ≤ 4*edge dy j*v := Nat.le_of_lt (Nat.mul_lt_mul_of_pos_right h hv)
      _ = 2*(edge dy j * (2*v)) := by rw [show 4=2*2 from rfl]; ac_rfl
      _ ≤ 2*((16*dy)*c) := Nat.mul_le_mul_left 2 ylo
      _ = (16*dy)*(2*c) := by ac_rfl

private theorem boundary_le (d den x n l h : Nat) :
    boundary d den x true n l h ≤ h := by
  induction n generalizing l h with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    simp only [boundary, ↓reduceIte]
    split
    · exact Nat.le_refl _
    · split
      · exact ih _ _
      · exact Nat.le_trans (ih _ _) (by omega)

private theorem box_bounds {dx dy a b c e f g h k : Nat} {z : Box}
    (ha : boxOf dx dy a b c e f g h k = some z) :
    z.ih ≤ 10*dx ∧ z.jh ≤ 9*dy := by
  unfold boxOf at ha
  split at ha
  · cases ha
    exact ⟨boundary_le .., boundary_le ..⟩
  · contradiction

theorem arc_bounds {dx dy i j r : Nat} {last : Bool} {z : Box}
    (ha : arc dx dy i j r last = some z) : z.ih ≤ 10*dx ∧ z.jh ≤ 9*dy := by
  cases last <;> simp only [arc, Bool.false_eq_true, ↓reduceIte] at ha <;>
    split at ha <;> first | contradiction | exact box_bounds ha

end CapThree
