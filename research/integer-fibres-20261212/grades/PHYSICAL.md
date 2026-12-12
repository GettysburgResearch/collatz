# Integer counts for a moving half of an escaping component

**Proposed written theorem.** In any escaping component of the positive Collatz graph, give every ordinary integer a grade $g$, increasing by one on odd departures and unchanged on even ones. Normalize it arbitrarily. Use **all integers**, including every even lift, and **ordinary size**. Set
$$
 \begin{split}
 S_a&=\{x:g(x)\ge a\},\qquad A_a^*=\{x:g(x)=a\},\\
 f_a(L)&=e^{-L}\#\{x\in S_a:x\le e^L\},\qquad
 s_a(L)=e^{-L}\#\{x\in A_a^*:x\le e^L\},\\
 T_a(L)&=\sum_{x\in A_a^*,\ x>e^L}1/x,\qquad D=\log(4/3).
 \end{split}
$$
All grade tests here require membership in the component. There exists an absolute $\eta>0$ such that, for every $N>0$,
$$
 \boxed{\ \left|D f_a(L)-T_a(L)\right|\ll
   L^{-\eta}T_a(L)+O_N(L^{-N}),\quad L\ge2 .\ }                    \tag{1}
$$
The bounds are uniform in the component and in **every integer** $a$, which can move with $L$. The right side only gives an absolute comparison if the tail is smaller than every inverse power. A second estimate is
$$
 s_a(L)\ll \frac{\log L}{\sqrt L} T_a(L)+O_N(L^{-N}).             \tag{2}
$$
Thus a tail as large as any fixed inverse power determines an asymptotic count of ordinary integers. There is no transition window on the right of (1).

The restricted trit estimate used below is the proposed [MARKED §4 from PR 233](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/section/MARKED.md), which uses Tao's white point estimate. We take that written input as given. [GRADES §3 of the same branch](https://github.com/GettysburgResearch/collatz/blob/140a68d0e19838b859b0b738e0a7c66906487181/research/coordinates-20261212/horizon/GRADES.md) uses it at exact corrected heights. The argument here compares a physical half of the component with the physical upper tail in one row. It does not require the moving-boundary theorem in [FRONT](FRONT.md).

## The ordinary functional equations

Write $A=\log 2$, $B=\log(3/2)$, $C=A+B=\log 3$, so $A-B=D$. The notation $\mathcal E(L)$ allows a different $O_N(L^{-N})$ for every fixed $N>0$ at each occurrence, with constants independent of component and grade. Such errors endure polynomially many additions at arguments comparable with $L$.

For $u=f$ or $u=s$ we have
$$
 2u_a(L)=u_a(L-A)+u_{a+1}(L+B)+\mathcal E(L).                     \tag{3}
$$
Indeed the even part gives the first term. The odd predecessors are $(2y-1)/3$ with $y\equiv2\bmod3$ and $y\le(3e^L+1)/2$ in the shifted set. Replacing the upper bound by $3e^L/2$ costs at most one point. The proportion in that trit is $1/3$ with *absolute* count error $e^L\mathcal E(L)$. To check this last assertion write $y=2^h z$ with $z$ odd. Discard $2^h>e^{L/2}$ at cost $O(e^{L/2})$. For each remaining $h$, the odd starts $z$ form an initial interval of length comparable to $e^L2^{-h}$. Their prescribed trit is fixed. For the fixed number $q$ of complete odd departures used by MARKED, membership of $z$ in either shifted set is a test of the exact endpoint $U^qz$, with grade shifted by $q$. The cited result compares the source trit with an independent uniform trit even for such tests. Summing the geometric costs proves (3).

