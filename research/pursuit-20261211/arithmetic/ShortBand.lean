import Direct63Return

/-! Among 53 consecutive odd positions, minimize the binary significand.
Look 41 ahead or 12 back, according to the index of this minimum. -/
namespace Direct63.Short
open Direct63

theorem split {n q y : Nat} (w : Walk n q y) (i : Nat) (hi : i≤q) :
    ∃ x, Walk n i x ∧ Walk x (q-i) y := by
  induction w with
  | here => have : i=0 := by omega
            subst i
            exact ⟨n,Walk.here n,Walk.here n⟩
  | @step q y v ih =>
    by_cases h : i≤q
    · obtain ⟨x,p,t⟩ := ih h
      refine ⟨x,p,?_⟩
      rw [show q+y%2-i=q-i+y%2 by omega]
      exact t.step
    · have a : i=q+y%2 := by omega
      subst i
      exact ⟨T y,v.step,by rw [Nat.sub_self]; exact Walk.here _⟩

theorem ceiling {n q y : Nat} (w : Walk n q y) : y≤2^q*n := by
  induction w with
  | here => simp
  | @step q y _ ih =>
    have a : T y≤2^(y%2)*y := by
      rcases (show y%2=0∨y%2=1 by omega) with e|e <;> simp [T,e] <;> omega
    rw [Nat.pow_add,Nat.mul_comm (2^q),Nat.mul_assoc]
    exact Nat.le_trans a (Nat.mul_le_mul_left _ ih)

theorem least (P : Nat → Prop) (m : Nat) (p : P m) :
    ∃ a, P a ∧ ∀ b, P b → a≤b := by
  induction m using Nat.strongRecOn with
  | ind m ih =>
    by_cases h : ∃ b, b<m ∧ P b
    · obtain ⟨b,hb,pb⟩ := h
      exact ih b hb pb
    · refine ⟨m,p,fun b pb => Nat.le_of_not_gt (fun e => h ⟨b,e,pb⟩)⟩

