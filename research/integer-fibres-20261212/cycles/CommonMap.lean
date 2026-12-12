import Mathlib.Data.Int.Basic

/-!
Finite comparison for labels with ordered winding phases.
The second label may be unwrapped once, so that its tag can be 4.
-/

namespace Boreal.CommonMap

def tagged (x c : ℤ) : Prop :=
  (c=1 ∧ x%2=1) ∨ (c=2 ∧ x%4=2) ∨ (c=4 ∧ x%4=0)

def near (x y : ℤ) : Prop :=
  (-1 ≤ x-y ∧ x-y ≤ 1) ∨ ((x-y=2 ∨ y-x=2) ∧ x%2=0)

def edge (x y u v a b m : ℤ) : Prop :=
  tagged x a ∧ a ≤ 2 ∧ tagged y b ∧
  ((m=2 ∧ b ≤ 2 ∧ (a=2 → u%2=0) ∧ (b=2 → v%2=0)) ∨
    (m=4 ∧ (b=4 → v%2=0))) ∧
  m*u=3*x+a ∧ m*v=3*y+b

lemma near_step {x y u v a b m : ℤ} (he : edge x y u v a b m)
    (hn : near x y) : near u v := by
  obtain ⟨ha,ha',hb,hm,hx,hy⟩ := he
  unfold tagged at ha hb
  unfold near at hn ⊢
  rcases hm with ⟨rfl,h⟩ | ⟨rfl,h⟩ <;> omega

lemma mono_step {x y u v a b m : ℤ} (he : edge x y u v a b m) :
    (x ≤ y → u ≤ v) ∧ (y ≤ x → v ≤ u) := by
  obtain ⟨ha,ha',hb,hm,hx,hy⟩ := he
  unfold tagged at ha hb
  rcases hm with ⟨rfl,h⟩ | ⟨rfl,h⟩ <;> omega

lemma translate {x y u v a b m j k : ℤ} (he : edge x y u v a b m)
    (h : m*k=3*j) (hj : 4 ∣ j) (hk : 4 ∣ k) :
    edge (x+j) y (u+k) v a b m := by
  obtain ⟨ha,ha',hb,hm,hx,hy⟩ := he
  refine ⟨?_, ha', hb, ?_, ?_, hy⟩
  · unfold tagged at ha ⊢
    omega
  · omega
  · rw [Int.mul_add, hx, h]
    omega

def lift (x i : ℤ) : Prop := x=4*i+1 ∨ x=4*i+2

theorem compare {x y u m a b : ℕ → ℤ} {t : ℕ}
    {i j k l : ℤ}
    (H : ∀ r < t, edge (x r) (y r) (x (r+1)) (y (r+1)) (a r) (b r) (m r))
    (U : ∀ r < t, m r*u (r+1) = 3*u r)
    (D : ∀ r ≤ t, 4 ∣ u r)
    (hi : lift (x 0+u 0) i) (hj : lift (y 0) j)
    (hk : lift (x t+u t) k) (hl : lift (y t) l) :
    (i=j → k=l) ∧ (i≤j → k≤l) ∧ (j≤i → l≤k) := by
  have go (r : ℕ) (hr : r ≤ t) :
      (i=j → near (x r+u r) (y r)) ∧
      (i<j → x r+u r ≤ y r) ∧ (j<i → y r ≤ x r+u r) := by
    induction r with
    | zero =>
      unfold lift at hi hj
      unfold near
      omega
    | succ r ih =>
      have e := translate (H r hr) (U r hr) (D r (by omega)) (D _ hr)
      obtain ⟨en,ea,eb⟩ := ih (by omega)
      exact ⟨fun h => near_step e (en h),
        fun h => (mono_step e).1 (ea h),
        fun h => (mono_step e).2 (eb h)⟩
  obtain ⟨hn,ha,hb⟩ := go t le_rfl
  unfold near at hn
  unfold lift at hk hl
  omega

def splitPair (x y : ℤ) : Prop :=
  (y=x+1 ∧ x%2=1) ∨ (x=y+1 ∧ y%2=1)

lemma splitBack {x y u v a b m : ℤ} (he : edge x y u v a b m)
    (hs : splitPair u v) :
    m = 4 ∧ splitPair x y := by
  obtain ⟨ha,ha',hb,hm,hx,hy⟩ := he
  unfold tagged at ha hb
  unfold splitPair at hs ⊢
  rcases hm with ⟨rfl,h⟩ | ⟨rfl,h⟩ <;> omega

theorem raw {x y m a b : ℕ → ℤ} {t : ℕ} {i k l : ℤ}
    (H : ∀ r < t, edge (x r) (y r) (x (r+1)) (y (r+1)) (a r) (b r) (m r))
    (cut : ∃ r < t, m r = 2)
    (hi : lift (x 0) i) (hj : lift (y 0) i)
    (hk : lift (x t) k) (hl : lift (y t) l) :
    x t = y t := by
  have hn (r : ℕ) (hr : r ≤ t) : near (x r) (y r) := by
    induction r with
    | zero =>
      unfold lift at hi hj
      unfold near
      omega
    | succ r ih => exact near_step (H r hr) (ih (by omega))
  by_contra ne
  have hs : splitPair (x t) (y t) := by
    have he := hn t le_rfl
    unfold lift at hk hl
    unfold near at he
    unfold splitPair
    omega
  have rev (r : ℕ) (hr : r ≤ t) (hsr : splitPair (x r) (y r)) :
      ∀ j < r, m j = 4 := by
    induction r with
    | zero => intro j hj; omega
    | succ r ih =>
      obtain ⟨hm,hb⟩ := splitBack (H r hr) hsr
      intro j hj
      by_cases eq : j = r
      · rwa [eq]
      · exact ih (by omega) hb j (by omega)
  obtain ⟨r,hr,hv⟩ := cut
  have hw := rev t le_rfl hs r hr
  omega

