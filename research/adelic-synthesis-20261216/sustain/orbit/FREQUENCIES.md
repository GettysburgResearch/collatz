# An ordinary displacement as a Fourier frequency at ratio three fourths

**Proposed reduction in both directions.** It uses the elementary pair
estimates in [Clearing](CLEARING.md). The contraction here is exactly
$3/4$ because two shared shortcut steps with one odd departure have
this multiplier. A near-integer test at this ratio is relevant even
when the observed pair has seen many separate active intervals.

## 1. Comparison with a biased Bernoulli convolution

Let $D$ be a nonzero ordinary integer, $L=\log(2+|D|)$ and
$K(D)=\lim_n\mathbb E|p_n(X+D)-p_n(X)|$ in the binary Haar experiment.
Set $\lambda=3/4$. Fix $0<p<1$ with $p\ne1/2$, and let $\nu_p$ be
the law on the real line of $\sum_{j\ge0}Z_j\lambda^j$ for independent
bits with $\Pr(Z_j=1)=p$. Use the convention $e(t)=\exp(2\pi i t)$.
Define
$$
       \mathcal B(D)=\sum_{j\ge0}\|\lambda^j D\|^2,\qquad
              \|t\|=\operatorname{dist}(t,\mathbb Z).
$$
We obtain
$$
 \boxed{\quad
   \frac{K(D)}{L^{1/4}}\ll \mathcal B(D)
    \asymp_p -\log|\widehat\nu_p(D)|
    \ll_p \sqrt L\,K(D).
 \quad}                                                         \tag{1}
$$
Two consequences follow.

* A bound $|\widehat\nu_p(D)|\ll |D|^{-\delta}$ with any fixed
  $\delta>0$ at the integer frequencies would imply the sharp
  **order** $K(D)\asymp\sqrt L$ for all integers.
* A uniform lower bound $K(D)\gg L^{1/4+\delta}$ for integers
  would imply $|\widehat\nu_p(t)|\le\exp(-c_p(\log |t|)^\delta)$
  for every sufficiently large **real** frequency $t$.

These are implications, with neither hypothesis assumed proved.
For the middle comparison use
$$
        -\log|\widehat\nu_p(t)|
          =-\tfrac12\sum_{j\ge0}
             \log\!\big(1-4p(1-p)\sin^2(\pi\lambda^jt)\big).
$$
The bias keeps the factors uniformly away from zero. Each summand
is comparable to $\|\lambda^jt\|^2$ with constants depending on $p$.
Also $\mathcal B$ changes by $O(1)$ on moving $t$ to the nearest integer
by the Lipschitz bound on squared distance and geometric summation.

## 2. Shared intervals give a stronger arithmetic test

For any fixed $a>0$ put $k_j=\lceil a\sqrt j\rceil$. For every
integer $M\ge1$,
$$
 \boxed{\quad
  \#\big\{1\le j\le M:
     \operatorname{dist}\big(D\lambda^j,6^{k_j}\mathbb Z\big)
                                     >2^{-k_j}\big\}
               \ll_a \sqrt M\,K(D) .
 \quad}                                                         \tag{2}
$$
In particular a sequence with $K(D)=o(\sqrt L)$ would have almost
all these frequencies very near simultaneous binary and ternary
multiples for every fixed choice of $a$, with $M\asymp L$.

For the proof take $t=2j$, $h=\lceil C_a\sqrt j\rceil$, $s=t-h$
for sufficiently large $j$, and write $p_i$ for the first-arm
count. There is an event of probability at least $c_a>0$ on which
$$
    k_j\le j-p_t\le k_j+\sqrt j,\qquad
    p_t-p_s\le0.55h,\qquad
    \max_{i=1,2} R_s^{(i)}\le 2^{\sqrt j},
$$
where $R_s^{(i)}$ are the intrinsic affine corrections of the arms.
Indeed the first condition has limiting positive probability by
the binomial limit. Failure of the next two has probability $o(1)$
by the binomial tail and $\mathbb E R_s^{(i)}=s/4$ respectively.

Recall that an active step begins at nonzero gap or departs from zero.
If all steps in $[s,t+k_j)$ are inactive, the state difference $d_t$
at the count tie at $t$ is an integer divisible by $2^{k_j}$.
The intrinsic difference has contracted over the preceding $h$
shared steps, giving
$$
 \begin{aligned}
    D\lambda^j
       &=3^{j-p_t}\big(d_t-R_t^{(2)}+R_t^{(1)}\big),\\
    3^{j-p_t}|R_t^{(2)}-R_t^{(1)}|
       &\le 3^{k_j+\sqrt j}\,2^{\sqrt j}
                         (3^{0.55}/2)^h\le2^{-k_j}
 \end{aligned}
$$
on the indicated event, by taking $C_a$ large enough.
The integer $3^{j-p_t}d_t$ is a multiple of $6^{k_j}$.

Thus for every exceptional $j$ in (2), its test window contains an
active step with probability at least $c_a$. All windows lie within
the first $n=\lceil(3+a)M\rceil$ steps for large $M$. Every active
excursion contributes at most its length within the horizon plus
$O_a(\sqrt M)$ possible window centers, since the centers are distinct
integers and the windows have radii $O_a(\sqrt M)$. Their expected
total is $O_a(\sqrt M\,K(D))$ by [Triangles (5)](TRIANGLES.md).
This gives (2), absorbing the bounded initial range since $K(D)\ge1$
by the certain departure after the initial $v_2(D)$ shared steps.

Choose $M=\lceil\log(2+|D|)/\log(4/3)\rceil$. In $\mathcal B(D)$
the tail beyond $M$ costs $O(1)$ by geometric summation. On the good
indices from (2) the total is bounded by $\sum_{j\ge1}2^{-2k_j}$.
This proves the upper bound on $\mathcal B(D)$ in (1).

## 3. Reconstruction from short Fourier defects

Let $n_j$ be a nearest integer to $D\lambda^j$, choosing either one
at half-integers. Thus $n_0=D$, and $n_j=0$ beyond $O(L)$ dates.
Write
$$
        c_j=3n_j-4n_{j+1},\qquad
        D=\sum_{j\ge0} c_j\,\frac{4^j}{3^{j+1}} .               \tag{3}
$$
The identity is a finite telescoping sum. The integers $c_j$ have
magnitude at most three, and each nonzero $c_j$ forces
$\max(\|D\lambda^j\|,\|D\lambda^{j+1}\|)\ge1/7$.
Thus at most $98\mathcal B(D)$ terms are nonzero.

The extension of $K$ to the additive group $\mathbb Z[1/3]$ is
subadditive by the triangle inequality on each finite count
difference and translation invariance of binary Haar measure.
For the term $4^j/3^{j+1}$ the first $2j$ steps are shared, with
$A\sim\operatorname{Bin}(2j,1/2)$ odd steps, leaving displacement
$3^{A-j-1}$ and a fresh first state. Hence [Clearing (1)](CLEARING.md)
gives
$$
        K(4^j/3^{j+1})=\mathbb E K(3^{A-j-1})
             \ll\mathbb E\sqrt{1+|A-j-1|}\ll(1+j)^{1/4}.
$$
Apply subadditivity to (3) to conclude
$K(D)\ll L^{1/4}\mathcal B(D)$ as claimed.

This direction highlights a restriction on improvements above
exponent $1/4$. One needs to exploit the way the rational terms
in (3) add to an **ordinary integer**, or otherwise prove strong
Fourier decay for the indicated measure. The presence of rare
individual large holds alone does not supply either conclusion.
