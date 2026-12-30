# A quarter-period asymmetry in the real and ternary address

**Explore · PROPOSED.** This gives a signed test for ordinary
Collatz with a fixed, nontrivial character modulo four. The finite
experiment and its implications for the conjecture are elementary.
There is a stationary version using the real density from
[PR 229][real]. The missing estimate is upper cancellation in (5).

[PR 265, Leakage][leak] and [Right][right] read odd integer sites
just to the right of the diagonal. We take **every** site of
each of two fractional translates instead. Their difference measures
a parity bias of the ordinary trajectory. In particular it will
suffice to control an imaginary Fourier sum without its zero mode,
all even modes, or any hypothesis about typical addresses.

## 1. Experiment

Draw independent positive gaps $G_i$ with probabilities $2^{-g}$
at $g=1,2,\ldots$. Write $s_i=\sum_{j\le i}G_j$ and form
$$
 Z_m=\sum_{j=1}^m3^{j-1}2^{-s_j},\qquad
 A_m=3^m2^{-s_m},\qquad X_m=Z_m+A_m V .
$$
Here V is independent with density $f(v)=v^{-2}$ on $[1,\infty)$
and zero elsewhere. Read $Z_m$ both as a real and modulo $3^m$.
All dyadic fractions in congruences use the inverse of two.
For $q=1/4,3/4$ and $0<d\le1/8$ set
$$
 R_m(q,d)=\frac{3^m}d\Pr\big\{\exists\,y\in q+\mathbb Z:
       Z_m\equiv y\bmod3^m,\quad 0<X_m-y<d\big\}.
$$
In both experiments **the same law** is sampled. Use either
$d_m=1/8$ or $d_m=(4/5)^m/8$. Put $R_m(q)=R_m(q,d_m)$.
The first width detects the escaping odd starts E. The second
detects the full set F of positive odd starts not reaching 1.

For $Sx=(3x+1)/2^{g(x)}$, $g(x)=v_2(3x+1)$ on positive odds, put
$g_i(v)=g(S^i v)$ with the subscript starting at zero,
$\gamma=\log_2 3$, $b=\log_2(28/9)<2$. For the set D detected
by the chosen width let $W=\sum_{v\in D} f(v)$. Then
$$
 \begin{aligned}
 \lim_N \frac1N\sum_{m=3}^N R_m(3/4)&=2W,\\
 \limsup_N \frac1N\sum_{m=3}^N R_m(1/4)&\le 2(b-1)W .
 \end{aligned}                                                    \tag{1}
$$
For E one can use $\gamma$ in place of b. Thus
$$
 \boxed{\ \liminf_N\frac1N\sum_{m=3}^N
            (R_m(3/4)-R_m(1/4))\ \ge 2(2-b)W.\ }                \tag{2}
$$
When D is empty the averages of both terms tend to zero.
The average over m avoids any assumption about limiting gap
frequencies along an individual escaping orbit.

We can replace V by the almost sure infinite real gap sum,
independently drawn. Then $(X_m,Z_m\bmod3^m)$ has the law of
the stationary real and ternary series at that precision. In
(1)–(2) use its real density f, continuous and strictly positive
at each positive odd integer and $f(x)\ll x^{-2}$ for $x\ge1$,
as in [Right][right] with its inputs. Nothing about f below one
enters the calculation. The statements also hold with a bounded
nonnegative continuous weight of total integral one on $[1,\infty)$,
decaying as $O(x^{-2})$, with the corresponding W.

## 2. Two exterior bits

Use shortcut branch maps $L_e(z)=(3^e z+e)/2$. The gaps count
successive ones in fair bits read from the outside of the affine
composition. Remove the outer two bits, denoting the **inner**
of this pair by e and the outer by h. For $m\ge3$ there is
at least one one left. Conditional on these bits the remainder
is a fresh experiment of depth $k=m-j$, where $j=e+h$.
The pair acts on the real value and the residue by
$$
        L_h L_e(w)=(3^j w+3^h e+2h)/4 .
$$
The inverse target $w=(4y-3^h e-2h)/3^j$ is integral since
$Z_m\equiv y\bmod3^m$. It is nonzero since the interior residue
is a trit unit. It is positive since the inner real value lies
strictly above it within $4d/3^j\le1/2$. The interior tests are
now at this integer w modulo $3^k$ and at width $4d/3^j$.
The exterior bit probability $1/4$ converts the normalization
$3^m/d$ exactly to $3^k/(4d/3^j)$.

For a fractional part of order four, e must **disagree** with the
parity of w. Either h is then allowed, since for odd $a=3^e w+e$
one has $3a+2\equiv a\bmod4$. Thus the fractional part is $3/4$
precisely for $w\equiv2,3\bmod4$. These are exactly the w for which
the genuine shortcut successor $Tw$ is odd.

Undo the remaining k gaps. For any positive integer w meeting the
trit condition each step $z\mapsto(2^G z-1)/3$ gives a positive
odd integer. In forward order the first $k-1$ gaps from the
resulting v are forced. The last gap may stop before the final
halvings have been exhausted. Consequently the complete enumeration,
with each pair (word, target) counted once, is
$$
 v>0\text{ odd},\quad 0\le r<g_{k-1}(v),\qquad
 w=2^r S^k v,\quad
 A_{\rm inner}=2^r\lambda_k(v),\quad
 \lambda_k(v)=3^k2^{-\sum_{i<k}g_i(v)} .
