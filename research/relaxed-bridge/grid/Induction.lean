import Base
import Lift
import Entrance
import Words

/-!
The argument below applies to *any* accepted table. In particular the proof
does not unfold the 64-million-character string that gives one witness.
-/
namespace CapThree
set_option autoImplicit false
set_option maxHeartbeats 1000000

private theorem frontOffset {r u v x y X c : Nat}
    (eqn : 2*v*y = r*u*(2*x+1)+c)
    (hx : 4*X+1 = r*(2*x+1)) (margin : u ≤ c) :
    ∃ w, c=2*w+u ∧ v*y=u*(2*X+1)+w := by
  rw [Nat.mul_assoc 2 v,Nat.mul_comm r u,Nat.mul_assoc u r,← hx,
      Nat.mul_add u,Nat.mul_one,Nat.mul_left_comm u 4] at eqn
  refine ⟨v*y-u*(2*X+1),?_⟩
  rw [Nat.mul_add u,Nat.mul_one,Nat.mul_left_comm u 2]
  omega

private theorem backOffset {r u v x y Y c : Nat} (hr : 0 < r)
    (eqn : 2*v*y = r*u*(2*x+1)+c)
    (hy : 4*y+1 = r*(2*Y+1)) (margin : (r-1)*v ≤ 2*c) :
    ∃ w, 2*c=2*r*w+(r-1)*v ∧ v*Y=u*(2*x+1)+w := by
  have he : 2*r*(u*(2*x+1)) + 2*c + v = 2*r*(v*Y) + r*v := by
    calc
      _ = 2*(r*u*(2*x+1)+c) + v := by rw [Nat.mul_add 2 _ c]; ac_rfl
      _ = v*(4*y+1) := by
        rw [← eqn, Nat.mul_add v, Nat.mul_one, show 4=2*2 from rfl]; ac_rfl
      _ = _ := by rw [hy,Nat.mul_left_comm v r,Nat.mul_add v,
        Nat.mul_one,Nat.mul_add r]; ac_rfl
  have split : r*v=(r-1)*v+v := by
    conv => lhs; lhs; rw [← Nat.sub_add_cancel hr]
    rw [Nat.add_mul,Nat.one_mul]
  have ok : u*(2*x+1) ≤ v*Y := by
    apply Nat.le_of_mul_le_mul_left _ (Nat.mul_pos (by decide : 0<2) hr)
    omega
  refine ⟨v*Y-u*(2*x+1),?_,(Nat.add_sub_of_le ok).symm⟩
  rw [Nat.mul_sub]
  omega

private theorem child {hit : Hit} {dx dy i j r p q c u v w X Y : Nat}
    {last : Bool} (hdx : 0 < dx) (hdy : 0 < dy)
    (hu : 0 < u) (hv : 0 < v) (hr : 0 < r) (hp : p = r*u) (hq : q = 2*v)
    (cell : Cell dx dy i j p q c)
    (insideOK : inside hit (arc dx dy i j r last) X Y = true)
    (hc : if last then 2*c = 2*r*w + (r-1)*v else c = 2*w+u) :
    0 < w ∧ ∃ i' j', i' < 10*dx ∧ j' < 9*dy ∧
      Cell dx dy i' j' u v w ∧ hit i' j' X Y = true := by
  obtain ⟨z, hz, bits⟩ := readBox insideOK
  obtain ⟨hw,i',j',li,hi,lj,hj,cell'⟩ :=
    arc_sound hdx hdy hu hv hr hp hq hc cell hz
  obtain ⟨bi,bj⟩ := arc_bounds hz
  exact ⟨hw,i',j',Nat.lt_of_lt_of_le hi bi,Nat.lt_of_lt_of_le hj bj,
    cell',bits i' j' li hi lj hj⟩

private theorem large {a b c i j : Nat} (hi : i < 200) (hj : j < 180)
    (cell : Cell 20 20 i j (3^a) (2^(b+1)) c) (hc : 288 < c) :
    3 ≤ a ∧ 0 < b := by
  have hp : 640*c < 20480*3^a :=
    Nat.lt_of_lt_of_le cell.2.1
      (Nat.mul_le_mul_right _ (edge_mono (dx:=20) (j:=200) (by decide) hi))
  have hq : 320*c < 10240*2^(b+1) :=
    Nat.lt_of_lt_of_le cell.2.2.2
      (Nat.mul_le_mul_right _ (edge_mono (dx:=20) (j:=180) (by decide) hj))
  constructor
  · apply Nat.le_of_not_lt
    intro h
    have : 3^a ≤ 9 := Nat.pow_le_pow_right (by decide : 0<3) (show a ≤ 2 by omega)
    omega
  · apply Nat.pos_of_ne_zero
    intro h
    subst b
    change 320*c < 10240*2 at hq
    omega