theorem minimum {n : Nat} (hn : 0<n) :
    ∃ q y k, q≤52 ∧ Walk n q y ∧ 2^k≤y ∧ y<2*2^k ∧
    ∀ i x a b, i≤52 → Walk n i x → 2^b ≤ 2^a*x →
      2^b*y ≤ 2^k*(2^a*x) := by
  let K := Nat.log2 (2^52*n)
  have bound {i x b : Nat} (t : i≤52) (w : Walk n i x) (p : 2^b≤x) : b≤K := by
    apply (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp
    apply Nat.le_of_not_gt
    intro h
    have bk : K+1≤b := by
      apply Nat.succ_le_of_lt
      exact (Nat.pow_lt_pow_iff_right (by decide : 1<2)).mp h
    have a := Nat.le_trans p (Nat.le_trans (ceiling w)
      (Nat.mul_le_mul_right n (Nat.pow_le_pow_right (by decide : 0<2) t)))
    exact Nat.not_lt_of_ge (Nat.le_trans (Nat.pow_le_pow_right (by decide) bk) a)
      Nat.lt_log2_self
  let P := fun m => ∃ q y k, q≤52 ∧ Walk n q y ∧ 2^k≤y ∧ y<2*2^k ∧ m=y*2^(K-k)
  have up (x : Nat) : x<2*2^(Nat.log2 x) := by
    rw [← Nat.pow_succ']; exact Nat.lt_log2_self
  obtain ⟨_,⟨q,y,k,hq,w,hk,top,rfl⟩,minim⟩ := least P _
    ⟨0,n,Nat.log2 n,by decide,Walk.here _,Nat.log2_self_le (by omega),up n,rfl⟩
  refine ⟨q,y,k,hq,w,hk,top,?_⟩
  intro i x a b hi u hr
  let j := Nat.log2 x
  have hj : 2^j≤x := Nat.log2_self_le (Nat.ne_of_gt (u.pos hn))
  have le : b≤a+j := by
    apply Nat.le_of_not_gt
    intro g
    have p := Nat.pow_le_pow_right (by decide : 0<2) (show a+(j+1)≤b by omega)
    rw [Nat.pow_add] at p
    exact Nat.not_lt_of_ge (Nat.le_trans p hr)
      (Nat.mul_lt_mul_of_pos_left Nat.lt_log2_self (Nat.pow_pos (by decide)))
  have e := minim (x*2^(K-j)) ⟨i,x,j,hi,u,hj,up x,rfl⟩
  have f : 2^j*y≤2^k*x := by
    apply Nat.le_of_mul_le_mul_right _ (Nat.pow_pos (by decide : 0<2) (n:=K))
    calc
      _ = 2^(j+k)*(y*2^(K-k)) := by
        have L := bound hq w hk
        rw [Nat.pow_add,show 2^K = 2^k*2^(K-k) by rw [←Nat.pow_add,Nat.add_sub_of_le L]]
        ac_rfl
      _ ≤ 2^(j+k)*(x*2^(K-j)) := Nat.mul_le_mul_left _ e
      _ = _ := by
        have L := bound hi u hj
        rw [Nat.pow_add,show 2^K = 2^j*2^(K-j) by rw [←Nat.pow_add,Nat.add_sub_of_le L]]
        ac_rfl
  calc
    _ ≤ 2^(a+j)*y := Nat.mul_le_mul_right y (Nat.pow_le_pow_right (by decide) le)
    _ = 2^a*(2^j*y) := by rw [Nat.pow_add,Nat.mul_assoc]
    _ ≤ 2^a*(2^k*x) := Nat.mul_le_mul_left _ f
    _ = _ := by ac_rfl

end Direct63.Short

namespace Direct63.Short
open Direct63

theorem high {n : Nat} (hn : 0<n) (h : Floor 2048 n 52) :
    ∃ q x, q≤52 ∧ Walk n q x ∧ Section 64 x := by
  obtain ⟨q,y,k,hq,w,hk,_,mini⟩ := minimum hn
  have hy := w.pos hn
  have band : 64*y<65*2^k := by
    apply Nat.lt_of_not_ge
    intro miss
    by_cases t : q<12
    · obtain ⟨x,a,v,_,lo,hi⟩ := block hy (h.after w (u:=41) (by omega)) (q:=41) (by decide)
      have p : 64*2^65 ≤ 65*3^41 := by decide +kernel
      have e := Nat.mul_le_mul_right (2^k) p
      have s := Nat.mul_le_mul_left (3^41) miss
      have b : 2^(k+65)≤2^a*x := by
        rw [Nat.pow_add]
        grind
      have d := mini (q+41) x a (k+65) (by omega) (w.trans v) b
      rw [Nat.pow_add,Nat.mul_assoc] at d
      have e' := Nat.le_of_mul_le_mul_left d (Nat.pow_pos (by decide))
      have gap : 6145^41 < 2^65*2048^41 := by decide +kernel
      have gap' := Nat.mul_lt_mul_of_pos_right gap hy
      have big := Nat.mul_le_mul_right (2048^41) e'
      change 2^a*x*2048^41≤6145^41*y at hi
      grind
    · obtain ⟨x,u,v⟩ := split w (q-12) (by omega)
      rw [show q-(q-12)=12 by omega] at v
      obtain ⟨a,z⟩ := v.timed
      obtain ⟨lo,hi⟩ := z.bounds (h.after u (u:=12) (by omega)) (by decide)
      change 2^a*y*2048^12≤6145^12*x at hi
      have p : 64*6145^12 ≤ 65*2^19*2048^12 := by decide +kernel
      have p' := Nat.mul_le_mul_right x p
      have b : 2^(a+k)≤2^19*x := by
        rw [Nat.pow_add]
        have m := Nat.mul_le_mul_left (2^a) miss
        have m' := Nat.mul_le_mul_right (2048^12) m
        grind
      have d := mini (q-12) x 19 (a+k) (by omega) u b
      rw [Nat.pow_add,Nat.mul_comm (2^a),Nat.mul_assoc] at d
      have d' := Nat.le_of_mul_le_mul_left d (Nat.pow_pos (by decide))
      have gap := Nat.mul_lt_mul_of_pos_right
        (show 2^19<3^12 by decide) (u.pos hn)
      omega
  obtain ⟨x,a,v,o,e⟩ := strip hy
  rw [← e] at hk band
  have ak := exp_le (D:=64) (by decide) (v.pos hy) band
  obtain ⟨l,rfl⟩ := Nat.exists_eq_add_of_le ak
  rw [Nat.pow_add] at hk band
  refine ⟨q,x,hq,w.trans v,o,l,Nat.le_of_mul_le_mul_left hk (Nat.pow_pos (by decide)),?_⟩
  apply cancel_left (a:=2^a)
  calc
    _ = 64*(2^a*x) := by ac_rfl
    _ < 65*(2^a*2^l) := band
    _ = _ := by ac_rfl

theorem hit {n : Nat} (hn : 0<n) :
    ∃ q x, q≤167 ∧ Walk n q x ∧ Section 64 x := by
  rcases floor_or_low hn 2048 52 with h|⟨q,y,hq,w,hy,b⟩
  · obtain ⟨q,x,hq,w,sec⟩ := high hn h
    exact ⟨q,x,by omega,w,sec⟩
  · obtain ⟨t,ht,u⟩ := small_converges hy b
    exact ⟨q+t,1,by omega,w.trans u,by decide,0,by decide,by decide⟩

end Direct63.Short
#print axioms Direct63.Short.minimum
#print axioms Direct63.Short.high
#print axioms Direct63.Short.hit
