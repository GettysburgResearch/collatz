import Wiener
import Mathlib.Data.Nat.ModEq

/-!
Finite collision identities used in REACH.md.
Words are indexed by their unique input residues. Output values in
this file are numerators, with denominator 2^k understood.
-/

namespace DyadicReach

open TerminalWiener Finset

theorem cancel_three {a b k r : ℕ}
    (h : 3^r * a ≡ 3^r * b [MOD 2^k]) : a ≡ b [MOD 2^k] :=
  Nat.ModEq.cancel_left_of_coprime ((show Nat.Coprime 2 3 by decide).pow k r) h

theorem residue_inj {a b k r z : ℕ} (ha : a < 2^k) (hb : b < 2^k)
    (h : z + 3^r * a ≡ z + 3^r * b [MOD 2^k]) : a = b := by
  have h' := cancel_three (Nat.ModEq.add_left_cancel' z h)
  rwa [Nat.ModEq, Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at h'

theorem residue_exists (k r z : ℕ) : ∃ w < 2^k, 2^k ∣ z + 3^r * w := by
  let f : Fin (2^k) → Fin (2^k) := fun a =>
    ⟨(z+3^r*a.val) % 2^k, Nat.mod_lt _ (by positivity)⟩
  have hf : Function.Injective f :=
    fun a b h => Fin.ext (residue_inj (r := r) (z := z) a.isLt b.isLt
                                              (congrArg Fin.val h))
  obtain ⟨w, hw⟩ := Finite.surjective_of_injective hf ⟨0, by positivity⟩
  exact ⟨w, w.isLt, Nat.dvd_of_mod_eq_zero (congrArg Fin.val hw)⟩

theorem mod_lift (k x : ℕ) :
    Q k (x % 2^k) = Q k x ∧ C k (x % 2^k) = C k x := by
  obtain ⟨hq,hx⟩ := TerminalWiener.lift k (x % 2^k) (x / 2^k)
  rw [Nat.mod_add_div] at hq hx
  have hm := affine k (x % 2^k)
  have ht := affine k x
  rw [hx, mul_add, hm, hq] at ht
  have hx' : 3^Q k x*x =
             3^Q k x*(x%2^k)+2^k*(3^Q k x*(x/2^k)) := by
    calc
      _ = 3^Q k x * (x%2^k+2^k*(x/2^k)) := by rw [Nat.mod_add_div]
      _ = _ := by ring
  rw [← hq, hx'] at ht
  exact ⟨hq.symm, by omega⟩

def out (k v r a : ℕ) := 3^r*v+C k a

def outputs (k v r : ℕ) :=
  ((range (2^k)).filter (fun a => Q k a = r)).image (out k v r)

theorem full_out {k v r a : ℕ} (h : Q k a = r) :
    out k v r a ∈ outputs k v r := by
  obtain ⟨hq,hc⟩ := mod_lift k a
  apply Finset.mem_image.mpr
  exact ⟨a%2^k, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr
        (Nat.mod_lt _ (by positivity)),hq.trans h⟩, by rw [out, out, hc]⟩

theorem decode {k v r z u : ℕ} (hz : z ∈ outputs k v r)
    (hu : 2^k ∣ z + 3^r * u) :
    Q k (v+u) = r ∧ out k v r (v+u) = z := by
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hz
  obtain ⟨_,hQ⟩ := Finset.mem_filter.mp ha
  have hdiv : 2^k ∣ C k a + 3^r * a := by
    rw [add_comm, ← hQ, ← affine]
    exact dvd_mul_right _ _
  have hd : 2^k ∣ C k a + 3^r * (v+u) := by
    rwa [show C k a + 3^r * (v+u) = out k v r a + 3^r*u by unfold out; ring]
  have hmod := cancel_three
    (Nat.ModEq.add_left_cancel' _ (hd.modEq_zero_nat.trans hdiv.zero_modEq_nat))
  obtain ⟨hq,hc⟩ := mod_lift k (v+u)
  rw [show (v+u)%2^k = a%2^k from hmod, (mod_lift k a).1] at hq
  rw [show (v+u)%2^k = a%2^k from hmod, (mod_lift k a).2] at hc
  exact ⟨hq.symm.trans hQ, by rw [out, out, hc]⟩

def arm (v s w : ℕ) := v + 3^s * w

def Collide (k v u r s w : ℕ) :=
  Q k (arm v s w) = r ∧ Q k (arm u r w) = s ∧ X k (arm v s w) = X k (arm u r w)

instance (k v u r s w : ℕ) : Decidable (Collide k v u r s w) := by
  unfold Collide
  infer_instance

def events (k v u r s : ℕ) :=
  (range (2^k)).filter (Collide k v u r s)

theorem common_lift {k v r s w : ℕ} (h : Q k (arm v s w) = r) :
    2^k * X k (arm v s w) = out k v r (arm v s w) + 3^(r+s)*w := by
  rw [affine, h, pow_add, out, arm]
  ring

theorem common_decode {k v u r s z w : ℕ}
    (hz : z ∈ outputs k v r ∩ outputs k u s)
    (hw : 2^k ∣ z + 3^(r+s)*w) :
    Collide k v u r s w ∧ out k v r (arm v s w) = z := by
  obtain ⟨hv,hu⟩ := Finset.mem_inter.mp hz
  obtain ⟨hr,hzv⟩ := decode (u := 3^s*w) hv (by rwa [← mul_assoc, ← pow_add])
  obtain ⟨hs,hzu⟩ := decode (u := 3^r*w) hu (by rwa [← mul_assoc, ← pow_add, add_comm s r])
  change Q k (arm v s w) = r at hr
  change Q k (arm u r w) = s at hs
  refine ⟨⟨hr,hs, Nat.mul_left_cancel (n := 2^k) (by positivity) ?_⟩, hzv⟩
  rw [common_lift hr, common_lift hs, add_comm s r, arm, arm, hzv, hzu]

/-- Exact cardinality before the real window and reduced denominator filters. -/
theorem overlap (k v u r s : ℕ) :
    (events k v u r s).card = (outputs k v r ∩ outputs k u s).card := by
  apply Finset.card_bij (fun w _ => out k v r (arm v s w))
  · intro w hw
    obtain ⟨ha,hb,hx⟩ := (Finset.mem_filter.mp hw).2
    have he : out k v r (arm v s w) = out k u s (arm u r w) := by
      apply Nat.add_right_cancel (m := 3^(r+s)*w)
      rw [← common_lift ha, hx, common_lift hb, add_comm s r]
    exact Finset.mem_inter.mpr ⟨full_out ha,he.symm ▸ full_out hb⟩
  · intro a ha b hb he
    obtain ⟨ha',qa,_⟩ := Finset.mem_filter.mp ha
    obtain ⟨hb',qb,_⟩ := Finset.mem_filter.mp hb
    have h1 := common_lift qa
    rw [he] at h1
    exact residue_inj (r := r+s) (z := out k v r (arm v s b))
      (Finset.mem_range.mp ha') (Finset.mem_range.mp hb')
      (by rw [← h1, ← common_lift qb]; simp [Nat.ModEq])
  · intro z hz
    obtain ⟨w, hw, hd⟩ := residue_exists k (r+s) z
    obtain ⟨hm,he⟩ := common_decode hz hd
    exact ⟨w, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hw,hm⟩,he⟩


theorem same_tape {l x y : ℕ}
    (h : ∀ i ≤ l, Q i x = Q i y) :
    C l x = C l y := by
  induction l generalizing x y with
  | zero => simp [C]
  | succ l ih =>
    have he := h 1 (by omega)
    simp [Q] at he
    have htail : ∀ i ≤ l, Q i (T x) = Q i (T y) := by
      intro i hi
      have h' := h (i+1) (by omega)
      rw [Q,Q,he] at h'
      exact Nat.add_left_cancel h'
    rw [C,C, he, htail l le_rfl, ih htail]

theorem agreement {m l x y r s : ℕ}
    (h : ∀ i ≤ l, s + Q (m+i) x = r + Q (m+i) y) :
    Q l (X m x) = Q l (X m y) ∧
    C (m+l) x + 3^Q l (X m x)*C m y =
      C (m+l) y + 3^Q l (X m x)*C m x := by
  have ht : ∀ i ≤ l, Q i (X m x) = Q i (X m y) := by
    intro i hi
    have he := h i hi
    rw [(concatenate m i x).1, (concatenate m i y).1] at he
    have h0 := h 0 (by omega)
    rw [add_zero] at h0
    omega
  exact ⟨ht l le_rfl, by rw [(concatenate m l x).2, (concatenate m l y).2,
                           ← ht l le_rfl, same_tape ht]; ring⟩

theorem partial_lift {n v r s w b : ℕ}
    (h : Q n (arm v s w) + b = r) :
    (2:ℤ)^n * 3^b * X n (arm v s w) =
      3^r * (v:ℤ) + 3^b * C n (arm v s w) + 3^(r+s) * w := by
  have h' : 2^n * 3^b * X n (arm v s w) =
      3^r * v + 3^b * C n (arm v s w) + 3^(r+s) * w := by
    rw [mul_comm (2^n), mul_assoc, affine, ← h, pow_add, pow_add, arm]
    ring
  exact_mod_cast h'

/-- Integer version of the contracted intercept calculation in REACH (5). -/
theorem gap_identity {m l v u r s w b : ℕ}
    (h : ∀ i ≤ l, s + Q (m+i) (arm v s w) = r + Q (m+i) (arm u r w))
    (hx : Q (m+l) (arm v s w) + b = r) :
    (2:ℤ)^(m+l) * 3^b *
      (X (m+l) (arm v s w) - (X (m+l) (arm u r w) : ℤ)) =
      3^r * (v:ℤ) - 3^s * (u:ℤ) + 3^(b+Q l (X m (arm v s w))) *
        (C m (arm v s w) - (C m (arm u r w) : ℤ)) := by
  have hy : Q (m+l) (arm u r w) + b = s := by
    have := h l le_rfl
    omega
  have hc := (agreement h).2
  have hc' : (C (m+l) (arm v s w) : ℤ) - C (m+l) (arm u r w) =
      3^Q l (X m (arm v s w)) * (C m (arm v s w) - (C m (arm u r w) : ℤ)) := by
    rw [mul_sub, sub_eq_sub_iff_add_eq_add]
    rw [add_comm (C (m+l) (arm u r w))] at hc
    exact_mod_cast hc
  rw [mul_sub, partial_lift hx, partial_lift hy, add_comm s r, pow_add (3:ℤ) b,
      mul_assoc ((3:ℤ)^b), ← hc']
  ring

/-- The scaled ideal difference Δ cannot be active after a long equal-grade stretch.
All error hypotheses here are deterministic.  Δ is in numerator units. -/
theorem active_forces_gap {m l v u r s w b : ℕ} {Δ : ℝ}
    (hx : Q (m+l) (arm v s w) + b = r)
    (approximation : |3^r * (v:ℝ) - 3^s * (u:ℝ) - Δ| < 2^(m+l) * 3^b / 100)
    (contraction : |3^(b+Q l (X m (arm v s w))) *
       (C m (arm v s w) - (C m (arm u r w) : ℝ))| < 2^(m+l) * 3^b / 100)
    (active : ∀ d : ℤ, (2:ℝ)^(m+l) * 3^b / 10 ≤ |2^(m+l) * 3^b * (d:ℝ) - Δ|) :
    ∃ i ≤ l, s + Q (m+i) (arm v s w) ≠ r + Q (m+i) (arm u r w) := by
  by_contra! hh
  let d : ℤ := X (m+l) (arm v s w) - (X (m+l) (arm u r w) : ℤ)
  have hd : (2:ℝ)^(m+l) * 3^b * (d:ℝ) =
      3^r * (v:ℝ) - 3^s * (u:ℝ) + 3^(b+Q l (X m (arm v s w))) *
        (C m (arm v s w) - (C m (arm u r w) : ℝ)) := by
    have he := congrArg (fun z : ℤ => (z:ℝ)) (gap_identity hh hx)
    dsimp [d] at *
    push_cast at *
    exact he
  have ha := active d
  rw [hd, add_sub_right_comm] at ha
  refine absurd ha (not_le_of_gt ?_)
  apply lt_of_le_of_lt (abs_add_le _ _)
  linarith [show (0:ℝ) < 2^(m+l) * 3^b by positivity]

end DyadicReach
