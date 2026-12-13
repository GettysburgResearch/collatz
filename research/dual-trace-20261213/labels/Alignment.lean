import Std

/-! Negative-tree alignment and exact cancellation in the positive transform.
Only the number of even steps matters in Visit. Extra odd loops at the
root are harmless and convenient in the two auxiliary inductions. -/

namespace Collatz.Alignment

inductive Flight : Nat → Nat → Nat → Prop
| root : Flight 0 0 1
| even {j r y : Nat} : Flight j r y → Flight (j+1) r (2*y)
| odd {j r y : Nat} : Flight j r (3*y+1) → Flight j (r+1) (2*y+1)

def Visit (j m : Nat) := ∃ r, Flight j r m

theorem limits {j m : Nat} (h : Visit j m) :
    0 < m ∧ m ≤ 2^j ∧ (m = 1 → j = 0) := by
  obtain ⟨r,h⟩ := h
  induction h with
  | root => simp
  | even h ih => rw [Nat.pow_succ]; omega
  | odd h ih => omega

theorem visitDouble (j y : Nat) : Visit (j+1) (2*y) ↔ Visit j y := by
  constructor
  · rintro ⟨r,h⟩
    generalize he : 2*y = m at h
    cases h with
    | even h =>
      next z =>
        have : y = z := by omega
        subst z
        exact ⟨_,h⟩
    | odd h => omega
  · rintro ⟨r,h⟩
    exact ⟨r,.even h⟩

theorem visitOdd (j y : Nat) : Visit j (2*y+1) ↔ Visit j (3*y+1) := by
  constructor
  · rintro ⟨r,h⟩
    generalize he : 2*y+1 = m at h
    cases h with
    | root =>
      have : y = 0 := by omega
      subst y
      exact ⟨0,.root⟩
    | even h => omega
    | odd h =>
      next z =>
        have : y = z := by omega
        subst z
        exact ⟨_,h⟩
  · rintro ⟨r,h⟩
    exact ⟨r+1,.odd h⟩

