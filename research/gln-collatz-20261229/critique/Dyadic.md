# Dyadic point samples read from one infinite tape

**Explore · PROPOSED · source-qualified.** The effective
binary depth in the stationary phase statistic can be a
positive fraction of the grade, or nearly twice the grade,
if one permits typical samples. Here we give a simultaneous
estimate for **one** infinite binary tape. There is an
exponentially small exceptional set estimate at proportional
depth. No evaluation of the missing lower bound follows.

Use the positive real density f and the following precise version
of the statistic of [PR 239, Asymmetry (4)][asym],
$$
 B_a(J)=\sum_{h\ge1}\sum_{z\ {\rm odd\ signed}}
        f(z+2^ha)\,\mathbf1_{Q_h(z)\le J},\qquad B_a(0)=0.
$$
Here the shortcut is $T(x)=(3^e x+e)/2$ for $e=x\bmod2$,
on **signed** integers. The grade $Q_h(x)$ counts odd
departures through h steps. Take as inputs
$f(x)=0$ for $x\le0$, $0<f(x)\ll(1+x)^{-2}$ for $x>0$,
and $\sum_{y>0\ \rm odd}f(y)=1/2$. Also take the bounded
doubling coboundary of [PR 237, Mismatch (2)][mismatch],
$$
   H(t)=\sum_{z\ {\rm odd\ signed}} f(z-2t)
            =\tfrac12+\Theta(2t)-\Theta(t)
       \quad\text{for all real }t .
$$
The fixed-depth scalar comparison of
[PR 232, Dynamics Solenoid §7][dyn] and the single-grade,
per-cell comparison of [PR 239, Torsion][torsion] are
related. We use the early and late split from Torsion.
Here we sum over grades first, centered at any base phase
satisfying a linear growth bound. This gives exponential
tails **uniform over ranges of grades and depths** with
a common sample. We make no comparison of lifts at a
single grade.

## 1. Uniform estimate

Fix $\beta\in[0,1)$ with $B_\beta(n)\ll_\beta 1+n$.
Write $B_\beta(u)=B_\beta(\max(0,\lfloor u\rfloor))$ for
real u. In particular $\beta=0$ works by the clock estimate
in §3. Let U be Haar on the binary integers, meaning that
its successive digits are independent fair bits. Set
$$
      A_b=[U]_{2^b}\in[0,2^b),\qquad
      a_b=(\beta-A_b)/2^b,\qquad k=J-b/2 .
$$
Take $N\ge1$, $1\le v\le L$. Except for tapes of probability
$O(e^{-v^2/(2N)})$, the inequalities
$$
 \boxed{\quad
 B_\beta(k-v)-E\ \le\ B_{a_b}(J)-b/2\ \le\ B_\beta(k+v)+E
       \quad}                                                    \tag{C70}
$$
hold **simultaneously** for integer $1\le b\le N$ and
$L\le k\le2L$, with
$$
       E=C_\beta\left(1+(L+\sqrt N)e^{-v^2/(2N)}\right).
$$
One can take the probability bound with an absolute constant
for a suitable $C_\beta$. Conditioning on U odd costs at most
a factor two.

## 2. Proof

For Haar input X, the map from the first n binary digits
to the n shortcut parities is a bijection. Indeed changing
an input by $2^j$ times an odd number preserves the first j
parities and changes the next. Thus
$$
 \Pr\left(\max_{h\le N}|Q_h(X)-h/2|\ge w\right)\le 2e^{-2w^2/N}.
                                                                    \tag{C71}
$$
This follows from the exponential martingale for fair bits,
using $\cosh(t/2)\le e^{t^2/8}$ and stopping at first
passage separately for each sign. It applies to the
digits from any fixed position of U, translated by an
integer or multiplied by an odd unit. No independence
between different arms is needed.

**Early dates.** Summed through $h=b$ with no grade cap,
the weights in $B_{a_b}$ give exactly
$b/2+\Theta(-2^b a_b)-\Theta(-a_b)$ by telescoping. To
bound the loss from the cap put $m=b-h$, $A_0=0$ and
$z=r+(A_b-A_m)/2^m$. Then the weight is
$$
        f(r+(\beta-A_m)/2^m)\ll (1+|r|)^{-2}.
$$
For fixed $m,r$, as b varies, the input z modulo $2^h$
is given by the first h digits of the **same** translated
tape $r+(U-A_m)/2^m$. Discarding a term requires
$Q_h(z)-h/2> k+m/2\ge L+m/2$. A random bound for the
total discarded weight, valid simultaneously for all b,J
in the range, is the sum over all $m\ge0$ and signed r
of the weight envelope times that maximal event in
(C71). Its expectation is
$$
       \ll\sum_{m\ge0} e^{-2(L+m/2)^2/N}
                         \ll \sqrt N\,e^{-2v^2/N}.
$$
For a fixed b, there is only one h for each m in this
sum. We did not take a sum over b.

**Late dates.** At $h=b+t$, $t\ge1$, put $z=r+2^t A_b$
for odd signed r. Set $q=Q_t(r)$ and $x=T^t r$. Then
$$
   f(z+2^h a_b)=f(r+2^t\beta),\qquad
   Q_h(z)=q+Q_b(x+3^q A_b).
