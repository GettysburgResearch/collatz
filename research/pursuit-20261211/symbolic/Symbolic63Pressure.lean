import Climb

/-!
Finite arithmetic in Symbolic63Pressure.md. A start n denotes n/3^(odds w).
The list w is in forward time order. Primitive records parity and positive
numerators with exact denominator at every departure. Each odd letter
removes a factor of three, until the word ends at the first integer.
-/

namespace Symbolic63.Pressure
open Climb

theorem odds_append (u v : List Bool) : odds (u ++ v) = odds u + odds v := by
  induction u with
  | nil => simp [odds]
  | cons b u ih => rw [List.cons_append, odds, odds, ih]; omega

theorem carry_append (u v : List Bool) :
    carry (u ++ v) = 3^(odds v)*carry u + 2^u.length*carry v := by
  induction u with
  | nil => simp [carry]
  | cons b u ih =>
    rw [List.cons_append,carry,carry,ih,List.length_cons,odds_append,
      Nat.pow_add,Nat.pow_succ,Nat.mul_add]
    cases b
    · simp only [Bool.false_eq_true,ite_false,Nat.zero_add]; ac_rfl
    · simp only [ite_true,Nat.mul_add]; ac_rfl

private theorem odd3 (k : Nat) : 3^k % 2 = 1 := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

/-- The carry is an injective integer code on a single length and weight. -/
theorem carry_injective {u v : List Bool} (hl : u.length = v.length)
    (ho : odds u = odds v) (hc : carry u = carry v) : u = v := by
  induction u generalizing v with
  | nil => symm; exact List.eq_nil_of_length_eq_zero hl.symm
  | cons b u ih =>
    cases v with
    | nil => simp at hl
    | cons d v =>
      have hb := odd3 (odds u)
      have hd := odd3 (odds v)
      simp only [List.length_cons,Nat.succ.injEq] at hl
      cases b <;> cases d <;> simp [odds,carry] at ho hc ⊢
      · exact ih hl ho (by omega)
      · omega
      · omega
      · rw [ho] at hc
        exact ih hl ho (by omega)

/-- An exact positive path with no loss of primitivity. The numerator is
    odd or even as prescribed; the denominator before a step is 3^odds. -/
def Primitive : List Bool → Nat → Nat → Prop
  | [], n, y => n = y ∧ 0 < n
  | b :: w, n, y =>
      0 < odds (b::w) ∧ 0 < n ∧ n%3 ≠ 0 ∧
      n%2 = (if b then 1 else 0) ∧
      ∃ n', 2*n' = n + (if b then 3^odds w else 0) ∧ Primitive w n' y

private theorem primitive_aux (w : List Bool) (n y : Nat) (hn : 0 < n)
    (hy : y%3 ≠ 2)
    (he : n + carry (w ++ [true]) = 2^((w ++ [true]).length)*y) :
    Primitive (w ++ [true]) n y := by
  have hp : n%3 ≠ 0 := by
    rw [carry_append,List.length_append] at he
    simp only [List.length_cons,List.length_nil,Nat.zero_add,odds,carry,
      ite_true,Nat.pow_zero,Nat.mul_zero,Nat.add_zero,Nat.mul_one,
      Nat.pow_succ] at he
    have hm : 2^w.length % 3 ≠ 0 := by
      generalize w.length = l
      induction l with
      | zero => decide
      | succ l ih => rw [Nat.pow_succ]; omega
    have hm' := Nat.mul_mod (2^w.length) (2*y) 3
    rw [← Nat.mul_assoc] at hm'
    have hw : 2^w.length%3=1 ∨ 2^w.length%3=2 := by omega
    have hy' : (2*y)%3=0 ∨ (2*y)%3=2 := by omega
    rcases hw with hw|hw <;> rcases hy' with hz|hz <;> rw [hw,hz] at hm' <;> omega
  induction w generalizing n with
  | nil =>
    change n + 1 = 2*y at he
    refine ⟨by decide,hn,hp,by simp; omega,y,?_,rfl,?_⟩
    · change 2*y = n + 1; omega
    · omega
  | cons b w ih =>
    let v := w ++ [true]
    have h3 := odd3 (odds v)
    have hv : 0 < odds v := by
      unfold v
      rw [odds_append]
      simp [odds]
    change n + ((if b then 3^odds v else 0) + 2*carry v) = 2^(v.length+1)*y at he
    rw [Nat.pow_succ,Nat.mul_right_comm] at he
    have heven : (n + (if b then 3^odds v else 0))%2 = 0 := by omega
    let m := (n + (if b then 3^odds v else 0))/2
    have hm : 2*m = n + (if b then 3^odds v else 0) := by unfold m; omega
    refine ⟨?_,hn,hp,?_,m,hm,ih m (by omega) (by change m + carry v = 2^v.length*y; omega) ?_⟩
    · change 0 < odds v + (if b then 1 else 0); omega
    · cases b <;> simp at heven ⊢ <;> omega
    · have h3v : 3^odds v % 3 = 0 := by
        obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hv
        rw [hk,Nat.add_comm,Nat.pow_succ]; omega
      cases b <;> simp at hm <;> omega

