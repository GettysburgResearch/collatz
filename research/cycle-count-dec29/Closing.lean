import Std

/-!
An elementary upper bound for all residues of shortcut-word numerators
when the modulus divides the difference of the two closing powers.
The first list entry is the first departure. No cycle-exclusion claim.
-/

namespace Closing

def wt : List Bool → Nat
  | [] => 0
  | b :: w => (if b then 1 else 0) + wt w

def num : List Bool → Nat
  | [] => 0
  | b :: w => (if b then 3 ^ wt w else 0) + 2 * num w

theorem wt_append (u v : List Bool) : wt (u ++ v) = wt u + wt v := by
  induction u with
  | nil => simp [wt]
  | cons b u ih => simp [wt, ih, Nat.add_assoc]

theorem num_append (u v : List Bool) :
    num (u ++ v) = 3 ^ wt v * num u + 2 ^ u.length * num v := by
  induction u with
  | nil => simp [num]
  | cons b u ih =>
    cases b <;> simp [num, wt_append, ih, Nat.pow_add, Nat.pow_succ] <;> grind

theorem odd3 (n : Nat) : 3 ^ n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ, Nat.mul_mod, ih]

theorem num_injective {u v : List Bool} (len : u.length = v.length)
    (cnt : wt u = wt v) (val : num u = num v) : u = v := by
  induction u generalizing v with
  | nil => cases v <;> simp_all
  | cons b u ih =>
    cases v with
    | nil => simp at len
    | cons c v =>
      have hu := odd3 (wt u)
      have hv := odd3 (wt v)
      cases b <;> cases c <;> simp [num, wt] at len cnt val ⊢
      · exact ih len cnt (by omega)
      · omega
      · omega
      · rw [cnt] at val
        exact ih len cnt (by omega)

def cost (u v : List Bool) := 3 ^ wt u * 2 ^ v.length

theorem choose_cut (w : List Bool) :
    ∃ u v, w = u ++ v ∧ ∀ a b, w = a ++ b → cost u v ≤ cost a b := by
  have aux : ∀ n : Nat, (∃ u v, w = u ++ v ∧ cost u v = n) →
      ∃ u v, w = u ++ v ∧ ∀ a b, w = a ++ b → cost u v ≤ cost a b := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      rintro ⟨u,v,hw,h⟩
      by_cases good : ∀ a b, w = a ++ b → cost u v ≤ cost a b
      · exact ⟨u,v,hw,good⟩
      · simp only [Classical.not_forall] at good
        obtain ⟨a,b,hab,lt⟩ := good
        exact ih (cost a b) (by omega) ⟨a,b,hab,rfl⟩
  exact aux (cost [] w) ⟨[],w,rfl,rfl⟩

theorem suffixes (u v : List Bool)
    (best : ∀ a b, u ++ v = a ++ b → cost u v ≤ cost a b)
    (a b : List Bool) (eq : v ++ u = a ++ b) :
    2 ^ (u ++ v).length * 3 ^ wt b ≤
      max (2 ^ (u ++ v).length) (3 ^ wt (u ++ v)) * 2 ^ b.length := by
  rcases List.append_eq_append_iff.mp eq with ⟨p, hap, hp⟩ | ⟨p, hvp, hp⟩
  · subst u
    have h := best p (b ++ v) (by simp)
    simp only [cost, wt_append, List.length_append, Nat.pow_add] at h
    have h' : 3 ^ wt b ≤ 2 ^ b.length := by
      apply Nat.le_of_mul_le_mul_left (c := 3 ^ wt p * 2 ^ v.length)
      · exact Nat.le_trans (by apply Nat.le_of_eq; show _ = 3 ^ wt p * 3 ^ wt b * 2 ^ v.length; ac_rfl)
          (Nat.le_trans h (by apply Nat.le_of_eq; ac_rfl))
      · exact Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
    exact Nat.mul_le_mul (Nat.le_max_left _ _) h'
  · subst v
    subst b
    have h := best (u ++ a) p (by simp)
    simp only [cost, wt_append, List.length_append, Nat.pow_add] at h
    have h' : 2 ^ a.length ≤ 3 ^ wt a := by
      apply Nat.le_of_mul_le_mul_left (c := 3 ^ wt u * 2 ^ p.length)
      · grind
      · exact Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
    apply Nat.le_trans _ (Nat.mul_le_mul_right _ (Nat.le_max_right _ _))
    simp only [List.length_append, wt_append, Nat.pow_add]
    have g := Nat.mul_le_mul_left (2 ^ u.length * 2 ^ p.length *
      3 ^ wt p * 3 ^ wt u) h'
    grind

theorem from_suffixes (w : List Bool) (A B : Nat)
    (s : ∀ u v, w = u ++ v → A * 3 ^ wt v ≤ B * 2 ^ v.length) :
    2 * A * num w ≤ wt w * B * 2 ^ w.length := by
  induction w with
  | nil => simp [num]
  | cons b w ih =>
    have ht := ih (fun u v h => s (b :: u) v (by simp [h]))
    have h := s [b] w rfl
    cases b <;> simp only [num, wt, List.length_cons, Nat.pow_succ, ↓reduceIte, Bool.false_eq_true]
      <;> grind