theorem shift {j r m : Nat} (h : Flight j r m) (k b : Nat) :
    Visit (j+k) (m + 2^j*(2^r*b)) ↔ Visit k (1 + 3^r*b) := by
  induction h generalizing b with
  | root => simp [Nat.add_comm]
  | @even j r y h ih =>
    rw [show j+1+k = (j+k)+1 by omega, Nat.pow_succ', Nat.mul_assoc,
        ← Nat.mul_add, visitDouble]
    exact ih b
  | @odd j r y h ih =>
    rw [Nat.pow_succ', Nat.mul_assoc]
    rw [show 2*y+1+2^j*(2*(2^r*b)) = 2*(y+2^j*(2^r*b))+1 by
      rw [Nat.mul_add,show 2^j*(2*(2^r*b))=2*(2^j*(2^r*b)) by ac_rfl]
      omega]
    rw [visitOdd, Nat.pow_succ, Nat.mul_assoc]
    rw [show 3*(y+2^j*(2^r*b))+1 = 3*y+1+2^j*(2^r*(3*b)) by
      rw [Nat.mul_add,show 3*(2^j*(2^r*b))=2^j*(2^r*(3*b)) by ac_rfl]
      omega]
    exact ih (3*b)

theorem loop (r : Nat) : Flight 0 r 1 := by
  induction r with
  | zero => exact .root
  | succ r ih => exact Flight.odd (y:=0) ih

theorem factor {j r m : Nat} (h : Flight j r m) (k b : Nat) :
    Visit (j+k) (m + 2^j*(2^r*b)) ↔ Visit k (1 + 2^r*b) := by
  have h₀ := shift (loop r) k b
  rw [Nat.zero_add,Nat.pow_zero,Nat.one_mul] at h₀
  exact (shift h k b).trans h₀.symm

structure Label where
  f : Nat → Bool
  even : ∀ n, 0 < n → f (2*n) = f n
  odd : ∀ n, f (2*n+1) = f (3*n+2)

theorem propagate (L : Label) {j r m : Nat} (h : Flight j r m)
    {x b : Nat} (pos : 0 < x) (e : x+m = 2^j*(2^r*b)) :
    L.f x = L.f (3^r*b - 1) := by
  induction h generalizing x b with
  | root =>
    simp only [Nat.pow_zero,Nat.one_mul] at e ⊢
    rw [show b-1=x by omega]
  | @even j r y h ih =>
    rw [Nat.pow_succ', Nat.mul_assoc] at e
    obtain ⟨u,rfl⟩ : ∃ u, x=2*u := ⟨x/2,by omega⟩
    rw [L.even u (by omega)]
    exact ih (b:=b) (by omega) (by omega)
  | @odd j r y h ih =>
    rw [Nat.pow_succ', Nat.mul_assoc,
        show 2^j*(2*(2^r*b))=2*(2^j*(2^r*b)) by ac_rfl] at e
    obtain ⟨u,rfl⟩ : ∃ u, x=2*u+1 := ⟨x/2,by omega⟩
    rw [L.odd, Nat.pow_succ, Nat.mul_assoc]
    apply ih (b:=3*b) (by omega)
    rw [show 2^j*(2^r*(3*b))=3*(2^j*(2^r*b)) by ac_rfl]
    omega

theorem meet (L : Label) {j r m : Nat} (h : Flight j r m)
    {x d : Nat} (pos : 0 < x) (hd : 0 < d) (e : x+m = 2^j*(2*d))
    (align : 2^r ∣ 2*d) : L.f x = L.f (2*d-1) := by
  obtain ⟨b,eb⟩ := align
  rw [eb] at e
  refine (propagate L h pos e).trans ?_
  symm
  apply propagate L (loop r) (by omega)
  rw [Nat.pow_zero,Nat.one_mul]
  omega


def Row (x j d : Nat) : Prop :=
  ∃ m, Visit j m ∧ x+m=2^j*(2*d)

private theorem gap {j k r x d e m y : Nat} (small : Visit j m)
    (large : Visit (j+k) y)
    (first : x+m=2^j*(2*d)) (next : x+y=2^(j+k)*(2*e))
    (align : 2^r ∣ 2*d) :
    ∃ b, y = m+2^j*(2^r*b) ∧ 2*d+2^r*b=2^k*(2*e) := by
  obtain ⟨mp,ms,_⟩ := limits small
  obtain ⟨yp,ys,_⟩ := limits large
  rw [Nat.pow_add,Nat.mul_assoc] at next
  rw [Nat.pow_add] at ys
  have lo : 2*d ≤ 2^k*(2*e) := by
    apply Classical.byContradiction; intro bad
    have h := Nat.mul_le_mul_left (2^j)
      (show 2^k*(2*e)+1 ≤ 2*d by omega)
    rw [Nat.mul_add,Nat.mul_one] at h
    omega
  let c := 2^k*(2*e)-2*d
  have add : 2*d+c=2^k*(2*e) := by unfold c; omega
  have eq : y=m+2^j*c := by
    rw [← add,Nat.mul_add] at next
    omega
  have tiny : c < 2^k := by
    apply Classical.byContradiction; intro bad
    have h := Nat.mul_le_mul_left (2^j) (show 2^k ≤ c by omega)
    omega
  have use : 2^(min r k) ∣ c := by
    apply Nat.dvd_sub
    · exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (Nat.min_le_right _ _))
        (Nat.dvd_mul_right _ _)
    · exact Nat.dvd_trans (Nat.pow_dvd_pow 2 (Nat.min_le_left _ _)) align
  have div : 2^r ∣ c := by
    by_cases h : r ≤ k
    · rwa [Nat.min_eq_left h] at use
    · rw [Nat.min_eq_right (by omega)] at use
      by_cases z : c=0
      · rw [z]; exact Nat.dvd_zero _
      · have := Nat.le_of_dvd (show 0<c by omega) use
        omega
  obtain ⟨b,eb⟩ := div
  rw [eb] at eq add
  exact ⟨b,eq,add⟩

theorem factorRows {j r m : Nat} (h : Flight j r m)
    {x d : Nat} (hd : 0 < d) (first : x+m = 2^j*(2*d))
    (align : 2^r ∣ 2*d) (k e : Nat) :
    Row x (j+k) e ↔ Row (2*d-1) k e := by
  constructor
  · rintro ⟨y,hy,ey⟩
    obtain ⟨b,rfl,eb⟩ := gap (r:=r) (k:=k) ⟨r,h⟩ hy first ey align
    exact ⟨1+2^r*b,(factor h k b).mp hy,by omega⟩
  · rintro ⟨u,hu,eu⟩
    have h₀ : Visit 0 1 := ⟨0,.root⟩
    have hu' : Visit (0+k) u := by simpa using hu
    have eu' : 2*d-1+u=2^(0+k)*(2*e) := by simpa using eu
    have e₀ : 2*d-1+1=2^0*(2*d) := by simp; omega
    obtain ⟨b,rfl,eb⟩ := gap h₀ hu' e₀ eu' align
    rw [Nat.pow_zero,Nat.one_mul] at hu
    refine ⟨m+2^j*(2^r*b),(factor h k b).mpr hu,?_⟩
    rw [Nat.pow_add,Nat.mul_assoc,← eb,Nat.mul_add]
    omega


/-- The first l grades of the odd part of the transform. -/
def parity (a : Nat → Nat → Bool) (x : Nat) : Nat → Bool
| 0 => false
| k+1 => parity a x k ^^ a x k

structure Decode (L : Label) where
  g : Nat → Bool
  a : Nat → Nat → Bool
  term : ∀ x j d, x%2 = 1 → Row x j d → a x j = g d
  empty : ∀ x j, x%2 = 1 → (∀ d, ¬ Row x j d) → a x j = false
  expansion : ∀ x, x%2 = 1 → ∃ N, ∀ k, N ≤ k → parity a x k = L.f x

theorem cancel {L : Label} (A : Decode L) {j r m : Nat} (h : Flight j r m)
    {x d : Nat} (hx : x%2 = 1) (hd : 0 < d) (first : x+m = 2^j*(2*d))
    (align : 2^r ∣ 2*d) : parity A.a x j = false := by
  have hy : (2*d-1)%2 = 1 := by omega
  have atRow (k : Nat) : A.a x (j+k) = A.a (2*d-1) k := by
    by_cases has : ∃ e, Row x (j+k) e
    · obtain ⟨e,he⟩ := has
      have he' := (factorRows h hd first align k e).mp he
      rw [A.term _ _ _ hx he,A.term _ _ _ hy he']
    have hx' : ∀ e, ¬ Row x (j+k) e := fun e he => has ⟨e,he⟩
    have hy' : ∀ e, ¬ Row (2*d-1) k e :=
      fun e he => hx' e ((factorRows h hd first align k e).mpr he)
    rw [A.empty _ _ hx hx',A.empty _ _ hy hy']
  have split (k : Nat) : parity A.a x (j+k) =
      (parity A.a x j ^^ parity A.a (2*d-1) k) := by
    induction k with
    | zero => simp [parity]
    | succ k ih => rw [← Nat.add_assoc,parity,ih,atRow,Bool.xor_assoc,parity]
  obtain ⟨N,hN⟩ := A.expansion x hx
  obtain ⟨M,hM⟩ := A.expansion (2*d-1) hy
  have q := split (N+M)
  rw [hN _ (by omega),hM _ (by omega),meet L h (by omega) hd first align] at q
  cases h₁ : parity A.a x j <;> cases h₂ : L.f (2*d-1) <;>
    simp [h₁,h₂] at q ⊢

theorem vanish {L : Label} (A : Decode L) (d : Nat) (hd : 0 < d) :
    A.g (4*d-1) = false := by
  have ht : Flight 2 1 3 := Flight.odd (y:=1) (.even (.even .root))
  have hx : (8*d-3)%2 = 1 := by omega
  have e : 8*d-3+3 = 2^2*(2*d) := by omega
  have q := cancel A ht hx hd e (by exact Nat.dvd_mul_right 2 d)
  have h₀ : Row (8*d-3) 0 (4*d-1) := ⟨1,⟨0,.root⟩,by omega⟩
  have h₁ : ∀ u, ¬ Row (8*d-3) 1 u := by
    rintro u ⟨m,hm,eq⟩
    obtain ⟨mp,ms,root⟩ := limits hm
    omega
  simpa [parity,A.term _ _ _ hx h₀,A.empty _ _ hx h₁] using q

end Collatz.Alignment

#print axioms Collatz.Alignment.meet
#print axioms Collatz.Alignment.factorRows
#print axioms Collatz.Alignment.cancel
#print axioms Collatz.Alignment.vanish
