import synchronous.Packing

/-! Counting dyadic lengths inside one fixed integer hyperplane.
No Diophantine approximation theorem is imported or claimed. -/
open Finset
namespace ScaleCount

def gap (x y : ℕ) := x-y + (y-x)

def OrderTwo (x : ℤ) (v : ℕ) := ∃ a : ℤ, x = 2^v * (2*a+1)

theorem OrderTwo.mul {x y : ℤ} {u v : ℕ}
    (hx : OrderTwo x u) (hy : OrderTwo y v) : OrderTwo (x*y) (u+v) := by
  obtain ⟨a,rfl⟩ := hx
  obtain ⟨b,rfl⟩ := hy
  exact ⟨2*a*b+a+b, by rw [pow_add]; ring⟩

theorem OrderTwo.divides {x : ℤ} {u v : ℕ} (h : OrderTwo x v) (hu : u ≤ v) :
    (2:ℤ)^u ∣ x := by
  obtain ⟨a,rfl⟩ := h
  exact dvd_mul_of_dvd_left (pow_dvd_pow 2 hu) _

theorem OrderTwo.exactly {x : ℤ} {v : ℕ} (h : OrderTwo x v) :
    ¬ (2:ℤ)^(v+1) ∣ x := by
  obtain ⟨a,rfl⟩ := h
  rintro ⟨b,hb⟩
  rw [pow_succ,mul_assoc] at hb
  have h' := mul_left_cancel₀ (by positivity : (2:ℤ)^v ≠ 0) hb
  omega

theorem tie {d : ℕ} (s : Finset (Fin d)) (hs : s.Nonempty)
    (z : Fin d → ℤ) (e : Fin d → ℕ)
    (h : ∀ i ∈ s, OrderTwo (z i) (e i)) (hz : ∑ i ∈ s, z i = 0) :
    ∃ i ∈ s, ∃ j ∈ s, i ≠ j ∧ e i = e j := by
  obtain ⟨i,hi,small⟩ := exists_min_image s e hs
  by_contra! bad
  have rest : (2:ℤ)^(e i+1) ∣ ∑ j ∈ s.erase i, z j := by
    apply Finset.dvd_sum
    intro j hj
    obtain ⟨ne,hj'⟩ := mem_erase.mp hj
    exact (h j hj').divides (by
      have := small j hj'
      have := bad i hi j hj' (Ne.symm ne)
      omega)
  apply (h i hi).exactly
  have neg : z i = -(∑ j ∈ s.erase i, z j) := by
    rw [← add_sum_erase _ _ hi] at hz
    omega
  rw [neg]
  exact dvd_neg.mpr rest

/-- The fixed equation is summed over its nonzero coefficients.
The gap hypotheses are on the changed coordinates, including the sum. -/
theorem hyperplane {d : ℕ}
    (s : Finset (Fin d)) (hs : s.Nonempty)
    (a : Fin d → ℤ) (w : Fin d → ℕ)
    (ha : ∀ i ∈ s, OrderTwo (a i) (w i))
    (J : Finset ℕ) (X : ℕ → Fin d → ℤ) (v : ℕ → Fin d → ℕ)
    (hX : ∀ j ∈ J, ∀ i ∈ s, OrderTwo (X j i) (v j i))
    (hz : ∀ j ∈ J, ∑ i ∈ s, a i * X j i = 0)
    (D b : ℕ) (pos : 0 < b) (hb : 5*D < 2^b)
    (sep : ∀ j ∈ J, ∀ i ∈ s, ∀ l ∈ s, i ≠ l →
      2^j ≤ D * gap (v j i) (v j l) ∧ gap (v j i) (v j l) ≤ 5*2^j) :
    J.card ≤ s.card * s.card * b := by
  have pairs (j : ℕ) (hj : j ∈ J) : ∃ p ∈ s ×ˢ s,
      2^j ≤ D * gap (w p.1) (w p.2) ∧ gap (w p.1) (w p.2) ≤ 5*2^j := by
    obtain ⟨i,hi,l,hl,ne,eq⟩ := tie s hs (fun i => a i * X j i)
      (fun i => w i + v j i) (fun i hi => (ha i hi).mul (hX j hj i hi)) (hz j hj)
    have e : gap (w i) (w l) = gap (v j i) (v j l) := by
      simp only [gap]
      omega
    refine ⟨(i,l),mem_product.mpr ⟨hi,hl⟩,?_⟩
    simp only [e]
    exact sep j hj i hi l hl ne
  haveI : Nonempty (Fin d × Fin d) := by
    obtain ⟨i,_⟩ := hs
    exact ⟨(i,i)⟩
  choose! P hP hR using pairs
  have close (j k : ℕ) (hj : j ∈ J) (hk : k ∈ J) (e : P j = P k) : k < j+b := by
    by_contra! far
    have lo := (hR k hk).1
    have up := (hR j hj).2
    rw [e] at up
    have : 2^(j+b) < 2^(j+b) := calc
      _ ≤ 2^k := Nat.pow_le_pow_right (by decide) far
      _ ≤ _ := lo
      _ ≤ D * (5*2^j) := Nat.mul_le_mul_left D up
      _ = (5*D)*2^j := by ring
      _ < 2^b * 2^j := Nat.mul_lt_mul_of_pos_right hb (by positivity)
      _ = _ := by rw [← pow_add, Nat.add_comm b j]
    omega
  have bound : J.card ≤ ((s ×ˢ s) ×ˢ range b).card := by
    apply card_le_card_of_injOn (fun j => (P j,j%b))
    · intro j hj
      exact mem_product.mpr ⟨hP j hj,mem_range.mpr (Nat.mod_lt _ pos)⟩
    intro j hj k hk eq
    obtain ⟨ep,em⟩ := Prod.mk.inj eq
    have h1 := close j k hj hk ep
    have h2 := close k j hk hj ep.symm
    have jdiv := Nat.mod_add_div j b
    have kdiv := Nat.mod_add_div k b
    rcases lt_trichotomy (j/b) (k/b) with h|h|h
    · have u := Nat.mul_le_mul_left b h
      rw [Nat.mul_succ] at u
      omega
    · rw [h] at jdiv
      omega
    · have u := Nat.mul_le_mul_left b h
      rw [Nat.mul_succ] at u
      omega
  simpa only [card_product,card_range] using bound

#print axioms hyperplane
end ScaleCount
