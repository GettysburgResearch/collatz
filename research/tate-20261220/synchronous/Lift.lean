import synchronous.Neighbors

/-! If the offset is small, promote the capped comparison to a simultaneous block. -/
open IncomingClock
namespace Synchronous

def Capped (n y : ℕ) :=
    ∀ w, w%3 ≠ 0 → E n w = E n y → Q n w ≤ Q n y → L n y ≤ L n w

def MaxCount (n y : ℕ) :=
    ∀ w, w%3 ≠ 0 → E n w = E n y → Q n w ≤ Q n y

def Short (n y : ℕ) := 2^n*E n y < 3^Q n y*(y+3)

theorem evenQ (a n : ℕ) : Q (n+1) (2*a) = Q n a := by
  rw [Q, show T (2*a) = a by unfold T; split <;> omega,
     show 2*a%2 = 0 by omega,zero_add]

theorem matchQ {n w q : ℕ} (u : w%3 ≠ 0) (h : q ≤ Q n w) :
    ∃ z, z%3 ≠ 0 ∧ z%2 = 0 ∧ E (n+1) z = E n w ∧ Q (n+1) z = q := by
  induction n generalizing w with
  | zero =>
    rw [Q] at h
    exact ⟨2*w,by omega,by omega,(evenStep w 0).1,by rw [evenQ,Q]; omega⟩
  | succ n ih =>
    by_cases e : q = Q (n+1) w
    · exact ⟨2*w,by omega,by omega,(evenStep w (n+1)).1,by rw [evenQ,e]⟩
    rw [Q] at h e
    have ht : T w%3 ≠ 0 := unitOut 1 w u
    obtain ⟨z,hu,_,he,hq⟩ := ih ht (by omega)
    exact ⟨2*z,by omega,by omega, by rw [(evenStep z (n+1)).1,he,E],by rw [evenQ,hq]⟩

theorem shortRange {n y z : ℕ} (c : Capped n y) (s : Short n y)
    (hz : z%3 ≠ 0) (e : E n z = E n y) (q : Q n z = Q n y) :
    y ≤ z ∧ z < y+3 := by
  have a := c z hz e q.le
  unfold L at a
  rw [q] at a
  have b := linear n z
  rw [q,e] at b
  exact ⟨Nat.le_of_mul_le_mul_left a (by positivity),Nat.lt_of_mul_lt_mul_left (b.trans_lt s)⟩

theorem maxOfShort {n y : ℕ} (c : Capped n y) (s : Short n y)
    (ho : y%2 = 1) (h : y%3 = 2) : MaxCount n y := by
  intro w hw e
  by_contra! l
  cases n with
  | zero => simp [Q] at l
  | succ n =>
    have a : Q (n+1) y ≤ Q n (T w) := by change Q (n+1) y < w%2 + Q n (T w) at l; omega
    have ht : T w%3 ≠ 0 := unitOut 1 w hw
    obtain ⟨z,hz,he,eq,q⟩ := matchQ ht a
    have b := shortRange c s hz (eq.trans e) q
    omega

theorem nextMax {n y : ℕ} (c : Capped n y) (s : Short n y)
    (ho : y%2 = 1) (h : y%9 = 5) : MaxCount (n+1) (2*y) := by
  intro w hw e
  rw [(evenStep y n).1,E] at e
  rw [evenQ,Q]
  have hu : T w%3 ≠ 0 := unitOut 1 w hw
  have a := maxOfShort c s ho (by omega) _ hu e
  by_contra! l
  have b := shortRange c s hu e (by omega)
  have hh : w%2 = 1 := by omega
  have hd : Direct (T w) := (directIff _).mpr ⟨w,hw,by unfold T;split <;> omega⟩
  unfold Direct at hd
  omega

