import Witness

/-!
The finite arithmetic in INVERSE.md. Words are chronological.
Budget 1 K checks every prefix 2^i ≤ K * 3^Q_i.
Entropy and probability arguments are outside Lean.
-/
namespace Collatz.Gaps.Branch

def q : List Bool → Nat
  | [] => 0
  | false :: w => q w
  | true :: w => q w + 1

def B : List Bool → Nat
  | [] => 0
  | false :: w => 2 * B w
  | true :: w => 3^q w + 2 * B w

def Budget (a b : Nat) : List Bool → Prop
  | [] => a ≤ b
  | false :: w => a ≤ b ∧ Budget (2*a) b w
  | true :: w => a ≤ b ∧ Budget (2*a) (3*b) w

theorem q_le (w : List Bool) : q w ≤ w.length := by
  induction w with
  | nil => simp [q]
  | cons e w ih => cases e <;> simp only [q,List.length_cons] <;> omega

theorem budget_iff {w : List Bool} {a b : Nat} : Budget a b w ↔
    ∀ i ≤ w.length, 2^i * a ≤ b * 3^(q (w.take i)) := by
  induction w generalizing a b with
  | nil =>
    simp [Budget,q]
  | cons e w ih =>
    have h : (∀ i ≤ (e :: w).length, 2^i * a ≤ b * 3^(q ((e :: w).take i))) ↔
        a ≤ b ∧ ∀ i ≤ w.length, 2^(i+1)*a ≤ b * 3^(q (e :: w.take i)) := by
      constructor
      · intro h
        exact ⟨by simpa [q] using h 0 (by omega),
          fun i hi => by simpa using h (i+1) (by simpa using hi)⟩
      · rintro ⟨h0,hs⟩ (_|i) hi
        · simpa [q] using h0
        · simpa using hs i (by simpa using hi)
    rw [h]
    cases e <;> simp only [Budget,ih,q,Nat.pow_succ,Nat.mul_assoc]
    exact and_congr_right fun _ => forall_congr' fun _ => forall_congr' fun _ => by
      rw [Nat.mul_comm 3, Nat.mul_assoc]

theorem cost_bound {w : List Bool} {a b : Nat} (h : Budget a b w) :
    3*a*B w ≤ w.length*b*3^(q w) := by
  induction w generalizing a b with
  | nil => simp [B]
  | cons e w ih =>
    cases e with
    | false =>
      have ht := ih h.2
      simp only [B,q,List.length_cons]
      calc
        _ = 3*(2*a)*B w := by ac_rfl
        _ ≤ _ := ht
        _ ≤ _ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by omega))
    | true =>
      have ht := ih h.2
      simp only [B,q,List.length_cons,Nat.pow_succ]
      calc
        _ = 3*a*3^q w + 3*(2*a)*B w := by rw [Nat.mul_add]; ac_rfl
        _ ≤ 3*b*3^q w + w.length*(3*b)*3^q w :=
          Nat.add_le_add (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 3 h.1)) ht
        _ = _ := by rw [Nat.succ_mul w.length, Nat.add_mul (w.length*b)]; ac_rfl

private theorem odd_pow (i : Nat) : 3^i % 2 = 1 := by
  rw [Nat.pow_mod]
  simp

theorem recover {v w : List Bool} (hl : v.length = w.length)
    (hc : q v = q w) (hb : B v = B w) : v = w := by
  induction v generalizing w with
  | nil => cases w <;> simp_all
  | cons e v ih =>
    cases w with
    | nil => simp at hl
    | cons f w =>
      have hv := odd_pow (q v)
      have hw := odd_pow (q w)
      simp only [List.length_cons] at hl
      cases e <;> cases f <;> simp only [q,B] at hc hb
      · exact congrArg (List.cons _) (ih (by omega) hc (by omega))
      · omega
      · omega
      · have hq : q v = q w := by omega
        rw [hq] at hb
        exact congrArg (List.cons _) (ih (by omega) hq (by omega))

/-- The endpoint y need only be specified modulo 3^n. -/
def Candidates (n K y : Nat) := { w : List Bool //
  w.length = n ∧ Budget 1 K w ∧ 2^n*y % 3^(q w) = B w % 3^(q w) }

def encode {n K y : Nat} (w : Candidates n K y) : Fin (n+1) × Fin (n*K+1) :=
  (⟨q w.val, by have := q_le w.val; have := w.property.1; omega⟩,
   ⟨B w.val / 3^q w.val, by
      apply Nat.lt_succ_of_le
      apply Nat.div_le_of_le_mul
      have h := cost_bound w.property.2.1
      rw [w.property.1, Nat.mul_comm (n*K)] at h
      omega⟩)