theorem small_rotation (w : List Bool) :
    ∃ u v, w = u ++ v ∧ 2 * num (v ++ u) ≤ wt w * max (2 ^ w.length) (3 ^ wt w) := by
  obtain ⟨u,v,hw,h⟩ := choose_cut w
  subst w
  refine ⟨u,v,rfl,?_⟩
  have s := from_suffixes (v ++ u) _ _ (suffixes u v h)
  have e : wt (v ++ u) = wt (u ++ v) := by simp [wt_append, Nat.add_comm]
  have l : (v ++ u).length = (u ++ v).length := by simp [Nat.add_comm]
  rw [e, l] at s
  apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (a := 2) (n := (u ++ v).length) (by decide))
  exact Nat.le_trans (by apply Nat.le_of_eq; show _ = 2 * 2 ^ (u ++ v).length * num (v ++ u); ac_rfl) s


theorem cancel_add {a b c M : Nat} (h : (a + c) % M = (b + c) % M) :
    a % M = b % M := by
  obtain ⟨p,q,eq⟩ := Nat.mod_eq_mod_iff.mp h
  exact Nat.mod_eq_mod_iff.mpr ⟨p,q,by omega⟩

theorem cancel_mul_le {a b c M : Nat} (u : M.Coprime c) (le : a ≤ b)
    (h : c * a % M = c * b % M) : a % M = b % M := by
  have hh : c * (b - a) % M = 0 := by
    apply (show c * (b - a) % M = 0 % M from ?_).trans (Nat.zero_mod M)
    apply cancel_add (c := c * a)
    rw [← Nat.mul_add, Nat.sub_add_cancel le, Nat.zero_add, h]
  have hv := u.dvd_of_dvd_mul_left (Nat.dvd_of_mod_eq_zero hh)
  obtain ⟨k,hk⟩ := hv
  exact Nat.mod_eq_mod_iff.mpr ⟨k,0,by rw [Nat.mul_comm k]; simp; omega⟩

theorem cancel_mul {a b c M : Nat} (u : M.Coprime c)
    (h : c * a % M = c * b % M) : a % M = b % M := by
  rcases Nat.le_total a b with g | g
  · exact cancel_mul_le u g h
  · exact (cancel_mul_le u g h.symm).symm

theorem rotation (u v : List Bool) :
    2 ^ u.length * num (v ++ u) + 3 ^ wt (u ++ v) * num u =
    3 ^ wt u * num (u ++ v) + 2 ^ (u ++ v).length * num u := by
  simp only [num_append, wt_append, List.length_append, Nat.pow_add]
  grind

theorem transport {u v : List Bool} {M r : Nat}
    (cycle : 2 ^ (u ++ v).length % M = 3 ^ wt (u ++ v) % M)
    (res : num (u ++ v) % M = r) :
    2 ^ u.length * num (v ++ u) % M = 3 ^ wt u * r % M := by
  have q : 2 ^ (u ++ v).length * num u % M = 3 ^ wt (u ++ v) * num u % M := by
    rw [Nat.mul_mod, cycle, ← Nat.mul_mod]
  have p : 3 ^ wt u * num (u ++ v) % M = 3 ^ wt u * r % M := by
    rw [← res, Nat.mul_mod_mod]
  apply cancel_add (c := 3 ^ wt (u ++ v) * num u)
  rw [rotation, Nat.add_mod, p, q, ← Nat.add_mod]

/-- The code stores a shift, an optional prefix weight, and one small quotient. -/
def grade (r k : Nat) := if r = 0 then 0 else k
def bind (a b C : Nat) := a + C * b

theorem bind_lt {a b C D : Nat} (ha : a < C) (hb : b < D) :
    bind a b C < C * D := by
  have h := Nat.mul_le_mul_left C hb
  change C * (b + 1) ≤ C * D at h
  rw [Nat.mul_add, Nat.mul_one] at h
  unfold bind
  omega

