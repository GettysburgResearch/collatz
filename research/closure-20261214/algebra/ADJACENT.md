# A bounded adjacent-grade criterion with ordinary synchronization classes

**Proposed theorem, subject to the analytical inputs in §2.** Use only adjacent odd counts at the same date and endpoint. Take ordinary reciprocal masses as in [PAIR_SPECTRUM](PAIR_SPECTRUM.md). No weights from the affine corrections are required. We obtain a **finite limit without dividing by the date or its square root**, with a lower bound from a single failure, including a cycle. It has an exact expression on ordinary integers in terms of eventual agreement at equal dates, with a specified difference of grades.

The earlier [PR 237, SQUARE][S] gives a bounded adjacent-grade escape test with the correction included. For corrected labels, [PR 237, FIBRES §5][F] gives an intrinsic grade-difference formula on escaping components. In that case every periodic component disappears from the limiting energy. Here a cycle yields a nonzero contribution at a particular edge of the grade distribution. The estimate uniform through arbitrarily long cycles is essential for the new conclusion. We do not obtain the upper bound forcing the limit to vanish.

## 1. Result

Write $T(2x)=x,\ T(2x+1)=3x+2$, $Q_t(x)$ for the number of odd departures in t steps, and
$$
 R_t(y,k)=\sum_{\substack{x\ge1,\ T^t x=y\\ Q_t(x)=k}}\frac1x,\qquad
 M_t(h)=\sum_{y\ge3,\ k\in\mathbb Z}
                      |R_t(y,k+h)-R_t(y,k)|^2 .
$$
Equivalently start every row with $R_0(y,k)=\mathbf1_{k=0}/y$. For $y\ge3$ iterate just the addition rule
$$
 R_{t+1}(y,k)=R_t(2y,k)+
        \mathbf1_{y\equiv2\bmod3}R_t((2y-1)/3,k-1),
$$
omitting the second term when not allowed. All entries are rational. As in PAIR_SPECTRUM §1 one can restrict x to $[1,2^{3t}]$ with error tending to zero in $M_t(h)$ uniformly in h.

For each component A outside the standard basin choose an anchor z in it, on its cycle if it has one. Assign to x in A a label $(l,b)$ satisfying, for all sufficiently large j,
$$
       T^j x=T^{j+l}z,\qquad Q_j(x)=Q_{j+l}(z)+b.
$$
On escape it is unique in $\mathbb Z^2$. On a component of period L with q odd steps per period use the group
$$
                  G_A=\mathbb Z^2/\langle(L,-q)\rangle ,
$$
and otherwise $G_A=\mathbb Z^2$. The label is well defined there by eventual meeting. Equality of labels is exactly eventual equality of both states and grades at a common date. Define
$$
            m_A(l,b)=\sum_{x\in A\ \text{of label }(l,b)}1/x .
$$
The sum is finite for each label, even on an extra cycle. For $h\ge1$ integral use $\Delta_h f(l,b)=f(l,b+h)-f(l,b)$.

**Fixed separation.** The following limits exist and satisfy
$$
 \boxed{\quad M(h):=\lim_{t\to\infty}M_t(h)
       =\sum_{A}\|\Delta_h m_A\|_{\ell^2(G_A)}^2,\qquad
                   \sup_t M_t(h)\ll h.\quad}                    \tag{1}
$$
In particular $M(1)=0$ exactly if every positive integer reaches one. In fact, writing $m=\min A$ within each term and letting D denote $q-L/2$ for an extra cycle, we have
$$
 M(1)\gg
       \sum_{A\ \mathrm{escaping}}\frac1{m^2\log(2m)}
       +\sum_{A\ \mathrm{extra\ cycle}}\frac{L}{(mD)^4}.          \tag{2}
$$
The constants here can depend on the research inputs. They do not depend on any time to escape, coalescence delay or time of first arrival on a cycle. Every fixed h works for the criterion, as will also follow from (3).

**Growing separation.** With $B,P$ from [PAIR_SPECTRUM §1](PAIR_SPECTRUM.md),
$$
    \boxed{\quad\lim_{h\to\infty}\frac{M(h)}h
           =\lim_{\substack{t\to\infty,\ h\to\infty\\ h=o(\sqrt t)}}
                        \frac{M_t(h)}h
           =4B+P .\quad}                                        \tag{3}
$$
These coefficients agree with the small-separation slope of the diffusive formula in that note. Since $M(rh)\le r^2 M(h)$ by telescoping, (3) alone gives strict positivity of every fixed limit if any component is present.

## 2. The record law as a summable kernel