theorem limited {n u z : ℕ} (p : Wins n u) (hz : z%3 ≠ 0)
    (e : E n (T z) = E n u) (l : L (n+1) z < 2*L n u)
    (bound : Q n (T z) ≤ Q n u + 1)
    (extra : Q n u < Q n (T z) → Direct u) : 3*z+1 = 2*u := by
  have ht : T z%3 ≠ 0 := unitOut 1 z hz
  have a := p.2 _ ht e
  have h : z%2 = 1 := by
    by_contra! hh
    obtain ⟨v,rfl⟩ : ∃ v, z = 2*v := ⟨z/2,by omega⟩
    rw [show T (2*v) = v by unfold T; split <;> omega] at a
    rw [(evenStep v n).2] at l
    omega
  have dd := (oddStep h n).2
  rw [(oddStep h n).1] at l dd
  unfold L at l
  rw [Nat.mul_left_comm 2] at l
  have upper : 3^(Q n u)*(2*u) ≤ 3^Q n (T z)*(3*z+1) := by
    rw [Nat.mul_left_comm _ 2,Nat.mul_add,Nat.mul_one,← dd]
    exact Nat.mul_le_mul_left 2 a
  have d := divideBounds p.1 h l upper
  rcases lt_or_ge (Q n u) (Q n (T z)) with k|k
  · have hd := extra k
    unfold Direct at hd
    have g := Nat.pow_le_pow_right (show 0 < 3 by decide) bound
    have j := upper.trans (Nat.mul_le_mul_right _ g)
    rw [pow_succ,Nat.mul_assoc] at j
    have b := Nat.le_of_mul_le_mul_left j (by positivity)
    omega
  · have g := Nat.pow_le_pow_right (show 0 < 3 by decide) k
    have b := Nat.le_of_mul_le_mul_left (upper.trans (Nat.mul_le_mul_right _ g)) (by positivity)
    omega

theorem evenWin {n u : ℕ} (p : Wins n u) (d : ¬ Direct u)
    (bound : MaxCount n u) : Wins (n+1) (2*u) := by
  have hu := p.1
  refine ⟨by omega,?_⟩
  intro z hz e
  rw [(evenStep u n).1,E] at e
  rw [(evenStep u n).2]
  have b := bound (T z) (unitOut 1 _ hz) e
  by_contra! l
  have a := limited p hz e l (by omega) (by intro;omega)
  exact d ((directIff _).mpr ⟨z,hz,a⟩)

theorem directWin {n u w : ℕ} (p : Wins n u)
    (bound : ∀ a, a%3 ≠ 0 → E n a = E n u → Q n a ≤ Q n u + 1)
    (hw : w%3 ≠ 0) (e : 3*w+1 = 2*u) : Wins (n+1) w := by
  have d := (directIff u).mpr ⟨w,hw,e⟩
  have h : T w = u := by unfold T; split <;> omega
  have b := (oddStep (z:=w) (by omega) n).2
  rw [h] at b
  have hp : 0 < 3^Q n u := by positivity
  refine ⟨hw,?_⟩
  intro z hz ez
  rw [E,E,h] at ez
  by_contra! l
  have b' := bound (T z) (unitOut 1 _ hz) ez
  have a := limited p hz ez (by omega) b' (fun _ => d)
  have : z = w := by omega
  subst z
  omega

theorem promote {n y : ℕ} (ho : y%2 = 1) (h : y%9 = 5)
    (c : Capped n y) (s : Short n y) :
    Wins n y ∧ Wins (n+1) (2*y) ∧ Wins (n+2) (4*y) ∧ Wins (n+3) ((8*y-1)/3) := by
  have max0 := maxOfShort c s ho (by omega)
  have max1 := nextMax c s ho h
  have p : Wins n y := ⟨by omega,fun w u e => c w u e (max0 w u e)⟩
  have p2 := evenWin p (by unfold Direct;omega) max0
  have p4 := evenWin p2 (by unfold Direct;omega) max1
  rw [show 2*(2*y) = 4*y by omega] at p4
  refine ⟨p,p2,p4,directWin p4 ?_ (by omega) (by omega)⟩
  intro a ua ea
  rw [show 4*y = 2*(2*y) by omega,(evenStep _ (n+1)).1,E] at ea
  have m := max1 (T a) (unitOut 1 a ua) ea
  rw [show 4*y = 2*(2*y) by omega,evenQ,Q]
  omega

#print axioms promote
end Synchronous