$$
The chosen e is 0 at $r=0$, and 1 at $r>0$. For each of the four
choices $(e,h)$ retain only the corresponding r and fractional
part. For any retained triple $(v,k,r)$ the exact contribution is
$$
 \int_0^1 f\left(v+\frac{4d u}{3^j2^r\lambda_k(v)}\right)\,du .  \tag{3}
$$
Indeed the interior word probability is $A_{\rm inner}/3^k$.
For the specified Pareto law (3) is $1/(v(v+4d/(3^j2^r\lambda_k)))$.

## 3. Limit and count

For a fixed v in D, $d_m/\lambda_{m-j}(v)\to0$ for $j=0,1,2$.
Outside D it tends to infinity. Here are the inputs, also detailed
in [Leakage §2][leak]. On escape, the elementary packing of distinct
states gives $\sum_i1/S^i v<\infty$. Indeed in each dyadic octave
$[2^l,2^{l+1})$ only $O(2^l e^{-cl})$ states have more than $.6l$
odd departures in l shortcut steps by the parity bijection. All
other images after l steps are at most $2\cdot 3^{.6l}+(3/2)^l$
by the affine expansion, and are distinct along an escape. Therefore
$S^k v/\lambda_k(v)=v\prod_{i<k}(1+1/(3S^i v))$ is bounded and
$\lambda_k(v)\to\infty$. On a cycle of period p in odd time,
$\lambda_k$ decays, up to bounded factors for the fixed v, at rate
the geometric mean of $3x/(3x+1)$ on the cycle. This is $3/4$
on the standard cycle and at least $27/28$ on any other, since
$1,3,5,7$ reach 1. For a fixed start outside D the final gaps
are eventually bounded since its orbit is eventually periodic.

Thus we may replace (3) by $f(v)\mathbf1_D(v)$ with vanishing
**averaged** error in either quarter. For fixed v the error per
term tends uniformly to zero in r, by the preceding limits. The
number of terms is controlled by
$$
  \sum_{i< N}g_i(v)\le\log_2 v+2N
$$
by multiplying the recurrences, using $S^N v\ge1$.
Each integral is $O(v^{-2})$. Hence the averaged sum for v is
dominated by $O((1+\log v)/v^2)$, summable over v.

For $q=3/4$ only $r=0$ with $g_k=1$, or $r=1$ with $g_{k-1}\ge2$,
survives. The term count per v, before weighting by $f(v)\mathbf1_D(v)$,
is
$$
 [g_m=1]+[g_{m-1}=1]+[g_{m-2}\ge2]+[g_{m-3}\ge2].                \tag{4}
$$
Its average tends to two with an $O(1/N)$ endpoint error.
For both quarters combined there are at most $2\sum_{i<N}g_i(v)$
terms through N, since each k and r can be used for only two h.
For $v\in F$ the same product bound improves to $\log_2 v+bN$
since all states are at least nine. For an escape we can use
$\gamma N+O_v(1)$ by packing. Taking the upper limit with the
summable majorant proves (1)–(2). In particular no vanishing
endpoint term of the form $g_N/N$ was assumed.

## 4. A single odd Fourier sum

In the experiment replace the indicator of $0<X_m-y<d_m$
by $\psi((X_m-y)/d_m)$, where $\psi(u)=6u(1-u)$ on $[0,1]$
and zero outside. Equations (1) and (2) still hold since
(3) just gets a factor $\psi(u)$ inside the integral.
Use $e(r)=\exp(2\pi i r)$, $Y_m$ any integer representative
of $Z_m\bmod3^m$, and
$$
 \Phi_m(k)=\mathbb E\,e(k(X_m-Y_m)/3^m),\qquad
 \widehat\psi(t)=\int_0^1\psi(u)e(-tu)\,du .
$$
Let $\chi_4$ vanish on evens and equal $1,-1$ on $1,3\bmod4$
respectively. The smoothed difference in (2) equals
$$
 \boxed{\quad -4(-1)^m\sum_{k\ge1}\chi_4(k)
      \Im\left(\Phi_m(k)\widehat\psi(kd_m/3^m)\right) .\quad}      \tag{5}
$$
Indeed on the real circle $(X_m-Y_m)/3^m\bmod1$ the centers are
$(-1)^m q\bmod1$, because the inverse of $3^m$ modulo four
is $(-1)^m$. Translating the periodic bump and subtracting gives
$2i(-1)^m\chi_4(k)$ in the Fourier coefficient, and pairing k
with $-k$ gives (5). The Fourier series is absolutely convergent
at every m by quadratic decay of the bump transform.

Thus for $d_m=(4/5)^m/8$ it is **equivalent to Collatz** that the
lower limit of the averages in (5) be nonpositive, even using
only the elementary Pareto law. At fixed $d_m=1/8$ this tests
boundedness instead. The available absolute estimates after
summing Fourier modes do not give an upper tending to zero.
Even very small normalized errors in probability can be too
large at the volume $d_m/3^m$ of these particular events.

[check_quarters.py](check_quarters.py) checks the word enumeration
and quarter signs, including the last partial gap. No numerical
limit is used in the proof.

[leak]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/supply/Leakage.md
[right]: https://github.com/GettysburgResearch/collatz/blob/15bc27caf32e4182efb9b504add567d8523cf59c/research/relaxed-bridge/critical/Right.md
[real]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
