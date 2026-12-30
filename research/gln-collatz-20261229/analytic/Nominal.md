# A positive leading constant for the squared derivative of the nominal trit profile

**Explore · PROPOSED · source-qualified.** We use
[Spectrum](Spectrum.md) and its inputs. For the specific
stationary density and the profile identity we use
[PR 239, Residual §1][res], [Derivative §1][der],
[Rigid (3)][rig], [Packets (7)][packets] and their cited
inputs. The total-power statement strengthens the exponent
in [PR 239, Wider (2)][wider] for Boolean marks. The
shrinking-arc limits in Wider are different tests from
the weak limit here.

## 1. Statement

Let F be Boolean on positive integers with $F(Tx)=F(x)$
everywhere for $T(2m)=m,T(2m+1)=3m+2$. Use its ordinary
natural mean p, $V=p(1-p)$, $\gamma=\log_2 3$,
$K=2\sqrt{(1-\gamma/2)/\pi}$, and the periodic nominal trit
profile $P_F$ of [PR 239, Nominal][nominal]. For
$z_n=2\pi i n/\ln2$ put
$$
        c_n=3^{-z_n}(1-z_n)\widehat P_F(n)\qquad (n\ne0).
$$
The Fourier sign is positive. Then there is a universal
finite positive circle measure $\mathcal D$, independent of F,
of **strictly positive total mass**, such that
$$
 \boxed{\quad
   \frac1{\sqrt M}\sum_{1\le|n|<2^M}|c_n|^2\delta_{n\gamma}
                         \ \Longrightarrow\ 2KV\,\mathcal D .
                \quad}                                           \tag{N1}
$$
In particular
$$
  \lim_{M\to\infty}\frac1{\sqrt M}
      \sum_{1\le|n|<2^M} n^2|\widehat P_F(n)|^2
      =\frac{(\ln2)^2}{4\pi^2}\,2KV\,\mathcal D(\mathbb R/\mathbb Z),
  \qquad
  \sum_{2^m\le|n|<2^{m+1}} n^2|\widehat P_F(n)|^2\ll m^{-1/2}
                   \quad(m\ge1).                                \tag{N2}
$$
In going from $|c_n|^2$ to the derivative weights we use
$\sum|\widehat P_F(n)|^2<\infty$ by continuity.
At the success indicator F, vanishing of the liminf on the
left of (N2) would suffice for the ordinary conjecture as in
Spectrum §1. We do not prove that vanishing.

## 2. An interpolation with two dyadic differences removed

The local estimates in §§2–4 work also for F invariant above
a **fixed cutoff**, with constants allowed to depend on it.
We will use the visit indicator of 5 in that class. Write
$f_0(s)=F(\lfloor s\rfloor)$ for $s\ge1$, zero otherwise.
Let f be the real stationary density from Residual, zero on
negative arguments, nonnegative of integral one and bounded by
$C/(1+y)^2$ for $y\ge0$. Use the bounded mean-zero one-periodic
function k from Derivative (2)–(4). In particular a.e.
$$
        2\sum_{y\ \mathrm{odd}} f(y-s)=1+k(s)-k(s/2).             \tag{N3}
$$
Let $H(s)=k(s)f_0(s)$, and for a function on positive reals use
$\Delta J(s)=J(s)-J(s/2)$. With s positive define the signal
$$
      L(s)=2\sum_{y>0\ \mathrm{odd}}F(y)f(y-s)
                       -\Delta H(s)-\Delta f_0(s).
$$
The first difference removes the periodic modulation of the
density. The **second** makes the block integrals in §3 have
only boundary errors. Put
$$
       B'(t)={\bf1}_{t\ge0}L(2^t),\qquad
       R'(t)=B'(t)-\tfrac12 B'(t-1)-\tfrac12 B'(t-1+\gamma).
