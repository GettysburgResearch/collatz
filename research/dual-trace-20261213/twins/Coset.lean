import Std

/-! Averaging over one short coset and two full directions.
Finite averages are specified by positive normalized rational linear
functionals. The index groups may be different in every direction. -/

namespace TwinCoset

structure Mean (X : Type) where
  E : (X → Rat) → Rat
  const : ∀ c, E (fun _ => c) = c
  sub : ∀ f g, E (fun x => f x - g x) = E f - E g
  scale : ∀ c f, E (fun x => c * f x) = c * E f
  mono : ∀ f g, (∀ x, f x ≤ g x) → E f ≤ E g

variable {X H K J : Type}

structure Direction (μ : Mean X) (ν : Mean H) where
  S : H → X → X
  trans : ∀ h f, μ.E (fun x => f (S h x)) = μ.E f
  orbit : ∀ h x (f : X → Rat), ν.E (fun k => f (S k (S h x))) = ν.E (fun k => f (S k x))
  fubini : ∀ f : X → H → Rat,
    μ.E (fun x => ν.E (f x)) = ν.E (fun h => μ.E (fun x => f x h))

private theorem sq (x : Rat) : 0 ≤ x*x := by
  cases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with
  | inl e => exact Rat.mul_nonneg e e
  | inr e =>
     have t : 0 ≤ -x := by grind
     have h := Rat.mul_nonneg t t
     rw [show (-x) * (-x) = x*x by grind] at h
     exact h

private theorem squareMono {a b : Rat} (p : 0 ≤ a) (h : a ≤ b) :
    a*a ≤ b*b := Rat.le_trans (Rat.mul_le_mul_of_nonneg_left h p)
      (Rat.mul_le_mul_of_nonneg_right h (Rat.le_trans p h))

private theorem jensen (μ : Mean X) (A u : X → Rat) (hu : ∀ x, u x*u x ≤ 1) :
    μ.E (fun x => u x*A x) * μ.E (fun x => u x*A x) ≤ μ.E (fun x => A x*A x) := by
  let m := μ.E (fun x => u x*A x)
  have hh (x : X) : (2*m)*(u x*A x) - m*m ≤ A x*A x := by
    have q := Rat.mul_le_mul_of_nonneg_right (hu x) (sq (A x))
    have s := sq (u x*A x - m)
    grind
  have h := μ.mono (fun x => (2*m)*(u x*A x) - m*m) (fun x => A x*A x) hh
  rw [μ.sub (fun x => (2*m)*(u x*A x)) (fun _ => m*m),
      μ.const, μ.scale _ (fun x => u x*A x)] at h
  change m*m ≤ _
  change (2*m)*m-m*m ≤ _ at h
  grind

variable {μ : Mean X} {ν : Mean H} {κ : Mean K} {ι : Mean J}

def delta (S : H → X → X) (h : H) (f : X → Rat) (x : X) : Rat :=
  f x * f (S h x)

private theorem reduce (s : Direction μ ν) (u f : X → Rat)
    (hu : ∀ h x, u (s.S h x) = u x) :
    μ.E (fun x => u x * ν.E (fun h => f (s.S h x))) = μ.E (fun x => u x * f x) := by
  have key := s.fubini (fun x h => u x*f (s.S h x))
  simp only [ν.scale] at key
  rw [key, ← ν.const (μ.E (fun x => u x*f x))]
  apply congrArg ν.E
  funext h
  simpa only [hu] using s.trans h (fun x => u x * f x)

theorem coset (s : Direction μ ν) (u f : X → Rat) (b : ∀ x, u x*u x ≤ 1)
    (hu : ∀ h x, u (s.S h x) = u x) :
    μ.E (fun x => u x*f x) * μ.E (fun x => u x*f x)
                    ≤ ν.E (fun h => μ.E (delta s.S h f)) := by
  let A := fun x => ν.E (fun h => f (s.S h x))
  have j := jensen μ A u b
  rw [show μ.E (fun x => u x*A x) = μ.E (fun x => u x*f x) from reduce s u f hu] at j
  have a : ∀ h x, A (s.S h x) = A x := fun h x => s.orbit h x f
  have aa : μ.E (fun x => A x*A x) = μ.E (fun x => f x*A x) := by
    rw [show μ.E (fun x => A x*A x) = μ.E (fun x => A x*f x) from reduce s A f a]
    exact congrArg μ.E (funext fun x => Rat.mul_comm _ _)
  have key := s.fubini (fun x h => f x * f (s.S h x))
  simp only [ν.scale] at key
  rw [aa] at j
  change μ.E (fun x => f x*A x) = ν.E (fun h => μ.E (delta s.S h f)) at key
  rw [key] at j
  exact j


def Small (f : X → Rat) : Prop := ∀ x, f x*f x ≤ 1

