import TwoCore

/-! A single forward edit suffices by six steps past a long initial odd run. -/

namespace RelaxedBridge

namespace Six

theorem before {n z l e : Nat} (s : Nat) (p : Walk (orbit s n) z l e) :
    Walk n z (s+l) e := by
  induction s generalizing n with
  | zero => simpa [orbit] using p
  | succ s ih =>
    rw [Nat.succ_add]
    exact .usual (ih p)

theorem after {n z l e : Nat} (p : Walk n z l e) (s : Nat) :
    Walk n (orbit s z) (l+s) e := by
  induction p with
  | stop x =>
    rw [Nat.zero_add]
    induction s generalizing x with
    | zero => exact .stop _
    | succ s ih => exact .usual (ih (T x))
  | usual _ ih => rw [Nat.succ_add]; exact .usual ih
  | edit h _ ih => rw [Nat.succ_add]; exact .edit h ih

theorem run (s u : Nat) (hu : 0 < u) :
    orbit s (2^s*u-1) = 3^s*u-1 := by
  induction s generalizing u with
  | zero => simp [orbit]
  | succ s ih =>
    have hp := Nat.mul_pos (Nat.two_pow_pos s) hu
    have he : T (2*(2^s*u)-1) = 3*(2^s*u)-1 := by unfold T; split <;> omega
    rw [orbit, Nat.pow_succ, Nat.pow_succ]
    rw [show 2^s*2*u = 2*(2^s*u) by rw [Nat.mul_comm (2^s), Nat.mul_assoc], he]
    rw [Nat.mul_left_comm 3, Nat.mul_assoc]
    exact ih (3*u) (by omega)

/-- On the signed cycle, three more steps take the offset -5 back to -5. -/
theorem triples (l u : Nat) (hu : 0 < u) :
    orbit (3*l) (2^(3*l)*u-5) = 3^(2*l)*u-5 := by
  induction l generalizing u with
  | zero => simp [orbit]
  | succ l ih =>
    have hp := Nat.mul_pos (Nat.two_pow_pos (3*l)) hu
    have he : T (T (T (8*(2^(3*l)*u)-5))) = 9*(2^(3*l)*u)-5 := by
      simp only [T]
      split <;> split <;> split <;> omega
    rw [Nat.mul_succ, Nat.mul_succ, Nat.pow_add, Nat.pow_add]
    rw [show 2^(3*l)*2^3*u = 8*(2^(3*l)*u) by rw [Nat.mul_comm (2^(3*l)), Nat.mul_assoc]]
    change orbit (3*l) (T (T (T _))) = _
    rw [he, Nat.mul_left_comm 9, Nat.mul_assoc]
    exact ih (9*u) (by omega)

theorem edit_run (s l u : Nat) (hu : 0 < u) :
    Walk (2^(s+(3*l+3))*u-1) (3^(s+(2*l+4))*u-5) (s+(3*l+3)) 1 := by
  let v := 2^(3*l)*(3^s*u)
  have hv : 0 < v :=
    Nat.mul_pos (Nat.two_pow_pos _) (Nat.mul_pos (Nat.pow_pos (by decide)) hu)
  have he : T (T (jump (8*v-1))) = 81*v-5 := by
    simp only [T, jump]
    split <;> split <;> omega
  apply before s
  have hx : 2^(s+(3*l+3))*u = 2^s*(2^(3*l+3)*u) := by rw [Nat.pow_add, Nat.mul_assoc]
  rw [hx, run s _ (Nat.mul_pos (Nat.two_pow_pos _) hu)]
  have hstart : 3^s*(2^(3*l+3)*u) = 8*v := by
    unfold v
    rw [Nat.mul_left_comm, Nat.pow_add, Nat.mul_comm (2^(3*l)), Nat.mul_assoc]
  rw [hstart]
  refine .edit (by omega) (.usual (.usual ?_))
  rw [he]
  have ht := triples l (3^s*81*u)
    (Nat.mul_pos (Nat.mul_pos (Nat.pow_pos (by decide)) (by decide)) hu)
  have hin : 81*v = 2^(3*l)*(3^s*81*u) := by
    unfold v
    rw [Nat.mul_left_comm 81, ← Nat.mul_assoc 81, Nat.mul_comm 81]
  have hout : 3^(s+(2*l+4))*u = 3^(2*l)*(3^s*81*u) := by
    rw [Nat.pow_add, Nat.pow_add, Nat.mul_left_comm, Nat.mul_assoc]
  rw [hin, hout, ← ht]
  simpa using after (.stop _) (3*l)

theorem pair {l w x v y : Nat}
    (h : scan l 0 w x 0 6 (fun a b => scan l 0 v y 0 6
      (fun c d => a == c && b == d)) = true)
    (k : Nat) : orbit l (w*k+x) = orbit l (v*k+y) := by
  obtain ⟨a, b, i, hi, he, _, hp⟩ := scan_sound h k
  obtain ⟨c, d, j, hj, heq, _, hq⟩ := scan_sound he k
  simp only [Bool.and_eq_true, beq_iff_eq] at heq
  rw [(hp (by omega)).1, (hq (by omega)).1, heq.1, heq.2]