$$
Here primes name the new functions. For $s\ge2$ write
$E(s)=L(s)-f_0(s)$. By (N3) we have
$$
 E(s)=2\sum_{y>0\ \mathrm{odd}} f(y-s)(F(y)-f_0(s))
             +(1+k(s/2))(f_0(s/2)-f_0(s)).                      \tag{N4}
$$

We use the following order estimates for $l$ large, $X=2^l$.
For any integer offset c with $c\ge-1$, under uniform sampling
of the ordinary integers m in $[X,2X)$,
$$
        \Pr(F(m+c)\ne F(m))
                 \ll (1+\sqrt{\log(2+|c|)})/\sqrt l .           \tag{N5}
$$
Indeed [Pair (P)][pair] through $\lfloor l/3\rfloor$ steps
suffices, since all states stay above the fixed cutoff.
The binary period comparison is uniform in c. Apply (N5)
in (N4) with $m=\lfloor s\rfloor$ and $c=y-m\ge0$.
The last term uses $f_0(s/2)=F(m-(m\bmod2))$ at this scale.
By the inverse-square bound and boundedness,
$$
    \int_0^1 |E(2^{l+v})|\,dv\ll l^{-1/2},
       \qquad \|E(2^{l+\cdot})\|_2\ll l^{-1/4}.                 \tag{N6}
$$
The first estimate also holds for the mean over m of the
essential supremum on each unit interval $m\le s<m+1$.
The constants in these estimates are independent of real l.

## 3. Band localization

We prove (W1) of [Window](Window.md) with $R'$ in place
of R. By that result for the raw signal, and the fixed
translations in $R'$, it suffices to prove the same bound
for the difference of the two input signals. For $l\ge2$
this is $E(2^{l+v})$ on the v interval. On bounded l we
need just rapid decrease in the band **index** m,
which also follows from the high-frequency argument below.

For clarity in this section use j for the integer part of s,
reserving m for the Fourier band. For $m>l+3$ take
$v\mapsto v+2^{-m-2}$ on the circle as in Window §2.
Away from the seam the corresponding s change is at most
$2^{-q}$ with $q=\lfloor m-l\rfloor-2$. On the parts
crossing unit boundaries the squared norm costs
$O(2^{-q}/\sqrt l)$ by (N6) in the supremum version, with
the same bound for the neighboring cells. The seam costs
$O(2^{-m})$. Within a cell the label differences in (N4)
are constant. Use the integrated difference bound on each
coefficient and (N5), passing to the squared norm by
boundedness of the whole expression. In detail, for
$f(c-u)$, $u=s-j\in[0,1)$, the sum over $c\ge0$ of
$$
  (1+\sqrt{\log(2+c)})
      \int_0^1\sup_{0\le h\le2^{-q}}
                  |f(c-u-h)-f(c-u)|\,du
$$
is $O_A((1+q)^{-A})$ for every A. Use the inverse-square
tail beyond $c>(1+q)^{2A+5}$ and the integral version of
Residual (4) with enlarged exponent below that cutoff.
Negative arguments cause no difficulty by zero extension.
For the coefficient k use Derivative (4) on the two possible
half intervals modulo one. Thus on the noncrossing part
the squared cost is $O_A(l^{-1/2}(1+q)^{-A})$. For bounded l
apply the same translation estimate to L directly without
(N5), allowing the fixed cut at $t=0$. This proves the
high-frequency side, while nearby bands follow from (N6).

For low frequencies $m<l$ with $l-m$ large, set
$r=\lfloor(l-m)/8\rfloor$ and $D=2^r$. Use whole blocks
$[Db,D(b+1))$ in s as in Window §3, writing $s_0=Db$.
At this scale all complete even pairs are above the cutoff.
On a complete block
$$
       \int(2f_0(s)-f_0(s/2))\,ds
                   = 2\sum_{s_0\le y<s_0+D,\ y\ \mathrm{odd}} F(y).
