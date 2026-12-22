# How much energy actually reaches a frequency interval?

**PROPOSED, with source qualifications below.** Here we try to prove [Local (3)](LOCAL.md)'s missing upper bound using the finite samples themselves. We calculate the sharp scale of the resulting square estimate and how much one can discard from the signed test. The result on the whole period alone in [Window §4](WINDOW.md) would give a different scale.

Take $m\to\infty$, $m=o(n)$, $M=2^m$, $L=n-m$, and put $A=A_{n,m}$ as in Window (2). For each fixed nonempty open interval $I$ with closure in $(0,1)$ we get
$$
 \boxed{\quad
       \sum_{h:\ h/M\in I}|A(h)|^2\asymp_I\frac{\sqrt m}{L}.
       \quad}                                                       \tag{1}
$$
In contrast, the energy over **all** nonzero frequencies is asymptotic to $m/(2\pi L)$. No assertion about success on the positive integers is used. We use the counted pair absorption bound in [PR 242 (1)][pair], also reconstructed in [PR 248 (P)][reconstruction]. The interval argument adapts [PR 238 §6][local] from invariant marks to a conditional probability. The sharper limiting constant in §4 is separate and uses [PR 237 (2)][fusion].

## 1. Adjacent conditional probabilities

Use a uniform residue X modulo $2^m$ and the two arms $X,X+1$, allowing wrap by periodicity of the first $m$ parities. Let $Y_i(x)=2Q_i(x)-i$ and $D_i=Q_i(X+1)-Q_i(X)$. Reveal the low bits of X in order. Whether the next parities differ is known just before revealing the next bit, as that bit flips both parities. Consequently D is a martingale with a fresh fair sign as increment at each disagreement and zero increment otherwise. Let $\sigma$ be the first equality of both states and counts as affine functions of the unread bits. This is absorbing. The pair input used here is
$$
                \Pr(\sigma>i)\ll(1+i)^{-1/2} .                      \tag{2}
$$
This is a claim about binary residue classes. Once the coefficients of the unread variable agree, equality of the constants is enough. In particular one must count the grades as well as comparing the ordinary states at a representative.

We need
$$
                      \mathbf E D_m^2\asymp\sqrt m .                \tag{3}
$$
The upper bound follows by summing the expected squared increments via (2). For the lower bound the first bit sends the absolute gap to one. Up to returning to zero it is a simple symmetric walk on its moving steps. At positive gap $j$, after orientation, the two states have form $X',3^j X'+d$ with $X'$ of odd slope in the unread bits. Agreement for b further steps requires $(3^j-1)X'+d\equiv0\bmod 2^b$. The conditional mean wait through the next move is thus at most $v_2(3^j-1)+2$. This wait is finite and the sign on the move itself is still fair.

Stop the absolute gap on reaching 0 or an integer R above 1. The chance to hit R first is $1/R$. The expected visits of the moving walk to each $1\le j<R$ before stopping are at most two, by the chance $1/j$ to reach j and at least $1/(2j)$ to be killed before returning from j. The expected physical time is at most $C R$ including the first step, since the valuations are 1 for odd j and $2+v_2(j)$ for even j by repeated squaring. Choose $R=\lfloor c\sqrt m\rfloor$ with c sufficiently small. Markov's inequality gives probability at least $1/(2R)$ of reaching R before zero by time m. Apply bounded optional sampling to the submartingale $D_i^2$, stopping also at m, to get the lower bound in (3).

A weighted moment accounts for the nonlinear cut. For any fixed translate $d$ and either arm $x=X,X+d$, let $\sigma_d$ denote its corresponding pair absorption time. Then
$$
         \mathbf E\!\left[|Y_m(x)|^6\mathbf1_{\sigma_d>m}\right]
                         \ll_d m^{5/2}.                             \tag{4}
$$
Indeed (2) holds with a d-dependent constant. Split the centered sum into the first step and blocks $[s,\min(2s,m))$ at powers of two $s<m$. In the sixth moment for a block, enlarge the survival event to survival at s, known at the block start. Each arm then has fresh fair parities by itself, so the moment costs $O_d(s^3/\sqrt s)$. Sum the sixth roots by the triangle inequality and then take the sixth power. The growth is geometric, giving (4). This argument does not require conditional independence between the two arms.

For fixed d put $\Delta_d P=P_{n,m}(X+d)-P_{n,m}(X)$ and similarly for Q. Taylor expansion as in Window (13) now gives
$$
 \left\|\Delta_d P-\frac{2\Delta_d Q_m}{\sqrt{2\pi L}}\right\|_2
         \ll_d L^{-1/2}+m^{5/4}L^{-3/2}
         =o(m^{1/4} L^{-1/2}).                                    \tag{5}
$$
Indeed the error from Window (7) is uniform. The two cubic remainders cancel identically on fusion, so (4) applies off fusion. Combining (3) and (5) gives $\mathbf E|\Delta_1 P|^2\asymp\sqrt m/L$.

