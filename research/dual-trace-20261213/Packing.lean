import Std

/-! Integer form of the finite packing estimate used in the cutoff comparison. -/
namespace Cutoff

def step (x : Nat) := if x % 2 = 0 then x/2 else (3*x+1)/2

def run : Nat → Nat → Nat
  | 0, x => x
  | n+1, x => step (run n x)

def Q : Nat → Nat → Nat
  | 0, _ => 0
  | n+1, x => Q n x + run n x % 2

theorem lift (n x d : Nat) :
    run n (x + 2^n*d) = run n x + 3^(Q n x)*d ∧
    Q n (x + 2^n*d) = Q n x := by
  induction n generalizing d with
  | zero => simp [run, Q]
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_assoc]
    have ⟨hu,hq⟩ := ih (2*d)
    simp only [run, Q, hu, hq, Nat.pow_add, step]
    have h : 3^Q n x * (2*d) = 2 * (3^Q n x * d) := by ac_rfl
    rw [h]
    by_cases he : run n x % 2 = 0
    · simp [he, Nat.add_mod]; omega
    · have ho : run n x % 2 = 1 := by omega
      simp [ho, Nat.add_mod]
      rw [Nat.mul_right_comm (3 ^ Q n x) 3 d]
      omega

theorem odd_power (n : Nat) : 3^n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

def tilt (n x : Nat) := 2^Q n x

theorem pair (n x : Nat) :
    tilt (n+1) x + tilt (n+1) (x+2^n) = 3 * tilt n x := by
  have ⟨hu,hq⟩ := lift n x 1
  simp only [Nat.mul_one] at hu hq
  simp only [tilt, Q, hq, hu, Nat.pow_add]
  rw [Nat.add_mod (run n x), odd_power]
  by_cases he : run n x % 2 = 0
  · rw [he]; simp; omega
  · have ho : run n x % 2 = 1 := by omega
    rw [ho]; simp; omega

theorem sumPair (n : Nat) (l : List Nat) :
    (l.map (tilt (n+1))).sum + (l.map fun x => tilt (n+1) (x+2^n)).sum =
      3*(l.map (tilt n)).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons, List.sum_cons]
    have := pair n x
    omega

theorem period (n s : Nat) :
    ((List.range' s (2^n)).map (tilt n)).sum = 3^n := by
  induction n with
  | zero => simp [tilt, Q]
  | succ n ih =>
    rw [Nat.pow_succ, Nat.mul_two, ← List.range'_append_1, List.map_append,
        List.sum_append, Nat.pow_succ, Nat.mul_comm (3^n), ← ih, ← sumPair]
    simp only [List.range'_eq_map_range, List.map_map, Function.comp_def]
    congr 3
    funext i
    congr 1
    omega

theorem window (n s m : Nat) :
    ((List.range' s (m*2^n)).map (tilt n)).sum = m*3^n := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Nat.succ_mul, ← List.range'_append_1, List.map_append,
        List.sum_append, ih, period, Nat.succ_mul]

theorem affineBound (n x : Nat) :
    2^n * run n x + 2^n ≤ 3^Q n x * x + 3^n := by
  induction n with
  | zero => simp [run,Q]
  | succ n ih =>
    simp only [run,Q, Nat.pow_succ, Nat.pow_add]
    have h2 : 2^n ≤ 3^n := Nat.pow_le_pow_left (by decide) _
    by_cases he : run n x % 2 = 0
    · have h : 2 * step (run n x) = run n x := by simp [step, he]; omega
      rw [Nat.mul_assoc (2^n), h, he, Nat.pow_zero, Nat.mul_one]
      omega
    · have ho : run n x % 2 = 1 := by omega
      have h : 2 * step (run n x) = 3 * run n x + 1 := by simp [step, he]; omega
      rw [Nat.mul_assoc (2^n), h, ho, Nat.pow_one]
      rw [Nat.mul_add, Nat.mul_one, Nat.mul_left_comm (2^n) 3,
        Nat.mul_right_comm (3^Q n x) 3 x, Nat.mul_comm _ 3]
      omega

theorem cost (n k : Nat) (l : List Nat) :
    l.length * 2^(k+1) ≤ (l.map (tilt n)).sum +
    (l.filter (fun x => decide (Q n x ≤ k))).length * 2^(k+1) := by
  induction l with
  | nil => simp
  | cons x l ih =>
    by_cases h : Q n x ≤ k
    · simp only [List.filter_cons, h, decide_true, ite_true, List.length_cons,
        List.map_cons, List.sum_cons, Nat.succ_mul]
      omega
    · have hx : 2^(k+1) ≤ tilt n x := Nat.pow_le_pow_right (by decide) (by omega)
      simp only [List.filter_cons, h, decide_false, Bool.false_eq_true, ite_false,
        List.length_cons, List.map_cons, List.sum_cons, Nat.succ_mul]
      omega

theorem sumSub {u v : List Nat} (he : u.Sublist v) : u.sum ≤ v.sum := by
  induction he with
  | slnil => simp
  | cons _ _ ih => simp; omega
  | cons_cons _ _ ih => simp; omega

/-- All selected entries in a full dyadic window, subject only to
distinct h-step images. The lower grade threshold k is arbitrary. -/
theorem packing (h k s m : Nat) (l : List Nat)
    (hs : l.Sublist (List.range' s (m*2^h))) (hi : (l.map (run h)).Nodup) :
    l.length * 2^(k+1) ≤ m*3^h +
      ((3^k*(s+m*2^h) + 3^h)/2^h) * 2^(k+1) := by
  let good := l.filter (fun x => decide (Q h x ≤ k))
  have hg : good.Sublist l := List.filter_sublist
  have hc : (good.map (run h)).Nodup := (hg.map _).nodup hi
  have hsub : good.map (run h) ⊆ List.range ((3^k*(s+m*2^h) + 3^h)/2^h) := by
    intro y hy
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hy
    have hk : Q h x ≤ k := of_decide_eq_true (List.mem_filter.mp hx).2
    obtain ⟨i,hi',hx'⟩ := List.mem_range'.mp (hs.subset (hg.subset hx))
    have hxlt : x ≤ s + m*2^h := by omega
    have hlin := Nat.mul_le_mul (Nat.pow_le_pow_right (n:=3) (by decide) hk) hxlt
    have ha := affineBound h x
    rw [List.mem_range]
    apply (Nat.le_div_iff_mul_le (Nat.pow_pos (by decide : 0 < 2))).mpr
    rw [Nat.succ_mul, Nat.mul_comm (run h x)]
    omega
  have hlen := hc.length_le_of_subset hsub
  rw [List.length_map,List.length_range] at hlen
  have hm := sumSub (hs.map (tilt h))
  rw [window] at hm
  exact Nat.le_trans (cost h k l) (Nat.add_le_add hm (Nat.mul_le_mul_right _ hlen))

#print axioms packing
end Cutoff
