# The complete frequency response of the ordinary inverse clock

**Explore · PROPOSED, source-qualified written proof.** Keep the
odd shortcut, notation and proposed inputs of [Expansion](Expansion.md)
and [Landscape](Landscape.md). In particular we use the absolute
defect estimate (3) of Expansion and the ordinary lag sums of
[PR 246, Slices (1), (6)][slices]. For comparison [ClockMass
§§1–3][clock] obtains the discrete heat approximation at fixed
odd grade in an escaping component, and [Increments (4)][increments]
gives a moving signed profile for the first trit difference.
[Boundary][bound] separately detects dense radial singularities
and the discrete heights of escaping odd starts by testing
irrational phases in a second-power sum. Here we use the full
inverse clock with a variable frequency,
including frequencies arbitrarily close to the exceptional ones.
One side of the transition has absolute sum norm of constant
order if there is escape and the other can grow linearly in the
number of gaps. No positive lower bound is asserted without an
escape assumption.

## 1. A complex row

Let $t$ be real. At the odd representatives $y\in I_n$ use
$$
 B_{n,t}(y)=
  \frac{3^n}{y}\mathbb E_{1/2}
    [\mathbf1_{X_n=y}\exp(it\log(3^n2^{-S_n}/y))]
   =\sum_{x:\Phi^n x=y}(w_n(x)/x)^{1+it}.                         \tag{10}
$$
All powers of positive numbers use the real logarithm. This
finite trit experiment uses **fair** gaps. The extra factor
$e^{it(n\log 3-\log y)}$ has modulus one. Increasing $t$
by $2\pi/\log 2$ only multiplies each row entry by this
factor with $t$ replaced by the period.

Write
$$
 R_t=(2^{1+it}-1)3^{-it},\qquad
 N_t=\sum_{m=0}^n |R_t|^{-m}.
$$
The resonance set $\Lambda=(2\pi/\log 2)\mathbb Z$ is exactly
where $|R_t|=1$. For $t$ approaching zero,
$\log|R_t|=(\log 2)^2 t^2+O(t^4)$.

Take the components $C$, chosen rays $y_{C,j}$ and natural
masses $H_C$ of Landscape. The lag $k(x)$ of an odd member
of $C$ is $j-i$ if $\Phi^i x=y_{C,j}$, independent of the
meeting used. Define
$$
 V_{C,k}(t)=\sum_{\substack{x\in C,\ x\ \mathrm{odd}\\k(x)=k}}
                        (w(x)/x)^{1+it}.                          \tag{11}
$$
Each sum converges absolutely by Slices. We use sum norm for
the **values of these sums after taking their internal phases
into account**.

## 2. Away from resonance

For every compact $K\subset\mathbb R\setminus\Lambda$ one has
$$
 \begin{split}
 &\sum_{C,k}\sup_{t\in K}|V_{C,k}(t)|<\infty,\\
 &\lim_{n\to\infty}\sum_{y\in I_n}
  \sup_{t\in K}\left|B_{n,t}(y)-
    \sum_C\sum_{k\ge-n}V_{C,k}(t)\mathbf1_{y=y_{C,n+k}}\right|=0.
                                                                    \tag{12}
 \end{split}
$$
All $y$ sums use positive odd integers. In particular for fixed
nonresonant $t$ the limit of the sum of moduli is
$\sum_{C,k}|V_{C,k}(t)|$. If there is any escaping component,
this is **positive for almost every real frequency**, and also
for all frequencies sufficiently close to but outside $\Lambda$.
If there is no escape, it vanishes everywhere off $\Lambda$.

To prove this, use (2) and the identity preceding (4) of
Expansion with $\lambda=it$. They hold by absolute convergence.
In particular
$$
 L_m(it,x)=
 \sum_{i\le m,u}R_t^{i-m}
                  e^{it(i\log3-u\log2)}J_i(u,x).                 \tag{13}