theorem last (l x : Nat) : orbit (l+1) x = T (orbit l x) := by
  induction l generalizing x with
  | zero => rfl
  | succ l ih => exact ih (T x)

theorem sync (z : Nat) (hz : z % 2 = 1) :
    ∃ j k : Nat, j < 16 ∧ k ≤ 1 ∧
      orbit 6 (3^j*z-5) = orbit 6 (3^(j+k)*z-1) := by
  have residues : ∀ w : Fin 64, w.val % 2 = 1 → ∃ i : Fin 16,
      (3^i.val*w.val) % 64 = 21 ∨
      (3^i.val*w.val) % 64 = 53 ∨
      (3^i.val*w.val) % 64 = 57 := by decide +kernel
  obtain ⟨i, hi⟩ := residues ⟨z % 64, by omega⟩ (by simp; omega)
  simp only [Nat.mul_mod_mod] at hi
  by_cases h : (3^i.val*z) % 32 = 21
  · refine ⟨i.val, 0, i.isLt, by decide, ?_⟩
    let k := 3^i.val*z / 32
    have he : 3^i.val*z = 32*k+21 := by unfold k; omega
    rw [Nat.add_zero, he, last 5, last 5]
    exact congrArg T (pair (l:=5) (w:=32) (v:=32) (x:=16) (y:=20) (by decide +kernel) k)
  · refine ⟨i.val, 1, i.isLt, by decide, ?_⟩
    let k := 3^i.val*z / 64
    have he : 3^i.val*z = 64*k+57 := by unfold k; omega
    have he' : 3^(i.val+1)*z = 192*k+171 := by
      rw [Nat.pow_succ, Nat.mul_comm (3^i.val), Nat.mul_assoc, he]
      omega
    rw [he, he']
    exact pair (w:=64) (v:=192) (x:=52) (y:=170) (by decide +kernel) k

end Six


/-- At the first even departure after B odd ones, a single edit during
    that run suffices for meeting a start below half size six steps later. -/
theorem six_step_meeting (B u : Nat) (hB : 57 ≤ B) (hu : u % 2 = 1) :
    ∃ e y : Nat, e < B ∧ e ≤ (2*B+8)/3+16 ∧
      0 < 2^e*u-1 ∧ 2*(2^e*u-1) < 2^B*u-1 ∧
      Walk (2^B*u-1) y B 1 ∧
      orbit 6 y = orbit (e+6) (2^e*u-1) ∧
      Raw (2^B*u-1) (orbit (e+6) (2^e*u-1)) (B+6) 1 := by
  let A := (2*B+8)/3
  have hodd : (3^A*u)%2 = 1 := by
    rw [Nat.mul_mod, Nat.pow_mod, hu]
    simp
  obtain ⟨j, k, hj, hk, meet⟩ := Six.sync (3^A*u) hodd
  let a := j+A
  let e := a+k
  let s := 3*a-(2*B+6)
  let l := B+1-a
  have eq1 : B = s+(3*l+3) := by unfold s l a A; omega
  have eq2 : a = s+(2*l+4) := by unfold s l a A; omega
  have he : e < B := by unfold e a A; omega
  have he' : 1 ≤ e := by unfold e a A; omega
  have hv : 0 < u := by omega
  have p := Six.edit_run s l u hv
  rw [← eq1, ← eq2] at p
  have sync : orbit 6 (3^a*u-5) = orbit (e+6) (2^e*u-1) := by
    have after_run : ∀ i y, orbit (i+6) y = orbit 6 (orbit i y) := by
      intro i y
      induction i generalizing y with
      | zero => simp [orbit]
      | succ i ih => rw [Nat.succ_add]; exact ih (T y)
    rw [after_run e, Six.run e _ hv]
    unfold e a
    rw [Nat.add_right_comm j A k, Nat.pow_add 3 j A, Nat.pow_add 3 (j+k) A,
        Nat.mul_assoc, Nat.mul_assoc]
    exact meet
  refine ⟨e, 3^a*u-5, he, ?_, ?_, ?_, p, sync, ?_⟩
  · unfold e a A; omega
  · have h := Nat.mul_le_mul_right u (Nat.le_pow (a:=2) he')
    omega
  · have h := Nat.mul_le_mul_right u (Nat.pow_le_pow_right (n:=2) (by decide) he)
    rw [Nat.pow_succ, Nat.mul_comm (2^e), Nat.mul_assoc] at h
    have hpos := Nat.mul_pos (Nat.two_pow_pos e) hv
    omega
  · rw [← sync]
    exact (Six.after p 6).raw

#print axioms six_step_meeting

end RelaxedBridge