theorem primitive {w : List Bool} {n y : Nat} (hn : 0 < n) (hy : y%3 ≠ 2)
    (he : n + carry (w ++ [true]) = 2^((w ++ [true]).length)*y) :
    Primitive (w ++ [true]) n y := primitive_aux w n y hn hy he

/-- Strip membership for n/3^(odds w) in (0,1). -/
def Strip (w : List Bool) (y : Nat) : Prop :=
  ∃ n : Nat, 0 < n ∧ n < 3^odds w ∧ n + carry w = 2^w.length*y

/-- Fix a prefix, an integer endpoint and the suffix length and weight.
    If the prefix is long enough, at most one suffix can hit this strip. -/
theorem suffix_unique (v z z' : List Bool) (y : Nat)
    (hl : z.length = z'.length) (ho : odds z = odds z')
    (hd : 3^odds (v ++ z) ≤ 2^v.length)
    (hx : Strip (v ++ z) y) (hx' : Strip (v ++ z') y) : z = z' := by
  obtain ⟨n,hn,hb,he⟩ := hx
  obtain ⟨n',hn',hb',he'⟩ := hx'
  rw [List.length_append,carry_append,hl,ho] at he
  rw [List.length_append,carry_append] at he'
  rw [odds_append,ho] at hd hb
  rw [odds_append] at hb'
  apply carry_injective hl ho
  by_cases h : carry z < carry z'
  · have := Nat.mul_le_mul_left (2^v.length) h
    rw [Nat.mul_succ] at this
    omega
  · by_cases h' : carry z' < carry z
    · have := Nat.mul_le_mul_left (2^v.length) h'
      rw [Nat.mul_succ] at this
      omega
    · omega

/-- A prefix, a bulk word, a run of zeroes, and the final odd departure. -/
def pack (u t : List Bool) (m : Nat) :=
  ((u ++ t) ++ List.replicate m false) ++ [true]

theorem pack_length (u t : List Bool) (m : Nat) :
    (pack u t m).length = u.length + t.length + m + 1 := by
  simp [pack,Nat.add_assoc]

private theorem zeroes (m : Nat) :
    odds (List.replicate m false) = 0 ∧ carry (List.replicate m false) = 0 := by
  induction m with
  | zero => decide
  | succ m ih => simp [List.replicate_succ,odds,carry,ih]

theorem pack_odds (u t : List Bool) (m : Nat) :
    odds (pack u t m) = odds u + odds t + 1 := by
  simp [pack,Nat.add_assoc,odds_append,zeroes,odds]

theorem pack_carry (u t : List Bool) (m : Nat) :
    carry (pack u t m) = 3^(odds t+1)*carry u + (3*2^u.length)*carry t +
      2^(u.length+t.length+m) := by
  simp [pack,odds_append,Nat.pow_add,carry_append,zeroes,odds,carry,Nat.pow_succ,Nat.mul_add]
  ac_rfl

/-- One pair of conditions on the prefix which works for every bulk word
    of length N, weight h, and correction carry t / 3^h ≤ B. -/
def Fits (u : List Bool) (N h m y B : Nat) : Prop :=
  let e := u.length + N + m
  let k := odds u + h + 1
  let a := 3^(h+1)*carry u + 2^e
  3^k + 8*(a + (3*2^u.length)*(B*3^h)) < 8*(2^(e+1)*y) ∧
  8*(2^(e+1)*y) < 3*3^k + 8*a

/-- Every admissible bulk word gives a reduced denominator and a start
    in the smaller strip (1/8,3/8) with the prescribed first integer y. -/
theorem fixed_endpoint {u t : List Bool} {m y B : Nat} (hy : y%3 ≠ 2)
    (ht : carry t ≤ B*3^odds t) (hu : Fits u t.length (odds t) m y B) :
    ∃ n, n + carry (pack u t m) = 2^(pack u t m).length*y ∧
      3^(odds (pack u t m)) < 8*n ∧ 8*n < 3*3^(odds (pack u t m)) ∧
      Primitive (pack u t m) n y := by
  let w := pack u t m
  let n := 2^w.length*y - carry w
  have he : n + carry w = 2^w.length*y ∧
      3^(odds w) < 8*n ∧ 8*n < 3*3^(odds w) := by
    unfold n w
    rw [pack_length,pack_odds,pack_carry]
    have hv := Nat.mul_le_mul_left (3*2^u.length) ht
    dsimp only [Fits] at hu
    omega
  exact ⟨n,he.1,he.2.1,he.2.2,primitive (by omega) hy he.1⟩

