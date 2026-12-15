# Strictly opposite exponential rates for the maxima and every ray

**Proposed strengthening of [NO_RAY](NO_RAY.md), with the same inputs.** Write $\kappa=\log_3 2$, $\tau=\kappa-1/1000$. In every open unit cylinder in $\mathbb Z_3$ there is a perfect set of targets z such that for some absolute $\epsilon>0$
$$
 \boxed{\quad
       \max_{\omega}\ Q_t(\omega)\ \ge\ (\kappa+\epsilon)t-O_z(1)
                   \quad\text{for every }t,\qquad
       \sup_{\nu}\liminf_{t\to\infty}Q_t(\nu)/t\ \le\ \tau .
       \quad}                                                        \tag{1}
$$
Here $\omega$ ranges over legal infinite ternary-unit histories with gaps at most 150, while $\nu$ ranges over **all** legal infinite histories at z. Use the inverse bits $u\mapsto2u$ and $u\mapsto(2u-1)/3$, with integrality at three. The first t bits have $Q_t$ ones and multiplier $A_t=3^{Q_t-\kappa t}$. Thus every single ray has an exponentially small multiplier infinitely often, even though the finite maximum is exponentially large at every horizon.

The obstacle in the previous proof is the signed state $-1$ at a dyadic cut. A trajectory from that state can have odd count right up to the critical line at the cut. But it cannot have a large **earlier** multiplier either. A second random block of trits tests for exactly this difference. We put that block inside the word that reduces the real size of the signed endpoint. The construction still has uniformly bounded gaps on both of its main witnesses.

## 1. An input that forces an earlier large multiplier

Let G tend to infinity, $T=2G$, $J=\lceil\tau T\rceil$. Fix an arbitrary unit cylinder of depth $H_0=G+o(G)$, and take the remaining trits through depth J uniformly. Then except on an exponentially small fraction of the resulting classes, every legal path satisfying $Q_T\ge J$ has
$$
                \max_{0\le t\le T} A_t>3^{G/1000}.                 \tag{2}
$$

To prove this, consider a candidate with $A_t\le3^{G/1000}$ until the $H_0$-th one at time t. Then
$$
                 t\ge(H_0-G/1000)/\kappa.
$$
Its real intercept is at most $T3^{G/1000}$, as each inverse one contributes half the preceding multiplier. At fixed $t,H_0$ the intercepts are separated by at least $3^{H_0}2^{-t}$. Indeed these are the affine maps composed in outer-first order, their dyadic numerators differ by multiples of $3^{H_0}$, and two distinct words cannot have the same numerator. Lift to a positive integer target and use deterministic iteration to see the latter assertion. Thus the number of candidate prefixes at t is
$$
                \ll T\, 2^{t-(H_0-G/1000)/\kappa}.
$$

After this prefix the state is uniform modulo $3^{J-H_0}$. Any successful continuation can be stopped at the J-th one and padded with zeros up to T. A given continuation with $J-H_0$ ones has probability $3^{-(J-H_0)}$. The sum of the probabilities is bounded above by
$$
             5^{H_0-J}(8/3)^{T-t}
$$
by taking the corresponding term in the binomial expansion. Multiplying by the prefix bound and summing over t costs at most
$$
       \exp(o(G))
       \left[(8/3)^{\,2-0.999/\kappa}\ 5^{\,1-2\tau}\right]^G .
$$
The bracket is less than one. This proves (2) with an exponential exceptional bound. Only the first J trits need to be fixed for the conclusion.

## 2. Prescribing the extra trits

Use the notation of NO_RAY §§2–5. At each stage the previously fixed outer word U has length u and $q_U$ ones. Choose K so large that $u=o(K)$. Construct the words w,v and their common signed dyadic Y from [TWIN](TWIN.md), with $|w|=|v|=N\asymp K$. Put
$$
     l=\log_3(1+|Y|)+K/2000,\qquad G=\lfloor 11l/4\rfloor .