#print axioms raw

def expand (k : ℤ) := (9*k+7)/8
def contract (k : ℤ) := (3*k+1+(if k%3=0 then 1 else 0))/4

def ct (x y a b : ℤ) : Prop :=
  1 ≤ a ∧ a ≤ 2 ∧ 1 ≤ b ∧ b ≤ 2 ∧ 4*y=3*x+a-b

def ex (x y a d b : ℤ) : Prop :=
  1 ≤ a ∧ a ≤ 2 ∧ 1 ≤ b ∧ b ≤ 2 ∧ 1 ≤ d ∧ d ≤ b ∧ 8*y=9*x+3*a+d-2*b

theorem contract_edge {x y a b : ℤ} (h : ct x y a b) : contract x = y := by
  unfold ct at h
  unfold contract
  split <;> omega

theorem expand_edge {x y a d b : ℤ} (h : ex x y a d b) : expand x = y := by
  unfold ex at h
  unfold expand
  omega

theorem swap_ce {x y z a b c d : ℤ} (hc : ct x y a b) (he : ex y z b d c) :
    expand (contract x)=z ∧ contract (expand x)=z := by
  refine ⟨by rw [contract_edge hc, expand_edge he], ?_⟩
  unfold ct at hc
  unfold ex at he
  unfold contract expand
  rcases (show a = 1 ∨ a = 2 by omega) with rfl | rfl <;>
    rcases (show b = 1 ∨ b = 2 by omega) with rfl | rfl <;>
    rcases (show c = 1 ∨ c = 2 by omega) with rfl | rfl <;>
    rcases (show d = 1 ∨ d = 2 by omega) with rfl | rfl <;>
    split <;> omega

theorem swap_ec {w x y z a b c d r s : ℤ} (hp : ex w x r s a)
    (he : ex x y a d b) (hc : ct y z b c) :
    contract (expand x)=z ∧ expand (contract x)=z := by
  refine ⟨by rw [expand_edge he, contract_edge hc], ?_⟩
  unfold ct at hc
  unfold ex at hp he
  unfold expand contract
  have hm : a = 1 → x%3=1 := by
    intro h
    have hs : s=1 := by omega
    omega
  clear hp
  rcases (show a = 1 ∨ a = 2 by omega) with rfl | rfl <;>
    rcases (show b = 1 ∨ b = 2 by omega) with rfl | rfl <;>
    rcases (show c = 1 ∨ c = 2 by omega) with rfl | rfl <;>
    rcases (show d = 1 ∨ d = 2 by omega) with rfl | rfl <;>
    split <;> omega

def paired (u : ℤ) : Prop :=
  u = -2 ∨ u = 0 ∨ u = 3 ∨ u = 4 ∨ u = 6 ∨ u = 7 ∨ u = 8 ∨ u = 9 ∨
    u = 11 ∨ u = 12 ∨ u = 13 ∨ u = 15 ∨ u = 16 ∨ u = 17 ∨ u = 20

theorem residue {x y z a b c d : ℤ}
    (h : (ct x y a b ∧ ex y z b d c) ∨ (ex x y a d b ∧ ct y z b c)) :
    paired (32*z-27*x) ∧ (27*x+29)/32=z ∧ (32*z+2)/27=x := by
  unfold paired
  unfold ct ex at h
  rcases h with h|h <;>
    rcases (show a = 1 ∨ a = 2 by omega) with rfl | rfl <;>
    rcases (show b = 1 ∨ b = 2 by omega) with rfl | rfl <;>
    rcases (show c = 1 ∨ c = 2 by omega) with rfl | rfl <;>
    rcases (show d = 1 ∨ d = 2 by omega) with rfl | rfl <;>
    omega

/-- The rotation with speed d modulo e has a freely orientable
two-slot block whenever the unperturbed start q is in [e-2d,e-d). -/
theorem slot {e d q s : ℤ} (h3 : 3*d ≤ e)
    (hs : 0 ≤ s ∧ s ≤ d) (hq : e-2*d ≤ q ∧ q < e-d) :
    (q+s < e-d ∧ e-d ≤ q+d+s ∧ q+d+s < e) ∨
    (e-d ≤ q+s ∧ q+s < e ∧ 0 ≤ q+d+s-e ∧ q+d+s-e < e-d) := by
  omega

theorem single {e d q s : ℤ} (hs : 0 ≤ s ∧ s ≤ d)
    (hq : 0 ≤ q ∧ q < e-2*d) : 0 ≤ q+s ∧ q+s < e-d := by omega

#print axioms residue
#print axioms slot
#print axioms single
#print axioms compare
#print axioms swap_ce
#print axioms swap_ec

end Boreal.CommonMap
