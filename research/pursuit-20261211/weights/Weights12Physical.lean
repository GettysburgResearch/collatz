import Std

/-!
Finite arithmetic for PHYSICAL.md, section 5.

Orbit x y q a records q steps through states above one and a halvings.
The equations are enough. No assumptions on exact valuations are needed.
For a closed orbit its multiplier is less than one and no positive power
agrees with any power of 3/4. A normalized starting point on such an orbit
can coincide with each prescribed 3/4 progression at most once.
-/

namespace Weights12Physical

inductive Orbit : Nat → Nat → Nat → Nat → Prop where
  | refl (x : Nat) : Orbit x x 0 0
  | step {x u y b q a : Nat} (state : 1 < x)
      (edge : 2 ^ b * u = 3 * x + 1) (rest : Orbit u y q a) :
      Orbit x y (q + 1) (b + a)

theorem bounds {x y q a : Nat} (h : Orbit x y q a) :
    3^q * x ≤ 2^a * y ∧ 2^a * y ≤ 4^q * x ∧
    (0 < q → 3^q * x < 2^a * y ∧ 2^a * y < 4^q * x) := by
  induction h with
  | refl x => simp
  | @step x u y b q a hx edge _ ih =>
    have low : 3^(q+1) * x < 2^(b+a) * y := by
      calc
        _ = 3^q * (3*x) := by rw [Nat.pow_succ, Nat.mul_assoc]
        _ < 3^q * (2^b * u) :=
          Nat.mul_lt_mul_of_pos_left (by omega) (Nat.pow_pos (by decide))
        _ = 2^b * (3^q * u) := by ac_rfl
        _ ≤ 2^b * (2^a * y) := Nat.mul_le_mul_left _ ih.1
        _ = _ := by rw [Nat.pow_add, Nat.mul_assoc]
    have high : 2^(b+a) * y < 4^(q+1) * x := by
      calc
        _ = 2^b * (2^a * y) := by rw [Nat.pow_add, Nat.mul_assoc]
        _ ≤ 2^b * (4^q * u) := Nat.mul_le_mul_left _ ih.2.1
        _ = 4^q * (2^b * u) := by ac_rfl
        _ < 4^q * (4*x) :=
          Nat.mul_lt_mul_of_pos_left (by omega) (Nat.pow_pos (by decide))
        _ = _ := by rw [Nat.pow_succ, Nat.mul_assoc]
    exact ⟨Nat.le_of_lt low, Nat.le_of_lt high, fun _ => ⟨low, high⟩⟩

theorem closed_bounds {x q a : Nat} (h : Orbit x x q a) (pos : 0 < q) :
    3^q < 2^a ∧ a < 2*q := by
  obtain ⟨low, high⟩ := (bounds h).2.2 pos
  have h4 : 2^a < 4^q := Nat.lt_of_mul_lt_mul_right high
  have h2 : 2^a < 2^(2*q) := by rw [Nat.pow_mul]; exact h4
  exact ⟨Nat.lt_of_mul_lt_mul_right low, (Nat.pow_lt_pow_iff_right (by decide)).mp h2⟩

theorem three_odd (n : Nat) : (3^n) % 2 = 1 := by
  rw [Nat.pow_mod]
  simp

theorem no_extra_two {u v i j : Nat} (hi : i < j) :
    3^u * 2^i ≠ 3^v * 2^j := by
  intro h
  obtain ⟨k, hk⟩ : ∃ k, j = k+1+i := ⟨j-(i+1), by omega⟩
  rw [hk, Nat.pow_add, ← Nat.mul_assoc] at h
  have e := Nat.eq_of_mul_eq_mul_right (Nat.pow_pos (by decide)) h
  rw [Nat.pow_succ, ← Nat.mul_assoc] at e
  have odd := three_odd u
  omega

theorem unique_powers {u v i j : Nat} (eq : 3^u * 2^i = 3^v * 2^j) :
    u = v ∧ i = j := by
  have ij : i = j := by
    have h₁ : ¬ i < j := fun h => no_extra_two h eq
    have h₂ : ¬ j < i := fun h => no_extra_two h eq.symm
    omega
  subst j
  have uv := Nat.eq_of_mul_eq_mul_right (Nat.pow_pos (by decide)) eq
  have h₁ : ¬ u < v := fun h =>
    Nat.ne_of_lt (Nat.pow_lt_pow_right (a := 3) (by decide) h) uv
  have h₂ : ¬ v < u := fun h =>
    Nat.ne_of_lt (Nat.pow_lt_pow_right (a := 3) (by decide) h) uv.symm
  exact ⟨by omega, rfl⟩

theorem no_resonance {x q a : Nat} (h : Orbit x x q a) (pos : 0 < q)
    (n j : Nat) (hn : 0 < n) :
    (3^q)^n * 4^j ≠ 3^j * (2^a)^n := by
  intro eq
  change (3^q)^n * (2^2)^j = _ at eq
  simp only [← Nat.pow_mul] at eq
  obtain ⟨hj, he⟩ := unique_powers eq
  have small := Nat.mul_lt_mul_of_pos_right (closed_bounds h pos).2 hn
  rw [Nat.mul_assoc, hj] at small
  omega

