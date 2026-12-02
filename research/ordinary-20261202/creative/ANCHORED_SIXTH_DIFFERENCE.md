# A height-dependent gap below physical width three

For every nontrivial positive odd cycle with minimum \(s\), maximum \(M\) and \(p\) odd states, put \(\delta=\max(0,3-M/s)\). In the upper range \(s\ge2^{65536}\),
\[
 \delta \le \max\!\left\{\frac{2^{22}}p,\;2^{17}(p/s)^{1/6}\right\}
        < 2^{19}s^{-1/10}.                                             \tag{1}
\]
The [finite physical bound](NARROW_FINITE.md) supplies \(\delta=0\) below this range, using the published convergence verification below \(2^{71}\). Thus \(M/s>3-2^{-6534}\) at every height. The actual ratio can still be below three.

[PR213's sixth-difference theorem](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/WIDTH_THREE.md) already proves the asymptotic lower bound three. Its [rate refinement](https://github.com/GettysburgResearch/collatz/blob/5ac2b4a7ab9fee19d2e1b1c2e4aadecd08413128/research/astra-diagonal-frontier-20261127/arithmetic/WIDTH_THREE_RATE.md) gives an exponent near 0.03258 with an unspecified constant. Here the physical cutoff places the integer stencil; the first actual label supplies its geometric scale. The rank-mesh term \(1/p\) enters only the former calculation.

## Two normalizations

It suffices to assume \(M\le3s\) and \(0<\delta<1/16\). The [effective ordinary spread](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) gives \(M/s>2.94>3-1/16\). Take
\[
 L=2(1-\delta/12)s,\quad w=\delta/1000,\quad
 u=\log_2\frac{3-\delta}{2(1-\delta/12)},\quad
 v=-\log_2(1-\delta/12),\quad \alpha=\log_2(3/2).
\]
Fold into \([L,2L)\), using tag two below \(L\), one otherwise. In particular tag one requires angle at most \(u\) and tag two requires angle at least \(v\). We have \(v\ge\delta/12\), \(\alpha-u\ge\delta/4\) by integrating \(1/(1-x)\) between \(\delta/12\) and \(\delta/3\), and \(2\alpha-1>1/8\). The last inequality is equivalent to \(3^{16}>2^{25}\).

For ordered fundamental labels \(Z_r\), write \(\rho=A/p\), \(\alpha_p=\rho-1\), with \(A\) the total native valuation. The integral grade-one/two rank chart gives
\[
 Z_{r+A}=3Z_r+c_r,\quad Z_{r+p}=2Z_r,\quad \gcd(A,p)=1.
\]
Indeed the lifted map strictly increases, permutes dyadic rays, and its total winding is the sum of the native valuations. The quantity \(g_r=\log_2(Z_r/L)-r/p\) is periodic. Its change over one chronological edge is \(\log_2(1+1/(3x_r))-(\rho-\log_2 3)\), of magnitude at most \(1/(2s)\) since the second term is the mean of the first term. Transitivity gives \(\operatorname{osc}g\le p/(2s)\). Also \(g_0\ge0\) and \(g_{p-1}<1/p\). Consequently
\[
  \left|\log_2(Z_r/L)-r/p\right|<1/p+p/s,
 \qquad \left|Z_r/Z_0-2^{r/p}\right|\le p/s.                         \tag{2}
\]
For the second bound, subtract \(g_0\), use \(2^{r/p}\le2\) and \(2^x-1\le x\) for \(0\le x\le1\). Here \(p/s<1\) by the [unrestricted strip count](NARROW_FINITE.md).

If \(wp<4096\) then \(\delta<2^{22}/p\). If \(p/s>w/128\) then \(\delta<128000p/s\le2^{17}(p/s)^{1/6}\). Assume from now on \(wp\ge4096\) and \(p/s\le w/128\).

## Forced rows and integer growth

Use the fixed degree-16 polynomial
\[
 P(T)=(T-1)^2(T^2-1)(T^3-1)(T^4-1)(T^5-1)
\]
from PR213 and let \(H_r=P(E)Z_r\). Its positive and negative coefficient masses are both six. Every fundamental base with \(r/p>\alpha-10w\) has all 17 unwrapped tags equal to two. Indeed each nonwrapped angle there exceeds \(\alpha-10w-(1/p+p/s)>u\) by (2). Each wrapped fundamental label has angle at most \(16/p+1/p+p/s<v\), hence fundamental tag one and doubled tag two. On every other row the unwrapped tags are still ones and twos. A forced row has \(4\mid H_r\) since all labels are twice odd integers and \(P(1)=0\).

For clarity, the finite run argument from PR213 applies here with the following explicit parameters. Write \(b=1+\lfloor r/p+\alpha_p\rfloor\) and \(r'=(r+A)\bmod p\), so
\[
 2^bH_{r'}=3H_r+d_r,\quad |d_r|\le6,\quad d_r=0\text{ on forced rows}.
\]
We have \(\alpha\le\alpha_p\le\alpha+1/(2s)\), with \(1/2<\alpha_p<2/3\). No two calendar ones or three calendar twos occur consecutively, by the floor increments over two or three dates. After a one the arrival fraction is at least \(\alpha_p\), hence that row is forced.

At the first strictly positive value after a nonpositive one, the previous step cannot be a one: the target would be divisible by four but at most three. The first two after a one is forced and cannot produce a birth. Only the second two can produce one, of size one, with the next calendar symbol one. From a one carrying \(H=1,2,3\), the next positive value must be four by divisibility by four and \(2H'\le15\). Its forced successor has value three. This is either a one or a second two. From that second two the next positive value lies in \(\{1,2,3\}\). The identical argument applied to the negative shows that every second two in a run born from zero or the opposite sign has magnitude three. Each fraction in \([\alpha-6w,\alpha-4w]\) is a second two: it lies below \(\alpha_p\) and above \(1-\alpha_p\). It is also forced. Thus either \(H\) has one strict sign on the whole periodic calendar or it is zero on that full spatial interval.

In the strict-sign case put \(B(T)=P(T)/(T-1)^6\), with \(\|B\|_1=120\), and \(t=\lfloor(p-20)/6\rfloor\ge p/7\). Then
\[
 (E^t-1)^6 B(E)Z_0=(1+E+\cdots+E^{t-1})^6 H_0 .
\]
All terms on the left have rank below \(p\) and magnitude below \(4s\). The right has absolute value at least \(t^6\). Hence \(s>p^6/2^{32}\). This contradicts the [external two-logarithm bound](../coordinator/EVERY_CYCLE_ODD_SPREAD.md) \(s<2p^{5.055}\) because \(s\ge2^{65536}\) gives \(p>2^{12000}\).

## Measuring the zero interval

In the remaining case put \(r=\lceil(\alpha-6w)p\rceil\), \(t=\lfloor wp/720\rfloor\), and \(h=60t/p\). Then \(w/24\le h\le w/12\). Every base from \(r\) through \(r+360t\) has fraction in the zero interval. Each factor of \(P\) divides \(T^{60t}-1\), with the six factors accommodated by the sixth power. Consequently \((E^{60t}-1)^6 Z_r=0\). Applying the second estimate in (2), with the first actual label as normalization, yields
\[
    (w/36)^6\le(2^h-1)^6\le2^{r/p}(2^h-1)^6\le64p/s .
\]
Here \(\ln2>2/3\). It follows that \(\delta\le72000(p/s)^{1/6}<2^{17}(p/s)^{1/6}\). This proves the first bound in (1).

Finally \(p\le2^{10}s^{2/5}\) by unrestricted reverse word counting, while \(s<2p^{5.055}\) from the logarithm bound. The second alternative of (1) is below \(2^{19}s^{-1/10}\); the first is also smaller at \(s\ge2^{65536}\), since \(1/5.055>0.19\). Any sharper upper period estimate can be substituted directly into the first bound of (1).

## A stronger uniform exponent from the integer triple sums

The [precursor argument](../coordinator/MANY_SMALLER_PRECURSORS.md) establishes its integer triple-sum property on the entire unrestricted strip of ratio \(3.01\), before it makes any assumption on the frequency of valuation three. Keep all columns and all possible binary tags. With \(z=\log_2s\), \(l=\log_2p\), the \(\lfloor p/l^6\rfloor+1\) columns give distinct coordinatewise triple sums up to permutation on the sampled dates. Its upper bound on their number of nonconstant rows gives \(k<0.59247((z+4)/1.58496+2)+4\). The ordinary finite triple-code bound is \(3\log_2(\lfloor p/l^6\rfloor+1)\le\log_2 6+k\log_2(16/5)\). Therefore
\[
 l<6\log_2 z+1+\tfrac{1.6781}{3}\bigl[0.59247((z+4)/1.58496+2)+4\bigr]<0.211z .
\]
For the last inequality use \(\log_2 z\le16+(z-65536)/32768\) on this tail and the [exact arithmetic check](check_anchored_sixth.py). Substituting into (1), and using the external lower bound on \(p\) for its first alternative, gives
\[
               \boxed{\quad \delta<2^{17}s^{-263/2000},\qquad
                          M/s>3-2^{-8600}.\quad}
\]
The first inequality applies on the stated upper range and the second at all heights. This stronger form uses the effective sparse-recurrence inputs of the integer triple-sum theorem. The exponent \(1/10\) in (1) works without them apart from the convenient initial width reduction, which can instead be supplied by PR213's large-period reduction if an explicit onset is unnecessary.
