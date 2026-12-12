/-
The exact support-incidence decoder in SOLENOID.md §6.
Lean v4.36.0 and Mathlib v4.36.0.
-/
import Mathlib.Data.Int.ModEq
import Mathlib.Tactic.Ring
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

namespace RootAnchor

/-- Chronological parity words, with false for an even departure. -/
abbrev Word := List Bool

def grade : Word → ℕ
  | [] => 0
  | false :: w => grade w
  | true :: w => grade w + 1

def num : Word → ℤ
  | [] => 0
  | false :: w => 2 * num w
  | true :: w => 3 ^ grade w + 2 * num w

def step (x : ℤ) : ℤ := if x % 2 = 0 then x / 2 else (3*x+1)/2

def path : ℕ → ℤ → Word
  | 0, _ => []
  | n+1, x => decide (x % 2 = 1) :: path n (step x)

def orbit : ℕ → ℤ → ℤ
  | 0, x => x
  | n+1, x => orbit n (step x)

def Q (n : ℕ) (x : ℤ) := grade (path n x)

lemma grade_le (w : Word) : grade w ≤ w.length := by
  induction w with
  | nil => exact Nat.zero_le _
  | cons b w ih =>
    cases b <;> simp only [grade, List.length_cons] <;> omega

lemma path_length (n : ℕ) (x : ℤ) : (path n x).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [path, ih]

lemma concat (u w : Word) :
    grade (u ++ w) = grade u + grade w ∧
    num (u ++ w) = 3 ^ grade w * num u + 2 ^ u.length * num w := by
  induction u with
  | nil => simp [grade, num]
  | cons b u ih =>
    cases b <;> simp only [List.cons_append, List.length_cons, grade, num,
      ih.1, ih.2, pow_add, pow_one] <;> ring_nf <;> trivial

lemma odd_pow (q : ℕ) : (3:ℤ)^q % 2 = 1 := by
  have h : (3:ℤ) ≡ 1 [ZMOD 2] := by decide
  have e := h.pow q
  rw [one_pow] at e
  exact e

lemma mul_odd_mod (q : ℕ) (x : ℤ) : (3^q*x)%2 = x%2 := by
  rw [Int.mul_emod, odd_pow, one_mul, Int.emod_emod]

