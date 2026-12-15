# Exact Haar coefficients of the primitive profile

**Proposed written theorem with the indicated analytic inputs.**
The primitive Fourier series in [PR 237, PROFILE_ENERGY][P]
encodes the entire response to a future parity bit. Its full-circle
energy fixes the constant in [ENTRANCE (4)](../trits/ENTRANCE.md)
**unconditionally**. We get
$$
   \boxed{\displaystyle
       \frac14\,\Lambda(D)\ \text{in ENTRANCE (4)},\qquad
       \beta=\sqrt{\mu/\pi}\ \text{in WINDOW and ENERGY}.}         \tag{1}
$$
The statement for $\beta$ applies whenever a nonconstant label
exists. The first statement needs no such hypothesis. Here
$\mu=1-\tfrac12\log_2 3$.

We also obtain a version of [TWO](../trits/TWO.md) involving a
single, explicitly given continuous function on the circle and
its dilation by two. Universal convergence is equivalent to a
localized energy estimate on the **positive** side of zero.
The estimate is open. The corresponding full-circle estimate
is false.

The inputs are [LATE_MASK](LATE_MASK.md) §1,
[PROFILE_ENERGY (1)][P], [FUSION (2)][F],
[RESPONSE](../trits/RESPONSE.md), [WINDOW](../trits/WINDOW.md)
and [ENTRANCE](../trits/ENTRANCE.md), including their dependencies.
For the equivalence we also use [TWO](../trits/TWO.md).

## 1. One circle and the exact response

Let $e(x)=\exp(2\pi i x)$ and use $G_r$ from LATE_MASK.
Define the real, one-periodic function
$$
           V(x)=\sum_{\substack{r\in\mathbb Z\\ (r,6)=1}}
                         \frac{G_r}{2\pi i r}e(rx).
$$
The series converges absolutely and uniformly, by Cauchy–Schwarz
on dyadic shells and
$$
              \sum_{0<|r|\le 2^N,\ (r,6)=1}|G_r|^2
                         \sim 2\sqrt{N/\pi}                       \tag{2}
$$
from [PROFILE_ENERGY (1)][P] and conjugation. Write $U=V'$
in the sense of distributions, with integrals on intervals
defined by endpoint differences of V. For integers $i\ge0$,
$M_i=3\cdot 2^{i+1}$ and integer a put
$$
 \begin{split}
 C_i(a)&=M_i\left[
        2V((a+1/2)/M_i)-V(a/M_i)-V((a+1)/M_i)\right],\\
 \psi(t)&=\mathbf1_{[0,1/2)}(t)-\mathbf1_{[1/2,1)}(t),\qquad
 w(v)=\int_0^1 \psi(t)e(vt)\,dt .
 \end{split}
$$
Equivalently $C_i(a)$ is the integral of $\psi(t)U((a+t)/M_i)$
in t with this endpoint convention. We claim
$$
  \boxed{\displaystyle
        C_i(a)=\mathcal B(g_i,a),\qquad g_i(x)=(-1)^{T^i x}}
                                                                    \tag{3}
$$
for every positive integer a, using the series of RESPONSE (2)
on the right. In the exponent use parity at two on denominators
powers of three. In particular $|C_i(a)|\ll1$ uniformly in
both indices by RESPONSE and periodicity.

### Proof

Keep i fixed and let $d\to\infty$. Put $j=2d+i$,
$H=2^{2d}$, $P=2^{j+1}$, $b_d=\pi_{2d}(d)$ with
$\pi_t(q)=2^{-t}\binom tq$. By [LATE_MASK (5)](LATE_MASK.md),
whose indexing only needs $j\ge 2d$, the response before
passing to the limit is
$$
 B_d(g_i,a)=b_d^{-1}
     \sum_{\substack{-3P/2<r\le3P/2\\(r,6)=1}}
       P_j(3^{d-1}r)\ W_H(r/(3P))\ e(ra/M_i).
$$
Here $P_j$ is the terminal sign transform and
$W_H(\theta)=H^{-1}\sum_{v<H}\psi(v/H)e(v\theta)$.

For $1\le |r|\le d^2$ primitive,
$$
               P_j(3^{d-1}r)/b_d=G_r+O_i(d^{-1/3}).             \tag{4}