$$
Indeed the even labels are exactly their half-argument
labels. Both terms of $\Delta H$ integrate to zero by
the mean of k. Hence
$$
 \int_{s_0}^{s_0+D} E(s)\,ds
       =2\sum_{i>0\ \mathrm{odd}} u_i F(s_0+i),
   \qquad u_i=\int_0^D f(i-t)\,dt-{\bf1}_{i<D}.
$$
The sum of the $u_i$ is zero by integrating (N3) on this
even-length block. Also
$$
        \sum_i |u_i|(1+r+\log(2+i))\ll(1+r)^2.
$$
For $i<D$ use the remaining density tail $O(1/i)$.
For $i>D$ use $O(\min(1/(i-D),D/(i-D)^2))$.

Subtract $F(b)$ inside the sum. For each i, the disagreement
probability over b is $O((1+r+\log(2+i))/\sqrt l)$.
Indeed from $2^r b+i$ first run r steps, obtaining
$3^d b+T^r i$ with $d=Q_r(i)$ and
$T^r i\le(3/2)^r(i+1)$. Use Pair (P) at horizon
$\lfloor l/3\rfloor$ exactly as in Window §3, and note that
all intervening states exceed the fixed cutoff.
After division by D the block mean thus has mean absolute
value $O((1+r)^2/(D\sqrt l))$ and supremum
$O((1+r)^2/D)$. Its root mean square is
$O((1+r)^2/(D l^{1/4}))$. The change from ds to dv
means and the primitive of the remaining mean-zero part
are handled by (N6) and Window §3. This proves
$$
     \|\widehat{R'(l+\cdot)}\|_{\ell^2(I_m)}
            \ll_A (1+|l|)^{-1/4}(1+|m-l|)^{-A}                  \tag{N7}
$$
for all $l\ge-2$, including partial v intervals.

## 4. Local comparison and positivity

There is an array $H'(h,k_0)$ (here $k_0$ is an integer shift,
unrelated to the function k) for which (S4) holds with $B'$
and $H'$ in place of B and H. We need the uniform comparison
$$
                      H'(h,k_0)=H(h,k_0)+O(1)                    \tag{N8}
$$
where H on the right denotes the binary array in Spectrum.

To prove existence, first use (N4) dropping offsets
$c=y-\lfloor s\rfloor>J$ in that equation. In (S4) the
error in the scaled squared difference integral is
$O(\sum_{c>J}(1+\sqrt{\log(2+c)})/(1+c)^2)$ in limsup,
uniform in the fixed translations, by boundedness and (N5).
With finite J, at each of the two arguments the signal
is a bounded real linear combination of ordinary labels,
its coefficients summing to one. The combined difference
therefore has coefficients summing to zero. Its square
equals minus one half the sum over all ordered pairs of
the products of the coefficients times the squared label
difference.

For each pair apply (S2) of Spectrum after partitioning
the fractional variable as in (S4). Here are details about
the extra offsets. Write the original positive real variable
as $2^a(m+w)$ with
$a=\max(0,-h)$ for $k_0\ge0$, interchanging the arms first
if needed. To fix both parities use $m=2b+\epsilon$ with
$\epsilon=0,1$. Each label argument is then of the form
$2^i3^g b+c$ with $i\ge1,g\ge0$ and fixed integer c
on finitely many subintervals of w. In the half-argument
term of (N4) use the even predecessor expression from (N6).
The bounded coefficients, including f and k, depend
only on w and $\epsilon$. Run i steps from each such
integer, obtaining ordinary charts
$3^{g+Q_i(c)}b+T^i c$. For negative offsets the affine
identity uses the same parity rule on signed integers,
while the actual starts stay large. This verifies (S2)
for each pair on these charts. Integration of the bounded
coefficients uses $dw/((2b+\epsilon)\ln2)$ to leading
order as in Spectrum §2. After summing on b the two
prefix choices have equal limiting weight. The resulting
array depends only on the charts, hence is universal.
Sending J to infinity gives (S4) for $B'$ by the tail
bound above, using the visit mark of 5 with $V>0$ to
guarantee convergence of the universal constants.

