import synchronous.Deadline
import synchronous.Signed

/-! Bridge from a finite minimum at the suffix to the complete capped comparison.
Signed.lean is the unmodified SignedRun proof from PR 252, blob
4da49450ecb621d150ad82f79de82603b213da8a. -/

open IncomingClock
namespace Synchronous

/-- The score comparison here includes all multiples of three. -/
def Narrow (r m A : ℕ) :=
    ∀ W, E m W = E m A →
      3^r * (2^m * E m A + 3^Q m A) < 3^r * L m W + 4^r * 3^Q m A

def Deletion (r m u A : ℕ) :=
    ∃ k B, k < r ∧ B+1 = 3^k*u ∧ E m B = E m A ∧ k + Q m B = r + Q m A

theorem sameClock (r w : ℕ) :
    SignedRun.run SignedRun.T w r = E r w ∧ SignedRun.ones w r = Q r w := by
  induction r generalizing w with
  | zero => exact ⟨rfl,rfl⟩
  | succ r ih =>
    rw [SignedRun.run,SignedRun.ones,(ih _).1,(ih _).2,E,Q,Nat.add_comm]
    exact ⟨rfl,rfl⟩

theorem initialRun {r u y : ℕ} (h : y+1 = 2^r*u) :
    E r y + 1 = 3^r*u ∧ Q r y = r := by
  induction r generalizing y u with
  | zero => simpa [E,Q] using h
  | succ r ih =>
    rw [pow_succ',Nat.mul_assoc] at h
    have e : T y + 1 = 2^r*(3*u) := by
      rw [Nat.mul_left_comm]
      unfold T
      split <;> omega
    obtain ⟨a,b⟩ := ih e
    rw [E,Q,a,b,pow_succ,Nat.mul_assoc]
    exact ⟨rfl,by omega⟩

theorem joined {r u y A : ℕ} (h : y+1 = 2^r*u) (ha : A+1 = 3^r*u) (m : ℕ) :
    E (r+m) y = E m A ∧ Q (r+m) y = r + Q m A := by
  obtain ⟨a,b⟩ := initialRun h
  have e : E r y = A := by omega
  rw [(splitClock r m y).1,(splitClock r m y).2,b,e]
  exact ⟨rfl,rfl⟩

theorem budgetBound {r m A W V j b : ℕ} (p : Narrow r m A) (e : E m W = E m A)
    (q : Q m W + j = Q m A + b) (align : 3^Q m W*(W+V) = 3^Q m A*(A+1)) :
    3^(r+b)*V ≤ 4^r*3^j := by
  have l := linear m A
  have n := p W e
  have upper : 3^r*(3^Q m W*(W+V)) ≤ 3^r*L m W + 4^r*3^Q m A := by
    rw [align,Nat.mul_add,Nat.mul_one]
    exact (Nat.mul_le_mul_left _ (Nat.add_le_add_right l _)).trans n.le
  unfold L at upper
  rw [Nat.mul_add,Nat.mul_add] at upper
  have h : 3^r*(3^Q m W*V) ≤ 4^r*3^Q m A := by omega
  have hh := Nat.mul_le_mul_right (3^j) h
  refine Nat.le_of_mul_le_mul_left ?_ (show 0 < 3^Q m A by positivity)
  calc
    3^Q m A * (3^(r+b)*V) = 3^r*((3^Q m W*3^j)*V) := by
      rw [← pow_add,q,pow_add,pow_add]
      ring
    _ = 3^r*(3^Q m W*V)*3^j := by ring
    _ ≤ _ := hh.trans (by ring_nf; exact le_rfl)

theorem lossDeletes {r m u y A w j : ℕ} (h : y+1 = 2^r*u) (ha : A+1 = 3^r*u)
    (p : Narrow r m A) (e : E (r+m) w = E m A)
    (q : Q (r+m) w + j = r + Q m A) (l : w < 3^j*y) : Deletion r m u A := by
  obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le (show w ≤ 3^j*(y+1) by
    rw [Nat.mul_add]; omega)
  have big : 3^j < v := by rw [Nat.mul_add] at hv; omega
  have sum : w+v = 2^r*(3^j*u) := by rw [← hv,h,Nat.mul_left_comm]
  obtain ⟨cnt,al⟩ := SignedRun.align (v:=v) ((Nat.zero_le _).trans_lt big) sum
  rw [(sameClock r w).2] at cnt
  rw [(sameClock r w).1,(sameClock r w).2] at al
  rw [(splitClock r m w).1] at e
  rw [(splitClock r m w).2] at q
  have eq : Q m (E r w)+j = Q m A + SignedRun.zeros v r := by omega
  have ax : 3^Q m (E r w)*(E r w + SignedRun.run SignedRun.V v r) = 3^Q m A*(A+1) := by
    rw [al,ha,← Nat.mul_assoc,← pow_add,← Nat.mul_assoc,← pow_add,
        ← Nat.mul_assoc,← pow_add,show Q m (E r w)+Q r w+j = Q m A+r by omega]
  have bd := budgetBound p e eq ax
  obtain ⟨done,less⟩ := SignedRun.deletion big bd
  rw [done,← Nat.mul_assoc,← pow_add] at al
  exact ⟨Q r w+j,E r w,by omega,al,e,by omega⟩

theorem cappedIff {r m u y A : ℕ} (h : y+1 = 2^r*u) (ha : A+1 = 3^r*u)
    (p : Narrow r m A) : AllCapped (r+m) y ↔ ¬ Deletion r m u A := by
  obtain ⟨ey,qy⟩ := joined h ha m
  constructor
  · rintro c ⟨k,B,hk,hB,e,q⟩
    obtain ⟨d,hd⟩ := Nat.exists_eq_add_of_le hk.le
    have dg : 0 < d := by omega
    obtain ⟨z,hz⟩ : ∃ z, z+1 = 2^k*u := by
      have up : 0 < u := by
        by_contra! h'
        have : u = 0 := by omega
        simp [this] at h
      have pos : 0 < 2^k*u := by positivity
      exact ⟨2^k*u-1,by omega⟩
    obtain ⟨ez,qz⟩ := joined hz hB m
    have ed : E (r+m) (2^d*z) = E (r+m) y ∧ Q (r+m) (2^d*z) = Q (r+m) y := by
      rw [ey,qy,show r+m = d+(k+m) by omega,(splitClock d _ _).1,(splitClock d _ _).2,
         (evenClock d z).1,(evenClock d z).2,ez,qz,e,zero_add,q]
      exact ⟨rfl,rfl⟩
    have a := c _ ed.1 ed.2.le
    unfold L at a
    rw [ed.2] at a
    have b := Nat.le_of_mul_le_mul_left a (by positivity)
    have hp : 1 < 2^d := Nat.one_lt_two_pow (by omega)
    rw [show r = d+k by omega,pow_add,Nat.mul_assoc,← hz,Nat.mul_add] at h
    omega
  · intro no w e q
    rw [ey] at e
    rw [qy] at q
    obtain ⟨j,hj⟩ := Nat.exists_eq_add_of_le q
    by_contra! l
    unfold L at l
    rw [qy,hj,pow_add,Nat.mul_assoc] at l
    exact no (lossDeletes h ha p e hj.symm (Nat.lt_of_mul_lt_mul_left l))

theorem closed {r m u y A : ℕ} (h : y+1 = 2^r*u) (ha : A+1 = 3^r*u)
    (p : Narrow r m A) : Close (r+m) y := by
  obtain ⟨e,q⟩ := joined h ha m
  have hh := p A rfl
  have h1 : 3^r*(2^m*E m A) < 3^r*L m A + 4^r*3^Q m A :=
    (Nat.mul_le_mul_left _ (Nat.le_add_right _ _)).trans_lt hh
  have v : 2^r*(2^m*E m A) < 2^r*L m A + 3^r*3^Q m A := by
    refine Nat.lt_of_mul_lt_mul_left (a:=3^r) ?_
    calc
      3^r*(2^r*(2^m*E m A)) = 2^r*(3^r*(2^m*E m A)) := by ring
      _ < 2^r*(3^r*L m A + 4^r*3^Q m A) := Nat.mul_lt_mul_of_pos_left h1 (by positivity)
      _ = 3^r*(2^r*L m A) + (2*4)^r*3^Q m A := by rw [mul_pow]; ring
      _ ≤ 3^r*(2^r*L m A) + (3*3)^r*3^Q m A :=
        Nat.add_le_add_left (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) r)) _
      _ = _ := by rw [mul_pow]; ring
  have common : 2^r*(A+1) = 3^r*(y+1) := by rw [h,ha]; ring
  unfold Close
  rw [e,q,pow_add,pow_add,Nat.mul_assoc]
  refine v.trans_le ?_
  unfold L
  have b : 2^r*A ≤ 3^r*(y+1) := by rw [← common]; exact Nat.mul_le_mul_left _ (by omega)
  calc
    _ = 3^Q m A * (2^r*A+3^r) := by ring
    _ ≤ 3^Q m A * (3^r*(y+1)+3^r) :=
        Nat.mul_le_mul_left _ (Nat.add_le_add_right b _)
    _ = _ := by ring

theorem isolate {r m u y A : ℕ} (hr : 0 < r) (hu : 0 < u)
    (h : y+1 = 2^r*u) (ha : A+1 = 3^r*u) (trit : y%9 = 1)
    (p : Narrow r m A) (no : ¬ Deletion r m u A)
    (f : ∀ j ≤ m, ∀ z, E j z = E m A → y < z) :
    (∀ j ≤ r+m, ∀ z, E j z = E (r+m) y → y ≤ z) ∧
    Wins (r+m) y ∧ Wins (r+m+1) (2*y) ∧ Wins (r+m+2) ((4*y-1)/3) := by
  have a := (cappedIff h ha p).mpr no
  have b := closed h ha p
  have e := (joined h ha m).1
  have c : FloorAt r m y := fun z eq => f m le_rfl z (eq.trans e)
  have ho : y%2 = 1 := by
    cases r with
    | zero => omega
    | succ k => rw [pow_succ',Nat.mul_assoc] at h; omega
  exact ⟨byDeadline hr hu h ho c a b (fun j hj z eq => (f j hj.le z (eq.trans e)).le),
     three hr hu h ho c a b trit⟩

#print axioms cappedIff
#print axioms isolate
end Synchronous
