# A bounded slice would force quadratic time on every terminating start

**Proposed written theorem.** Use the notation and inputs of
[RAY](RAY.md). Fix \(1/2<\beta<\rho\), an integer \(A\ge1\),
\(n_m=A m^2\), \(k_m=\beta n_m+O(1)\), and write
\[
         R_m=M_{n_m}(k_m)
          =\sum_{1\le x\le 2^{n_m}:\ q_{n_m}(x)=k_m}\frac1x .
\]
For instance take \(R_m=M_{112m^2}(63m^2)\).
Write \(t(x)\) for the first visit to 1, possibly infinite.

Suppose \(R_m=O(m^{1-2a})\) for some \(a>0\). Then
\[
                  t(x)=O(x^{1/a})\qquad (t(x)<\infty).             \tag{1}
\]
Little-oh gives little-oh. In particular, if the positive sums
are bounded, then **all terminating starts** take at most quadratic
time, regardless of other components. If \(R_m\to0\), then
**all starts terminate in \(o(x^2)\) time**, using also RAY.
No such boundedness or decay is asserted. For comparison a zero
*liminf* alone is equivalent to universal convergence in RAY.

## 1. A spike forced by an individual long but finite delay

Put \(v=\beta-1/2\), \(w=\rho-1/2\). All implicit constants below
can depend on the fixed ray. If
\[
                      C\log(2x)<t(x)<\infty
\]
for a sufficiently large C, then for some \(m\asymp\sqrt{t(x)}\),
\[
                            R_m\gg m/x.                            \tag{2}
\]
To see this write \(x=2^l z\) with z odd and \(y=(3z+1)/2\), so
y is a ternary unit at most \(2x\). The case \(z=1\) is ruled out
by the delay hypothesis. Now \(t=t(y)=t(x)-l-1\asymp t(x)\).
Before the first visit to 1 every odd departure is at least 3,
and hence \(d=q_t(y)-t/2\) satisfies
\[
  t/2\ge d\ge w t-\log y/\log(10/3)\ge (w+v)t/2 .
\]
Take the smallest positive m with \(v A m^2\ge d\), so
\(0\le v n_m-d\ll m\) and \(n_m\ge (1+\epsilon)t\) for a fixed
\(\epsilon>0\).

Choose \(\delta>0\) so that \(2\delta n_m\le n_m-t\) and
\(2\delta<1/2\). For **every** integer
\(\delta n_m\le s\le 2\delta n_m\) the required prefix grade
\(r=k_m-q_{n_m-s}(y)\) satisfies
\[
                   r-s/2=v n_m-d+O(1)=O(\sqrt s)
\]
because the orbit has reached the alternating cycle.
Use [FLOOR (1)–(2)](../arrival/FLOOR.md) at this bounded
central displacement with cap \(1/32\). The unrestricted version
there applies to even as well as odd target units.
It gives \(\gg1/(y\sqrt s)\) reciprocal mass of first arrivals
at y with the exact s and r. All starts are at most
\(2^s y\le2^{n_m}\) by increasing C if needed.
The different first dates give disjoint sets. There are order
\(m^2\) such dates, proving (2) once m is sufficiently large.
The cutoff for use of the floor is uniform in y. Increasing C also
absorbs the bounded m exception.

Inequality (1) follows directly. When \(t(x)\le C\log(2x)\) its
conclusion even with little-oh is automatic. Otherwise (2) gives
\(t(x)^a/x\ll R_m m^{2a-1}\) with \(m\to\infty\) as \(x\to\infty\).

## 2. A positive local time comparison

Here is a more precise expression for what could drive large
values of \(R_m\), including the part before first visits.
Choose \(v/w<\sigma<1\), and a large fixed B depending on A and v.
For \(0<\theta<1\) put
\[
 L_m(y)=\#\{0\le j\le\sigma n_m:
                 |q_j(y)-j/2-v n_m|\le Bm\},\qquad
 P_{m,\theta}=\max_{0\le i\le\lfloor m^\theta\rfloor}
        \sum_{\substack{2^i\le y<2^{i+1}\\y\ {\rm odd},\ 3\nmid y}}
                  \frac{L_m(y)}{m^2 y}.