theorem solveCells {hit : Hit} (baseOK : base hit = true) (closure : closed hit = true)
    (x y a b c i j : Nat) (hx : 0 < x) (hy : 0 < y) (hy3 : y%3 ≠ 0)
    (hc : 0 < c) (he : 2^(b+1)*y = 3^a*(2*x+1)+c)
    (hi : i < 200) (hj : j < 180) (cell : Cell 20 20 i j (3^a) (2^(b+1)) c)
    (bit : hit i j (x%64) (y%243) = true) : Timed x y a b := by
  induction b generalizing x y a c i j with
  | zero =>
    by_cases sm : c ≤ 288
    · exact small baseOK hc sm he hi hj cell bit
    exact False.elim (Nat.lt_irrefl _ (large hi hj cell (by omega)).2)
  | succ b ih =>
    by_cases sm : c ≤ 288
    · exact small baseOK hc sm he hi hj cell bit
    have ha := (large hi hj cell (by omega)).1
    have hq : 2^(b+1+1) = 2*2^(b+1) := by rw [Nat.pow_succ,Nat.mul_comm]
    have hv : 0 < 2^(b+1) := Nat.pow_pos (by decide)
    have h20 : 0 < 20 := by decide
    rcases closed_sound closure hx hy3 hi hj bit with front|back
    · obtain ⟨k,X,hk,hX,step,insideOK⟩ := front
      have hp : 3^a = 3^k*3^(a-k) := by rw [← Nat.pow_add,Nat.add_sub_of_le (by omega)]
      have hu : 0 < 3^(a-k) := Nat.pow_pos (by decide)
      have hr : 0 < 3^k := Nat.pow_pos (by decide)
      obtain ⟨_,hz,_⟩ := readBox insideOK
      have margin := arc_margin h20 h20 hu hv hr hp hq cell hz
      rw [hp,hq] at he
      obtain ⟨w,hw,he'⟩ := frontOffset he step margin
      obtain ⟨hw',i',j',hi',hj',cell',bit'⟩ :=
        child (w:=w) h20 h20 hu hv hr hp hq cell insideOK hw
      exact .prefix (k:=k) (by omega) (by omega) step
        (ih X y (a-k) w i' j' hX hy hy3 hw' he' hi' hj' cell' bit')
    · obtain ⟨k,Y,hk,hY,hY3,step,insideOK⟩ := back
      have hp : 3^a = 3^k*3^(a-k) := by rw [← Nat.pow_add,Nat.add_sub_of_le (by omega)]
      have hu : 0 < 3^(a-k) := Nat.pow_pos (by decide)
      have hr : 0 < 3^k := Nat.pow_pos (by decide)
      obtain ⟨_,hz,_⟩ := readBox insideOK
      have margin := arc_margin h20 h20 hu hv hr hp hq cell hz
      rw [hp,hq] at he
      obtain ⟨w,hw,he'⟩ := backOffset hr he step margin
      obtain ⟨hw',i',j',hi',hj',cell',bit'⟩ :=
        child (w:=w) h20 h20 hu hv hr hp hq cell insideOK hw
      have r := (ih x Y (a-k) w i' j' hx hY hY3 hw' he' hi' hj' cell' bit').snoc
        (k:=k) (by omega) step
      simpa only [Nat.sub_add_cancel (show k ≤ a by omega)] using r

theorem sound {t : ByteArray} (h : checked t = true) :
    ∀ x y : Nat, 0 < x → 0 < y → y%3 ≠ 0 → Path x y := by
  simp only [checked,Bool.and_eq_true] at h
  exact enterGrid (readHit t) (entrance_sound h.1.1) (fun x y a b c i j hx hy hu hc he hi hj cell bit =>
    (solveCells h.1.2 h.2 x y a b c i j hx hy hu hc he hi hj cell bit).forget)

#print axioms CapThree.solveCells
#print axioms CapThree.sound
end CapThree
