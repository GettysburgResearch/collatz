import Std

/-!
The last entrance and the unlimited-clock step of SANDWICH §7.
Pure finite/deterministic statements. Nothing is assumed about the ultimate
fate of the dynamics. No analytic cardinality estimates are formalized here.
-/
namespace SurvivorClock

def T (x : Nat) : Nat := if x % 2 = 0 then x/2 else (3*x+1)/2

def iter (x : Nat) : Nat → Nat
  | 0 => x
  | n+1 => T (iter x n)

theorem add (x a b : Nat) : iter x (a+b) = iter (iter x a) b := by
  induction b with
  | zero => rfl
  | succ i ih => exact congrArg T ih

theorem pos {x : Nat} (hx : 0 < x) (n : Nat) : 0 < iter x n := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    rw [iter]
    unfold T
    split <;> omega

theorem lastBelow {x y m j : Nat} (hx : 0 < x) (h : x < m)
    (p : iter x j = y) (my : m ≤ y) :
    ∃ z k, 0 < z ∧ z < m ∧ 0 < k ∧ iter z k = y ∧
      ∀ i, 0 < i → i ≤ k → m ≤ iter z i := by
  induction j generalizing y with
  | zero => change x = y at p; omega
  | succ j ih =>
    by_cases low : iter x j < m
    · refine ⟨iter x j, 1, pos hx j, low, by decide, p, ?_⟩
      intro i hi hi'
      have : i = 1 := by omega
      subst i
      change m ≤ iter x (j+1)
      omega
    · obtain ⟨z,k,hz,zm,hk,hk',keep⟩ := ih (y := iter x j) rfl (by omega)
      refine ⟨z,k+1,hz,zm,by omega,?_,?_⟩
      · rw [iter,hk']
        exact p
      · intro i i0 im
        by_cases hi : i ≤ k
        · exact keep i i0 hi
        · rw [show i = k+1 by omega, iter, hk']
          rw [iter] at p
          omega

/-- m is the smallest positive launch reaching y by N. Its own first
arrival is at l. No uniqueness of the arrival for other launches is used. -/
structure Least (m y l N : Nat) : Prop where
  positive : 0 < m
  hit : iter m l = y
  le : l ≤ N
  minimum : ∀ x i, 0 < x → i ≤ N → iter x i = y → m ≤ x
  first : ∀ i, iter m i = y → l ≤ i

theorem Least.floor {m y l N : Nat} (h : Least m y l N) (i : Nat)
    (il : i ≤ l) : m ≤ iter m i := by
  apply h.minimum _ (l-i) (pos h.positive i) (by have := h.le; omega)
  rw [← add, Nat.add_sub_of_le il, h.hit]

theorem Least.strict {m y l N : Nat} (h : Least m y l N) (i : Nat)
    (i0 : 0 < i) (il : i ≤ l) : m < iter m i := by
  have lb := h.floor i il
  by_cases e : iter m i = m
  · have H : iter m (l-i) = y := by
      calc
        _ = iter (iter m i) (l-i) := by rw [e]
        _ = y := by rw [← add,Nat.add_sub_of_le il,h.hit]
    have := h.first _ H
    omega
  omega

/-- A missing smaller launch forces a long excursion of z with the
meeting j pinned by the first drop of z. -/
theorem late {m y l N t b x a : Nat} (h : Least m y l N)
    (tl : t ≤ l) (bn : b ≤ N) (drop : 2 * iter m b < m)
    (x0 : 0 < x) (xm : x < m) (meet : iter x a = iter m t) :
    ∃ z j, 0 < z ∧ z < m ∧ N < j ∧ iter z j = y ∧
      (∀ i, 0 < i → i ≤ j → z ≤ iter z i) ∧
      (∃ u, j < u ∧ u ≤ j+N ∧ iter z u < z) := by
  have xy : iter x (a+(l-t)) = y := by
    rw [add,meet,← add,Nat.add_sub_of_le tl,h.hit]
  have my : m ≤ y := h.minimum y 0 (h.hit ▸ pos h.positive l) (by omega) rfl
  obtain ⟨z,j,z0,zm,j0,zj,keep⟩ := lastBelow x0 xm xy my
  have nj : N < j := by
    by_cases e : j ≤ N
    · have := h.minimum z j z0 e zj
      omega
    omega
  have lb : m ≤ 2*z := by
    have u := keep 1 (by decide) j0
    change m ≤ T z at u
    unfold T at u
    split at u <;> omega
  have bl : l < b := by
    by_cases e : b ≤ l
    · have := h.floor _ e
      omega
    omega
  refine ⟨z,j,z0,zm,nj,zj,?_,j+(b-l),by omega,by omega,?_⟩
  · intro i i0 ij
    exact Nat.le_trans (by omega : z ≤ m) (keep i i0 ij)
  · rw [add,zj,← h.hit,← add,Nat.add_sub_of_le (Nat.le_of_lt bl)]
    omega

/-- The first drop pins j to at most N consecutive choices. -/
theorem pin {z j u d N : Nat}
    (floorThrough : ∀ i, 0 < i → i ≤ j → z ≤ iter z i)
    (u0 : j < u) (uN : u ≤ j+N) (bad : iter z u < z)
    (d0 : 0 < d) (fails : iter z d < z)
    (first : ∀ i, 0 < i → iter z i < z → d ≤ i) :
    j < d ∧ d ≤ j+N := by
  have := first u (by omega) bad
  by_cases h : d ≤ j
  · have := floorThrough d d0 h
    omega
  omega

#print axioms Least.strict
#print axioms late
#print axioms pin
end SurvivorClock

