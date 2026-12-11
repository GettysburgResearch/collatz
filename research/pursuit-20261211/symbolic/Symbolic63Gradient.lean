import Std

/-!
A signed four-term recurrence for component differences of the shortcut Collatz map.
All indices and orbits are ordinary natural numbers. No conjectural hypothesis is used
to define a transition. The existence of a nonzero difference is conditional on failure
of convergence. See Symbolic63Gradient.md for the statement and the open problem.
-/

namespace Symbolic63

def T (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else (3*n+1)/2

def run (n : Nat) : Nat → Nat
  | 0 => n
  | k+1 => run (T n) k

def Hits (n : Nat) : Prop := ∃ k, run n k = 1

noncomputable def bit (n : Nat) : Int := by
  classical
  exact if n = 0 ∨ Hits n then 0 else 1

structure Mark where
  b : Nat → Int
  colors : ∀ n, b n = 0 ∨ b n = 1
  start : b 1 = b 0
  even : ∀ n, b (2*n) = b n
  odd : ∀ n, b (2*n+1) = b (3*n+2)

theorem follows (n : Nat) : Hits n ↔ Hits (T n) := by
  constructor
  · rintro ⟨k,h⟩
    cases k with
    | zero =>
      change n = 1 at h
      subst n
      exact ⟨1, rfl⟩
    | succ k => exact ⟨k,h⟩
  · rintro ⟨k,h⟩
    exact ⟨k+1,h⟩

theorem bit_edge (n : Nat) : bit n = bit (T n) := by
  have h : n = 0 ↔ T n = 0 := by
    unfold T
    split <;> omega
  have h' := follows n
  unfold bit
  split <;> split <;> first | rfl | grind

noncomputable def failureMark : Mark where
  b := bit
  colors n := by
    unfold bit
    split <;> omega
  start := by
    have h1 : Hits 1 := ⟨0,rfl⟩
    simp [bit,h1]
  even n := by
    have h : T (2*n) = n := by
      unfold T
      split <;> omega
    exact (bit_edge _).trans (congrArg bit h)
  odd n := by
    have h : T (2*n+1) = 3*n+2 := by
      unfold T
      split <;> omega
    exact (bit_edge _).trans (congrArg bit h)

namespace Mark

def d (M : Mark) (n : Nat) : Int := M.b (2*n-1) - M.b (n-1)

def h (M : Mark) (n : Nat) : Int := M.b (3*n) - M.b n

variable (M : Mark)

theorem d_zero : M.d 0 = 0 := by simp [d]

theorem d_one : M.d 1 = 0 := by
  change M.b 1 - M.b 0 = 0
  rw [M.start,Int.sub_self]

theorem odd_shift (n : Nat) : M.b (2*n-1) = M.b (3*n-1) := by
  cases n with
  | zero => rfl
  | succ n =>
    rw [show 2*(n+1)-1 = 2*n+1 by omega,show 3*(n+1)-1 = 3*n+2 by omega]
    exact M.odd n

theorem swap (n : Nat) : M.d (2*n) = M.d (3*n) := by
  unfold d
  rw [M.odd_shift (2*n),M.odd_shift n,show 3*(2*n)-1 = 2*(3*n)-1 by omega]

theorem normalize (a q : Nat) : M.d (2^a*q) = M.d (3^a*q) := by
  induction a generalizing q with
  | zero => simp
  | succ a ih =>
    rw [Nat.pow_succ,Nat.pow_succ,
        show 2^a*2*q = 2*(2^a*q) by ac_rfl, M.swap,
        show 3*(2^a*q) = 2^a*(3*q) by ac_rfl,ih,Nat.mul_assoc]

theorem vanishes (m : Nat) : M.d (4*m+3) = 0 := by
  unfold d
  rw [show 2*(4*m+3)-1 = 2*(4*m+2)+1 by omega, M.odd,
      show 3*(4*m+2)+2 = 2*(2*(3*m+2)) by omega, M.even, M.even,
      show 4*m+3-1 = 2*(2*m+1) by omega,M.even,M.odd,Int.sub_self]

theorem split_main (m : Nat) : M.d (4*m+1) = M.d (3*m+1) + M.h m := by
  unfold d h
  rw [show 2*(4*m+1)-1 = 2*(4*m)+1 by omega,M.odd,
      show 3*(4*m)+2 = 2*(6*m+1) by omega,M.even,
      show 4*m+1-1 = 2*(2*m) by omega,M.even,M.even,
      show 2*(3*m+1)-1 = 6*m+1 by omega,show 3*m+1-1 = 3*m by omega]
  omega

theorem h_strip (j l : Nat) : M.h (2^j*l) = M.h l := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [Nat.pow_succ,show 2^j*2*l = 2*(2^j*l) by ac_rfl,← ih]
    unfold h
    rw [show 3*(2*(2^j*l)) = 2*(3*(2^j*l)) by ac_rfl,M.even,M.even]

theorem split_triple (k : Nat) :
    M.h (2*k+1) = M.d (3*k+2) + (M.d (2*k+1) - M.d (k+1)) := by
  unfold h d
  rw [show 2*(3*k+2)-1 = 3*(2*k+1) by omega,
      show 3*k+2-1 = 3*k+1 by omega,
      show 2*(2*k+1)-1 = 2*(2*k)+1 by omega,M.odd (2*k),
      show 3*(2*k)+2 = 2*(3*k+1) by omega,M.even,
      show 2*k+1-1 = 2*k by omega,M.even,
      show 2*(k+1)-1 = 2*k+1 by omega,show k+1-1 = k by omega]
  omega

theorem four_terms {a q m j k : Nat} (hu : 3^a*q = 4*m+1)
    (hm : m = 2^j*(2*k+1)) :
    M.d (2^a*q) =
      M.d (3*m+1) + (M.d (3*k+2) + (M.d (2*k+1) - M.d (k+1))) := by
  rw [M.normalize,hu,M.split_main,
      show M.h m = M.h (2*k+1) by rw [hm,M.h_strip],M.split_triple]

-- With two colors, different endpoints in a two-edge chain force a single switch.
theorem two_edges (x y z : Nat) (hd : M.b x - M.b z ≠ 0) :
    (M.b x - M.b y = M.b x - M.b z ∧ M.b y - M.b z = 0) ∨
    (M.b x - M.b y = 0 ∧ M.b y - M.b z = M.b x - M.b z) := by
  have := M.colors x
  have := M.colors y
  have := M.colors z
  omega

theorem main_choice (m : Nat) (hd : M.d (4*m+1) ≠ 0) :
    (M.d (3*m+1) = M.d (4*m+1) ∧ M.h m = 0) ∨
    (M.d (3*m+1) = 0 ∧ M.h m = M.d (4*m+1)) := by
  have dh : M.d (3*m+1) = M.b (6*m+1) - M.b (3*m) := by
    unfold d
    rw [show 2*(3*m+1)-1 = 6*m+1 by omega,show 3*m+1-1 = 3*m by omega]
  have eq := M.split_main m
  have eh : M.h m = M.b (3*m) - M.b m := rfl
  have hc := M.two_edges (6*m+1) (3*m) m (by omega)
  omega

theorem other_choice (k : Nat) (hd : M.h (2*k+1) ≠ 0) :
    (M.d (3*k+2) = M.h (2*k+1) ∧ M.d (2*k+1) = M.d (k+1)) ∨
    (M.d (3*k+2) = 0 ∧ M.d (2*k+1) = M.h (2*k+1) ∧ M.d (k+1) = 0) ∨
    (M.d (3*k+2) = 0 ∧ M.d (2*k+1) = 0 ∧ -M.d (k+1) = M.h (2*k+1)) := by
  have d1 : M.d (3*k+2) = M.b (3*(2*k+1)) - M.b (3*k+1) := by
    unfold d
    rw [show 2*(3*k+2)-1 = 3*(2*k+1) by omega,show 3*k+2-1 = 3*k+1 by omega]
  have d2 : M.d (2*k+1) = M.b (3*k+1) - M.b k := by
    unfold d
    rw [show 2*(2*k+1)-1 = 2*(2*k)+1 by omega,M.odd (2*k),
        show 3*(2*k)+2 = 2*(3*k+1) by omega,M.even,
        show 2*k+1-1 = 2*k by omega,M.even]
  have d3 : M.d (k+1) = M.b (2*k+1) - M.b k := by
    unfold d
    rw [show 2*(k+1)-1 = 2*k+1 by omega,show k+1-1 = k by omega]
  have eh : M.h (2*k+1) = M.b (3*(2*k+1)) - M.b (2*k+1) := rfl
  have h1 := M.colors (3*(2*k+1))
  have h2 := M.colors (3*k+1)
  have h3 := M.colors (2*k+1)
  have h4 := M.colors k
  omega

end Mark

theorem extract_two (n : Nat) (hp : n > 0) :
    ∃ a k : Nat, n = 2^a*(2*k+1) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases he : n % 2 = 0
    · obtain ⟨a,k,hk⟩ := ih (n/2) (by omega) (by omega)
      refine ⟨a+1,k,?_⟩
      rw [Nat.pow_succ,show 2^a*2*(2*k+1) = 2*(2^a*(2*k+1)) by ac_rfl,← hk]
      omega
    · exact ⟨0,n/2,by simp; omega⟩

theorem three_odd (a q : Nat) (hq : q % 2 = 1) : 3^a*q % 2 = 1 := by
  induction a with
  | zero => simpa
  | succ a ih =>
    rw [Nat.pow_succ,show 3^a*3*q = 3*(3^a*q) by ac_rfl]
    omega

namespace Mark

variable (M : Mark)

-- Priority is from left to right. Zero differences in earlier pairs are included
-- as guards. The final branch changes sign. The weight records the lost growth.
def Move (n a w t : Nat) : Prop :=
  M.d n ≠ 0 ∧ ∃ q m j k : Nat,
    q % 2 = 1 ∧ n = 2^a*q ∧ 3^a*q = 4*m+1 ∧ m = 2^j*(2*k+1) ∧
    ((t = 3*m+1 ∧ w = 2 ∧ M.d t = M.d n) ∨
     (M.d (3*m+1) = 0 ∧ t = 3*k+2 ∧ w = 4*2^j ∧ M.d t = M.d n) ∨
     (M.d (3*m+1) = 0 ∧ M.d (3*k+2) = 0 ∧ t = 2*k+1 ∧
       w = 6*2^j ∧ M.d t = M.d n) ∨
     (M.d (3*m+1) = 0 ∧ M.d (3*k+2) = 0 ∧ M.d (2*k+1) = 0 ∧
       t = k+1 ∧ w = 12*2^j ∧ -M.d t = M.d n))

theorem choose_move (n : Nat) (hd : M.d n ≠ 0) :
    ∃ a w t : Nat, M.Move n a w t := by
  have hn : n > 0 := by
    apply Classical.byContradiction
    intro h
    rw [show n = 0 by omega,M.d_zero] at hd
    contradiction
  obtain ⟨a,p,hp⟩ := extract_two n hn
  let q := 2*p+1
  have hq : q % 2 = 1 := by unfold q; omega
  have odd := three_odd a q hq
  have eq : M.d n = M.d (3^a*q) := by rw [hp]; exact M.normalize a q
  let m := 3^a*q / 4
  have hu : 3^a*q = 4*m+1 := by
    apply Classical.byContradiction
    intro h
    have h3 : 3^a*q = 4*m+3 := by unfold m at *; omega
    rw [eq,h3,M.vanishes] at hd
    contradiction
  rw [hu] at eq
  have hm : m > 0 := by
    apply Classical.byContradiction
    intro h
    rw [eq,show 4*m+1 = 1 by omega,M.d_one] at hd
    contradiction
  obtain ⟨j,k,hk⟩ := extract_two m hm
  have he : M.d (4*m+1) ≠ 0 := by omega
  rcases M.main_choice m he with ⟨hc,_⟩ | ⟨hz,hc⟩
  · exact ⟨a,2,3*m+1,hd,q,m,j,k,hq,hp,hu,hk,Or.inl ⟨rfl,rfl,hc.trans eq.symm⟩⟩
  · rw [show M.h m = M.h (2*k+1) by rw [hk,M.h_strip]] at hc
    rcases M.other_choice k (by omega) with ⟨h,_⟩ | ⟨hi,h,_⟩ | ⟨hi,hl,h⟩
    · exact ⟨a,4*2^j,3*k+2,hd,q,m,j,k,hq,hp,hu,hk,Or.inr (Or.inl
        ⟨hz,rfl,rfl,by omega⟩)⟩
    · exact ⟨a,6*2^j,2*k+1,hd,q,m,j,k,hq,hp,hu,hk,Or.inr (Or.inr (Or.inl
        ⟨hz,hi,rfl,rfl,by omega⟩))⟩
    · exact ⟨a,12*2^j,k+1,hd,q,m,j,k,hq,hp,hu,hk,Or.inr (Or.inr (Or.inr
        ⟨hz,hi,hl,rfl,rfl,by omega⟩))⟩

theorem step_bound {n a w t : Nat} (hmv : M.Move n a w t) :
    M.d t ≠ 0 ∧ 2 ≤ w ∧ 2^a*(w*(2*t-1)) < 3^(a+1)*n := by
  obtain ⟨hd,q,m,j,k,_,hn,hu,hm,hcases⟩ := hmv
  have pj : 0 < 2^j := Nat.pow_pos (by decide)
  have hj : 2^j*(2*k+1) = m := hm.symm
  have hr : M.d t ≠ 0 ∧ 2 ≤ w ∧ w*(2*t-1) < 3*(3^a*q) := by
    rw [hu]
    rcases hcases with ⟨rfl,rfl,hs⟩ | ⟨_,rfl,rfl,hs⟩ |
        ⟨_,_,rfl,rfl,hs⟩ | ⟨_,_,_,rfl,rfl,hs⟩
    · omega
    · rw [show 2*(3*k+2)-1 = 3*(2*k+1) by omega,
          show 4*2^j*(3*(2*k+1)) = 12*(2^j*(2*k+1)) by
            rw [show 12 = 4*3 by decide]; ac_rfl,hj]
      omega
    · have he : 2^j*(2*(2*k+1)-1) + 2^j = 2*m := by
        rw [← Nat.mul_succ, show (2*(2*k+1)-1).succ = 2*(2*k+1) by omega,← hj]
        ac_rfl
      rw [Nat.mul_assoc 6 (2^j)]
      omega
    · rw [show 2*(k+1)-1 = 2*k+1 by omega,Nat.mul_assoc 12 (2^j),hj]
      omega
  refine ⟨hr.1,hr.2.1,?_⟩
  rw [hn,Nat.pow_succ,show 3^a*3*(2^a*q) = 2^a*(3*(3^a*q)) by ac_rfl]
  exact Nat.mul_lt_mul_of_pos_left hr.2.2 (Nat.pow_pos (by decide))

theorem has_active {n : Nat} (hd : M.b n ≠ M.b 0) : ∃ k, M.d k ≠ 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have hn : n > 0 := by
      cases n with
      | zero => contradiction
      | succ n => omega
    by_cases he : n%2=0
    · apply ih (n/2) (by omega)
      rw [← M.even,show 2*(n/2) = n by omega]
      exact hd
    · by_cases hx : M.d (n/2+1) = 0
      · apply ih (n/2) (by omega)
        unfold d at hx
        rw [show 2*(n/2+1)-1 = n by omega,show n/2+1-1 = n/2 by omega] at hx
        omega
      · exact ⟨_,hx⟩

end Mark

theorem least_nat {P : Nat → Prop} (hex : ∃ n, P n) :
    ∃ k, P k ∧ ∀ n, P n → k ≤ n := by
  obtain ⟨n,h⟩ := hex
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hx : ∃ t, t < n ∧ P t
    · obtain ⟨t,ht,hp⟩ := hx
      exact ih t ht hp
    · refine ⟨n,h,?_⟩
      intro t ht
      exact Nat.le_of_not_gt (fun hlt => hx ⟨t,hlt,ht⟩)

def product (f : Nat → Nat) : Nat → Nat
  | 0 => 1
  | k+1 => product f k * f k

theorem telescope (n f g : Nat → Nat)
    (hf : ∀ i, 0 < f i) (hs : ∀ i, f i * n (i+1) < g i * n i) :
    ∀ L, 0 < L → product f L * n L < product g L * n 0 := by
  have pf : ∀ L, 0 < product f L := by
    intro L
    induction L with
    | zero => exact Nat.zero_lt_succ 0
    | succ L ih => exact Nat.mul_pos ih (hf L)
  intro L
  induction L with
  | zero => omega
  | succ L ih =>
    intro _
    have hb : product f L * n L ≤ product g L * n 0 := by
      by_cases he : L = 0
      · simp [he,product]
      · exact Nat.le_of_lt (ih (by omega))
    have hk := Nat.mul_lt_mul_of_pos_left (hs L) (pf L)
    have hl := Nat.mul_le_mul_left (g L) hb
    rw [product,product]
    apply Nat.lt_of_lt_of_le
    · rw [Nat.mul_assoc]
      exact hk
    · rw [show product f L * (g L * n L) = g L * (product f L * n L) by ac_rfl,
          show product g L * g L * n 0 = g L * (product g L * n 0) by ac_rfl]
      exact hl

theorem scaled_step {M : Mark} {n a w t K : Nat}
    (hmv : M.Move n a w t) (ht : K ≤ t) (hk : 0 < K) :
    ((2*K-1)*(2^a*w))*t < (K*3^(a+1))*n := by
  have hs := (M.step_bound hmv).2.2
  have haux : (2*K-1)*t ≤ K*(2*t-1) := by
    rw [Nat.sub_mul,Nat.mul_sub,Nat.one_mul,Nat.mul_one,
        show 2*K*t = K*(2*t) by ac_rfl]
    omega
  have h1 := Nat.mul_le_mul_left (2^a*w) haux
  have h2 := Nat.mul_lt_mul_of_pos_left hs hk
  rw [show (2*K-1)*(2^a*w)*t = 2^a*w*((2*K-1)*t) by ac_rfl]
  apply Nat.lt_of_le_of_lt h1
  rw [show 2^a*w*(K*(2*t-1)) = K*(2^a*(w*(2*t-1))) by ac_rfl,
      Nat.mul_assoc K (3^(a+1)) n]
  exact h2

theorem gradient_chain (M : Mark) (hex : ∃ n, M.b n ≠ M.b 0) :
    ∃ (K : Nat) (n a w : Nat → Nat), K ≥ 2 ∧ n 0 = K ∧
      (∀ i, n i ≥ K ∧ M.Move (n i) (a i) (w i) (n (i+1))) ∧
      (∀ L, 0 < L →
        product (fun i => (2*K-1)*(2^a i*w i)) L <
        product (fun i => K*3^(a i+1)) L) := by
  obtain ⟨v,hv⟩ := hex
  obtain ⟨K,hK,least⟩ := least_nat (M.has_active hv)
  have hk : 2 ≤ K := by
    by_cases h0 : K = 0
    · rw [h0,M.d_zero] at hK
      contradiction
    by_cases h1 : K = 1
    · rw [h1,M.d_one] at hK
      contradiction
    omega
  let S := {u : Nat // M.d u ≠ 0}
  have ex (x : S) : ∃ r : Nat × Nat × Nat, M.Move x.val r.1 r.2.1 r.2.2 := by
    obtain ⟨a,w,t,h⟩ := M.choose_move x.val x.property
    exact ⟨(a,w,t),h⟩
  let sel (x : S) : Nat × Nat × Nat := Classical.choose (ex x)
  have spec (x : S) : M.Move x.val (sel x).1 (sel x).2.1 (sel x).2.2 :=
    Classical.choose_spec (ex x)
  let next (x : S) : S := ⟨(sel x).2.2,(M.step_bound (spec x)).1⟩
  let seq (i : Nat) : S := Nat.rec (motive := fun _ => S) ⟨K,hK⟩ (fun _ x => next x) i
  let n (i : Nat) := (seq i).val
  let a (i : Nat) := (sel (seq i)).1
  let w (i : Nat) := (sel (seq i)).2.1
  have mv (i : Nat) : M.Move (n i) (a i) (w i) (n (i+1)) := spec (seq i)
  have hn (i : Nat) : K ≤ n i := least (n i) (seq i).property
  refine ⟨K,n,a,w,hk,rfl,fun i => ⟨hn i,mv i⟩,?_⟩
  intro L hL
  let f (i : Nat) := (2*K-1)*(2^a i*w i)
  let g (i : Nat) := K*3^(a i+1)
  have hf (i : Nat) : 0 < f i := by
    have hw : 2 ≤ w i := (M.step_bound (mv i)).2.1
    exact Nat.mul_pos (by omega) (Nat.mul_pos (Nat.pow_pos (by decide)) (by omega))
  have hs (i : Nat) : f i * n (i+1) < g i * n i :=
    scaled_step (mv i) (hn (i+1)) (by omega)
  have he := telescope n f g hf hs L hL
  have h0 : n 0 = K := rfl
  rw [h0] at he
  apply Nat.lt_of_mul_lt_mul_right (a := K)
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_left _ (hn L)) he

theorem failure_chain (x : Nat) (hx : x > 0) (bad : ¬ Hits x) :
    ∃ (K : Nat) (n a w : Nat → Nat), K ≥ 2 ∧ n 0 = K ∧
      (∀ i, n i ≥ K ∧ failureMark.Move (n i) (a i) (w i) (n (i+1))) ∧
      (∀ L, 0 < L →
        product (fun i => (2*K-1)*(2^a i*w i)) L <
        product (fun i => K*3^(a i+1)) L) := by
  apply gradient_chain
  refine ⟨x,?_⟩
  change bit x ≠ bit 0
  simp [bit,bad,show x ≠ 0 by omega]

end Symbolic63

#print axioms Symbolic63.Mark.four_terms
#print axioms Symbolic63.Mark.choose_move
#print axioms Symbolic63.Mark.step_bound
#print axioms Symbolic63.gradient_chain
#print axioms Symbolic63.failure_chain