$$
Thus on $K$ the supremum of $|L_m|$ is $O_{K,A}((1+m)^{-A})$
for every $A$, by (3) of Expansion and geometric damping of
the terms $i\le m/2$. The same bound holds for each fixed
derivative in $t$, by increasing the polynomial weights in (3).
By the short record estimate of Expansion §3, short records
contribute $o(1)$ to (12), since the extra factor $O(n+1)$
from source octaves is harmless against the convolution of
exponential decay in $d$ and rapid decay in $m=n-d$.

A long-record source $x$ costs $O_K(1/x)$ in the same norm since
$\sum_m\sup_{t\in K}|L_m(it,x)|$ is bounded. These costs are
summable. At fixed $x$ all but a bounded number of remaining
dates $m=n-d$ are negligible uniformly in $n$, with arbitrarily
small error as that bound grows. On each fixed $m$ there is
decay to zero if some forward record inequality fails or if
the orbit reaches a cycle. Otherwise $(w_{n-m}(x)/x)^{1+it}$
tends uniformly on $K$ to $(w(x)/x)^{1+it}$, and the output
is at $y_{C,n+k(x)-m}$ for all sufficiently large $n$, within
$I_n$. Consequently (12) holds with the provisional coefficients
$$
 \sum_{\substack{x\in C,\ x\ \mathrm{odd},\ \mathrm{all\ record\ inequalities}\\ m\ge0,\ k(x)-m=k}}
               (w(x)/x)^{1+it} L_m(it,x).                        \tag{14}
$$
This representation in particular gives uniform summability
over $(C,k)$ of the suprema of all fixed derivatives on $K$.
Indeed $w(x)$ is bounded below on escaping trajectories by
the simple-path estimate in Flux, so derivatives of the first
factor cost only powers of $\log(2x)$.

At the single point $y=y_{C,n+k}$ multiply (10) by
$w(y)^{1+it}$. The resulting sums over $x$ are the partial
sums of (11) on the increasing sets in Slices (6), which
exhaust that lag. Since $w(y)\to1$, (14) equals (11).

For the positivity assertion choose one occupied lag of one
escaping component. With $\mathcal P(x)=x/w(x)$ on that
component we have
$\mathcal P(\Phi x)=3\cdot2^{-g(x)}\mathcal P(x)$.
Hence within this lag all $\mathcal P(x)$ differ by powers
of two. There is a least one $P_*$ since all are at least
one. If $a_l$ counts the occurrences of $2^l P_*$, then
$$
     V_{C,k}(t)=P_*^{-1-it}
             \sum_{l\ge0}a_l 2^{-l}\exp(-ilt\log2).
$$
The series defines a continuous function on the closed unit
disk in the variable $\exp(-it\log2)$, analytic inside and
nonzero at zero. Its boundary values cannot vanish on a set
of positive length. Indeed apply the submean inequality for
the logarithm on concentric disks, bound the logarithm above
by $\log\sum a_l2^{-l}$ and use Fatou's lemma. At each point
of $\Lambda$ the modulus itself is $V_{C,k}(0)>0$. This proves
the assertions.

## 3. All distances to a resonance

By the exact phase shift in §1 it suffices to work with
$t\to0$ simultaneously with $n\to\infty$. The complex analogue
of Landscape (6) is
$$
 B_{n,t}(y)= R_t^{-n} y^{-it} D(y)
       +\sum_C H_C\sum_{j=0}^n R_t^{j-n}\delta_{y_{C,j}}(y)
       +o_{\ell^1}(N_t) .                                        \tag{15}
$$
No assumption is made about a limit of $nt^2$ here. The first
two terms have different phases on the same entries.

Indeed uniformly for small $|t|$,
$$
 L_m(it,x)=R_t^{-m}H(x)
       +O_A\left(|t|e^{-ct^2 m}+(1+m)^{-A}\right).
$$
For $i\le m/2$ in (13) use
$$
 |R_t^i e^{it(i\log3-u\log2)}-1|
                  \ll |t|(1+i+u)|R_t|^i
$$
by telescoping or differentiation. Sum with (3) of Expansion.
The remaining tail in both expressions, including $i>m$ in
$H$, is rapidly small.

