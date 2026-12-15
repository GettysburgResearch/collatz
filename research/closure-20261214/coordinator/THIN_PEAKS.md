# An ordinary convergence test on a single sparse progression

**Proposed written theorem.** The balanced-grade test in [PEAKS](PEAKS.md) has the **same limit** if we keep just one residue class modulo a power of three almost as large as the input range. Even the least favorable class works. We need no uniform inverse-path mixing assumption at a moving unrestricted target. The proof uses the strict estimate of [LOCAL_WINDOW](LOCAL_WINDOW.md), its precritical concentration argument, and PEAKS with their research inputs. The vanishing needed to settle convergence is open.

## 1. Result

Let $R=(4/3)^g$, $P_g=4^{-g}\binom{2g}g$, and take $Y=Y_g\to\infty$ with $Y=o(\sqrt g)$. Fix $\epsilon>0$ and choose **any** $M=3^l\le R^{1-\epsilon}$ and any residue b modulo M. Write
$$
 \begin{split}
   A_g(y;b,M)&=\frac M{P_g}
        \sum_{\substack{1\le x\le R y,\ x\equiv b\bmod M\\
                         Q_{2g}(x)=g,\ T^{2g}x=y}}\frac1x ,\\
   Z_g(b,M)&=\max_{3\le y\le2Y}\min(1,y/Y)\,A_g(y;b,M).
 \end{split}
$$
Then uniformly over these choices,
$$
 \boxed{\displaystyle
 \lim_g Z_g(b,M)=
 \begin{cases}
    +\infty&\text{if a nonstandard positive cycle exists},\\
    \nu \max_{C\ {\rm escaping}} d_C&\text{otherwise},
 \end{cases}}                                                       \tag{1}
$$
with $\nu=\tfrac12\ln(4/3)$, ordinary component densities $d_C$ and empty maximum zero. In particular at **each g** one may minimize over b and M before taking the limit. The claim also holds for any sequence of odd M with part outside a fixed finite prime set equal to $2^{o(g)}$.

For example fix any $0<\epsilon<1$, set $Y=\lfloor g^{1/4}\rfloor$ and
$M=3^{\lfloor(1-\epsilon)\log_3 R\rfloor}$. Test only the multiples $x=M j$ with $1\le j\le 2RY/M$. There are $O(YR^\epsilon)$ such starts in total. On this class the weight $M/x$ is simply $1/j$. Thus for arbitrarily small fixed positive exponents of the original range, **one sparse column suffices, with a choice of column independent of the unknown failing component**. An arbitrarily slowly vanishing exponent is not justified.

## 2. A strict comparison with slack in the grade

Set $n=2g$ and $\gamma=\log_2 3,\ \mu=1-\gamma/2$. We use two observations about LOCAL_WINDOW (1).

