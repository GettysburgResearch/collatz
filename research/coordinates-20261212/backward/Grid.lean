import Mathlib.Data.Nat.ModEq
import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Tactic.Ring

/-!
Finite physical-order decoding in BINARY_GRID.md, including an arbitrary
odd denominator q. All values in this file are integer numerators.
-/

namespace BinaryGrid

def legal (w : List ℕ) := ∀ k ∈ w, 0 < k

def clock : List ℕ → ℕ
  | [] => 0
  | k :: w => k + clock w

/-- The integer 3^N V. -/
def offset : List ℕ → ℕ
  | [] => 0
  | k :: w => 3 ^ w.length + 2 ^ k * offset w

def period (w : List ℕ) := 2 ^ (clock w + 1)

def code (q m : ℕ) (w : List ℕ) :=
  3 ^ w.length * m + q * offset w ≡ 2 ^ clock w [MOD period w]

/-- Every quotient is odd, so the stated gaps are full valuations. -/
def path (q : ℕ) : ℕ → List ℕ → ℕ → Prop
  | m, [], y => m = y ∧ Odd y
  | m, k :: w, y => Odd m ∧ ∃ z, 3*m+q = 2^k*z ∧ path q z w y

theorem odd_start {q m y : ℕ} {w : List ℕ} (h : path q m w y) : Odd m := by
  cases w with
  | nil => exact h.1.symm ▸ h.2
  | cons _ _ => exact h.1

theorem coprime (a b : ℕ) : Nat.Coprime (2 ^ a) (3 ^ b) :=
  ((show Nat.Coprime 2 3 by decide).pow_left _).pow_right _