Use the admissible durations j, the roots E, and the strict record kernels $V_u(s,k)$ of PAIR_SPECTRUM §2 at slope $22/35$. The inputs are [PR 231, RECORD_CONES][R] and its dependencies. In addition to (4) there in PAIR_SPECTRUM, we use [RECORD_CONES §3, (8)][R] for the constant test one. In detail, with $K_s(k)=2^{-s}\binom sk$ and arrays zero at negative times,
$$
 \begin{split}
  E_u(s,k)&=V_u(s,k)
       -\tfrac12[V_u(s-1,k)+V_u(s-1,k-1)],\\
    V_u&=E_u*K,\qquad
    \sum_{s,k}E_u(s,k)=\lambda_u,\qquad
    \sup_{u\ge3}\sum_{s,k}(1+s)^a|E_u(s,k)|<\infty
                                     \quad(a>0).                 \tag{4}
 \end{split}
$$
The convolution uses both coordinates and $E_u$ is supported on $0\le k\le s$. The total follows by summation and taking the limit of the row mass. Also $\lambda_u\asymp\mathbf1_{3\nmid u}$. The exact expansion of the observed array is
$$
 R_t(y,k)=\sum_{u\ge3}\frac1u
    \sum_{\substack{0\le j\le t,\ j\ \mathrm{admissible}\\T^j u=y}}
                      V_u(t-j,k-Q_j(u)).                         \tag{5}
$$
Thus each term of (4) with index $(d,a)$ gives a translated binomial packet $K_{t-j-d}(k-Q_j(u)-a)$ for $0\le j\le t-d$ up to the admissibility cutoff. Every failure lies in exactly one full strict cone ending at $u\in E$, by [RECORD_CONES (5)][R].

### Uniform tails

For one such packet take the $\ell^2$ norm over $y\ge3,k\in\mathbb Z$ after applying $\Delta_h$ to the grade. We claim it is $O(\sqrt h)$, uniformly for any interval of j, with no dependence on the duration, shift or cycle. At distinct nonperiodic endpoints use
$$
              \sum_{s\ge0}\|\Delta_h K_s\|_2^2=4h .               \tag{6}
$$
Indeed the Fourier multiplier of $K_1$ is $m(\theta)=(1+e^{\mathrm i\theta})/2$, with $1-|m|^2=\sin^2(\theta/2)$. Summing the nonnegative squares by Parseval leaves four times the integral of $|\sum_{j=0}^{h-1} e^{\mathrm i j\theta}|^2$ with probability angular measure, proving (6). For periodic endpoints use exactly the geometric sum and integral bound [PAIR_SPECTRUM (8)](PAIR_SPECTRUM.md), which gave a squared norm $O(h)$ independently of the period. The needed estimate is for the pure binomials only and uses $D\asymp L$.

By (4) the same norm bound holds for one u in (5) before its reciprocal factor. The tail with $u>U$ in the full sum has norm $O(U^{-\delta}\sqrt h)$ for some $\delta>0$. Indeed use the octave split of PAIR_SPECTRUM §3. In the octave $Y\le u<2Y$ the initial dates $j<\lfloor(\log_2Y)/2\rfloor$ cost $O(Y^{-1/4})$ by inverse branching, and the remaining admissible roots have reciprocal sum $O(Y^{-\delta})$ by the biased parity test. This proves the finite-time bound of (1). For each finite set of u one can also truncate (4) at bounded d to any prescribed error in units of $\sqrt h$.

## 3. The limiting array

A fixed u outside E gives no contribution after the limit since it has only finitely many admissible dates, and $\|V_u(s,\cdot)\|_2\to0$. For $u\in E$ with label $(l_u,b_u)$, each source of its record cone at date s and grade k has label
$$
                          (l_u-s,b_u+k).                         \tag{7}
$$
Consequently $m_A$ is the sum of the images of $V_u/u$ under (7), over $u\in E\cap A$. This is a pointwise identity of nonnegative arrays by the disjoint partition. We justify finiteness and the energy limits below. The reciprocal sum $\sum_{u\in E}1/u$ is finite by the same octave parity argument.

For a pure binomial packet at $(d,a)$ under (7) this means putting mass $K_s(k)$ at
$$
             (l_u-d-s,b_u+a+k),\qquad s\ge0,\quad 0\le k\le s.   \tag{8}
$$
On escape each point receives mass at most one. For a cycle use fixed representatives $0\le l<L$ of the first coordinate. For each l, s runs through one progression $b+Li$ with $0\le b<L,\ i\ge0$. Thus one obtains an integer translate of
$$
             U_b(k)=\sum_{i\ge0} K_{b+Li}(k+iq).                  \tag{9}