Use this estimate in the exact record formula (2) of Expansion.
For short records the total replacement error is bounded by
$$
 O_A\left((n+1)\sum_{d=0}^n e^{-c_1d}
       (|t|e^{-ct^2(n-d)}+(1+n-d)^{-A})\right)=o(N_t)
$$
since $N_t\asymp\min(n+1,1/t^2)$, taking $1/0=\infty$.
Also the factor $R_t^d A_d^{it}$ in the resulting short
term can be replaced by one at the same precision, using
$|R_t^d A_d^{it}-1|\ll |t|d|R_t|^d$. The short tail $d>n$
has exponentially small cost. The long-record replacement
error is $O(1+|t|N_t)$ by summability over the starts.
The same finite-start argument as in Landscape §2 now
applies, since $R_t\to1$, $N_t\to\infty$, and at a fixed
escaping source the factor $(w_d(x)/x)^{1+it}$ tends to
$w(x)/x$ as $d\to\infty$. This proves (15).

## 4. An integrated experiment with no bias

Let $b=(\log2)^2$ and $H_{\rm tot}=\sum_C H_C$. With $f_q(a)=\min(1,a)^q$
for $q>1$, let $J=[-\pi/\log2,\pi/\log2]$. Then
$$
 \boxed{\begin{aligned}
 \lim_{n\to\infty}\frac1{\sqrt n}\int_J\sum_{y\in I_n}
        |B_{n,t}(y)|\,dt
       &=\frac{\sqrt\pi}{\log2}
                \left(\frac{\log3}{2}+2H_{\rm tot}\right),\\
 \lim_{n\to\infty}\frac1{\sqrt n}\int_J\sum_{y\in I_n}
          f_q(|B_{n,t}(y)|)\,dt
       &=\frac{2\sqrt\pi}{\sqrt q\log2}\sum_C H_C^q .
 \end{aligned}}                                                  \tag{16}
$$
All periodic targets remain in both sums. No reversal of
limiting density and high-frequency averages is needed.

At $t=z/\sqrt n$ for fixed real $z$, the two integrands,
divided by $n$, have respective limits
$$
    \tfrac12(\log3)e^{-bz^2}
      +H_{\rm tot}\int_0^1 e^{-bvz^2}\,dv,\qquad
           \sum_C H_C^q\int_0^1 e^{-qbvz^2}\,dv.
$$
In fact (15) costs $o(1)$ at that normalization by the Lipschitz
property. The sum on the first term there uses Landscape (7),
including $D(y)\to0$, so it is negligible for $f_q$. For any
fixed finite set of rays the first term on their sites also
has negligible total divided by $n$, by the same decay.
The rest of the rays can be dropped with arbitrarily small
cost by summability. Now take Riemann sums on the retained
rays, where the cap is inactive since $H_C\le\nu<1$.

Finally the sum of moduli in (16) is bounded on $J$ by
$$
                          C\frac{n+1}{1+nt^2}.
$$
On compact subsets away from zero this follows from (12).
Near zero it follows from (13) by bounding $L_m$ by
$C_A(e^{-ct^2m}+(1+m)^{-A})$, then using the short and long
sums as in §3. Thus after the change to $z$, extension by
zero outside the scaled interval and dominated convergence
are valid. Gaussian integration gives (16).

The second statistic would rule out escape if one could prove
that its limit is zero. The absolute upper bound just proved
allows a nonzero limit. The open issue is cancellation or
delocalization inside the shrinking frequency range of (15).

[slices]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/SLICES.md
[increments]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/INCREMENTS.md
[clock]: https://github.com/GettysburgResearch/collatz/blob/9de11e92e6ac5314d19a4537510e239667053400/research/gln-collatz-20261229/geometry/ClockMass.md
[bound]: https://github.com/GettysburgResearch/collatz/blob/ee3784281702f6c69f74a55ebc9053ceb7328bfd/research/delayed-parity-20261212/poles/BOUNDARY.md