def Fixed (s : H → X → X) (f : X → Rat) : Prop :=
   ∀ h x, f (s h x) = f x

private theorem nextSmall {f : X → Rat} (bf : Small f) (s : H → X → X) (h : H) :
    Small (delta s h f) := by
  intro x
  have p := Rat.mul_le_mul_of_nonneg_right (bf x) (sq (f (s h x)))
  have q := bf (s h x)
  unfold delta
  grind

private theorem nextFixed {f : X → Rat} {s : H → X → X} {t : K → X → X}
    (e : ∀ h k x, s h (t k x) = t k (s h x)) (f0 : Fixed t f) (h : H) :
    Fixed t (delta s h f) := by
  intro k x
  unfold delta
  rw [e, f0, f0]

private theorem powTwo (x : Rat) : x^2 = x*x := by grind

private theorem duplicate (s : Direction μ ν) (u f : X → Rat)
    (b : Small u) (hu : Fixed s.S u) :
    (μ.E (fun x => u x * f x))^4 ≤
       ν.E (fun h => (μ.E (delta s.S h f))^2) := by
  have a := coset s u f b hu
  have p := squareMono (sq _) a
  have j := jensen ν (fun h => μ.E (delta s.S h f)) (fun _ => 1) (by intro; rw [Rat.one_mul]; exact Rat.le_refl)
  simp only [Rat.one_mul] at j
  simp only [powTwo]
  rw [show (μ.E (fun x => u x * f x))^4 =
        ((μ.E (fun x => u x * f x)) * (μ.E (fun x => u x * f x))) *
        ((μ.E (fun x => u x * f x)) * (μ.E (fun x => u x * f x))) by grind]
  exact Rat.le_trans p j

theorem two (s : Direction μ ν) (t : Direction μ κ)
    (e : ∀ h k x, s.S h (t.S k x) = t.S k (s.S h x))
    (u v f : X → Rat) (bu : Small u) (bv : Small v)
    (hu : Fixed s.S u) (hv : Fixed t.S v) :
    (μ.E (fun x => u x * (v x * f x)))^4 ≤
     ν.E (fun h => κ.E (fun k => μ.E (delta t.S k (delta s.S h f)))) := by
  refine Rat.le_trans (duplicate s u (fun x => v x*f x) bu hu) ?_
  apply ν.mono
  intro h
  have j := coset t (delta s.S h v) (delta s.S h f) (nextSmall bv _ h) (nextFixed e hv h)
  have w : delta s.S h (fun x => v x*f x) = (fun x => delta s.S h v x * delta s.S h f x) :=
    funext (fun x => by unfold delta; grind)
  rw [w, powTwo]
  exact j


theorem three (s : Direction μ ν) (t : Direction μ κ) (r : Direction μ ι)
    (st : ∀ h k x, s.S h (t.S k x) = t.S k (s.S h x))
    (sr : ∀ h j x, s.S h (r.S j x) = r.S j (s.S h x))
    (tr : ∀ k j x, t.S k (r.S j x) = r.S j (t.S k x))
    (u v w f : X → Rat) (bu : Small u) (bv : Small v) (bw : Small w)
    (hu : Fixed s.S u) (hv : Fixed t.S v) (hw : Fixed r.S w) :
    (μ.E (fun x => u x * (v x * (w x * f x))))^8 ≤
     ν.E (fun h => κ.E (fun k => ι.E (fun j =>
           μ.E (delta r.S j (delta t.S k (delta s.S h f)))))) := by
  let F := fun x => v x * (w x * f x)
  let a := μ.E (fun x => u x * F x)
  let b := fun h => μ.E (delta s.S h F)
  have d : a^4 ≤ ν.E (fun h => b h ^ 2) := duplicate s u F bu hu
  have m : 0 ≤ a^4 := by
    rw [show a^4 = (a*a)*(a*a) by grind]
    exact sq _
  have bnd := squareMono m d
  have jn := jensen ν (fun h => b h ^ 2) (fun _ => 1)
                (by intro; rw [Rat.one_mul]; exact Rat.le_refl)
  simp only [Rat.one_mul] at jn
  have z := Rat.le_trans bnd jn
  rw [show a^4 * a^4 = a^8 by grind] at z
  refine Rat.le_trans z ?_
  apply ν.mono
  intro h
  have eq : delta s.S h F =
      (fun x => delta s.S h v x * (delta s.S h w x * delta s.S h f x)) :=
    funext (fun x => by unfold delta F; grind)
  rw [show (b h)^2 * (b h)^2 = (b h)^4 by grind]
  unfold b
  rw [eq]
  exact two t r tr _ _ _ (nextSmall bv _ h) (nextSmall bw _ h)
            (nextFixed st hv h) (nextFixed sr hw h)

#print axioms three
#print axioms coset
#print axioms two
end TwinCoset
