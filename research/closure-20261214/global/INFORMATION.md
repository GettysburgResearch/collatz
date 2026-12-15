# Delayed words on any interval, down to a half-log shift

**Proposed written theorem.** Use the shortcut and any interval
of $2^L$ positive integers as in [GAUSSIAN](GAUSSIAN.md). Take
x uniform there. Read the m parities starting at an arbitrary
later date t, with $t\ge2$. Call this word Y. Its law has a
transition in total variation from fair to nearly singular.
Including the grade at the reading date moves the transition
by half a binary logarithm. We also determine the Shannon entropy
up to $O(\log(t+2))$, even for the full integer at the reading date.

This uses the strict trit estimate of
[PR 231, TERNARY_TRACE §1][R] and its indicated inputs. Compare
[PR 237, ARBITRARY §1][A] for first-order entropy on an arbitrary
fixed union of delayed blocks, including exponentially large
subsets, and [PR 237, MULTISCALE][F] for entropy of the Fourier
law on arbitrary intervals. [PR 237, RECOVERY][P] gives the
critical full-integer information limit on arbitrary intervals.
[PR 237, LATE][T] includes a sharper logarithmic term for the
full integer on an initial interval. Our estimates concern a single
block in the original probability law. No trajectory classification
is assumed.

## 1. Laws

Put $\gamma=\log_2 3$, $\mu=1-\gamma/2$, and let G be
$\operatorname{Bin}(t,1/2)$. Use the random variable
$$
                    Z=L-t+\gamma G .
$$
Write $Q_t$ for the actual grade, $U$ for the fair m-bit law
and $d_{\rm TV}$ for the supremum of the probability discrepancy
over events. Constants below are absolute unless subscripted.
For $m\ge C\log_2(t+2)$,
$$
 \begin{split}
 d_{\rm TV}(\mathcal L(Q_t,Y),\mathcal L(G)\otimes U)
          &= \Pr(Z<m)+O(t^{-1/2}),\\
 d_{\rm TV}(\mathcal L(Y),U)
          &= \Pr(Z<m)+O(t^{-1/2}\log(t+2)).
 \end{split}                                                       \tag{1}
$$
Whenever $\Pr(Z<m)\ge\epsilon>0$, in the same range,
$$
  \boxed{\displaystyle
 d_{\rm TV}(\mathcal L(Y),U)
          =\Pr\left(Z<m-\tfrac12\log_2 t\right)+O_\epsilon(t^{-1/2}).} \tag{2}
$$
For example, at $m=L-\mu t+O(1)$ the first distance is
$1/2+O(t^{-1/2})$ and the second is
$$
              \frac12-\frac{\log_2 t}{\gamma\sqrt{2\pi t}}
                              +O(t^{-1/2})
$$
by the ordinary binomial normal approximation. Both can be
read at every location, however large the translation.

More generally one can take $Y=T^t x\bmod M$ for **any** positive
integer M prime to three, $m=\log_2 M$, U uniform on the M
residues. Indeed the m-bit parity choice is a relabeling at $M=2^m$.

For the next statement any such M is allowed, without a lower
bound, and we include $Y=T^t x$ itself, with $m=\infty$. Take
$V=Y$ or $V=(Q_t,Y)$, put $I(V)=-\log_2\Pr(V=v)$ at the sample
$v=V$, and write $H(V)=\mathbb E I(V)$. There is a coupling with
G such that
$$
 \mathbb E\left| I(V)-\min(m,Z_+)\right|\ll \log(t+2).
                                                                    \tag{3}
$$
In particular $H(V)=\mathbb E\min(m,Z_+)+O(\log(t+2))$.
The estimate for the full integer is uniform even after the
ordinary size scale of the starting interval has been exhausted.
For instance at $L=\mu t+O(1)$,
$$
 H(T^t x)=\frac{\gamma\sqrt t}{2\sqrt{2\pi}}+O(\log(t+2)).
$$
Here $\mathbb E(G-t/2)_+=\sqrt{t/(8\pi)}+O(1)$ follows directly
by summing the binomial weights or by Stirling's formula.

## 2. The last strict date

Use the symbols $s,k,h,U_y(s,k),u(s,k)$ of [GAUSSIAN §1](GAUSSIAN.md).
Label a start by $(s,k)$ where s is the **last** strict date
through t for the score $D_i=22i-35Q_i$, and $k=Q_s$. Put
$$
              r=t-s,\qquad w=L-s+\gamma k,\qquad
              W=\min(m,w_+) .
$$
Use subscript 0 for the iid fair parity model of length t.
The label there has probability $\pi(s,k)a_r$ where $\pi(s,k)$
is the fair probability of a strict date s with grade k,
and $a_r$ is the fair probability that the score on the next r
bits never exceeds its initial value. In particular
$2^{-r}\le a_r\le C e^{-cr}$. On this model $|Z-w|\le r$ with
$G$ the full grade.