theorem path_iff {q m y : ℕ} {w : List ℕ} (hq : Odd q) (hw : legal w) :
    path q m w y ↔ Odd y ∧
      3 ^ w.length * m + q * offset w = 2 ^ clock w * y := by
  induction w generalizing m with
  | nil => simp [path, offset, clock, and_comm]
  | cons k w ih =>
    have hk := hw k List.mem_cons_self
    have ht : legal w := fun l hl => hw l (List.mem_cons_of_mem _ hl)
    have eq : 3 ^ (k :: w).length * m + q * offset (k :: w) =
        3 ^ w.length * (3*m+q) + 2^k * (q * offset w) := by
      simp only [offset, List.length_cons, pow_succ]
      ring
    rw [eq, clock, pow_add, mul_assoc, path]
    constructor
    · rintro ⟨_, z, he, hp⟩
      obtain ⟨hy, hv⟩ := (ih ht).mp hp
      exact ⟨hy, by rw [he, ← hv]; ring⟩
    · rintro ⟨hy, h⟩
      have hd : 2^k ∣ 3 ^ w.length * (3*m+q) := by
        apply (Nat.dvd_add_iff_left (dvd_mul_right (2^k) (q * offset w))).mpr
        rw [h]
        exact dvd_mul_right _ _
      obtain ⟨z, hz⟩ := (coprime k w.length).dvd_of_dvd_mul_left hd
      refine ⟨?_, z, hz, (ih ht).mpr ⟨hy, ?_⟩⟩
      · rw [Nat.odd_iff] at hq ⊢
        obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
        rw [pow_succ', mul_assoc] at hz
        omega
      · apply Nat.mul_left_cancel (Nat.two_pow_pos k)
        rw [← h, hz]
        ring

theorem decode {q m : ℕ} {w : List ℕ} (hq : Odd q) (hw : legal w) :
    code q m w ↔ ∃ y, path q m w y := by
  have hlt : 2 ^ clock w < period w := by
    unfold period
    rw [pow_succ]
    have := Nat.two_pow_pos (clock w)
    omega
  constructor
  · intro h
    have hm : 2 ^ clock w ≤ 3 ^ w.length * m + q * offset w := by
      have e : (3 ^ w.length * m + q * offset w) % period w = 2 ^ clock w :=
        Eq.trans h (Nat.mod_eq_of_lt hlt)
      rw [← e]
      exact Nat.mod_le _ _
    obtain ⟨n, hn⟩ := (Nat.modEq_iff_exists_eq_add hm).mp (Nat.ModEq.symm h)
    refine ⟨2*n+1, (path_iff hq hw).mpr ⟨⟨n,rfl⟩, ?_⟩⟩
    rw [hn, period, pow_succ]
    ring
  · rintro ⟨y, hy⟩
    obtain ⟨⟨n, rfl⟩, e⟩ := (path_iff hq hw).mp hy
    unfold code
    rw [e, show 2 ^ clock w * (2*n+1) =
        2 ^ clock w + period w * n by rw [period, pow_succ]; ring]
    exact Nat.add_modulus_mul_modEq_iff.mpr (Nat.ModEq.refl _)

theorem same_code {q m n : ℕ} {w : List ℕ} (hm : code q m w)
    (hn : code q n w) : m ≡ n [MOD period w] :=
  Nat.ModEq.cancel_left_of_coprime (coprime (clock w+1) w.length)
    (Nat.ModEq.add_right_cancel' _ (Nat.ModEq.trans hm (Nat.ModEq.symm hn)))

theorem unique_residue (q : ℕ) (w : List ℕ) :
    ∃! r : ℕ, r < period w ∧ code q r w := by
  let f : Fin (period w) → Fin (period w) :=
    fun i => ⟨(3^w.length*i.val+q*offset w) % period w,
      Nat.mod_lt _ (Nat.two_pow_pos _)⟩
  have inj : Function.Injective f := by
    intro i j hij
    have h : 3^w.length*i.val+q*offset w ≡
        3^w.length*j.val+q*offset w [MOD period w] := congrArg Fin.val hij
    apply Fin.ext
    exact (Nat.ModEq.cancel_left_of_coprime
      (coprime (clock w+1) w.length)
      (Nat.ModEq.add_right_cancel' _ h)).eq_of_lt_of_lt i.isLt j.isLt
  obtain ⟨i, hi⟩ := Finite.surjective_of_injective inj
    ⟨(2 ^ clock w) % period w, Nat.mod_lt _ (Nat.two_pow_pos _)⟩
  have hc : code q i.val w := congrArg Fin.val hi
  exact ⟨i.val, ⟨i.isLt, hc⟩, fun _ h =>
    (same_code h.2 hc).eq_of_lt_of_lt h.1 i.isLt⟩

theorem shift {q m y : ℕ} {w : List ℕ} (hq : Odd q) (hw : legal w)
    (hp : path q m w y) (n : ℕ) :
    path q (m + period w * n) w (y + 2 * 3 ^ w.length * n) := by
  obtain ⟨⟨u, hu⟩, e⟩ := (path_iff hq hw).mp hp
  apply (path_iff hq hw).mpr
  refine ⟨⟨u+3^w.length*n, by rw [hu]; ring⟩, ?_⟩
  rw [mul_add (2 ^ clock w), ← e, period, pow_succ]
  ring

theorem progression {q r y : ℕ} {w : List ℕ}
    (hq : Odd q) (hw : legal w) (hp : path q r w y)
    (hr : r < period w) (m z : ℕ) :
    path q m w z ↔ ∃ n, m = r + period w*n ∧
                                 z = y + 2 * 3 ^ w.length*n := by
  constructor
  · intro h
    have e := same_code ((decode hq hw).mpr ⟨y,hp⟩)
      ((decode hq hw).mpr ⟨z,h⟩)
    have hle : r ≤ m := by
      have e' : r = m % period w := Eq.trans (Nat.mod_eq_of_lt hr).symm e
      rw [e']
      exact Nat.mod_le _ _
    obtain ⟨n, hn⟩ := (Nat.modEq_iff_exists_eq_add hle).mp e
    refine ⟨n,hn,?_⟩
    rw [hn] at h
    apply Nat.mul_left_cancel (Nat.two_pow_pos (clock w))
    exact ((path_iff hq hw).mp h).2.symm.trans
      ((path_iff hq hw).mp (shift hq hw hp n)).2
  · rintro ⟨n, rfl, rfl⟩
    exact shift hq hw hp n

theorem first_period {q r y : ℕ} {w : List ℕ}
    (hq : Odd q) (hw : legal w) (hp : path q r w y)
    (hr : r < period w) {m z : ℕ} (h : path q m w z)
    (hz : z ≤ 2 * 3 ^ w.length) : m = r ∧ z = y := by
  obtain ⟨n, hm, he⟩ := (progression hq hw hp hr m z).mp h
  have hy := ((path_iff hq hw).mp hp).1.pos
  have hn : n = 0 := by
    cases n with
    | zero => rfl
    | succ k => rw [Nat.mul_succ] at he; omega
  simp [hn] at hm he
  exact ⟨hm,he⟩

theorem gap_order {k l u v : ℕ} (hu : Odd u) (h : 2^k*u = 2^l*v) : l ≤ k := by
  by_contra! hlt
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hlt
  rw [pow_add, pow_succ, mul_assoc, mul_assoc] at h
  have e := Nat.mul_left_cancel (Nat.two_pow_pos k) h
  apply hu.not_two_dvd_nat
  rw [e]
  exact dvd_mul_right 2 _

theorem unique_word {q m y z : ℕ} {w v : List ℕ} (hlen : w.length = v.length)
    (h : path q m w y) (h' : path q m v z) : w = v ∧ y = z := by
  induction w generalizing m v with
  | nil =>
    have h0 : v = [] := List.eq_nil_of_length_eq_zero hlen.symm
    subst v
    exact ⟨rfl,h.1.symm.trans h'.1⟩
  | cons k w ih =>
    cases v with
    | nil => simp at hlen
    | cons l v =>
      obtain ⟨_,u,eu,hu⟩ := h
      obtain ⟨_,u',ev,hv⟩ := h'
      have e := eu.symm.trans ev
      have ek := le_antisymm (gap_order (odd_start hv) e.symm)
        (gap_order (odd_start hu) e)
      subst l
      have e' := Nat.mul_left_cancel (Nat.two_pow_pos k) e
      subst u'
      obtain ⟨ew, ey⟩ := ih (by simpa using hlen) hu hv
      exact ⟨congrArg (List.cons k) ew,ey⟩

/-- One positive representative below P, with all later inputs and
    outputs prescribed by the two progressions. -/
theorem grid {q : ℕ} {w : List ℕ} (hq : Odd q) (hw : legal w) :
    ∃ r y, 0 < r ∧ r < period w ∧ Odd r ∧ Odd y ∧
        3 ^ w.length * r + q * offset w = 2 ^ clock w * y ∧
        ∀ m z, path q m w z ↔ ∃ n, m = r + period w*n ∧
                                 z = y + 2 * 3 ^ w.length*n := by
  obtain ⟨r, ⟨hr,hc⟩, _⟩ := unique_residue q w
  obtain ⟨y,hp⟩ := (decode hq hw).mp hc
  obtain ⟨hy,e⟩ := (path_iff hq hw).mp hp
  exact ⟨r,y,(odd_start hp).pos,hr,odd_start hp,hy,e,
    progression hq hw hp hr⟩

#print axioms grid
#print axioms unique_word
#print axioms decode
#print axioms unique_residue
#print axioms progression
#print axioms first_period

end BinaryGrid
