import Diagonal

/-!
A finite part of the 32-cell calculation in SINGLE.md, independent of
the Fourier normalization. The minimality statement concerns a common
shift with agreement of adjacent odd counts after at most five steps.
-/
namespace UpperDiagonal.CellShift

theorem translate (n x b : Nat) :
    Q n (x+2^n*b) = Q n x ∧
    path n (x+2^n*b) = path n x + 3^(Q n x)*b := by
  induction n generalizing x b with
  | zero => simp [Q, path]
  | succ n ih =>
    have hp : 2^(n+1)*b = 2*(2^n*b) := by rw [Nat.pow_succ]; grind
    by_cases he : x%2 = 0
    · have ht : T (x+2^(n+1)*b) = T x + 2^n*b := by
        unfold T
        split <;> omega
      have hh : (x+2^(n+1)*b)%2 = 0 := by omega
      simp only [Q, path, ht, hh, he, Nat.zero_add]
      exact ih (T x) b
    · have hq : 2^n*(3*b) = 3*(2^n*b) := by grind
      have ht : T (x+2^(n+1)*b) = T x + 2^n*(3*b) := by
        unfold T
        split <;> omega
      have hh : (x+2^(n+1)*b)%2 = 1 := by omega
      have hx : x%2 = 1 := by omega
      obtain ⟨ha,hb⟩ := ih (T x) (3*b)
      simp only [Q, path, ht, hh, hx, ha, hb]
      constructor
      · trivial
      · rw [Nat.pow_add]; grind

theorem append_count (m n x : Nat) :
    Q (m+n) x = Q m x + Q n (path m x) := by
  induction m generalizing x with
  | zero => simp [Q,path]
  | succ m ih =>
    rw [Nat.succ_add]
    simp only [Q,path,ih,Nat.add_assoc]

private theorem residue_check (r : Fin 32)
    (h : r.val%8 = 5 ∨ r.val = 23) :
    Q 5 r.val = Q 5 (r.val-1) ∧ path 5 r.val = path 5 (r.val-1) := by
  have ht : r.val=5 ∨ r.val=13 ∨ r.val=21 ∨ r.val=23 ∨ r.val=29 := by omega
  rcases ht with v|v|v|v|v <;> rw [v] <;> decide

theorem adjacent (x : Nat) (h : x%8 = 5 ∨ x%32 = 23) :
    Q 5 x = Q 5 (x-1) ∧ path 5 x = path 5 (x-1) := by
  let r : Fin 32 := ⟨x%32,by omega⟩
  have hr : r.val = x%32 := rfl
  obtain ⟨e,f⟩ := residue_check r (by omega)
  have a := translate 5 r.val (x/32)
  have b := translate 5 (r.val-1) (x/32)
  rw [show r.val + 2^5*(x/32) = x by omega] at a
  rw [show r.val-1 + 2^5*(x/32) = x-1 by omega] at b
  exact ⟨a.1.trans (e.trans b.1.symm), by rw [a.2,b.2,e,f]⟩

theorem absent (v x m t : Nat) (hv : Allowed v)
    (hx : x%32 = (3*v+1+23)%32) (hm : 5 ≤ m) : jump m t x = 0 := by
  unfold Allowed at hv
  obtain ⟨e,f⟩ := adjacent x (by omega)
  have hh : Q m x = Q m (x-1) := by
    rw [show m=5+(m-5) by omega, append_count, append_count 5 (m-5) (x-1), e, f]
  simp [jump,pick,hh]

-- One witness per allowed class of 3*v+1 modulo 32.
private def tests (n d : Nat) : Bool :=
  [7,15,21,23,31].all fun v => decide (Q n (3*v+1+d) = Q n (3*v+d))

set_option maxRecDepth 8192 in
set_option maxHeartbeats 2400000 in
private theorem check_short :
    ∀ k : Fin 5, ∀ d : Fin 32, tests (k.val+1) d.val = true →
      k.val+1 = 5 ∧ d.val = 23 := by decide +kernel

theorem minimal (k : Fin 5) (d : Fin 32)
    (h : ∀ v, Allowed v →
      Q (k.val+1) (3*v+1+d.val) = Q (k.val+1) (3*v+d.val)) :
    k.val+1 = 5 ∧ d.val = 23 := by
  apply check_short
  simp only [tests, List.all_cons, List.all_nil, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨h 7 (by unfold Allowed; decide), h 15 (by unfold Allowed; decide),
    h 21 (by unfold Allowed; decide), h 23 (by unfold Allowed; decide),
    h 31 (by unfold Allowed; decide), trivial⟩

/-- At a horizon of one to five steps, the five-bit cell shift is forced. -/
theorem common_shift_iff (n d : Nat) (hn : 1 ≤ n) (hu : n ≤ 5) (hd : d < 32) :
    (∀ v x, Allowed v → x%32 = (3*v+1+d)%32 → Q n x = Q n (x-1)) ↔
      n = 5 ∧ d = 23 := by
  constructor
  · intro h
    have ht : n-1+1=n := by omega
    have hmin := minimal ⟨n-1, by omega⟩ ⟨d,hd⟩ (by
      intro v hv
      change Q (n-1+1) (3*v+1+d) = Q (n-1+1) (3*v+d)
      rw [ht, h v (3*v+1+d) hv rfl, show 3*v+1+d-1=3*v+d by omega])
    exact ⟨ht.symm.trans hmin.1,hmin.2⟩
  · rintro ⟨rfl,rfl⟩ v x hv hx
    unfold Allowed at hv
    exact (adjacent x (by omega)).1

end UpperDiagonal.CellShift
#print axioms UpperDiagonal.CellShift.absent
#print axioms UpperDiagonal.CellShift.common_shift_iff
