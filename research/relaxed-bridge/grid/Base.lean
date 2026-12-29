import Table
/-! Soundness of the small-offset and entrance tests in Table.lean. -/
namespace CapThree
set_option autoImplicit false
set_option maxHeartbeats 1000000

theorem entrance_sound {hit : Hit} (h : entrance hit = true) :
    ∀ x, x < 64 → ∃ i, i < 200 ∧
      ∀ y, y < 243 → y%3 ≠ 0 → ∀ j, j < 20 → hit i j x y = true := by
  intro x hx
  unfold entrance at h
  have hi₁ := takeAll h hx
  obtain ⟨i,hi,ok⟩ := pick hi₁
  refine ⟨i,hi,?_⟩
  intro y hy hy3 j hj
  have step := takeAll ok hy
  simp [hy3] at step
  exact takeAll (f:=fun j => hit i j x y) step hj

private theorem common (m l h : Nat) (hm : 1 < m) :
    min (m^l) (m^h) ∣ m^l ∧ min (m^l) (m^h) ∣ m^h := by
  rcases Nat.le_total l h with he|he
  · rw [Nat.min_eq_left (Nat.pow_le_pow_right (by omega) he)]
    exact ⟨Nat.dvd_refl _, Nat.pow_dvd_pow _ he⟩
  · rw [Nat.min_eq_right (Nat.pow_le_pow_right (by omega) he)]
    exact ⟨Nat.pow_dvd_pow _ he, Nat.dvd_refl _⟩

private theorem congruences {x y a b c : Nat}
    (h : 2^(b+1)*y = 3^a*(2*x+1)+c) :
    (3^a*(2*(x%64)+1)+c) % min 128 (2^(b+1)) = 0 ∧
    (2^(b+1)*(y%243)) % min 243 (3^a) = c % min 243 (3^a) := by
  have hx : (2*(x%64)+1) % 128 = (2*x+1) % 128 := by omega
  let q := 2^(b+1)
  let p := 3^a
  change q*y = p*(2*x+1)+c at h
  have d : min 128 q ∣ 128 ∧ min 128 q ∣ q := common 2 7 (b+1) (by decide)
  have e : min 243 p ∣ 243 ∧ min 243 p ∣ p := common 3 5 a (by decide)
  constructor
  · have hx' : (2*(x%64)+1) % min 128 q = (2*x+1) % min 128 q := by
      rw [← Nat.mod_mod_of_dvd _ d.1, hx, Nat.mod_mod_of_dvd _ d.1]
    change (p*(2*(x%64)+1)+c) % min 128 q = 0
    rw [Nat.add_mod, Nat.mul_mod, hx', ← Nat.mul_mod, ← Nat.add_mod, ← h,
        ← Nat.mod_mod_of_dvd _ d.2, Nat.mod_eq_zero_of_dvd (Nat.dvd_mul_right _ _)]
    simp
  · change (q*(y%243)) % min 243 p = c % min 243 p
    rw [Nat.mul_mod, Nat.mod_mod_of_dvd _ e.1, ← Nat.mul_mod,h,
        ← Nat.mod_mod_of_dvd _ e.2, Nat.mul_add_mod_self_left, Nat.mod_mod_of_dvd _ e.2]

theorem small {hit : Hit} {x y a b c i j : Nat} (h : base hit = true)
    (hc : 0 < c) (hb : c ≤ 288) (he : 2^(b+1)*y = 3^a*(2*x+1)+c)
    (hi : i < 200) (hj : j < 180) (cell : Cell 20 20 i j (3^a) (2^(b+1)) c)
    (bit : hit i j (x%64) (y%243) = true) : Timed x y a b := by
  have ha : a < 9 := by
    have hp : 20*3^a ≤ 640*c := Nat.le_trans
      (Nat.mul_le_mul_right _ (edge_mono (dx:=20) (by decide) (Nat.zero_le _))) cell.1
    apply Nat.lt_of_not_ge
    intro bad
    have : 19683 ≤ 3^a := Nat.pow_le_pow_right (by decide : 0 < 3) bad
    omega
  have hb' : b < 12 := by
    have hq : 20*2^(b+1) ≤ 320*c := Nat.le_trans
      (Nat.mul_le_mul_right _ (edge_mono (dx:=20) (by decide) (Nat.zero_le _))) cell.2.2.1
    apply Nat.lt_of_not_ge
    intro bad
    have : 8192 ≤ 2^(b+1) := Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.succ_le_succ bad)
    omega
  unfold base at h
  have a₀ := takeAll h ha
  have b₀ := takeAll a₀ hb'
  have t := takeAll b₀ (show c-1 < 288 by omega)
  rw [Nat.sub_add_cancel hc,baseTriple,Bool.or_eq_true] at t
  rcases t with ok|fail
  · exact fits_sound ok (by omega)
  have ii := takeAll fail hi
  rw [if_pos (And.intro cell.1 cell.2.1)] at ii
  have jj := takeAll ii hj
  rw [if_pos cell.2.2] at jj
  obtain ⟨u,v⟩ := congruences he
  unfold baseCell at jj
  have xx := takeAll jj (Nat.mod_lt x (by decide : 0 < 64))
  simp [u] at xx
  have yy := takeAll xx (Nat.mod_lt y (by decide : 0 < 243))
  simp [v,bit] at yy

end CapThree
