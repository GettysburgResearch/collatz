import synchronous.Basin

/-! The permanent class immediately before a permanent start. -/
open IncomingClock
namespace Synchronous

def Least (y : ℕ) := 2 < y ∧ Permanent y ∧ ∀ z, 2 < z → Permanent z → y ≤ z
def Direct (u : ℕ) := u%9 = 2 ∨ u%9 = 8

theorem directIff (u : ℕ) : Direct u ↔ ∃ z : ℕ, z%3 ≠ 0 ∧ 3*z+1 = 2*u := by
  unfold Direct
  constructor
  · intro h
    exact ⟨(2*u-1)/3,by omega,by omega⟩
  · rintro ⟨z,hz,e⟩
    omega

theorem noDouble {u : ℕ} (p : Permanent (2*u)) : ¬ Direct u := by
  intro h
  obtain ⟨z,hz,e⟩ := (directIff u).mp h
  have ho : z%2 = 1 := by omega
  have eq : E 1 z = E 1 (2*u) := by
    rw [(evenStep u 0).1,E,E,E]
    unfold T
    split <;> omega
  have a := (p 1).2 z hz eq
  rw [(evenStep u 0).2, (oddStep ho 0).1] at a
  simp only [L,Q,pow_zero,one_mul] at a
  omega

theorem half {u : ℕ} (p : Permanent (2*u)) : Permanent u := by
  have hu := (p 0).1
  intro n
  refine ⟨by omega,?_⟩
  intro z hz e
  have a := (p (n+1)).2 (2*z) (by omega) (by
    rw [(evenStep z n).1,(evenStep u n).1,e])
  rw [(evenStep z n).2,(evenStep u n).2] at a
  omega

theorem leastOdd {y : ℕ} (h : Least y) : y%2 = 1 := by
  obtain ⟨hy,hp,hm⟩ := h
  by_contra! he
  obtain ⟨u,rfl⟩ : ∃ u, y = 2*u := ⟨y/2,by omega⟩
  have hu : u ≠ 2 := by
    intro e
    subst u
    exact noDouble hp (by unfold Direct; decide)
  have := hm u (by omega) (half hp)
  omega

theorem before {u : ℕ} (hu : 2 < u) (pu : Permanent u) :
    ∃ z n, 2 < z ∧ Permanent z ∧ E n (T z) = E n u := by
  have h := (pu 0).1
  obtain ⟨z,t,pz,eq⟩ := existsPermanent (x:=2*u) (by omega)
  have e := extendMeet eq (show t ≤ t+1 by omega)
  rw [(evenStep u t).1,E] at e
  refine ⟨z,t,?_,pz,e⟩
  by_contra! l
  have hz := (pz 0).1
  have ht : Converges (T z) := by
    rcases show z = 1 ∨ z = 2 by omega with rfl|rfl
    · exact ⟨1,rfl⟩
    · exact ⟨0,rfl⟩
  have := basin pu (carryConvergence e.symm ht)
  omega

theorem oddBounds {z u n : ℕ} (pu : Permanent u) (pz : Permanent z)
    (ho : z%2 = 1) (eq : E n (T z) = E n u) :
    let q := Q n u
    let b := Q n (T z)
    3^b*(3*z) < 3^q*(2*u) ∧ 3^q*(2*u) ≤ 3^b*(3*z+1) := by
  have hz := (pz n).1
  have hu := (pu n).1
  have he : E (n+1) z = E (n+1) (2*u) := by rw [(evenStep u n).1,E,eq]
  have a := (pz (n+1)).2 (2*u) (by omega) he.symm
  have b : L (n+1) z ≠ L (n+1) (2*u) := by
    intro e
    have := scoreUnique hz (show 2*u%3 ≠ 0 by omega) e
    omega
  have c := (pu n).2 (T z) (unitOut 1 z hz) eq
  have d := (oddStep ho n).2
  have k := lt_of_le_of_ne a b
  rw [(evenStep u n).2] at k
  dsimp
  rw [← (oddStep ho n).1, Nat.mul_left_comm (3^Q n u) 2, Nat.mul_add,
      ← (oddStep ho n).1,Nat.mul_one]
  change L (n+1) z < 2*L n u ∧ 2*L n u ≤ L (n+1) z + 3 ^ Q n (T z)
  omega