theorem encode_injective (n K y : Nat) : Function.Injective (@encode n K y) := by
  intro v w h
  have hc : q v.val = q w.val := congrArg (fun p => p.1.val) h
  have hd : B v.val / 3^q v.val = B w.val / 3^q w.val :=
    congrArg (fun p => p.2.val) h
  apply Subtype.ext
  apply recover (v.property.1.trans w.property.1.symm) hc
  have hr := v.property.2.2
  rw [hc,w.property.2.2] at hr
  rw [hc] at hd
  calc
    _ = B v.val % 3^q w.val + 3^q w.val * (B v.val / 3^q w.val) :=
      (Nat.mod_add_div _ _).symm
    _ = _ := by rw [← hr,hd,Nat.mod_add_div]

def word (x : Nat) : Nat → List Bool
  | 0 => []
  | n+1 => (decide (x%2=1)) :: word (T x) n

theorem length (x n : Nat) : (word x n).length = n := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [word,ih]

theorem affine (x n : Nat) :
    2^n * iter x n = 3^q (word x n) * x + B (word x n) := by
  induction n generalizing x with
  | zero => simp [word,iter,q,B]
  | succ n ih =>
    have h : 2^(n+1) * iter x (n+1) =
        3^q (word (T x) n) * (2*T x) + 2*B (word (T x) n) := by
      rw [iter, Nat.pow_succ, Nat.mul_comm (2^n), Nat.mul_assoc, ih, Nat.mul_add,
        Nat.mul_left_comm]
    rw [h,word]
    by_cases he : x%2=1
    · have ht : 2*T x = 3*x+1 := by unfold T; split <;> omega
      simp only [he, decide_true, q, B, ht, Nat.mul_add, Nat.mul_one, Nat.pow_succ]
      ac_rfl
    · have ht : 2*T x = x := by unfold T; split <;> omega
      simp [he, q, B, ht]

/-- Ordinary paths belong to the slice for the current trits. -/
def observed {x n K : Nat} (h : Budget 1 K (word x n)) :
    Candidates n K (iter x n % 3^n) :=
  ⟨word x n, length x n, h, by
    have hq : q (word x n) ≤ n := by simpa [length] using q_le (word x n)
    have hd := Nat.pow_dvd_pow 3 hq
    rw [Nat.mul_mod, Nat.mod_mod_of_dvd _ hd, ← Nat.mul_mod, affine, Nat.add_comm,
      Nat.add_mul_mod_self_left]⟩

private theorem translate (x n r : Nat) :
    word (x+2^n*r) n = word x n ∧
    iter (x+2^n*r) n = iter x n + 3^q (word x n)*r := by
  induction n generalizing x r with
  | zero => simp [word,iter,q]
  | succ n ih =>
    have h : (x+2^(n+1)*r)%2 = x%2 := by
      rw [Nat.pow_succ, Nat.mul_right_comm (2^n) 2 r]
      omega
    have ht : T (x+2^(n+1)*r) = T x + 2^n*(3^(x%2)*r) := by
      unfold T
      rw [h,Nat.pow_succ, Nat.mul_right_comm (2^n) 2 r]
      split
      · rename_i he
        rw [he]
        simp only [Nat.pow_zero,Nat.one_mul]
        omega
      · rw [show x%2 = 1 by omega,Nat.pow_one, Nat.mul_left_comm (2^n) 3 r]
        omega
    obtain ⟨hw,hi⟩ := ih (T x) (3^(x%2)*r)
    rw [word, word, h, ht, hw, iter, iter, ht, hi]
    rcases (show x%2=0 ∨ x%2=1 by omega) with he|he <;>
      simp [he,q,Nat.pow_succ,Nat.mul_assoc]

/-- A current residue modulo 6^n gives the next k departures and all
n trits at the date k steps later, for every k ≤ n. -/
theorem suffix (x n k : Nat) (hk : k ≤ n) :
    word x k = word (x%6^n) k ∧
    iter x k % 3^n = iter (x%6^n) k % 3^n := by
  have h := translate (x%6^n) k (2^(n-k)*3^n*(x/6^n))
  have he : 2^k*(2^(n-k)*3^n*(x/6^n)) = 6^n*(x/6^n) := by
    rw [← Nat.mul_assoc, ← Nat.mul_assoc, ← Nat.pow_add, Nat.add_sub_of_le hk,
        ← Nat.mul_pow]
  rw [he, Nat.mod_add_div] at h
  refine ⟨h.1, ?_⟩
  rw [h.2, Nat.mul_right_comm (2^(n-k)) (3^n), ← Nat.mul_assoc,
      Nat.add_mul_mod_self_right]

end Collatz.Gaps.Branch