The integral of $s_a$ over the line is the row reciprocal sum, bounded uniformly by the odd antichain estimate and geometric lifting, as in [FRONT](FRONT.md). Also $f_a(L)\to0$ for each fixed component and grade. Here is one proof. For a fixed bound $Y$, a source of grade at least $a$ reaching a specified odd state $y\le Y$ does so in at most $g(y)-a$ odd departures. There are $O_{Y,a,C'}((1+L)^m)$ possibilities up to $e^L$, for some fixed $m$ depending on these finitely many targets in the component $C'$. Each halving count in a path with boundedly many odd departures is $O_{Y,a,C'}(1+L)$ by the growth bound. A visit to any even point below the cutoff gives an odd visit there too. The upper density of sources with all iterates above $Y$ tends to zero as $Y$ grows, by the [fixed-barrier bound used in first-landing capacity](https://github.com/GettysburgResearch/collatz/blob/dd245a712f985909f541590e3f6c179b7ba011e4/research/unsafe-return-weights/FIRST_LANDING_CAPACITY.md). This proves the limit. No uniform onset of the limit is used.

Since $f_{a+1}=f_a-s_a$, integration of (3) from $L$ to infinity, by first using a finite upper limit and the preceding limit of $f_a$, gives
$$
 \int_{L-A}^L f_a-\int_L^{L+B} f_a
 =\int_{L+B}^\infty s_a+\mathcal E(L).                             \tag{4}
$$

## A single row changes slowly at the dyadic mesh

Set $R_a(L)=\int_L^\infty s_a=T_a(L)+s_a(L)$ by summing the individual step functions. The following estimate holds uniformly for $|v|\le L^{1/3}$:
$$
 s_a(L+v)\ll \frac{\log L}{\sqrt L}R_a(L)+\mathcal E(L).            \tag{5}
$$
To see this, iterate (3) with independent fair choices until $m=\lfloor L/64\rfloor$ second choices have occurred. Truncate at $4m$ steps. All arguments remain comparable to $L$, and the cost of truncation is exponentially small by the binomial bound and $0\le s_a\le1$. Extending the resulting probability sum again,
$$
 s_a(t)=\sum_{j\ge m}p_m(j)\,s_{a+m}(t+mC-jA)+\mathcal E(L),
 \qquad p_m(j)=2^{-j}{j-1\choose m-1},                              \tag{6}
$$
for $|t-L|\le 2L^{1/3}+2\sqrt L$. Off $|j-2m|\le\sqrt m\log m$ the binomial tail is rapidly small. In the central interval $p_m(j+d)\gg p_m(j)$ uniformly for $0\le d\le\sqrt m/\log m$, by multiplying the ratios $j/[2(j-m+1)]$.

Fix $t=L+v$ in (5). In (6) compare $t$ with $t+dA$, using $j+d$ against $j$ to keep the very same arguments. For each allowed integer $d$, $s_a(t+dA)\ge c s_a(t)-|\mathcal E(L)|$. For a positive fraction of them $t+dA\ge L$. Because $e^t s_a(t)$ is nondecreasing, each interval $[t+dA,t+(d+1)A]$ contributes at least $(1-e^{-A})s_a(t+dA)$ to the integral. These intervals have disjoint interiors. This proves (5), and by absorption gives (2). In particular
$$
 \int_{L+B}^\infty s_a=T_a(L)+O(L^{-1/2}\log L\cdot T_a(L))+\mathcal E(L).
                                                                    \tag{7}
$$

## Flattening the count over the two integration intervals

In (3) for the half of the component replace $f_{a+1}$ by $f_a-s_a$. Set $n=\lfloor L^{1/4}\rfloor$. For $n\le l\le n+n^{1/4}$ and $|h|\le 2$ this gives
$$
 f_a(L+h)=\mathbb E f_a(L+h-lA+J_l C)+
       O(L^{-1/4}\log L\cdot T_a(L))+\mathcal E(L),                 \tag{8}
$$
where $J_l$ is binomial with parameters $l,1/2$. Indeed every intermediate argument is within $L^{1/3}$ of $L$ for large $L$, so (5) pays for each occurrence of $s_a$.

We claim that for some absolute $\delta>0$,
$$
 |f_a(L+h)-f_a(L)|\ll L^{-\delta}(f_a(L)+T_a(L))+\mathcal E(L)
 \qquad(-A\le h\le B).                                            \tag{9}
$$
Here is where the irrationality of the step ratio matters. By the lower bound for a nonzero linear form in the two logarithms of 2 and 3 we have $\|qA/C\|\gg q^{-M}$ for some finite $M\ge1$. Only finiteness is needed. See [Baker–Wüstholz, theorem statement and reference](https://jcobosmeta.github.io/lean-matveev-theorem/Matveev/BakerWustholz.html). For $H=\lfloor n^{1/4}\rfloor$ take the last convergent denominator $q\le H$. The next denominator exceeds $H$, hence $q\gg H^{1/M}$. The first $q$ multiples of $A/C$ are within $1/q$ of the translated-in-order grid given by its convergent numerator. Consequently there are pairs of integers $(d,b)$ with $0\le d\le H$, $|b|\ll H+1$, such that
$$
 h-dA+bC
$$
is nonnegative for one pair and nonpositive for another, with both absolute values $O(H^{-1/M})$. This follows by taking grid points on opposite sides and allowing the extra mesh of approximation.

In the expectation at $L+h$ in (8) take $l=n+d$ and compare $J_{n+d}=j+b$ to $J_n=j$ at $L$. The arguments differ by the small signed quantity just obtained. In $|j-n/2|\le\sqrt n\log n$, the ratio of these probabilities is $1+O(n^{-1/4}\log n)$, by multiplying $O(H+1)$ adjacent ratios in date and position. At each multiplication the ratio is $1+O(n^{-1/2}\log n)$ since the indices remain in the enlarged central range. The omitted tails of both distributions are rapidly small. Because $e^t f_a(t)$ is nondecreasing, the nonnegative shift gives a lower bound with relative factor $e^{-O(H^{-1/M})}$ and the nonpositive shift an upper bound with factor $e^{O(H^{-1/M})}$. Substitution into (8) proves (9).

Finally (9) evaluates the left side of (4) as
$$
 D f_a(L)+O(L^{-\delta}(f_a(L)+T_a(L)))+\mathcal E(L).
$$
Apply (7) and absorb the small multiple of $f_a(L)$, proving (1).

## Consequence at the critical exponent

For every $r>0$ the following three sums converge or diverge together:
$$
 \sum_{x\in S_a}\frac{(1+\log x)^{r-1}}x,\qquad
 \sum_{x\in A_a^*}\frac{(1+\log x)^r}x,\qquad
 \sum_{k\ge1} k^{r-1}\sum_{\substack{x\in A_{a+k}^*}}\frac1x .
$$
The first two are equivalent by integrating (1) against $L^{r-1}$ on $L\ge2$ and summing the step functions. The last follows using [FRONT (2)](FRONT.md), uniform comparability $x\le H(x)\le Kx$ and geometric lifting. For fixed $a$ there is a sharper count if the sums diverge:
$$
 \sum_{\substack{x\in S_a\\x\le X}}\frac{(1+\log x)^{r-1}}x
 \ \sim\ \frac{1}{rD}\sum_{x\in A_a^*}
                     \frac{\min(\log X,\log x)^r}{x}.
$$
Indeed integration of $L^{r-1}T_a(L)$ gives the displayed main term up to the factor $D$. On the counting side each $x\le X$ has integrated kernel
$\int_{\log x}^{\log X}L^{r-1}e^{-L}dL$ if the lower cutoff 2 is suppressed. With upper endpoint infinity it is asymptotic to $(1+\log x)^{r-1}/x$ for large $x$. The combined deleted tail is $O((\log X)^{r-1} f_a(\log X))$, negligible by (1) and monotonicity of $T_a$ compared to the divergent integral. The integrated errors are negligible by cutting the integral first at an arbitrarily large fixed point.

The theorem leaves open whether an escaping component can exist. The estimates explicitly allow rows whose tails and later-grade counts are smaller than all inverse powers of the logarithm.