$$
Indeed going from $l-L$ to l subtracts q from the grade in the quotient. We will prove in §4 that $\|U_b\|_\infty\ll1$ uniformly. With (4) this proves pointwise absolute convergence of the signed packet calculation and finiteness of $m_A$. It also gives uniform convergence of the arrays on truncating to finitely many roots and then finitely many terms in (4).

After $\Delta_h$, the image of (8) has norm $O(\sqrt h)$ by (6) or the periodic integral bound, first summing up to finite s, then using Fatou. The series over roots and shifts therefore converges in $\ell^2$ after differencing. To compare with (5), work with a fixed finite set of roots and shifts in one component. Write i for an anchor date sufficiently far along the common tail, so $y=T^i z$ with $i=j+l_u$. At raw date t, the map
$$
                  (y,k')\longmapsto (i-t,k'-Q_i(z))             \tag{10}
$$
is injective into the label group for such y. It is well defined even when i can be changed by one or more laps. Equation (10) sends each finite-time packet exactly to (8) on the dates that are included. Excluded early dates before alignment cost $o(1)$ in norm for fixed sources and shifts. This uses $\|K_s\|_2\to0$ as $s\to\infty$. In a cycle one can use any sufficiently large representative i giving y.

The infinite packet tail in (8) from $s\ge t-O(1)$ is negligible after differencing, even in units of $\sqrt h$ for $h=o(\sqrt t)$. For distinct endpoints its squared norm is $O(h^2/\sqrt t)$ by the tail of (6), since $|1-e^{\mathrm i h\theta}|^2\le4h^2\sin^2(\theta/2)$ and $\int|m|^{2s}\ll(1+s)^{-1/2}$. For each fixed cycle and phase the Fourier series of the tail after differencing has modulus bounded by
$$
           \frac{|1-e^{\mathrm i h\theta}|\,|m(\theta)|^{t-O(1)}}
                        {|1-e^{-\mathrm i q\theta}m(\theta)^L|}.
$$
The denominator vanishes only at zero modulo $2\pi$, with a simple zero of slope magnitude D. The squared integral is therefore $O_L(h^2/\sqrt t)$. This computation follows also for finite partial tails with an extra factor two, justifying norm convergence. Applying (10) and removing the finite cutoffs proves (1) and gives
$$
                 M_t(h)=M(h)+o(h)\qquad (1\le h=o(\sqrt t)).     \tag{11}
$$
There is no interchange of an infinite number of alignment times. All comparisons using such times precede removal of the finite cutoffs.


## 4. A uniform staircase estimate on each cycle

For $U_b$ of (9) we have
$$
       \left\|U_b(k)-\frac1D\mathbf1_{\{k\le0\}}\right\|_{\ell^2_k}
                                    \ll1                         \tag{12}
$$
uniformly in L, q and $0\le b<L$ for the cycles at issue. For a fixed cycle the difference has exponentially decreasing tails by [PAIR_SPECTRUM (10)](PAIR_SPECTRUM.md) convolved with $K_b$, with constants that can depend on the cycle. Its Fourier series on the circle is
$$
       \frac{m(\theta)^b}{1-e^{-\mathrm i q\theta}m(\theta)^L}
                         -\frac1{D(1-e^{-\mathrm i\theta})}.
$$
This follows from the same Laurent series at radii just above one. Use Parseval on $|\theta|\le\pi$. On $|D\theta|\le\pi$, $|\theta|\le L^{-1/2}$ the first denominator has size at least $cL|\theta|$. The two denominators differ by $O(L^2\theta^2)$ by Taylor with bounded second derivatives after division by $L^2$, and $m^b=1+O(L|\theta|)$. Thus the displayed difference is $O(1)$ there. On $|\theta|\ge L^{-1/2}$ both terms are bounded. On the remaining cells the second term is bounded and the squared integral of the first term is $O(1/l^2)$ on the cell nearest $D\theta=2\pi l$, $l\ne0$. Indeed the squared denominator is bounded below by a constant times $l^4/L^2+(D\theta-2\pi l)^2$ there and $D\asymp L$. Summation proves (12), hence also the uniform supremum bound used in §3.

Choose representatives $0\le l_u<L$. For every phase $0\le l<L$ the following formula holds with a uniform error in square norm,
$$
 m_A(l,k)=\sum_{u\in E\cap A}
      \frac{\lambda_u}{uD}\mathbf1_{\{k\le b_u\}}+W_l(k),
                  \qquad\|W_l\|_2\ll\sum_{u\in E\cap A}\frac1u\ll1.
                                                                    \tag{13}