theorem bind_inj {a b a' b' C : Nat} (ha : a < C) (ha' : a' < C)
    (h : bind a b C = bind a' b' C) : a = a' ∧ b = b' := by
  unfold bind at h
  have r := congrArg (fun x => x % C) h
  dsimp at r
  rw [Nat.add_mul_mod_self_left, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt ha,
    Nat.mod_eq_of_lt ha'] at r
  exact ⟨r,Nat.mul_left_cancel (by omega : 0 < C) (by omega)⟩


def Good (n k M r : Nat) (w : List Bool) :=
  w.length = n ∧ wt w = k ∧ num w % M = r

def enc (n k M r : Nat) (u v : List Bool) :=
  bind u.length (bind (grade r (wt u)) (num (v ++ u) / M) (grade r k + 1)) (n+1)

theorem fields {n k M r : Nat} {u v : List Bool} (hw : Good n k M r (u ++ v)) :
    u.length < n+1 ∧ grade r (wt u) < grade r k + 1 := by
  unfold Good at hw
  rw [List.length_append, wt_append] at hw
  unfold grade
  split <;> omega

theorem inject {n k M r : Nat} {u v a b : List Bool}
    (cycle : 2 ^ n % M = 3 ^ k % M) (unit : M.Coprime 2)
    (hw : Good n k M r (u ++ v)) (hz : Good n k M r (a ++ b))
    (he : enc n k M r u v = enc n k M r a b) : u ++ v = a ++ b := by
  have ⟨hu,hq⟩ := fields hw
  have ⟨ha,hp⟩ := fields hz
  have ⟨hl,hr⟩ := bind_inj hu ha he
  have ⟨hg,hd⟩ := bind_inj hq hp hr
  obtain ⟨lw,kw,rw⟩ := hw
  obtain ⟨lz,kz,rz⟩ := hz
  have hw' := transport (u := u) (v := v) (by rw [lw, kw, cycle]) rw
  have hz' := transport (u := a) (v := b) (by rw [lz, kz, cycle]) rz
  have heq : 3 ^ wt u * r = 3 ^ wt a * r := by
    by_cases h : r = 0
    · simp [h]
    · simp only [grade, if_neg h] at hg
      rw [hg]
  have hm : num (v ++ u) % M = num (b ++ a) % M := by
    apply cancel_mul (unit.pow_right u.length)
    rw [hw', hl, hz', heq]
  have hn : num (v ++ u) = num (b ++ a) := by
    have h := Nat.mod_add_div (num (v ++ u)) M
    rw [hm,hd,Nat.mod_add_div] at h
    exact h.symm
  simp only [List.length_append, wt_append] at lw kw lz kz
  have hs := num_injective (u := v ++ u) (v := b ++ a)
    (by simp only [List.length_append]; omega) (by simp only [wt_append]; omega) hn
  obtain ⟨h1,h2⟩ := List.append_inj hs (by omega)
  rw [h1,h2]

theorem pigeon {A : Type} {l : List A} {p : A → Nat}
    (nd : l.Nodup)
    (inj : ∀ x ∈ l, ∀ y ∈ l, p x = p y → x = y) (pool : List Nat)
    (bound : ∀ x ∈ l, p x ∈ pool) : l.length ≤ pool.length := by
  induction l generalizing pool with
  | nil => simp
  | cons x l ih =>
    obtain ⟨nx,nd'⟩ := List.nodup_cons.mp nd
    have hx := bound x (List.mem_cons_self ..)
    have h := ih nd' (fun y hy z hz => inj y (List.mem_cons_of_mem _ hy) z
      (List.mem_cons_of_mem _ hz)) (pool.erase (p x)) (by
        intro y hy
        have ne : p y ≠ p x := by
          intro e
          have eq := inj y (List.mem_cons_of_mem _ hy) x (List.mem_cons_self ..) e
          exact nx (eq ▸ hy)
        exact (List.mem_erase_of_ne ne).mpr (bound y (List.mem_cons_of_mem _ hy)))
    rw [List.length_erase_of_mem hx] at h
    cases pool with
    | nil => simp at hx
    | cons z zs => simp only [List.length_cons] at h ⊢; omega

theorem closing_residues {n k M r : Nat}
    (cycle : 2 ^ n % M = 3 ^ k % M) (unit : M.Coprime 2)
    (L : List (List Bool)) (nd : L.Nodup) (law : ∀ w ∈ L, Good n k M r w) :
    L.length ≤ (n+1) * ((grade r k + 1) *
                 ((k * max (2 ^ n) (3 ^ k) / 2) / M + 1)) := by
  let f (w : List Bool) := Classical.choose (small_rotation w)
  let g (w : List Bool) := Classical.choose (Classical.choose_spec (small_rotation w))
  have splitW (w : List Bool) : w = f w ++ g w ∧
      2 * num (g w ++ f w) ≤ wt w * max (2 ^ w.length) (3 ^ wt w) :=
    Classical.choose_spec (Classical.choose_spec (small_rotation w))
  let code (w : List Bool) := enc n k M r (f w) (g w)
  have hw' (w) (hw : w ∈ L) : Good n k M r (f w ++ g w) := by
    rw [← (splitW w).1]
    exact law w hw
  suffices L.length ≤ (List.range ((n+1) * ((grade r k + 1) *
                 ((k * max (2 ^ n) (3 ^ k) / 2) / M + 1)))).length by
    simpa using this
  apply pigeon (p := code) nd
  · intro x hx y hy e
    exact (splitW x).1.trans ((inject cycle unit (hw' x hx) (hw' y hy) e).trans
      (splitW y).1.symm)
  · intro w hw
    apply List.mem_range.mpr
    have ⟨h1,h2⟩ := fields (hw' w hw)
    apply bind_lt h1
    apply bind_lt h2
    apply Nat.lt_succ_of_le
    apply Nat.div_le_div_right
    have h := (splitW w).2
    rw [(law w hw).1, (law w hw).2.1] at h
    omega

#print axioms closing_residues

end Closing