lemma anchor_parity {w : Word} {x : ℤ}
    (h : 2 ^ w.length ∣ 3 ^ grade w * x + num w) :
    path w.length x = w := by
  induction w generalizing x with
  | nil => rfl
  | cons b w ih =>
    have ht : (3 ^ grade (b :: w) * x + num (b :: w)) % 2 = 0 := by
      apply Int.emod_eq_zero_of_dvd
      exact dvd_trans (dvd_pow_self (2:ℤ) (by simp)) h
    rw [Int.add_emod, mul_odd_mod] at ht
    cases b with
    | false =>
      simp only [num] at ht
      have he : x % 2 = 0 := by omega
      simp only [List.length_cons, grade, num, pow_succ'] at h
      rw [show 3 ^ grade w * x + 2 * num w =
          2 * (3 ^ grade w * step x + num w) by
        have hx : 2 * step x = x := by simp only [step, he, ite_true]; omega
        calc
          _ = 3 ^ grade w * (2 * step x) + 2 * num w := by rw [hx]
          _ = _ := by ring] at h
      have h' := ih (Int.dvd_of_mul_dvd_mul_left (by decide) h)
      simp [path, h', he]
    | true =>
      simp only [num] at ht
      have ho := odd_pow (grade w)
      have he : x % 2 = 1 := by omega
      simp only [List.length_cons, grade, num, pow_succ'] at h
      rw [show 3 * 3 ^ grade w * x + (3 ^ grade w + 2 * num w) =
          2 * (3 ^ grade w * step x + num w) by
        have hx : 2 * step x = 3*x+1 := by simp only [step, he]; omega
        calc
          _ = 3 ^ grade w * (3*x+1) + 2 * num w := by ring
          _ = _ := by rw [← hx]; ring] at h
      have h' := ih (Int.dvd_of_mul_dvd_mul_left (by decide) h)
      simp [path, h', he]

lemma physical (n : ℕ) (x : ℤ) :
    3 ^ Q n x * x + num (path n x) = 2 ^ n * orbit n x := by
  induction n generalizing x with
  | zero => simp [Q, path, grade, num, orbit]
  | succ n ih =>
    rw [orbit, pow_succ', mul_assoc, ← ih]
    by_cases h : x % 2 = 1
    · have hx : 2 * step x = 3*x+1 := by simp only [step, h]; omega
      simp only [Q, path, h, decide_true, grade, num, pow_succ]
      calc
        _ = 3 ^ grade (path n (step x)) * (3*x+1) + 2 * num (path n (step x)) := by ring
        _ = _ := by rw [← hx]; ring
    · have he : x % 2 = 0 := by omega
      have hx : 2 * step x = x := by simp only [step, he, ite_true]; omega
      simp only [Q, path, h, decide_false, grade, num]
      calc
        _ = 3 ^ grade (path n (step x)) * (2 * step x) + 2 * num (path n (step x)) := by rw [hx]
        _ = _ := by ring

/-- Membership of a residue in the unmarked numerator support. -/
def hits (m : ℕ) (z : ℤ) : Prop :=
  ∃ w : Word, w.length = m ∧ 2 ^ m ∣ num w - z

theorem hits_double (m : ℕ) (z : ℤ) : hits (m+1) (2*z) ↔ hits m z := by
  constructor
  · rintro ⟨w,hw,h⟩
    cases w with
    | nil => simp at hw
    | cons b w =>
      simp only [List.length_cons, Nat.succ.injEq] at hw
      cases b with
      | false =>
        rw [num, pow_succ', ← mul_sub] at h
        exact ⟨w,hw,Int.dvd_of_mul_dvd_mul_left (by decide) h⟩
      | true =>
        have a : 2 ∣ num (true :: w) - 2*z :=
          dvd_trans (dvd_pow_self (2:ℤ) (Nat.succ_ne_zero _)) h
        rw [num] at a
        have b := odd_pow (grade w)
        omega
  · rintro ⟨w,hw,h⟩
    refine ⟨false :: w, by simp [hw], ?_⟩
    rw [num, pow_succ', ← mul_sub]
    exact Int.mul_dvd_mul_left _ h

theorem hits_scale (k n : ℕ) (z : ℤ) : hits (k+n) (2^n*z) ↔ hits k z := by
  induction n with
  | zero => simp
  | succ n ih => rw [← Nat.add_assoc, pow_succ', mul_assoc, hits_double, ih]

lemma padding (n : ℕ) : grade (List.replicate n false) = 0 ∧
    num (List.replicate n false) = 0 := by
  induction n with
  | zero => exact ⟨rfl,rfl⟩
  | succ n ih => simp [List.replicate_succ, grade, num, ih.1, ih.2]

lemma hits_pad (k n : ℕ) (u : Word) (hu : u.length = k) :
    hits (k+n) (num u) := by
  refine ⟨u ++ List.replicate n false, by simp [hu], ?_⟩
  rw [(concat _ _).2]
  simp [(padding n).1, (padding n).2]

/-- Three tests involving only support at depth k+n. The last one expresses
absence of tripling neighbors without any choice of negative power lifts. -/
structure Test (k n : ℕ) (z : ℤ) : Prop where
  marked : hits (k+n) (2^n*z)
  unique : ∀ a, hits (k+n) a → 2^k ∣ a-z → 2^(k+n) ∣ a-z
  alone : ∀ p q : ℕ, p ≤ n → q ≤ n → ∀ a : ℤ, hits (k+n) (2^n*a) →
    2^k ∣ 3^q*a-3^p*z → q=p ∧ 2^k ∣ a-z

lemma Test.prefix_word {k n : ℕ} {z : ℤ} (h : Test k n z) :
    ∃ u : Word, u.length = k ∧ 2^(k+n) ∣ num u-z := by
  obtain ⟨u,hu,hm⟩ := (hits_scale k n z).mp h.marked
  exact ⟨u,hu,h.unique _ (hits_pad k n u hu) hm⟩

lemma split_at {v : Word} {k n : ℕ} (hv : v.length = k+n) :
    ∃ u w : Word, u.length = k ∧ w.length = n ∧ v = u ++ w := by
  exact ⟨v.take k, v.drop k, by simp [hv], by simp [hv], (List.take_append_drop _ _).symm⟩

/-- Formula (12). The left side uses only support membership and the right
side is the grade of the actual ordinary orbit. -/
theorem incidence {k n : ℕ} {z : ℤ} (h : Test k n z) (x : ℤ)
    (p : ℕ) (hp : p ≤ n) :
    hits (k+n) (3^p * (z-2^k*x)) ↔ Q n x = p := by
  constructor
  · rintro ⟨v,hv,hd⟩
    obtain ⟨u,w,hu,hw,rfl⟩ := split_at hv
    rw [(concat _ _).2, hu] at hd
    have eq : 3 ^ grade w * num u + 2 ^ k * num w - 3 ^ p * (z - 2 ^ k * x) =
        (3 ^ grade w * num u - 3 ^ p * z) + 2^k * (3^p*x + num w) := by ring
    rw [eq] at hd
    have hsmall : 2^k ∣ 3 ^ grade w * num u - 3 ^ p * z := by
      exact (Int.dvd_add_left (dvd_mul_right _ _)).mp
        (dvd_trans (pow_dvd_pow _ (Nat.le_add_right _ _)) hd)
    have hq : grade w ≤ n := hw ▸ grade_le w
    have hc : hits (k+n) (2^n*num u) :=
      (hits_scale k n _).mpr ⟨u, hu, by simp⟩
    obtain ⟨e,ha⟩ := h.alone p (grade w) hp hq _ hc hsmall
    rw [e, ← mul_sub] at hd
    have hb := h.unique (num u) (hits_pad k n u hu) ha
    have hd' := (Int.dvd_add_right (dvd_mul_of_dvd_right hb (3^p))).mp hd
    rw [pow_add] at hd'
    have hf := Int.dvd_of_mul_dvd_mul_left (pow_ne_zero k (by decide)) hd'
    rw [← hw, ← e] at hf
    have he := anchor_parity hf
    rw [hw] at he
    exact (congrArg grade he).trans e
  · intro hq
    obtain ⟨u,hu,hb⟩ := h.prefix_word
    refine ⟨u ++ path n x, by simp [hu,path_length], ?_⟩
    rw [(concat _ _).2, hu, ← hq]
    change 2^(k+n) ∣ 3 ^ Q n x * num u + 2 ^ k * num (path n x) -
      3 ^ Q n x * (z - 2 ^ k * x)
    rw [show 3 ^ Q n x * num u + 2 ^ k * num (path n x) - 3 ^ Q n x * (z - 2 ^ k * x)
        = 3 ^ Q n x * (num u-z) + 2^k * (3 ^ Q n x * x + num (path n x)) by ring,
        physical, ← mul_assoc (2^k) (2^n), ← pow_add]
    exact Int.dvd_add (dvd_mul_of_dvd_right hb _) (dvd_mul_right _ _)

lemma sibling {n : ℕ} (x : ℤ) :
    Q n (x+2^n) = Q n x ∧ orbit n (x+2^n) = orbit n x + 3 ^ Q n x := by
  have he : 3 ^ grade (path n x) * (x+2^n) + num (path n x) =
      2^n * (orbit n x + 3 ^ Q n x) := by
    rw [mul_add (2^n), ← physical]
    unfold Q
    ring
  have hd : 2^(path n x).length ∣ 3 ^ grade (path n x) * (x+2^n) + num (path n x) := by
    rw [path_length, he]
    exact dvd_mul_right _ _
  have hw := anchor_parity hd
  rw [path_length] at hw
  have hq : Q n (x+2^n) = Q n x := congrArg grade hw
  refine ⟨hq, mul_left_cancel₀ (pow_ne_zero n (by decide : (2:ℤ) ≠ 0)) ?_⟩
  rw [← physical, hq, hw]
  exact he

lemma last (n : ℕ) (x : ℤ) :
    Q (n+1) x = Q n x + (if orbit n x % 2 = 1 then 1 else 0) := by
  induction n generalizing x with
  | zero =>
    by_cases h : x%2 = 1 <;> simp [Q,path,grade,orbit,h]
  | succ n ih =>
    simp only [Q,path] at ih
    by_cases h : x%2 = 1 <;>
      simp only [Q,path,grade,orbit,h,decide_true,decide_false] <;>
      rw [ih] <;> first | rfl | exact Nat.add_right_comm _ _ _

lemma last_compare (n : ℕ) (x : ℤ) :
    Q (n+1) (x+2^n) < Q (n+1) x ↔ orbit n x % 2 = 1 := by
  obtain ⟨a,b⟩ := sibling (n := n) x
  rw [last,last,a,b]
  have e := odd_pow (Q n x)
  split_ifs <;> omega

/-- The terminal sign test as a comparison of tripling times on the
support of one deeper fibre. -/
def later (k n : ℕ) (z x : ℤ) : Prop :=
  ∃ p q : ℕ, p ≤ n+1 ∧ q ≤ n+1 ∧ q < p ∧
    hits (k+(n+1)) (3^p*(z-2^k*x)) ∧
    hits (k+(n+1)) (3^q*(z-2^k*(x+2^n)))

theorem sign {k n : ℕ} {z : ℤ} (h : Test k (n+1) z) (x : ℤ) :
    later k n z x ↔ orbit n x % 2 = 1 := by
  rw [← last_compare]
  constructor
  · rintro ⟨p,q,hp,hq,he,ha,hb⟩
    rw [(incidence h _ _ hq).mp hb, (incidence h _ _ hp).mp ha]
    exact he
  · intro he
    have hle : ∀ t : ℤ, Q (n+1) t ≤ n+1 := fun t =>
      (grade_le (path (n+1) t)).trans (path_length _ _).le
    exact ⟨_,_, hle _, hle _, he, (incidence h _ _ (hle _)).mpr rfl,
      (incidence h _ _ (hle _)).mpr rfl⟩


/-- A linear measurement of unmarked support. -/
noncomputable def scan (k n : ℕ) (z x : ℤ) : ℤ := by
  classical
  exact ∑ p ∈ Finset.range (n+1), if hits (k+n) (3^p * (z-2^k*x)) then (p : ℤ) else 0

lemma scan_eval {k n : ℕ} {z : ℤ} (h : Test k n z) (x : ℤ) :
    scan k n z x = Q n x := by
  classical
  have hle : Q n x ≤ n := (grade_le _).trans (path_length _ _).le
  unfold scan
  rw [Finset.sum_eq_single_of_mem (Q n x)
         (Finset.mem_range.mpr (Nat.lt_succ_iff.mpr hle))]
  · exact ite_eq_left ((incidence h _ _ hle).mpr rfl)
  · intro p hp hne
    exact ite_eq_right (fun hc =>
      hne ((incidence h _ _ (Nat.lt_succ_iff.mp (Finset.mem_range.mp hp))).mp hc).symm)

/-- The signed physical trace at a single integer, linear in the
unmarked support indicators once z is fixed. -/
theorem linear_sign {k n : ℕ} {z : ℤ} (h : Test k (n+1) z) (x : ℤ) :
    scan k (n+1) z (x+2^n) - scan k (n+1) z x =
      if orbit n x % 2 = 1 then -1 else 1 := by
  obtain ⟨a,b⟩ := sibling (n := n) x
  rw [scan_eval h, scan_eval h, last,last,a,b]
  have e := odd_pow (Q n x)
  split_ifs <;> omega

end RootAnchor

#print axioms RootAnchor.hits_scale
#print axioms RootAnchor.incidence
#print axioms RootAnchor.sign
#print axioms RootAnchor.linear_sign