## 2. Localization without losing a power of m

The Fourier coefficients of $x\mapsto Q_m(x+1)-Q_m(x)$ in the sign convention of Window are
$$
        B(h)=M^{-1}\sum_{x=0}^{M-1}(Q_m(x+1)-Q_m(x))e(hx/M).
$$
Choose a fixed b so large that among the $q=2^b$ low classes fewer than $q|I|-2$ remain unfused at b, by (2). Call this set S and put $r=|S|$. For $m\ge b$ every nonzero summand has $x\bmod q\in S$. For fixed h the array
$$
        B(h+jM/q)=\sum_{a\in S}z_a(h)e(ja/q),\quad 0\le j<q
$$
has only r bases, by grouping x into classes. At least r consecutive entries have frequencies in I, reading cyclically. Values there determine the array by an invertible Vandermonde matrix. There are only q choices of the starting place and q is fixed. Hence the sum of squares on the full array is bounded by a constant depending on I times the sum of squares on the selected entries. Sum over $0\le h<M/q$. By Parseval and (3),
$$
        \sum_{h:\ h/M\in I}|B(h)|^2\asymp_I\sqrt m.
$$
In this step one cannot give $\Delta_1 P$ the same exact support restriction. Even with equal grades and equal endpoints the two real input offsets can differ. Instead (5) and Parseval transfer the estimate to $(e(-h/M)-1)A(h)$. The factor is bounded away from zero on I, proving (1).

## 3. An unconditional obstruction to a sparse proof

At the dates of Local, $m=k^2$, $L=k^3$, the right side of (1) is $k^{-2}$. For any fixed filter there supported in I, one may delete **any** $o(k^2)$ frequencies in I with an $o(1)$ change in the sum, uniformly in the modulation j. Indeed the cost for a set of R frequencies is at most $C_\chi\sqrt R/k$ by Cauchy–Schwarz. This also allows deleting the largest terms. At $j=0$ Local gives $|U_0|\ge7/8$. Thus even approximating this known response to within $1/4$ by retaining only a subset requires at least $c_\chi k^2$ frequencies for large k. It gives no sufficient number for such an approximation.

The mean square over one period of the filtered response is of exact order $k^{-2}$ for any nonzero smooth filter with support compactly contained in $(0,1)$. For the lower bound use a smaller interval where its modulus is bounded below. As a result the fraction of modulations with response above any fixed positive threshold in modulus is $O_\chi(k^{-2})$ with a threshold-dependent constant. This still permits **every fixed modulation** to be exceptional along a sequence of periods. The needed saving depends on the signs at specific j.

[pair]: https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md
[reconstruction]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
[local]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/tensors/LOCAL_NORMS.md
[fusion]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/probe/FUSION.md
## 4. Optional source-qualified constant and limiting measure

For a fixed integer d let $H(d)=\lim_i\mathbf E|Q_i(X+d)-Q_i(X)|$ with X binary Haar, using a fresh full period as needed. Import the mean Hamming asymptotic just below [PR 237, Fusion (2)][fusion] for $d\ne0$, with its inputs. It says that the expected number of disagreeing parities through m dates is asymptotic to $2H(d)\sqrt{m/\pi}$. This number is precisely $\mathbf E|\Delta_d Q_m|^2$ by orthogonality of the martingale increments. Set $H(0)=0$. From (5) we get
$$
 \frac L{\sqrt m}\sum_{h=0}^{M-1}|1-e(dh/M)|^2|A(h)|^2
                       \longrightarrow \frac4{\pi^{3/2}}H(d).       \tag{6}
$$
Thus on the circle the finite measures
$$
       \frac L{\sqrt m}\sum_{h=0}^{M-1}
           |1-e(h/M)|^2 |A(h)|^2\,\delta_{h/M}
                   \ \Longrightarrow\ \frac4{\pi^{3/2}}\xi,       \tag{7}
$$
where $\xi$ has Fourier coefficients
$\frac12(H(d+1)+H(d-1)-2H(d))$. Indeed the second difference in d of $|1-e(dt)|^2$ divided by two equals $\cos(2\pi dt)|1-e(t)|^2$. The measures are even with bounded total masses, so Fourier convergence proves weak convergence by trigonometric approximation. This identifies exactly the $\xi$ of [PR 232, Displacement Spectrum §1][displacement] without using its small-ball estimates.

By §2 the limiting measure has full support. To see it, bound a continuous nonnegative test below on a smaller interval away from 0 and apply (1). If one further takes [PR 232, Dyadic Spectrum (1) and its consequence][dyadic] with all its stated inputs, $\xi$ is carried by a set of Hausdorff dimension zero. Weak convergence to such a measure gives no bound of the required size on a finite sum of **unsquared** amplitudes off shrinking neighborhoods. Neither (6) nor that additional singularity assertion is needed for (1) or [Local](LOCAL.md).

[displacement]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/DISPLACEMENT_SPECTRUM.md
[dyadic]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/DYADIC_SPECTRUM.md