/-- Distinct bulk words generate distinct starts. -/
theorem fixed_endpoint_injective {u t v : List Bool} {m y n : Nat}
    (hl : t.length = v.length) (ho : odds t = odds v)
    (he : n + carry (pack u t m) = 2^(pack u t m).length*y)
    (he' : n + carry (pack u v m) = 2^(pack u v m).length*y) :
    t = v := by
  have hh : (pack u t m).length = (pack u v m).length := by
    simp [pack_length,hl]
  have hg : odds (pack u t m) = odds (pack u v m) := by
    simp [pack_odds,ho]
  rw [hh] at he
  have h := carry_injective hh hg (by omega)
  exact List.append_cancel_left (List.append_cancel_right (List.append_cancel_right h))

/-- Compare the real scales 2^length / 3^odds by cross multiplication. -/
def Below (u v : List Bool) :=
  2^u.length * 3^odds v ≤ 2^v.length * 3^odds u

theorem Below.trans {u v w : List Bool} (h : Below u v) (g : Below v w) :
    Below u w := by
  have he := Nat.mul_le_mul h g
  unfold Below
  apply Nat.le_of_mul_le_mul_left (c := 2^v.length * 3^odds v) _
    (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide)))
  exact Nat.le_trans (Nat.le_of_eq (by ac_rfl))
    (Nat.le_trans he (Nat.le_of_eq (by ac_rfl)))

theorem below_append (u v w : List Bool) :
    Below (u ++ v) (u ++ w) ↔ Below v w := by
  simp only [Below,List.length_append,odds_append,Nat.pow_add]
  rw [show 2^u.length * 2^v.length * (3^odds u * 3^odds w) =
         2^u.length * 3^odds u * (2^v.length * 3^odds w) by ac_rfl,
      show 2^u.length * 2^w.length * (3^odds u * 3^odds v) =
         2^u.length * 3^odds u * (2^w.length * 3^odds v) by ac_rfl]
  exact ⟨fun h => Nat.le_of_mul_le_mul_left h
    (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))),
    fun h => Nat.mul_le_mul_left _ h⟩

private theorem maximum_prefix (w : List Bool) :
    ∃ u v, w = u ++ v ∧ ∀ p, p <+: w → Below p u := by
  induction w with
  | nil =>
    refine ⟨[], [], rfl, ?_⟩
    intro p hp
    rw [List.prefix_nil.mp hp]
    exact Nat.le_refl _
  | cons b w ih =>
    obtain ⟨u,v,hu,hmax⟩ := ih
    have hc (p : List Bool) (hp : p <+: w) : Below (b::p) (b::u) :=
      (below_append [b] p u).mpr (hmax _ hp)
    by_cases h : Below [] (b::u)
    · refine ⟨b::u,v,by rw [hu,List.cons_append],?_⟩
      rintro (_|⟨a,p⟩) hp
      · exact h
      · obtain ⟨rfl,hp0⟩ := List.cons_prefix_cons.mp hp
        exact hc _ hp0
    · have h' : Below (b::u) [] := by unfold Below at *; omega
      refine ⟨[],b::w,rfl,?_⟩
      rintro (_|⟨a,p⟩) hp
      · exact Nat.le_refl _
      · obtain ⟨rfl,hp0⟩ := List.cons_prefix_cons.mp hp
        exact (hc _ hp0).trans h'

/-- Rotate a word at a maximum so every prefix scale is at most the total
    scale, assuming that total scale is at least one. -/
theorem ballot_rotation (w : List Bool) (h : 3^odds w ≤ 2^w.length) :
    ∃ u v, w = u ++ v ∧ ∀ p, p <+: v ++ u → Below p (v ++ u) := by
  obtain ⟨u,v,rfl,hm⟩ := maximum_prefix w
  have he : Below [] (v ++ u) := by
    rw [odds_append,List.length_append,Nat.add_comm (odds u),Nat.add_comm u.length] at h
    simpa [Below,odds,odds_append] using h
  refine ⟨u,v,rfl,?_⟩
  intro p hp
  rcases List.prefix_or_prefix_of_prefix hp (List.prefix_append v u) with hv|hv
  · have h1 := hm (u ++ p) ((List.prefix_append_right_inj u).mpr hv)
    have h2 : Below p [] := (below_append u p []).mp (by simpa using h1)
    exact h2.trans he
  · obtain ⟨q,rfl⟩ := hv
    have hq := (List.prefix_append_right_inj v).mp hp
    exact (below_append v q u).mpr (hm _ (hq.trans (List.prefix_append u v)))

end Symbolic63.Pressure

#print axioms Symbolic63.Pressure.carry_injective
#print axioms Symbolic63.Pressure.primitive
#print axioms Symbolic63.Pressure.suffix_unique
#print axioms Symbolic63.Pressure.fixed_endpoint
#print axioms Symbolic63.Pressure.fixed_endpoint_injective
#print axioms Symbolic63.Pressure.ballot_rotation