$$
In fact on this phase a packet (8) gives $U_b$ shifted by $b_u+a-qj$, where $0\le b<L$ is chosen so $j=(l-l_u+d+b)/L$ is integral. Thus $|a-qj|\ll d+L$. Moving the step after (12) to $b_u$ costs at most $C\sqrt{d+L}/D\ll\sqrt{1+d}$ in norm. Sum using (4). The steps in (13) have **positive** coefficients, even though the intermediate kernels $E_u$ can have both signs.

## 5. Size of the gaps between grades

On an escaping component put
$$
           H(x)=x\prod_{j\ge0,\ T^j x\ {\rm odd}}(1+1/(3T^j x)).
$$
The simple-path reciprocal packing of [RECORD_CONES §1][R] gives $x\le H(x)\le Cx$. By telescoping, $H(T^t x)=3^{Q_t(x)}2^{-t}H(x)$. Hence at label $(l,b)$ one has $H(x)=2^{-l}3^{-b}H(z)$. Take $z=m$ the least element of the component. At $(0,0)$ the mass is at least $1/m$, whereas $(0,b)$ must be empty once $3^b>Cm$. Cauchy–Schwarz on these $O(\log(2m))$ adjacent differences proves the first contribution in (2).

For an extra cycle, let $m_0$ be its least **cycle** value. Every initial segment starting there is admissible by [RECORD_CONES §1][R]. Indeed $m_0>200$, every iterate is at least $m_0$, and $(3+1/200)^{22}<2^{35}$. Thus the staircase in (13) has a step of size at least $c/(m_0D)$, since a periodic value is a unit. More generally, for $m=\min A$ every iterate of m is at least m. The same argument gives $m\in E$. If m is divisible by three, it is odd by minimality, and $Tm$ is a unit of size at most $2m$. To ensure an admissible **unit**, use the last maximum of $D_i(Tm)$ as a cut. It is attained at a bounded date independent of m, as shown below. Its endpoint is a unit in E of size $O(m)$. If m was already a unit use m directly.

For that bounded-date claim, along the orbit from $Tm$ every state is at least m, so
$$
      j\ln 2-Q_j(Tm)\ln(3+1/200)\le\ln 2.
$$
Whenever $D_j(Tm)\ge0$ this gives
$j[\ln 2-(22/35)\ln(3+1/200)]\le\ln 2$ with strictly positive bracket. In particular the last maximum has bounded date and the target is bounded by a fixed multiple of m.

Consequently every phase in (13) has a staircase with at least one step of size $\delta=c'/(mD)$. Let K be a common absolute upper bound on $\|W_l\|_2$, increased to at least one. Then
$$
        h\|\Delta_1 m_A(l,\cdot)\|_2
           \ge\|\Delta_h m_A(l,\cdot)\|_2
           \ge\delta\sqrt h-2K ,
$$
since all the steps have the same sign. Taking $h=\lceil(4K/\delta)^2\rceil$ gives $\|\Delta_1m_A(l,\cdot)\|_2^2\gg\delta^4$. Summing over phases proves (2). This argument needs no effective location of the step on its grade axis.

## 6. The linear coefficient as h grows

First truncate to finitely many roots and shifts in (8), at arbitrarily small error in norm divided by $\sqrt h$ by §3. On an escaping component the inner product after $\Delta_h$ of any two packets, divided by h, tends to four. In detail let their initial labels be $(l_1,b_1),(l_2,b_2)$ with $l_1-l_2=d\ge0$. The times on each common phase differ by d, so convolution by $K_d$ and the polarized form of (6) give the inner product
$$
           4\sum_j K_d(j)\,(h-|b_1-b_2+j|)_+ .
$$
Indeed after summing over common times the two grade translates leave the overlap of two length-h intervals by Parseval. This is also the calculation of [SQUARE (7)][S]. On a periodic component each packet on each of the L phases differs in square norm by a bounded amount from a step of size $1/D$ by (12). Hence the analogous inner product divided by h tends to $L/D^2$. Distinct components are orthogonal. Remove the cutoffs, use (4), and sum $\sum_{u\in E\cap A}\lambda_u/u=\nu d_A$ as in PAIR_SPECTRUM. This gives $4B+P$ and (11) proves (3).

The arithmetic description of (1) and the estimates (2)–(3) use the cited convergence inputs. [Finite checks](adjacent_check.py) concern the additive identities, the transfer of a grade row to a fixed phase and the discrete polarization. No failure or limiting energy is presumed.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/SQUARE.md

[F]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/FIBRES.md