$$
These are exact since the first t parities agree. For
each $t,r$, the last grade uses the same Haar tape
$x+3^q U$ at every b.

Write $D_q(\beta)=B_\beta(q)-B_\beta(q-1)$. It is the
total weight of $t,r$ at grade q. For the lower estimate
in (C70), any lost term with $q\le k-v$ requires deviation
at least v in (C71). For the upper estimate any extra term
with $q>k+v$ requires deviation at least
$\max(v,q-2L)$. Sum the full weights times the respective
maximal event indicators over the relevant arms. Using all
$q\le4L$ for both estimates with threshold v, and $q>4L$
for the upper estimate with threshold $q/2$, the combined
expected cost is
$$
 \ll B_\beta(4L)e^{-2v^2/N}
        +\sum_{q>4L} D_q(\beta)e^{-q^2/(2N)}
 \ll_\beta (L+\sqrt N)e^{-v^2/N}.
$$
For the last inequality separate $e^{-v^2/N}$ on the tail
and use $\sum_q D_q(\beta)e^{-q^2/(4N)}\ll_\beta\sqrt N$
by linear growth. Again the random bound is simultaneous.
Markov's inequality on the two costs proves (C70).

## 3. Consequences for one tape and finite grids

Write $B=B_0$. For odd $y>0$, let $L_j(y)$ denote the time
through j next-odd transitions, past all intervening
halvings. Then
$$
         B(j)=\sum_{y>0\ \rm odd} f(y)L_j(y),\qquad
                   B(j)\le j+O(1).
$$
Indeed $Q_h(y)\le j$ exactly through $L_j(y)$. Multiplying
the odd recurrences gives $L_j(y)\le 2j+\log_2 y$.
For any y failing to reach 1 one can replace 2 by
$\log_2(10/3)<2$ because the odd values are all at least 3.
Thus if any positive integer fails, its odd part has positive
f-weight and
$$
                B(j)\le (1-\delta)j+O(1)                         \tag{C72}
$$
for some fixed $\delta>0$. Under ordinary convergence
$B(j)/j\to1$ by dominated convergence.

For $\beta=0$ take any fixed $0<\eta<1$.
If there is a failure, choose $v=\delta k/4$ with
$\delta$ reduced to at most $1/2$, $N=b$ and $L=k$ in
(C70). For $\eta b\le k\le b/\eta$, all sufficiently large b,
and $A$ uniform in $[0,2^b)$,
$$
      \Pr\left(B_{-A/2^b}(J)>J-\delta k/2\right)
                              \ll_\eta e^{-c_{\eta,\delta} b}.
                                                                    \tag{C73}
$$
This follows from (C72) and the upper inequality. The same
estimate works for arbitrary $k$ with $k/\sqrt b\to\infty$
after replacing the exponential by $\exp(-c_\delta k^2/b)$.
Here the event is empty if the resulting upper bound on
the exceptional proportion is smaller than $2^{-b}$.

Consequently even **$2^{b-o(b)}$** samples in the complete
dyadic grid with $B_{-A/2^b}(J)\ge J-o(b)$ at a common
proportional depth along a sequence would suffice to prove
ordinary convergence. Under convergence, for every fixed
positive tolerance times b the fraction missing that
threshold is exponentially small by the lower inequality
of (C70). The estimate (C73) does not treat a prescribed
sample such as $A=0$.

There is also a probability-one dichotomy. Take one tape U
and $\beta=0$. Simultaneously along **all** sequences
of positive integers $b\to\infty$, J with
$$
            k=J-b/2\le b^2,\qquad
             k/\sqrt{b\log\log b}\to+\infty ,
$$
we have
$$
 \frac{B_{a_b}(J)-b/2}{k}
  \quad\begin{cases}
   \longrightarrow 1 & \text{under ordinary convergence},\\
   \le 1-\delta+o(1) & \text{under (C72)} .
  \end{cases}                                                     \tag{C74}
$$
For the proof take $N=2^m$, $N/2<b\le N$ and
$v=\sqrt{10N\log m}$. Use powers of two L between v and
$N^2$, only $O(m)$ of them. The exceptional probabilities
sum over m. The first Borel–Cantelli lemma gives simultaneous
(C70) eventually almost surely. In the indicated range
$v=o(k)$ and $E=o(k)$. This proves (C74). The upper cap
$b^2$ on k may be removed by the elementary late-date
sandwich with grade error b and early mass $O(b)$ when
$k>b^2$.

For a general fixed base phase satisfying §1 this same
proof gives (C70) with $v=o(k)$ and $E=o(k)$ on that
probability-one event. For a fixed $\beta\in\mathbb Z[1/6]$
in $[0,1)$, [PR 239, Rational][rational] gives the same
ordinary dichotomy using its input estimates. There is
no assertion of simultaneous uniformity over all real
base phases.

Run [check_dyadic.py](check_dyadic.py) with
`python3 -B check_dyadic.py` to test the signed splitting,
the grade tape identities and the exact binomial
multiplicities at small depths. This check makes no
numerical assumption about f.

[asym]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/ASYMMETRY.md
[torsion]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TORSION.md
[rational]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RATIONAL.md
[mismatch]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/kernel/MISMATCH.md
[dyn]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/DYNAMICS_SOLENOID.md