/-- Cleared equality of V times the nth lap multiplier and R times (3/4)^j,
where the rational ratio V/R is X/Y. -/
def Match (q a X Y n j : Nat) : Prop :=
  X * (3^(q*n) * 2^(2*j)) = Y * (3^j * 2^(a*n))

theorem match_unique {q a X Y n j m i : Nat} (small : a < 2*q) (hx : 0 < X)
    (first : Match q a X Y n j) (second : Match q a X Y m i) :
    n = m ∧ j = i := by
  unfold Match at first second
  have eq :
      X * (3^(q*n+i) * 2^(2*j+a*m)) =
      X * (3^(q*m+j) * 2^(2*i+a*n)) := by
    simp only [Nat.pow_add]
    calc
      _ = X * (3^(q*n) * 2^(2*j)) * (3^i * 2^(a*m)) := by ac_rfl
      _ = Y * (3^j * 2^(a*n)) * (3^i * 2^(a*m)) := by rw [first]
      _ = Y * (3^i * 2^(a*m)) * (3^j * 2^(a*n)) := by ac_rfl
      _ = X * (3^(q*m) * 2^(2*i)) * (3^j * 2^(a*n)) := by rw [second]
      _ = _ := by ac_rfl
  obtain ⟨e₁, e₂⟩ := unique_powers (Nat.eq_of_mul_eq_mul_left hx eq)
  have main : (2*q-a)*n = (2*q-a)*m := by
    rw [Nat.sub_mul, Nat.sub_mul, Nat.mul_assoc, Nat.mul_assoc]
    omega
  have same := Nat.eq_of_mul_eq_mul_left (Nat.sub_pos_of_lt small) main
  subst m
  exact ⟨rfl, by omega⟩

def Covers (q a : Nat) (r : Nat × Nat) (n : Nat) : Prop :=
  0 < r.1 ∧ ∃ j, Match q a r.1 r.2 n j

theorem cover_count {q a : Nat} (small : a < 2*q)
    (rs : List (Nat × Nat)) (ns : List Nat) (distinct : ns.Nodup)
    (cover : ∀ n ∈ ns, ∃ r ∈ rs, Covers q a r n) :
    ns.length ≤ rs.length := by
  induction rs generalizing ns with
  | nil =>
    cases ns with
    | nil => simp
    | cons n ns => obtain ⟨r, hr, _⟩ := cover n (by simp); simp at hr
  | cons r rs ih =>
    by_cases used : ∃ n ∈ ns, Covers q a r n
    · obtain ⟨n, hn, hx, j, first⟩ := used
      have rest : ∀ m ∈ ns.erase n, ∃ t ∈ rs, Covers q a t m := by
        intro m hm
        obtain ⟨t, ht, ct⟩ := cover m (List.mem_of_mem_erase hm)
        rcases List.mem_cons.mp ht with htr | htrs
        · subst t
          obtain ⟨_, i, second⟩ := ct
          have eq := (match_unique small hx first second).1
          subst m
          exact False.elim (distinct.not_mem_erase hm)
        · exact ⟨t, htrs, ct⟩
      have smaller := ih (ns.erase n) (distinct.erase n) rest
      rw [List.length_erase_of_mem hn] at smaller
      simp only [List.length_cons]
      omega
    · have rest : ∀ n ∈ ns, ∃ t ∈ rs, Covers q a t n := by
        intro n hn
        obtain ⟨t, ht, ct⟩ := cover n hn
        rcases List.mem_cons.mp ht with htr | htrs
        · subst t
          exact False.elim (used ⟨n, hn, ct⟩)
        · exact ⟨t, htrs, ct⟩
      have same := ih ns distinct rest
      simp only [List.length_cons]
      omega

theorem missed_lap {x q a : Nat} (h : Orbit x x q a) (pos : 0 < q)
    (rs : List (Nat × Nat)) :
    ∃ n ≤ rs.length, ∀ r ∈ rs, ¬ Covers q a r n := by
  by_cases cov : ∀ n ∈ List.range (rs.length + 1), ∃ r ∈ rs, Covers q a r n
  · have bad := cover_count (closed_bounds h pos).2 rs _ List.nodup_range cov
    simp at bad
    omega
  · simp only [List.mem_range] at cov
    apply Classical.byContradiction
    intro denied
    apply cov
    intro n hn
    apply Classical.byContradiction
    intro missing
    apply denied
    exact ⟨n, by omega, fun r hr hc => missing ⟨r, hr, hc⟩⟩

#print axioms bounds
#print axioms closed_bounds
#print axioms unique_powers
#print axioms no_resonance
#print axioms match_unique
#print axioms cover_count
#print axioms missed_lap

end Weights12Physical
