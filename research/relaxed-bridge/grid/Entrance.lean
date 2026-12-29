import Dense
import Slots
import Geometry

/-!
The finite grid covers a horizontal entrance interval for every source
residue. Density selects the first coordinate. Doubling the target
selects the second coordinate without changing the first.
-/
namespace CapThree
set_option autoImplicit false

private theorem inflate (x : Nat) (hx : 0 < x) (n : Nat) :
    ∃ z, 0 < z ∧ n ≤ z ∧ Path x z := by
  induction n with
  | zero => exact ⟨x,hx,Nat.zero_le _,.refl x⟩
  | succ n ih =>
    obtain ⟨z,hz,hn,hp⟩ := ih
    by_cases e : z % 2 = 0
    · refine ⟨(9*z+4)/2,by omega,by omega,hp.trans (.single (k := 2) (by decide) ?_)⟩
      change 4*((9*z+4)/2)+1 = 9*(2*z+1)
      omega
    · refine ⟨(27*z+13)/2,by omega,by omega,hp.trans (.single (k := 3) (by decide) ?_)⟩
      change 4*((27*z+13)/2)+1 = 27*(2*z+1)
      omega

-- If b reaches zero then q=2 and 0<c makes the stopping test automatic.
private theorem adjust {c y : Nat} (hc : 0 < c) (hy : 0 < y) (hu : y % 3 ≠ 0)
    (b : Nat) (hb : 8*c < 2^(b+1)) :
    ∃ z k, 0 < z ∧ z % 3 ≠ 0 ∧ 2^(k+1)*z = 2^(b+1)*y ∧
      2^(k+1) ≤ 16*c ∧ 8*c < 2^(k+1) ∧ Path z y := by
  induction b generalizing y with
  | zero => exact ⟨y,0,hy,hu,rfl,by change 2 ≤ 16*c; omega,hb,.refl y⟩
  | succ b ih =>
    by_cases stop : 2^(b+1+1) ≤ 16*c
    · exact ⟨y,b+1,hy,hu,rfl,stop,hb,.refl y⟩
    rw [Nat.pow_succ] at stop
    obtain ⟨z,k,hz,hzu,he,hl,hh,hp⟩ :=
      ih (y := 2*y) (by omega) (by omega) (by omega)
    refine ⟨z,k,hz,hzu,?_,hl,hh,hp.trans (.single (k := 0) (by decide) ?_)⟩
    · rw [he, Nat.pow_succ 2 (b+1), Nat.mul_assoc]
    · simp only [Nat.pow_zero, Nat.one_mul]
      omega

private theorem place {x y i : Nat} (hy : 0 < y) (hi : i < 200) (hx : 256*y ≤ x) :
    ∃ a b c, 0 < c ∧ 2^(b+1)*y = 3^a * (2*x+1) + c ∧
      edge 20 i * 3^a ≤ 640*c ∧ 640*c < edge 20 (i+1)*3^a ∧ 8*c < 2^(b+1) := by
  obtain ⟨a,b,lo,up⟩ := dense (640*(2*x+1)+edge 20 i)
    (640*(2*x+1)+edge 20 (i+1)) (640*2*y) (by omega)
    (Nat.add_lt_add_left (edge_strict (by decide) _) _) (by omega)
  have mul : 640*2*y*2^b = 640*(2^(b+1)*y) := by rw [Nat.pow_succ]; ac_rfl
  have mul' : 640*(2*x+1)*3^a = 640*(3^a*(2*x+1)) := by ac_rfl
  rw [Nat.add_mul, mul', mul] at lo up
  let c := 2^(b+1)*y - 3^a*(2*x+1)
  have hc : 0 < c := by unfold c; omega
  have he : 2^(b+1)*y = 3^a*(2*x+1)+c := by unfold c; omega
  have hh : 640*c < edge 20 (i+1) * 3^a := by omega
  refine ⟨a,b,c,hc,he,by omega,hh,?_⟩
  have bound : 640*c < 20480*3^a :=
    Nat.lt_of_lt_of_le hh (Nat.mul_le_mul_right _ (edge_mono (dx := 20) (j := 200) (by decide) hi))
  have hc' : 8*c < 256*3^a := by omega
  apply Nat.lt_of_mul_lt_mul_right (a := y)
  calc
    _ < (256*3^a)*y := Nat.mul_lt_mul_of_pos_right hc' hy
    _ = 3^a*(256*y) := by ac_rfl
    _ ≤ 3^a*(2*x+1) := Nat.mul_le_mul_left _ (by omega)
    _ < _ := by omega

theorem enterGrid (hit : Nat → Nat → Nat → Nat → Bool)
    (cover : ∀ x, x < 64 → ∃ i, i < 200 ∧
      ∀ y, y < 243 → y%3 ≠ 0 → ∀ j, j < 20 → hit i j x y = true)
    (solve : ∀ x y a b c i j : Nat, 0 < x → 0 < y → y%3 ≠ 0 → 0 < c →
      2^(b+1)*y = 3^a*(2*x+1)+c → i < 200 → j < 180 →
      Cell 20 20 i j (3^a) (2^(b+1)) c → hit i j (x%64) (y%243) = true → Path x y) :
    ∀ x y : Nat, 0 < x → 0 < y → y%3 ≠ 0 → Path x y := by
  intro w y hw hy hu
  obtain ⟨x,hx,hxy,pre⟩ := inflate w hw (256*y)
  obtain ⟨i,hi,all⟩ := cover (x%64) (by omega)
  obtain ⟨a,b,c,hc,he,lo,up,hb⟩ := place hy hi hxy
  obtain ⟨z,k,hz,hzu,he',hl,hh,post⟩ := adjust hc hy hu b hb
  have low : edge 20 0 * 2^(k+1) ≤ 320*c := by change 20 * _ ≤ _; omega
  have high : 320*c < edge 20 20 * 2^(k+1) := by change _ < 40 * _; omega
  obtain ⟨j,_,hj,low',high'⟩ := cell_exists (by decide) low high
  exact pre.trans ((solve x z a k c i j hx hz hzu hc (he'.trans he)
    hi (by omega) ⟨lo,up,low',high'⟩
    (all (z%243) (by omega) (by omega) j hj)).trans post)

#print axioms CapThree.enterGrid
end CapThree