$$
Indeed set $l=\lfloor\log_2|r|\rfloor$,
$t=j-l$ and $D=d-1$. In the proof of [LATE_MASK §1](LATE_MASK.md)
the starting $\ell^1$ error at row zero is
$O_\epsilon(t^{-1+\epsilon})$. The recurrence there contracts
this norm through l steps. This part of the proof allows
$l=O(\log d)$ including zero. Sum the errors over s to compare
$P_j(3^D r)$ with $\pi_t(D)G_r$. Since $t=2d+O_i(\log d)$,
$|\pi_t(D)-b_d|\ll_i (1+\log d)/d$ by the adjacent difference
bound there. Now $G_r$ is bounded by [PRIMITIVE (1)][R]
and $b_d\asymp d^{-1/2}$. This proves (4).

We have $|W_H(r/(3P))|\ll_i1/|r|$ on the summation range.
Also $\sum_r|P_j(3^{d-1}r)|^2=2$ over that range by Parseval
and the multiplicity two of each odd index. Thus
$|r|>d^2$ costs $O_i(\sqrt d/d)$ by Cauchy–Schwarz.
On the remaining range the total replacement error in (4)
is $O_i(d^{-1/3}\log d)$. Now use pointwise Riemann convergence
of the weights and the summable majorant
$O_i(|G_r|/|r|)$. The limit is
$$
     \sum_{(r,6)=1}G_r\, w(r/M_i)e(ra/M_i)=C_i(a).
$$
On the other hand [RESPONSE (1)](../trits/RESPONSE.md)
identifies this limit with the right side of (3). This uses
fixed i to identify the exact function. The uniform estimates
of RESPONSE can henceforth be used also when i grows.

## 2. The full-circle comparison

We prove
$$
      \boxed{\displaystyle
        \sqrt i\ \mathbb E_{a\bmod M_i}|C_i(a)|^2
                                   \longrightarrow 1/\sqrt\pi.}  \tag{5}
$$
First we show that the limit exists and equals $4K/\sqrt\pi$,
where K is the coefficient of $\Lambda(D)$ in ENTRANCE (4).
We explain its construction to avoid any hypothesis that a
nonconstant invariant label exists.

Use [RESPONSE (2)](../trits/RESPONSE.md), centering each
summand by subtracting $g(a)$ from $g(X)$. This leaves the
complete series unchanged because $\mathcal B(1,a)=0$.
In any finite truncation write $a=3w+z$ with $0\le z<3$.
Include the subtracted terms in the truncation, so the
coefficient list $(c_p(z))_p$ on the resulting arguments
$X_p$ sums to zero. For each pair of arguments let $h_{pq}(z)$
be the two-arm potential averaged over the stopping prefixes
of [ENTRANCE §4](../trits/ENTRANCE.md) after this substitution.
Thus one stops on a common fair binary tape when the two
denominators have cleared, and uses the integral affine arms
in the unread tape. These potentials are the same for all
observations considered here. Set
$$
  K_{\rm tr}=-\frac12\,\mathbb E_z
                 \sum_{p,q} c_p(z)c_q(z)\,h_{pq}(z)
$$
for uniform z. By the zero-sum identity for a square, the
truncation in ENTRANCE (4) has scaled limiting second moment
$K_{\rm tr}\Lambda(D)$. Indeed its pair limits are exactly
[ENTRANCE (1)](../trits/ENTRANCE.md) averaged over the stopping
prefixes. Neither this calculation nor the uniform tail
estimate of ENTRANCE §4 uses any invariant-label hypothesis.

For (5) we can take z uniform and w a fresh binary Haar tape.
To see this for finite truncations, every parity
$g_i(X_p)$ depends only on a modulo $2^{i+1}$. The rational
arguments have odd denominator, while
$T^l(2^la+b+j)$ is an integral affine function of a with
odd slope. The coefficient lists use only z. Thus the
complete period in a gives this product law exactly.

For a fixed pair and fixed stopping prefix of length $t_0$,
the remaining horizon is $i-t_0$. Normalize by using the
lower-grade state as Haar input. The other state is three
to the grade difference times that input plus an integer.
By [FUSION (2)][F] the mismatch probability of the two
terminal bits, multiplied by $\sqrt i$, tends to the
potential on this prefix divided by $\sqrt\pi$.
Identical arms give zero. Passing to signs multiplies
that probability by four in the squared distance.
The stopping truncation can be removed exactly as in
[ENERGY §2](../trits/ENERGY.md). For fixed arguments the
maximum clearance time has exponential tail. Up to $i/2$
the conditional nonfusion probability is
$O((B_p+B_q+t_0)/\sqrt i)$ with the argument costs B of
[WINDOW §2](../trits/WINDOW.md). Beyond $i/2$ use the
exponential tail directly. This proves the full-period
truncation limit $4K_{\rm tr}/\sqrt\pi$.

