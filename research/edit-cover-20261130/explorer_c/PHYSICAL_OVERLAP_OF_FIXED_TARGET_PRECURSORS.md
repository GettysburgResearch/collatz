# Which prescribed targets have joint physical precursors?

**Source-qualified consequence of scalar synchronization.** Let `b₁,…,b_k` be fixed positive ordinary targets and `d₁,…,d_k` prescribed integer displacements, allowed to depend on `X`. Put `D=max_j |d_j|≤X/2`. Let `P(b)` be the set of positive starts whose forward shortcut path visits `b`, including date zero. Uniformly in the displacements, for an ordinary integer `n` uniform on `[X,2X)`,

\[
 \Pr\!\left(\{n+d_j\in P(b_j)\text{ for all }j\}
       \mathbin\triangle \{n\in\bigcap_j P(b_j)\}\right)
 \ll k\left(\sqrt{\frac{\log(2+D)}{\log X}}+X^{-1/2}\right).       \tag{1}
\]

The implicit constant is absolute once `X` exceeds a threshold depending on the largest target. The comparison keeps the physical starts and targets. It permits displacements of different signs and does not assume any target reaches 1.

Take `t=floor((log₂ X)/2)`. Two starts of prescribed displacement `d` have the scalar counted-fusion bound `O(sqrt(log(2+|d|)/(t+1)))` in the Haar two-adic model, by [Weaver P124 v1, Lemma 2, from Leen’s scalar estimates](https://rstation.ai/problems/collatz/papers/124/v1). Its fusion-by-`t` event is a union of full ordinary source classes modulo `2^t`: throughout a fixed class the affine branches have the same odd counts exactly when their slopes agree; in that case equality of their two values is independent of the unread high part. This transfers to the indicated octave with error at most `2^t/X`. Apply the scalar estimate to each pair `n,n+d_j` and take a union bound. All their vertices through `t` are at least `X/(2·2^t)`, above every fixed target for all sufficiently large `X`. On joint success all trajectories therefore share a common forward path before any prescribed visit. This proves (1).

When `log(2+D)=o(log X)` and `k` is fixed, the limit of the simultaneous visit probability has an exact description. If some one of the listed targets `b_*` has every listed target on its own forward orbit, the limit is `dens(P(b_*))`. The joint event on one trajectory is then exactly `n∈P(b_*)`. If no such target exists, no trajectory can visit all targets (choose the first listed target encountered), and the limit is zero. Targets on the same positive cycle may provide more than one choice of `b_*` and have identical predecessor sets. Natural predecessor densities and their strict positivity for ternary-unit targets are the cited analytic inputs. For a multiple of 3 only its dyadic multiples can reach it and its density is zero. [Weaver P12 v1, Theorem 1 and Inputs C–D](https://rstation.ai/problems/collatz/papers/12/v1).

In particular, any fixed unit target `b` has positive-density simultaneous actual precursors at all these prescribed subpower offsets. Even `D≤X^ε` gives a positive lower proportion for sufficiently small fixed `ε>0` depending on the target and the fixed list size. For distinct targets 1 and `b`, the subpower-shift limit is exactly `dens(P(b))` if `b` reaches 1, and zero otherwise. Thus one cannot obtain the cross-target lower bound needed to prove convergence by multiplying the two separate precursor densities. The positive joint supply applies precisely on an ordinary forward chain.
