# Exponentially narrower samples for the one-bit criterion

**PROPOSED written theorem.** Use the notation $E_N,G_j,\pi_t$
of [TRANSFER](TRANSFER.md) and the inputs to that note and
[FINITE](FINITE.md). Define
$$
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 \beta=(1+\gamma/2)^{-1},\qquad
 \theta=\frac{\gamma}{1+\beta-\mu}.
$$
Here $\theta$ is about $1.174$, strictly smaller than
$\log_2 3$. Let $D=3^d$ and let A and X be integers,
$2^{(\theta+\epsilon)d}\le X\le D$ with fixed $\epsilon>0$.
For every integer $N\ge0$, uniformly in **all integer A**,
$$
 \boxed{\displaystyle
   \frac1X\sum_{A<p\le A+X} E_N(p/D)
      =\sum_{j=1}^N\pi_{N-j}(d)\,G_j(A/2^N)
                         +O_\epsilon(d^{-1/2}).}                 \tag{1}
$$
On the left use parity on odd-denominator rationals, or
equivalently apply $E_N$ on the integers to the representatives
of $pD^{-1}$ modulo $2^{N+1}$. The right side does not involve
the width X. Section 2 gives an error smaller than every
inverse power for comparing **two such widths**, even for
the whole joint law of count and terminal state at a sufficiently
late date. This proves cancellation on the difference of
the two actual progression averages.

In particular fix any $\epsilon>0$ and let
$h_d/\sqrt d\to+\infty$. For every sample
$$
       A\ge0,\qquad 2^{(\theta+\epsilon)d}\le X,\qquad
                                 A+X\le 2^{2d-h_d},
$$
the left side of (1) at $N=2d$ satisfies
$$
 \begin{split}
       &\longrightarrow0
                    &&\text{under universal positive convergence},\\
       &\liminf>0
                    &&\text{if even one positive integer fails}.
 \end{split}                                                       \tag{2}
$$
Here one may take $X>D$ as well. The dichotomy is uniform
over the indicated cuts. The common sign estimate needed
to settle Collatz is still open.

## 1. Forgetting a short real starting interval

Set $s=\lfloor\theta d\rfloor$, $H=\log_2(D/X)$ and
$\rho(y)=2^H\mathbf1_{(0,2^{-H}]}(y)$. We have both margins
$$
        s+H\le\gamma d-\epsilon d,\qquad
        \mu s+H\le\beta s-\epsilon d+O(1).
$$
With the notation for density transfer in CLOCK §1 we claim,
for every K,
$$
            \sum_q\|g^\rho_{s,q}-f_{s,q}\|_1\ll_{\epsilon,K} d^{-K}.
                                                                    \tag{3}
$$
It suffices to use $|q-s/2|\le\eta d$ for a sufficiently small
fixed $\eta>0$, since the other integrated masses form a
binomial tail. On the Fourier side use the exact product
$$
       \widehat g^\rho_{s,q}(\xi)
         =P_{s,q}(\xi)\widehat\rho(3^q2^{-s}\xi).
$$
At $|\xi|\le 2^{cs}$ for a sufficiently small fixed c,
coupling the same s outer bits and replacing the independent
input as in MARKS §2 costs exponentially little in squared
integral. The initial half moments are uniformly bounded.
Above this range the stationary terms have arbitrary inverse
powers in squared integral by MARKS (3).

For the actual terms take $b<\beta$ so close to $\beta$
that $s-\gamma q+H\le bs-c'd$ for some $c'>0$ on the retained
grades. Up to $2^{bs}$ apply FINITE (2) and the bound one on
the input transform. Above that cutoff use
$$
   |\widehat\rho(3^q2^{-s}\xi)|
                         \ll 2^{s-\gamma q+H}/|\xi|.
$$
The squared integral of $P_{s,q}$ on any full period of
length $2^s$ is $\pi_s(q)$ by the distinct offsets at a
common grade. The first piece up through $2^s$ therefore
costs exponentially little. Each subsequent period has
the extra squared reciprocal decay in its period index,
so their sum is exponentially small too. Use conjugation
for negative frequencies. Plancherel and Cauchy–Schwarz
on $[0,d^M]$, followed by the uniform half moments beyond
and a sufficiently large M, prove (3). In particular the
loss from the original density height $2^H$ is absorbed
using the second margin, even though H may be linear in d.

## 2. Exact grids at the intermediate date

At time s and grade $q\le d$ the image is $y/3^{d-q}$.
For a starting point $p/D$ with mass
$D^{-1}\rho((p-A)/D)$ the exact image mass at that grade
and label is
$$
       3^{q-d}\, g^\rho_{s,q}\big((y-2^{-s}A)/3^{d-q}\big).
$$
Use the inverse numerator as in FILTER §1. The same formula
holds with the initial density replaced by f. For
$|q-s/2|\le\eta d$ the residual exponent $d-q$ is bounded
below by a positive multiple of d. The variation of the
first density as a function on the real line is at most
$2^{1+H+s}3^{-q}\pi_s(q)$. Thus the total error from
replacing it by a mesh step function, integrated over the
cells, is $O(2^{H+s}/D)$, exponentially small by the
first margin. For the second use GRIDS (4), (6), uniformly
on the shifted grid, and the variation bound for the
smoothed functions as in CLOCK §2. This costs $O_K(d^{-K})$
for each K. Hence (3) carries over to the sum norm of
these actual masses. Both starting laws have mass one
to the indicated accuracy by normalization or the fine grid
estimate, and the retained grades already have that mass
by their integrals and the sampling bounds. Positivity thus
controls every omitted label, including any handling of
denominators after grade d.

We have proved a comparison of the entire joint law
$(Q_s,T^s)$ to the same law when the input masses are
$D^{-1} f((p-A)/D)$, with sum norm $O_{\epsilon,K}(d^{-K})$.
The bound persists at every $N\ge s$ by deterministic
evolution. It therefore also compares two admissible widths
at the same A. In particular use the width D, whose result
is $L^d Z_N(A/2^N)$ by TRANSFER §3. This proves (1)
for $N\ge s$. At $N<s$ the actual mean is exponentially
small by the binary period and $2^s/X\le2^{-\epsilon d}$.
The displayed binomial tail in (1) is exponentially small
as well since $s<2d$ by a linear gap.

The same comparison gives the all-orders joint clock
expansion CLOCK (1) for unrestricted consecutive numerators
$1\le p\le X$ and k=d. Indeed the time of odd departure
$d+1$ is already at or beyond s except at exponentially
small cost for both initial laws, by the count bound above.
The remainder is determined by $(Q_s,T^s)$. The odd initial
law also follows, by subtracting even p, using the comparison
at widths X and $\lfloor X/2\rfloor$ with a smaller $\epsilon$.

## 3. The one-sided consequence

First take $X\le D$. For $j\le C\sqrt d$ we have
$0\le2^{j-2d}A\le 2^{C\sqrt d-h_d}=o(1)$.
Therefore $G_j(A/2^{2d})=G_j(0)+o(1)$ uniformly there
by left continuity of f at each positive odd integer,
summability of its tail envelope, and vanishing for
nonpositive arguments. The signs have modulus one.
For $j>C\sqrt d$ the weights in (1) have total
$O(e^{-c C^2})$ with absolute constants by the fair
binomial tail. Let C increase after taking d large.
Thus we obtain the same answer up to $o(1)$ as
TRANSFER (7), proving (2). For $X>D$ partition the sample
into integer subintervals of lengths between $D/3$ and D
at large d and use the same argument with a smaller fixed
$\epsilon$. Uniformity in A is used here. No exceptional
starting residue or observation date is discarded in (2).
