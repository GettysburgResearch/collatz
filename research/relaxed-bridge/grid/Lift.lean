import Table
/-! From low residue tests to an admissible first or last block. -/
namespace CapThree
set_option autoImplicit false
set_option maxHeartbeats 1200000

theorem readBox {hit : Hit} {box : Option Box} {x y : Nat}
    (h : inside hit box x y = true) :
    ∃ z, box = some z ∧ ∀ i j, z.il ≤ i → i < z.ih → z.jl ≤ j → j < z.jh →
      hit i j x y = true := by
  cases box with
  | none => contradiction
  | some z =>
    refine ⟨z,rfl,?_⟩
    intro i j li hi lj hj
    unfold inside at h
    have ii := takeAll h (show i-z.il < z.ih-z.il by omega)
    have jj := takeAll ii (show j-z.jl < z.jh-z.jl by omega)
    rwa [Nat.add_sub_of_le li,Nat.add_sub_of_le lj] at jj

private theorem takeFour {f : Nat → Bool} (h : four f = true) :
    ∃ k, k < 4 ∧ f k = true := by
  simp only [four,Bool.or_eq_true] at h
  rcases h with ((h|h)|h)|h
  · exact ⟨0,by decide,h⟩
  · exact ⟨1,by decide,h⟩
  · exact ⟨2,by decide,h⟩
  · exact ⟨3,by decide,h⟩

private theorem uncached (f : Nat → Option Box) {k : Nat} (hk : k < 4) :
    lookup (cache f) k = f k := by
  have : k=0 ∨ k=1 ∨ k=2 ∨ k=3 := by omega
  rcases this with rfl|rfl|rfl|rfl <;> rfl

def Front (hit : Hit) (i j x y : Nat) : Prop :=
  ∃ k X, k < 4 ∧ 0 < X ∧ 4*X+1 = 3^k*(2*x+1) ∧
    inside hit (arc 20 20 i j (3^k) false) (X%64) (y%243) = true

def Back (hit : Hit) (i j x y : Nat) : Prop :=
  ∃ k Y, k < 4 ∧ 0 < Y ∧ Y%3 ≠ 0 ∧ 4*y+1 = 3^k*(2*Y+1) ∧
    inside hit (arc 20 20 i j (3^k) true) (x%64) (Y%243) = true

private theorem liftFront {hit : Hit} {i j x y : Nat} (hx : 0 < x)
    (h : four (fun k =>
      firstOK hit (lookup (cache (fun k => arc 20 20 i j (3^k) false)) k)
        (3^k) (x%128) (y%243)) = true) : Front hit i j x y := by
  obtain ⟨k,hk,ok⟩ := takeFour h
  rw [uncached _ hk, firstOK] at ok
  simp only [Bool.and_eq_true,beq_iff_eq] at ok
  let n := 3^k*(2*(x%128)+1)
  let X := n/4+64*(3^k*(x/128))
  have mod : X%64=n/4%64 := Nat.add_mul_mod_self_left _ _ _
  have he : 4*X+1=3^k*(2*x+1) := by
    have hn : n%4=1 := ok.1
    have hq : n=4*(n/4)+1 := by omega
    have hw : 2*x+1=2*(x%128)+1+256*(x/128) := by omega
    rw [hw,Nat.mul_add (3^k),Nat.mul_left_comm _ 256]
    change 4*X+1=n+256*(3^k*(x/128))
    unfold X
    omega
  have hpos := Nat.mul_le_mul_right (2*x+1) (show 1 ≤ 3^k from Nat.pow_pos (by decide))
  refine ⟨k,X,hk,?_,he,?_⟩
  · omega
  · rw [mod]
    exact ok.2

private theorem liftBack {hit : Hit} {i j x y : Nat}
    (h : four (fun k =>
      lastOK hit (lookup (cache (fun k => arc 20 20 i j (3^k) true)) k)
        (3^k) (x%64) (y%243)) = true) : Back hit i j x y := by
  obtain ⟨k,hk,ok⟩ := takeFour h
  rw [uncached _ hk, lastOK,Bool.and_eq_true] at ok
  let r := 3^k
  have hr : 0 < r := Nat.pow_pos (by decide)
  let t := y/243%r
  have atY := takeAll ok.2 (show t < r from Nat.mod_lt _ hr)
  simp only [Bool.and_eq_true,beq_iff_eq,bne_iff_ne] at atY
  let n := 4*(y%243 + t*243)+1
  let v := (n-r)/(2*r)
  have he : n=r*(2*v+1) := atY.1.1
  have hv : v%3 ≠ 0 := atY.1.2
  let d := y/243/r
  let Y := v+486*d
  have hy : y=y%243+t*243+243*(r*d) := by
    have hq : t + r*d = y/243 := Nat.mod_add_div _ _
    omega
  have he' : 4*y+1=r*(2*Y+1) := by
    have mul : 2*Y+1=2*v+1+972*d := by unfold Y; omega
    rw [mul,Nat.mul_add,← he,Nat.mul_left_comm r 972]
    unfold n
    omega
  unfold Y at he'
  have hvp : 0 < v := Nat.pos_of_ne_zero (fun hz => hv (by rw [hz]))
  refine ⟨k,Y,hk,Nat.add_pos_left hvp _,by unfold Y; omega,he',?_⟩
  rw [show Y%243=v%243 by unfold Y; omega]
  exact atY.2

theorem closed_sound {hit : Hit} {i j x y : Nat} (h : closed hit = true)
    (hx : 0 < x) (hy : y%3 ≠ 0) (hi : i < 200) (hj : j < 180)
    (bit : hit i j (x%64) (y%243) = true) :
    Front hit i j x y ∨ Back hit i j x y := by
  unfold closed at h
  have a := takeAll h hi
  have b := takeAll a hj
  unfold closedCell at b
  have d := takeAll b (show y%243 < 243 by omega)
  rw [Bool.or_eq_true] at d
  rcases d with bad|d
  · simp at bad; omega
  have e := takeAll d (show x%64 < 64 by omega)
  simp only [bit,Bool.not_true,Bool.false_or,Bool.or_eq_true,Bool.and_eq_true] at e
  rcases e with last|⟨lo,up⟩
  · exact .inr (liftBack last)
  left
  apply liftFront hx
  rcases (show x%128=x%64 ∨ x%128=x%64+64 by omega) with h₀|h₀
  · rw [h₀]; exact lo
  · rw [h₀]; exact up

end CapThree