theorem divideBounds {u z b q : ℕ} (hu : u%3 ≠ 0) (ho : z%2 = 1)
    (a : 3^b*(3*z) < 3^q*(2*u)) (d : 3^q*(2*u) ≤ 3^b*(3*z+1)) :
    (3*z+1 = 2*u) ∨ (9*z+1 = 2*u) ∨ 27*z < 2*u := by
  have h : q ≤ b := by
    by_contra! l
    obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le (show b+1 ≤ q by omega)
    rw [hk,Nat.add_assoc,pow_add,Nat.mul_assoc] at a d
    have aa := Nat.lt_of_mul_lt_mul_left a
    have dd := Nat.le_of_mul_le_mul_left d (by positivity)
    rw [pow_add,pow_one,Nat.mul_assoc] at aa dd
    omega
  obtain ⟨j,rfl⟩ := Nat.exists_eq_add_of_le h
  rw [pow_add,Nat.mul_assoc] at a d
  have aa := Nat.lt_of_mul_lt_mul_left a
  have dd := Nat.le_of_mul_le_mul_left d (by positivity)
  rcases j with _|j
  · rw [pow_zero] at aa dd
    omega
  rcases j with _|j
  · rw [pow_one] at aa dd
    omega
  · have h' : 9 ≤ 3^(j+1+1) :=
      show (3:ℕ)^2 ≤ 3^(j+1+1) from Nat.pow_le_pow_right (by decide) (by omega)
    have e := (Nat.mul_le_mul_right (3*z) h').trans_lt aa
    omega

theorem beforeCases {u : ℕ} (hu : 2 < u) (pu : Permanent u) :
    Permanent (2*u) ∨ ∃ z, 2 < z ∧ Permanent z ∧ z%2 = 1 ∧
       (3*z+1 = 2*u ∨ 9*z+1 = 2*u ∨ 27*z < 2*u) := by
  obtain ⟨z,n,hz,pz,e⟩ := before hu pu
  rcases show z%2 = 0 ∨ z%2 = 1 by omega with h|h
  · obtain ⟨a,rfl⟩ : ∃ a, z = 2*a := ⟨z/2,by omega⟩
    rw [show T (2*a) = a by unfold T; split <;> omega] at e
    have := uniqueWin ((half pz) n) (pu n) e
    subst a
    exact Or.inl pz
  · obtain ⟨l,k⟩ := oddBounds pu pz h e
    exact Or.inr ⟨z,hz,pz,h,divideBounds (pu n).1 h l k⟩

theorem evenNeighbor {y u : ℕ} (hy : Least y) (hu : 2 < u) (pu : Permanent u)
    (small : 2*u ≤ 9*y) (bad : ¬ Direct u) : Permanent (2*u) := by
  rcases beforeCases hu pu with p|⟨z,hz,pz,_,h⟩
  · exact p
  · have a := hy.2.2 z hz pz
    have b := (pz 0).1
    exact (bad ((directIff u).mpr ⟨z,b,by omega⟩)).elim

theorem oddNeighbor {y u : ℕ} (hy : Least y) (hu : 2 < u) (pu : Permanent u)
    (small : 2*u ≤ 27*y) (good : Direct u) :
    ∃ z, y ≤ z ∧ Permanent z ∧ z%2 = 1 ∧ 3*z+1 = 2*u := by
  rcases beforeCases hu pu with p|⟨z,hz,pz,ho,h⟩
  · exact (noDouble p good).elim
  · have a := hy.2.2 z hz pz
    unfold Direct at good
    exact ⟨z,a,pz,ho,by omega⟩

def Run (y : ℕ) := 2 < y ∧ y%2 = 1 ∧ Permanent y ∧
  ∃ b z : ℕ, 2 ≤ b ∧ b ≤ 4 ∧ y < z ∧ Permanent z ∧
    z%2 = 1 ∧ 3*z+1 = 2^b*y ∧ ∀ i < b, Permanent (2^i*y)

theorem leastRun {y : ℕ} (hy : Least y) : Run y := by
  have h := hy.1
  have p := hy.2.1
  have odd := leastOdd hy
  refine ⟨h,odd,p,?_⟩
  have no : ¬ Direct y := by
    intro h'
    obtain ⟨z,hz,_,_,e⟩ := oddNeighbor hy h p (by omega) h'
    omega
  have p2 := evenNeighbor hy h p (by omega) no
  by_cases d2 : Direct (2*y)
  · obtain ⟨z,hz,pz,oz,e⟩ := oddNeighbor hy (by omega) p2 (by omega) d2
    refine ⟨2,z,by decide,by decide,by omega,pz,oz,by norm_num; omega,?_⟩
    intro i hi
    rcases show i = 0 ∨ i = 1 by omega with rfl|rfl
    · simpa using p
    · simpa using p2
  have p4 : Permanent (4*y) := by
    rw [show 4*y = 2*(2*y) by omega]
    exact evenNeighbor hy (by omega) p2 (by omega) d2
  by_cases d4 : Direct (4*y)
  · obtain ⟨z,hz,pz,oz,e⟩ := oddNeighbor hy (by omega) p4 (by omega) d4
    refine ⟨3,z,by decide,by decide,by omega,pz,oz,by norm_num; omega,?_⟩
    intro i hi
    rcases show i = 0 ∨ i = 1 ∨ i = 2 by omega with rfl|rfl|rfl
    · simpa using p
    · simpa using p2
    · norm_num; exact p4
  have p8 : Permanent (8*y) := by
    rw [show 8*y = 2*(4*y) by omega]
    exact evenNeighbor hy (by omega) p4 (by omega) d4
  have d8 : Direct (8*y) := by
    have u := (p 0).1
    unfold Direct at *
    have cases : y%9=1 ∨ y%9=2 ∨ y%9=4 ∨ y%9=5 ∨ y%9=7 ∨ y%9=8 := by omega
    rcases cases with c|c|c|c|c|c <;> omega
  obtain ⟨z,hz,pz,oz,e⟩ := oddNeighbor hy (by omega) p8 (by omega) d8
  refine ⟨4,z,by decide,by decide,by omega,pz,oz,by norm_num; omega,?_⟩
  intro i hi
  rcases show i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 by omega with rfl|rfl|rfl|rfl
  · simpa using p
  · simpa using p2
  · norm_num; exact p4
  · norm_num; exact p8

theorem failureIffRun : ¬ Collatz ↔ ∃ y, Run y := by
  classical
  rw [reduction]
  constructor
  · intro h
    push_neg at h
    obtain ⟨x,p,h1,h2⟩ := h
    have u := (p 0).1
    have ex : ∃ y, 2 < y ∧ Permanent y := ⟨x,by omega,p⟩
    have spec := Nat.find_spec ex
    exact ⟨Nat.find ex,leastRun ⟨spec.1,spec.2,fun z hz pz => Nat.find_min' ex ⟨hz,pz⟩⟩⟩
  · rintro ⟨y,hy,_,py,_⟩ h
    have := h y py
    omega

#print axioms failureIffRun
end Synchronous