\]
For some constants \(c,C>0\), and for every D,
\[
  c P_{m,\theta}\le \frac{R_m}{m}
   \le C m^\theta\sum_{|l-m|\le C\log m} P_{l,\theta}
                       +O_{D,\theta}(m^{-D}).                      \tag{3}
\]
In particular the limsup log exponent of \(R_m/m\), measured
relative to m, equals
\[
         \lim_{\theta\downarrow0}\limsup_{m\to\infty}
                    \frac{\log P_{m,\theta}}{\log m},             \tag{4}
\]
allowing \(\log0=-\infty\). This gives a positive estimate in
terms of visits of a centered count to a specified interval,
on starts of subexponential size. A trajectory can contribute
either by remaining near that interval before reaching 1 or by
joining the cycle at the corresponding count excess.

### Lower bound

In one fixed octave, take every y and j counted. Put
\(s=n_m-j\), \(r=k_m-q_j(y)\). Then \(s\asymp m^2\) and
\(|r-s/2|\ll\sqrt s\). Moreover \(j\ge 2v n_m-O(m)\), since
\(q_j\le j\), so \(2^s y\le2^{n_m}\). As in (2), the floor
supplies \(\gg1/(ym)\) mass for each such pair. All the lists
are disjoint by the small-cap argument of RAY §4. Maximize over
octaves to prove the lower bound.

### Upper bound

Use [RENEWAL (4)–(5)](RENEWAL.md). Truncate every signed source
at \(X=2^{\lfloor(m/2)^\theta\rfloor}\). Terms removed cost
less than every inverse power of m after summing the binomial
point bounds. The elementary terms on this ray are also negligible.
Put \(n=n_m\) and \(e_j(x)=q_j(x)-j/2\). By absolute values at the
remaining sources and the binomial point bound,
\[
 R_m\ll \sum_{x\le X}\frac1x
       \sum_{j<n}\frac{\exp(-c(vn-e_j(x))^2/(n-j))}{\sqrt{n-j}}
           +O_D(m^{-D}).                                           \tag{5}
\]
Terms with \(|vn-e_j(x)|>m\log m\) have superpolynomially small
total. Choose \(v/w<\sigma_0<\sigma_1<\sigma\). We claim the
inner sum with this truncation is bounded by
\[
       \frac{C}{m}\#\{0\le j\le\sigma_1 n:
                        |vn-e_j(x)|\le 2m\log m\}.                 \tag{6}
\]
Before \(\sigma_1 n\) this follows termwise. For a remaining
contributing j we have \(t(x)\le\sigma_0 n\). Otherwise, up to
\(\min(j,t(x))\) the height bound gives excess at least
\(w\sigma_0 n-O(\log X)\), and any subsequent excess differs
from the value at the first visit by at most \(1/2\). This
contradicts \(w\sigma_0>v\). Thus there are \(\gg n\) qualifying
dates in (6) between \(\sigma_0 n\) and \(\sigma_1 n\), and this
absorbs the entire possible \(O(\sqrt n)\) remaining contribution.

For \(x=2^a z\), z odd, a counted j in (6) is larger than
\(a+1\) for large m, by \(e_j\le j/2\). If z is a ternary unit
put \(y=z,\ j'=j-a\). If it is a multiple of three put
\(y=4z+1,\ j'=j-a+2\). In both cases y is an odd unit,
\(j'\le\sigma_1 n+2\) and
\[
               |e_{j'}(y)-vn|\le 3m\log m .
\]
Indeed \(T^3(4z+1)=Tz\), and the cost in the count excess is
\(O(1+a)=o(m)\). Each y can come from at most two z, and summing
\(1/x\) over the powers of two costs \(O(1/y)\).

There is some integer \(l=m+O(\log m)\) with
\(|e_{j'}(y)-v A l^2|\le B l\). This follows by rounding the
positive square root, with B sufficiently large. We have
\(j'\le \sigma n_l\), and \(y\le 5X\) lies in the allowed octaves
for \(P_{l,\theta}\). For each x the correspondence to \(j'\)
is injective. Sum over all these l and their \(O(m^\theta)\)
octaves in (5)–(6), then divide by m. This proves (3).
Taking limsup exponents and then \(\theta\downarrow0\) proves
(4), since the window for l has subpower cardinality and the
remainder in (3) allows arbitrary D.
