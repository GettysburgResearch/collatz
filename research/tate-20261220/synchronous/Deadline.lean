import synchronous.Lift

/-! Ordinary least ancestry through the deadline, allowing multiples of three. -/
open IncomingClock
namespace Synchronous

def AllCapped (n y : ℕ) :=
    ∀ w, E n w = E n y → Q n w ≤ Q n y → L n y ≤ L n w

def Close (n y : ℕ) := 2^n*E n y < 3^Q n y*(y+2)

def FloorAt (r m y : ℕ) :=
    ∀ z, E m z = E (r+m) y → y < z

theorem matchAll {n w q : ℕ} (h : q ≤ Q n w) :
    ∃ z, z%2 = 0 ∧ E (n+1) z = E n w ∧ Q (n+1) z = q := by
  induction n generalizing w with
  | zero =>
    rw [Q] at h
    exact ⟨2*w,by omega,(evenStep w 0).1,by rw [evenQ,Q]; omega⟩
  | succ n ih =>
    by_cases e : q = Q (n+1) w
    · exact ⟨2*w,by omega,(evenStep w (n+1)).1,by rw [evenQ,e]⟩
    rw [Q] at h e
    obtain ⟨z,_,he,hq⟩ := ih (w:=T w) (by omega)
    exact ⟨2*z,by omega, by rw [(evenStep z (n+1)).1,he,E],by rw [evenQ,hq]⟩

theorem maxAll {n y : ℕ} (c : AllCapped n y) (s : Close n y)
    (ho : y%2 = 1) (different : E n (y+1) ≠ E n y) {w : ℕ} (e : E n w = E n y) :
    Q n w ≤ Q n y := by
  by_contra! l
  cases n with
  | zero => simp [Q] at l
  | succ n =>
    have a : Q (n+1) y ≤ Q n (T w) := by
      change Q (n+1) y < w%2 + Q n (T w) at l
      omega
    obtain ⟨z,he,eq,q⟩ := matchAll a
    have b := c z (eq.trans e) q.le
    unfold L at b
    rw [q] at b
    have lo := Nat.le_of_mul_le_mul_left b (by positivity)
    have f := linear (n+1) z
    rw [q,eq.trans e] at f
    have hi := Nat.lt_of_mul_lt_mul_left (f.trans_lt s)
    have : z = y+1 := by omega
    subst z
    exact different (eq.trans e)

theorem floorPad {r m y u : ℕ} (h : y+1 = 2^r*u) (f : FloorAt r m y)
    {k : ℕ} (hk : k < 2^r) (hp : 0 < u) :
    E (r+m) (k*(y+1)) ≠ E (r+m) y := by
  intro eq
  rw [(splitClock r m _).1,h,Nat.mul_left_comm,(evenClock _ _).1] at eq
  have a := f (k*u) eq
  have b := Nat.mul_lt_mul_of_pos_right hk hp
  omega

theorem shortArrival {r m y u : ℕ} (hr : 0 < r) (hu : 0 < u) (h : y+1 = 2^r*u)
    (ho : y%2 = 1) (f : FloorAt r m y) (c : AllCapped (r+m) y) (s : Close (r+m) y)
    {d z : ℕ} (hd : d ≤ r) (hz : z < y)
    (eq : E (r+m) (2^d*z) = E (r+m) y) : False := by
  have diff : E (r+m) (y+1) ≠ E (r+m) y := by
    simpa using floorPad h f (k:=1)
      (show 1 < 2^r from Nat.one_lt_two_pow (by omega)) hu
  have b := maxAll c s ho diff eq
  have lo := c _ eq b
  have hi := linear (r+m) (2^d*z)
  rw [eq] at hi
  have hi' := hi.trans_lt s
  obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le b
  unfold L at lo
  rw [hj,pow_add,Nat.mul_assoc] at lo hi'
  have a := Nat.le_of_mul_le_mul_left lo (by positivity)
  have e := Nat.lt_of_mul_lt_mul_left hi'
  have k : 3^j < 2^d := by
    by_contra! hle
    have l := (Nat.mul_le_mul_right y hle).trans a
    have l' := Nat.mul_lt_mul_of_pos_left hz (show 0 < 2^d by positivity)
    omega
  obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le hd
  let w := 3^j*(2^l*u)
  have hw : 2^d*w = 3^j*(y+1) := by
    rw [h,hl,pow_add]
    unfold w
    ring
  have e' : 2^d*z = 3^j*(y+1) := by
    have aa : 2^d*w ≤ 2^d*z + 3^j := by rw [hw,Nat.mul_add]; omega
    have bb : 2^d*z < 2^d*w + 3^j := by rw [hw,Nat.mul_add]; rw [Nat.mul_add] at e; omega
    have p1 : w ≤ z := by
      by_contra! hgt
      have c1 := Nat.mul_le_mul_left (2^d) (show z+1 ≤ w by omega)
      rw [Nat.mul_add] at c1
      omega
    have p2 : z ≤ w := by
      by_contra! hgt
      have c2 := Nat.mul_le_mul_left (2^d) (show w+1 ≤ z by omega)
      rw [Nat.mul_add] at c2
      omega
    rw [le_antisymm p2 p1,hw]
  rw [e'] at eq
  exact floorPad h f (k.trans_le (Nat.pow_le_pow_right (by decide) hd)) hu eq

theorem byDeadline {r m y u : ℕ} (hr : 0 < r) (hu : 0 < u) (h : y+1 = 2^r*u)
    (ho : y%2 = 1) (f : FloorAt r m y) (c : AllCapped (r+m) y) (s : Close (r+m) y)
    (early : ∀ j < m, ∀ z, E j z = E (r+m) y → y ≤ z) :
    ∀ j ≤ r+m, ∀ z, E j z = E (r+m) y → y ≤ z := by
  intro j hj z e
  by_contra! hz
  by_cases jm : j < m
  · exact (not_lt.mpr (early j jm z e)) hz
  let d := r+m-j
  have hd : d ≤ r := by unfold d;omega
  apply shortArrival hr hu h ho f c s hd hz
  have a := (splitClock d j (2^d*z)).1
  rw [(evenClock d z).1,e,show d+j = r+m by unfold d;omega] at a
  exact a

theorem three {r m y u : ℕ} (hr : 0 < r) (hu : 0 < u) (h : y+1 = 2^r*u)
    (ho : y%2 = 1) (f : FloorAt r m y) (c : AllCapped (r+m) y) (s : Close (r+m) y)
    (trit : y%9 = 1) :
    Wins (r+m) y ∧ Wins (r+m+1) (2*y) ∧ Wins (r+m+2) ((4*y-1)/3) := by
  have diff : E (r+m) (y+1) ≠ E (r+m) y := by
    simpa using floorPad h f (k:=1)
      (show 1 < 2^r from Nat.one_lt_two_pow (by omega)) hu
  have b : MaxCount (r+m) y := fun _ _ e => maxAll c s ho diff e
  have p : Wins (r+m) y := ⟨by omega, fun w hw e => c w e (b w hw e)⟩
  have p2 := evenWin p (by unfold Direct; omega) b
  refine ⟨p,p2,directWin p2 ?_ (by omega) (by omega)⟩
  intro a ua ea
  rw [(evenStep _ (r+m)).1,E] at ea
  have hq := b (T a) (unitOut 1 _ ua) ea
  rw [evenQ,Q]
  omega

#print axioms three
#print axioms byDeadline
end Synchronous