Here are the only analytic estimates used, from
[TERNARY_TRACE (3)][R]. We have
$$
  \sup_s\sum_k u(s,k)<\infty,\qquad u(s,k)\le C(1+s)^{-1/2},
\quad
  |U_y(s,k)-U_{y'}(s,k)|
          \le C_B (1+s)^{-1/2}(1+d)^{-B}
       \quad(y\equiv y'\bmod 3^d) .                              \tag{4}
$$
The first is [GAUSSIAN (2)](GAUSSIAN.md). For the next two
use the same convolution $U_y=K*J_y$. Binomial masses at dates
$s-i$ are $O((1+i)^{1/2}(1+s)^{-1/2})$. The signed arrays agree
at trit depth d through time d, and the absolute sums with
arbitrary time moments are bounded uniformly.

For $p(s,k)$ the actual probability of a label we have
$$
 \begin{split}
 p(s,k)&\le C u(s,k)e^{-c\min(r,w)} &&(w\ge0),\\
 \Pr((s,k),Y=v)&\le C u(s,k)(2^{r-w}+2^{-m}) &&(w\ge0),\\
 \#\{Y\mid (s,k)\}&\le C 2^W &&(\text{all }w).
 \end{split}                                                       \tag{5}
$$
Indeed the state y at s lies in an interval of length $2^w+C_0$,
and its multiplicity divided by $2^L$ is at most $2^{-w}u(s,k)$.
The first line tests the next $\min(r,\lfloor w\rfloor)$
bits over full periods as in [GAUSSIAN (3)](GAUSSIAN.md).
For the second line, on each residue class of y modulo $2^r$
the map $T^r y$ has step a power of three, hence is bijective
modulo M as the quotient by $2^r$ runs over M residues.
At $m=\infty$ use at most one preimage of v on that class.
The third line follows by counting possible y.

For finite M and $w\ge m+r$ we claim the absolute sum bound
$$
  \left\|\mathcal L((s,k),Q_t,Y)
       -\mathcal L_0((s,k),G)\otimes U\right\|_1
     \le \frac{C_B a_r}{\sqrt{1+s}}\,(1+w-m-r)^{-B}.             \tag{6}
$$
Both laws on the left are **restricted** to the one label,
without renormalization. In particular for $M=1$ this gives
$$
 |p(s,k)-\pi(s,k)a_r|
       \le \frac{C_B a_r}{\sqrt{1+s}}\,(1+w-r)^{-B}
                                  \qquad(w\ge r).                 \tag{7}
$$

To prove (6) take the interval at date s given by scaling the
original half-open interval by $2^{-h(s,k)}$, of length $2^w$.
Except at $O(1)$ endpoints its strict multiplicities divided
by $2^L$ are exactly $2^{-w}U_y(s,k)$ by the bounded intercept.
Replacing all endpoints by that convention costs
$O(2^{-w}/\sqrt{1+s})$ in the absolute sum. Write $g=w-m-r$
and replace each $U_y$ by its Haar average on trits of depth
$d=\lfloor g/(2\gamma)\rfloor$. By (4) this costs the right
side of (6), since at most $C2^w a_r$ integers pass the r-bit
suffix test. On a period of $3^d2^r M$ integers the trit
average is independent of the residue modulo $2^r M$.
Its mean is $\pi(s,k)$ by the legality probability $3^{-k}$
for each strict word. The suffix word is fair before the
admissibility test and the residual modulo M is uniform even
given it, by the same power-of-three step. This gives the
specified reference law. Incomplete periods at the ends cost
$O(2^{-g/2}a_r/\sqrt{1+s})$ by bounding their entire periods.
The endpoint error is also absorbed since $a_r\ge2^{-r}$,
proving (6).

## 3. Information at a sample

Write D for the label $(s,k)$ in this section. First compare
$I(D,Y)$ with W. Its expected excess above W, with negative
terms omitted, is at most $H(D)+O(1)$. Indeed, conditional
on D the probability that the conditional information exceeds
$W+b$ is at most $C2^{-b}$ by the support bound (5), and
$I(D,Y)$ adds just the information of D. In the other direction
(5) bounds the deficit pointwise by $O(1)+\min(r,w_+)$.
The expectation of this minimum is $O(\log(t+2))$. Where
$r\le w$, sum $C r e^{-cr}u(s,k)$ using (4). On $r>w$
the chance of $w>v\ge0$ is at most $C(t+1)e^{-cv}$ by
the same estimates. Integrate the smaller of this and one.
Removing D costs $H(D\mid Y)\le2\log_2(t+1)$ in expected absolute
difference, and adding $Q_t$ costs at most $\log_2(t+1)$.
This proves the comparison for V with W.

Next couple the label distributions, matching their common
mass and pairing the residuals arbitrarily. The cost to W is
at most the sum, over labels, of W times the absolute discrepancy
of label probabilities. Where $r>w$ this is $O(\log(t+2))$
for the actual law by the preceding argument and $O(1)$ for
the fair law by $w_+\le r$. Where $r\le w$, use (7) with $B=4$.
For fixed s the possible widths w are spaced by $\gamma$, so
summing with weight $W\le w$ costs $O((1+r)a_r/\sqrt{1+s})$.
This is summable uniformly in t. Finally in the fair model
changing W to $\min(m,Z_+)$ costs at most $\mathbb E_0 r=O(1)$.
Lifting the coupling by conditional sampling proves (3).

## 4. Total variation with and without the grade

Call $w\ge m+r$ the wide labels. By (6) with $B=3$ the total
error over these labels is $O(t^{-1/2})$, again by spacing in k
and exponential decay in r. On the fair model this region implies
$Z\ge m$ and misses at most $O(t^{-1/2})$ of that event. Indeed
a missed label has $|w-m|\le r$, with probability summed over k
at most $C(r+1)a_r/\sqrt{1+s}$ since
$\pi(s,k)\le C/\sqrt{1+s}$. Thus the wide sublaw of $(Q_t,Y)$
differs in absolute sum by $O(t^{-1/2})$ from
$$
       {\bf1}_{G:\,L-t+\gamma G\ge m}\mathcal L(G)\otimes U .
                                                                    \tag{8}
$$
The notation means restriction in the first coordinate.
The wide sublaw of Y alone therefore equals
$\Pr(Z\ge m)U$ up to the same error. This proves the common
upper bound in (1).

Fix $w_0=D_0\log_2(t+2)$ with $D_0$ a sufficiently large absolute
constant. For $r>w>w_0$ the entire actual mass is $O(t^{-2})$
by (4)–(5), and the fair mass obeys the same bound by $a_r$.
Take the constant C in the lower bound on m sufficiently
large in terms of $D_0$. Uniformly for
$$
              m-\log_2(t+2)\le b\le m,\qquad \theta=\pm3 ,
$$
the aggregate probability of the small labels satisfies
$$
 \Pr\{w\le w_0\ \text{or}\ w<b+\theta r\}
                    = \Pr(Z<b)+O(t^{-1/2}).                       \tag{9}
$$
To see this, compare the **complement** to the fair model.
Discard $r>w>w_0$ at the stated cost and use (7) on the rest,
with total cost $O(t^{-1/2})$. There the fair test differs
from $Z\ge b$ only within $|w-b|\le4r$, of probability
$O(t^{-1/2})$ as above. A missing fair case $w\le w_0$
with $Z\ge b$ requires $r\ge b-w_0$ and has negligible mass.

For $\theta=-3$ the labels in (9) use at most $O(2^b)$
possible pairs $(Q_t,Y)$. Those with $w\le w_0$ cost at most
$O((t+1)^3 2^{w_0})$ possibilities by (5). For $w>w_0$
at fixed r, sum the support bound $C(r+1)2^w$ over k with
$w<b-3r$ and then over r to get $O(2^b)$. Since each
atom of the reference product is $O(2^{-m}/\sqrt t)$,
using $b=m$ proves the first lower bound of (1).
For Y alone take $b=m-\tfrac12\log_2 t$. The mass of these
readings under U is $O(t^{-1/2})$, proving the lower bound
in (2) unconditionally, and hence the lower bound in (1)
by the binomial point estimate.

It remains to sharpen the upper bound for Y. Suppose
$\Pr(Z<m)\ge\epsilon$. Use
$$
            b=m-\tfrac12\log_2 t+B_\epsilon
$$
for a large fixed $B_\epsilon>0$, and take t sufficiently
large. Drop the small labels in (9) with $\theta=3$ and the
exception $r>w>w_0$. The remaining labels outside the wide
region satisfy
$$
                   b+3r\le w<m+r .
$$
In particular $r=O(\log t)$, $s\asymp t$. By (4)–(5) the
contribution at any one value of Y from these intermediate
labels is at most
$$
  \frac{C2^{-m}}{\sqrt t}
       \sum_{r,k:\ b+3r\le w<m+r}(2^{m+r-w}+1)
    \le C2^{-m}\left(2^{-B_\epsilon}
                             +\frac{\log^2(t+2)}{\sqrt t}\right).
$$
This is at most $\epsilon 2^{-m}$ by the choices of
$B_\epsilon,t$. Together with the approximation to the wide
part from (8), the retained measure is therefore dominated
by U up to $O(t^{-1/2})$ in total excess. The positive excess
of the full law is at most the dropped mass plus this error.
By (9) and the binomial point estimate this proves (2).

In particular the half-log shift comes from dropping the
grade coordinate. In the comparison product each individual
grade has probability $O(1/\sqrt t)$, whereas for the word
alone the reference atom has probability exactly $2^{-m}$.
These statements give no estimate of the sign bias of one
delayed parity bit after contraction.

Run `python -B check_information.py` for independent finite checks of
the label partition by inversion and the exact CRT period used in (6).

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md
[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/ARBITRARY.md
[F]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/MULTISCALE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/RECOVERY.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/LATE.md