For (N8) use that same mark and estimate the difference
between the two scaled squared integrals by the two
scaled first moments of $|E|$ times an absolute constant.
By (N6) this is uniformly bounded after taking the limit
for any fixed translations. This proves (N8).

Apply Spectrum §§3–5 to $B',R',H'$ using (N7).
In (S5) the remainder U may now have either sign but is
still uniformly bounded by (N8). Only absolute boundedness
was used in (S13). Thus the assertion (S1) holds for
$C'(n)=\int R'(t)e(nt)\,dt$ with a universal positive
finite circle measure $\mathcal D$ having strictly positive
total mass. The individual band bound (W2) holds as well.

## 5. Matching the nominal samples

Return to F invariant everywhere. In the notation of
Rigid (3) let
$$
   b=2\sum_{y>0\ \mathrm{odd}} F(y)f(y),\qquad
   A(t)=2\sum_{y>0\ \mathrm{odd}}F(y)f(y-2^t)
                      -b{\bf1}_{t<0}-p{\bf1}_{t\ge0}.
$$
For each $n\ne0$ its transform converges at the ordinary
cutoff and
$$
   \widehat A(n)=\frac{2(1-z_n)}{3^{z_n}-1}\widehat P_F(n)
                                -\frac{b-p}{z_n\ln2}.
$$
The multiplier of the residual at n is
$D(n)=(1-3^{-z_n})/2$. We claim
$$
                   C'(n)=D(n)\widehat A(n)+E_n
               \qquad(n\ne0),\qquad
         \sum_{n\in I_m}|E_n|^2\ll_A(1+m)^{-A}\quad(m\ge1).    \tag{N9}
$$
For A itself this multiplier identity holds without an
error by cutting each translated integral separately.
Deleting its negative tail gives a rapidly decreasing band
error by Packets (7). Indeed on the negative unit intervals
A is the function denoted E in Packets. That estimate
bounds the transform and its first derivative after
centering by $O_C((1+|l-m|)^{-C})$ in band norm, with an
enlarged band. Apply the unit-cell Sobolev estimate of
Packets §3 to the centered transform for the integer samples,
then sum over $l<0$. Adding $p{\bf1}_{t\ge0}$ to the
truncated A gives a compact step residual, costing
$O(2^{-m})$ in squared band norm.

Finally $\Delta H(2^t)$ and $\Delta f_0(2^t)$ vanish below
zero and have zero improper transform at integer $n\ne0$.
Their integrals up to L telescope to integrals over one
top unit interval. For H use the zero integral over each
complete s unit of $H(s)$, with partial summation against
$e(n\log_2 s)/s$. For $f_0$ use natural density and
partial summation, since the constant p contributes zero
at such n. Shifting the top endpoint by a fixed constant
does not change either argument, so these residuals also
have zero samples. This proves (N9). Since
$D(n)\widehat A(n)=c_n+O(1/|n|)$, the difference
$C'(n)-c_n$ is square summable and has rapidly decreasing
band norm. This proves (N1) by Cauchy–Schwarz and gives
(N2) by the individual band bound in §4.

[res]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RESIDUAL.md
[der]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/DERIVATIVE.md
[rig]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/RIGID.md
[packets]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/PACKETS.md
[nominal]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/NOMINAL.md
[wider]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/WIDER.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md

## 6. Finite checks

[check_spectrum.py](check_spectrum.py) checks (W4) on
144 signed windows, both charts of Spectrum §2 on 30,613
fractional cells, (S6) on 39 binomial sums with exact
tails, and the operation in (S13) on 78 quadratic and
absolute-value tests. It also checks the complete-block
calculation in §3 on 84 examples with the auxiliary
density one half on $[0,2)$ and zero elsewhere, for
which $k=0$ in (N3). This last part checks only the
interpolation algebra, with no stationary density input.
All the finite checks are exact. They give no numerical
bound on the constants in the limiting assertions.