Finally the same uniform tail proof as in WINDOW §2 applies
in $i^{1/4}L^2$ here. The row of index l after centering has
supremum $O_A((1+l)^{-A})$ by RESPONSE and mean absolute
value $O((1+l)/\sqrt i)$ by the argument costs and counted
fusion through date i on the fresh tape. Take their geometric
mean and sum, then truncate the offsets in the finitely many
rows by absolute cost summability. Thus $K_{\rm tr}$ tends
to a nonnegative K, the full-period limit exists as claimed,
and ENTRANCE (4) holds with $K\Lambda(D)$ unconditionally.


## 3. Calibration by Fourier energy

Let $S_i$ be the cell average of U on the cells of length
$1/M_i$, defined by the slopes of V on these cells.
Then
$$
    \|S_{i+1}\|_2^2-\|S_i\|_2^2=\mathbb E_{a\bmod M_i}|C_i(a)|^2
$$
on the unit circle, by averaging the two child slopes.
We claim
$$
                        \|S_i\|_2^2\sim2\sqrt{i/\pi}.             \tag{6}
$$
To see this, write $M=M_i$. Each mode r contributes
$G_r e(ra/M)\int_0^1 e(rt/M)\,dt$ on cell a. For
$|r|<M/2$ the residues are distinct, so the squared norm
of just this part is the sum of squared moduli. By (2)
it is asymptotic to $2\sqrt{i/\pi}$. Indeed the multiplier
is bounded by one and uniformly tends to one on
$|r|\le M/i$, where the energy has the same asymptotic.

For $k\ge0$ take the band $M2^{k-1}\le |r|<M2^k$.
Each residue has $O(2^k)$ representatives and the
multiplier is $O(2^{-k})$. Thus by Cauchy–Schwarz and finite
Parseval its squared norm is at most
$$
            C 2^{-k}\sum_{\text{band}}|G_r|^2 .
$$
For fixed k this is $o(\sqrt i)$ by subtraction in (2).
The general bound $O(2^{-k}\sqrt{i+k+1})$ permits summing
the norms by dominated convergence after dividing by
$i^{1/4}$. This proves (6).

On the other hand the limit in §2 and the child slope
identity yield
$\|S_i\|_2^2/\sqrt i\to 8K/\sqrt\pi$.
Consequently $K=1/4$, proving (5) and the first part of (1).
Whenever a nonconstant invariant label exists the same
truncations applied to that label, of variance $V_0>0$,
give the coefficient $4V_0\sqrt{\mu/\pi}\,K$ by
[WINDOW §2](../trits/WINDOW.md). Comparison with
[WINDOW (3)](../trits/WINDOW.md) gives the asserted $\beta$.

## 4. A localized slope criterion

Put $W(x)=V(x)+V(2x)/2$. For $i=5n+1$ let
$$
   A_n(a)=M_i\left[
         2W((a+1/2)/M_i)-W(a/M_i)-W((a+1)/M_i)\right]
          = C_{5n+1}(a)+C_{5n}(a).
$$
By (3) and [RESPONSE (1)](../trits/RESPONSE.md),
the linear version of [TWO](../trits/TWO.md) has
$$
 Z_n(a)=-\tfrac12 b_n A_n(a)+O_\epsilon(n^{-1+\epsilon}).
$$
The error is uniform. Since the scaled second moment of
$Z_n$ is bounded by TWO and $n b_n^2\to1/\pi$, we get
$$
 J_n=\frac{\sqrt n}{4\pi}
    \mathbb E_{2^n\le a<2^{n+1}}|A_n(a)|^2+o(1).
$$
Thus all positive starts reach one exactly if
$$
     \boxed{\displaystyle
        \sqrt n\ \mathbb E_{2^n\le a<2^{n+1}} |A_n(a)|^2\to0,}   \tag{7}
$$
or equivalently if the lower Cesàro limit is zero.
This averages the Haar response on an interval at distance
of order $2^{-4n}$ to the right of zero with cells of length
of order $2^{-5n}$. Over a complete period, however,
$$
       \sqrt n\ \mathbb E_{a\bmod M_{5n+1}}|A_n(a)|^2
                                      \longrightarrow 2/\sqrt{5\pi}.
$$
The cross term is zero because translation by $M_{5n+1}/2$
changes only the sign of $C_{5n+1}$ by oddness of every
frequency. Apply (5) to both terms. Hence a bound treating
the physical location as arbitrary cannot give (7).

See [check_synthesis.py](check_synthesis.py) for finite
checks of the grid, the sign, the competing periods and the
energy identity before the limiting argument.

[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/PROFILE_ENERGY.md
[F]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/FUSION.md
[R]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/PRIMITIVE.md