First, for an ordinary positive target u and an odd modulus as above we may impose a class modulo M on the ordinary source. FLOW in that proof already allows these odd smooth progressions, including the subexponential exceptional factor on the present scale. The mesh estimate uses only the spacing. The modulus $3^{g'+D}$ in its later comparison comes from the common affine family and the additional ternary lift, independently of M. If a larger integer lift of u is used with s inverse bits and k ones, take it equal to u modulo $M3^s$. This preserves the strict words and all the required classes of sources. There is no ambiguous reduction from the trits of an arbitrary nonordinary address to an unrelated modulus.

Second, the **absolute** $o(s^{-1/2})$ bound there holds on any range $|k-s/2|\le\delta s$ with $\delta>0$ sufficiently small in terms of the fixed linear slack, taking early prefix length a fixed. Here one keeps the precritical inequalities with linear margins. More explicitly the log width for the initial candidate interval is $s-\gamma k=\mu s+O(\gamma\delta s)$ and at the remaining strict test of length d the grade differs from $d/2$ by at most $\delta s+h/2+O(s^{3/5})$. Choose $\delta$ after the cut parameters so that the initial interval still has the two margins of LOCAL_WINDOW (6), the remaining row still has score bounded below by a positive multiple of d, and its width and LP bounds in (4) still hold. All earlier bins concern the forward grade at the precritical cut and remain centered there. Only the upper bound $O(s^{-1/2})$ on remaining raw rows enters (9), and that bound is uniform in their grades. The rest of the proof is unchanged. A relative asymptotic for an exponentially small binomial mass is not inferred.

In the notation of PEAKS (4) this gives, for some $\delta_0>0$ sufficiently small, uniformly in $0\le j\le\delta_0 n$ and $0\le i\le j$, at $s=n-j,\ k=g-i$,
$$
 \left|M\!\!\sum_{\substack{T^s x=u,\ Q_s(x)=k\\
                   s\ {\rm a\ strict\ record},\ x\equiv b\bmod M}}\frac ux
                       -V_u(s,k)\right|=o(n^{-1/2})\qquad (u\ge3).   \tag{2}
$$
Indeed $\log_2 M\le (1-\epsilon)\mu n$ leaves the required margin for small $\delta_0$. The change from raw weight $3^k2^{-s}$ to $u/x$ multiplies by $u/(u-B_v)$ with v the reversed prefix and $B_v$ its intercept. As in [RECORD_CONES §3][R] this may be clipped at an absolute constant on these records. The needed lower bound $u-B_v\gg u$ also follows directly. A strict record into $u\ge3$ cannot traverse a full cycle. On a nonstandard cycle every lap has more than $22/35$ of its bits odd, so a suffix ending at u containing a final full lap contradicts strictness. This fraction follows from the minimum exceeding 200 and $(3+1/200)^{22}<2^{35}$. The standard cycle cannot end at u. Thus the path is simple and reciprocal packing applies. The clipped test is uniformly approximable by a function of a fixed number of outer bits by the exponential strict slope bound. Apply the sum-norm estimate with these fixed bits retained, then take the approximation error to zero using the uniform raw row upper bounds.

[R]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

## 3. No loss to an exceptional later segment

We claim, without excluding other cycles,
$$
          \sup_{y\ge3,\ y\ {\rm nonperiodic}}
           |A_g(y;b,M)-M_g(y)|\longrightarrow0,                    \tag{3}
$$
where $M_g(y)$ is the full statistic in PEAKS. Cut each path at the first maximum of $22s-35Q_s$, with initial score zero. For the final segment of length $j\le\delta_0 n$ use (2) at its initial u. The total error after normalization tends to zero since the admissible roots have $\sum 1/u\ll1$ uniformly at a nonperiodic y by PEAKS (7).

For longer final segments a central-grade path must have at some date $s=n-j\le(1-\delta_0)n$
$$
                     Q_s-s/2\le-(22/35-1/2)\delta_0 n .
$$
Use [LOCAL_WINDOW (6)](LOCAL_WINDOW.md) directly on the interval $[1,Ry]$ in the prescribed class and unrestricted. To keep both the log width and cofactor log comparable to n even for huge y, partition into pieces of lengths between R and $2R$, up to rounding. We are strictly precritical through $(1-\delta_0)n$ in every piece. Take the allowed deviation $n^{5/8}$ and large power error. The fraction qualifying is $O(n^{-4})$, uniformly. Since a path ending at nonperiodic y is simple, $x\gg R y$ on the hit by the reciprocal correction. This makes the total normalized cost $O(n^{-4}/P_g)=o(1)$, proving (3).

## 4. Cycles

If there are no extra cycles, (3) and PEAKS immediately give (1). Otherwise let y be the minimum of an extra cycle and choose a fixed odd nonperiodic trit unit z with $Sz=y$, as in PEAKS. From z go to y, then make i full laps for $0\le i\le c\sqrt g$ with fixed $c>0$. Write j for the number of shortcut steps used and r for their odd count. Now $j=O_y(\sqrt g)$, $r\le j$. Prepend strict records of length $2g-j$ and grade $g-r$ into z in the required progression. By (2), PEAKS (4) and the central binomial lower bound, each such family contributes $\gg_{y,z,c}1$ to $A_g(y;b,M)$. The families are disjoint since a given x visits z at most once. Consequently the maximum in (1) is at least a positive constant times $\sqrt g/Y\to\infty$.