$$
In particular $G\asymp K$, even if Y is bounded. Choose a trit unit $z'$ satisfying $z'\equiv-1\bmod3^G$ and such that **every** target agreeing with $F_U(z')$ through depth J satisfies (2). This is possible since $F_U$ carries those units onto a full cylinder of depth $H_0=G+q_U$.

Use a slow inverse supply at $z'$, this time with
$$
                0.499s-O(1)\le q\le0.501s+O(1)
$$
on each factor of length s. This follows from the same mean-two input in NO_RAY (2). Stop at the first whole gap for which the forward word f has $-\log_3 A_f\ge l$. As there, its length r is $O(K)$ and the overshoot is bounded. In particular
$$
       (\kappa-0.501)r-O(1)\le l\le(\kappa-0.499)r+O(1),
           \qquad 0.35 r<G<0.37 r
$$
for large K. Thus $T<r$ and $J<q_f$, since $2\kappa\cdot0.37<0.499$.

As before set $W=w f,\ V=v f,\ d=N+r,\ Z=F_f(Y)$. The real bound $|Z|=O(1)$, the exact denominator $2^d$ and the identity $F_W(-2)=F_V(-1)=Z$ still hold. The saving of NO_RAY (3)–(4) gives
$$
         \log_3 A_W\ge(0.059-1/2000)K-O(\log K)\ge0.058K.
$$
The congruence is now $Z\equiv z'\bmod3^{q_f}$, so both the initial G trits at $-1$ and the new choice through depth J at $F_U(Z)$ are protected.

The only change to the early-horizon lower estimate in NO_RAY §3 is to use $G-1$ initial inverse ones instead of $q_f-1$. For $t\le6r$ the gain is at least
$$
        (1-p)\min(t,G)-(\kappa-p)t-O(1),\qquad p=0.6085.
$$
This is still a positive multiple of t up to an additive constant because $0.35(1-p)>6(\kappa-p)$. The later estimates there use just W, V, the slow bounds and the fast supply. They are unchanged.

## 3. Excluding the signed state at the cut

Put $n=u+d$, $Z_0=F_U(Z)$ and take $M=d^2,\ H=M+q_V+q_U,\ L=9M$. In the cylinder $z\equiv Z_0\bmod3^H$, any inverse path of length at least n can also be inverted at the signed target $Z_0$ for its first n bits. This gives an integer s after n inversions. We have $\log(1+|Z_0|)=O(1+u)=o(G)$.

Suppose $s=-1$. The n bits in forward order must start with zero because the denominator is exactly $2^n$. At the resulting signed values x after the first step and at all later steps we have $x+1\ge1/2$, since
$$
                   2(F_e(x)+1)=3^e(x+1)+1-e .
$$
Consequently, on **every** inverse prefix of length $t<n$,
$$
                       A_t\le 2(Z_0+1).
$$
This follows by starting at the signed state before that forward suffix and retaining only the multiplied contribution to $Z_0+1$. Thus (2) forces $Q_T<J$ since $T<n$. This excludes the case $s=-1$ for every candidate with $Q_T\ge J$.

For all other signed states (7) of NO_RAY applies verbatim. The only use there of the high count on the first n bits was to exclude $s=-1$. With the extension through depth L again chosen uniformly, the fraction with some legal word satisfying **both** $Q_T\ge J$ and $Q_L\ge\tau L$ is at most
$$
       \exp(o(M))\left[(8/3)^{9-10/7}\,5^{1-9\tau}\right]^M .
$$
Again the bracket is less than one. The signed prefix count includes every negative cycle.

Choose the good children, complete their designated paths by fast supply, and nest the cylinders as in NO_RAY §5. Every limiting target inherits the positive-exponent bound at all horizons. At each stage, every ray has $Q_T<\tau T$ or $Q_L<\tau L$, using integrality and the definition of J. Both lengths tend to infinity. This proves (1).

[strict_gap.py](strict_gap.py) verifies the numerical inequalities by integer powers and checks the finite signed-prefix obstruction and the separation estimate on small cylinders. As in NO_RAY these targets cannot be ordinary positive integers.

