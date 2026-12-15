# The terminal parity spectrum in the two-bit test

**Proposed written theorem with the indicated PR 237 inputs.**
In the exact Fourier expansion of [TWO](../trits/TWO.md),
all the largest modes combined make a negligible contribution
at the scale of the convergence test. The relevant coefficients
have a second profile, on a scale $n^{-3/2}$ even though the
unfiltered terminal parity coefficients have maximum of order
$n^{-1/2}$. The remaining smaller modes are essential. We do
not prove cancellation of their sum.

Use $e(t)=\exp(2\pi i t)$ and
$$
 P_j(h)=2^{-j-1}\sum_{x\bmod 2^{j+1}}
                   (-1)^{T^j x} e(-hx/2^{j+1})
$$
for the shortcut T. Put $\pi_t(d)=2^{-t}\binom td$ with zero
extension. We use the normalization $G_r$ of
[PR 237, PRIMITIVE][P] for signed integers r coprime to six.
In particular for the simultaneous stationary real and trit
intercepts $(R,Z)$ from fair inverse bits, with
$\{\,\cdot\,\}_3$ denoting the trit fractional part,
$$
  B_s(r)=\mathbb E e\left(3^s r R/2-\{3^s r Z/2\}_3\right),
                    \qquad G_r=\sum_{s\in\mathbb Z} B_s(r).
$$
The inputs here are [PR 237, JOINT][J], [INVERSE][I],
[PRIMITIVE][P] and [TERMINAL][T], including their dependencies.
In particular the onset of the estimates may be ineffective.

## 1. A moving profile formula

Let $i=\lfloor\log_2|r|\rfloor$, $t=j-i$, $i,t\asymp j\to\infty$.
For integers D with $|D-t/2|\le c t$, where c is a sufficiently
small fixed positive constant, we obtain for every $\epsilon>0$
$$
   \boxed{\displaystyle
      P_j(3^D r)=\pi_t(D)\,G_r+O_\epsilon(j^{-2+\epsilon}).}      \tag{1}
$$
In particular this is uniform when $j=7n$ or $7n+1$, $D=n-1$
and $|r|=2^{5n+O(\log n)}$. By [PRIMITIVE (1)][P] the main
term there is $O(n^{-3/2})$. Notice that the binomial length in
(1) excludes the integer logarithm of the primitive part of
the frequency. A fixed-primitive profile at total length j would
be far from its central window here.

### A finite row retaining the grade

For the proof take r positive by conjugation. For integer
$l\ge -4$, integers s and a parameter pair
$a\in[1/4,8], u\in\mathbb Z_3^\times$, write
$$
 \begin{split}
  F_{l,s}(a,u)&=\mathbb E e\big(
          3^s2^l a R-\{3^s2^l u Z\}_3\big),\\
  H_{l,s}(a,u)&=\mathbb E\big[\mathbf1_{Q_{t+l}=D-s}
        e\big(3^s2^l a R_{t+l}-\{3^s2^l u Z_{t+l}\}_3\big)\big],\\
  E_{l,s}&=H_{l,s}-\pi_t(D) F_{l,s}.
 \end{split}
$$
The finite intercepts use the first $t+l$ inverse bits, and
Q counts their ones. All three arrays obey exactly the same
recurrence,
$$
    E_{l+1,s}=\tfrac12\big(E_{l,s}
                    +e(z_{l,s})E_{l,s+1}\big),\qquad
           z_{l,s}=3^s 2^l a-\{3^s2^l u\}_3\bmod1.               \tag{2}
$$
Indeed the outer bit of the shortened composition shifts the
count by the same amount as the s argument. At
$a=u=r/2^{i+1}$, the grade contribution $M_{j,q}(3^D r)$
of [TERMINAL (3)][T] equals $H_{i,D-q}$, since the
diagonal character on the dyadic intercept reads
$e([3^{D-q}r C]_{2^{j+1}}/2^{j+1})$ for numerator C.
Also $F_{i,s}=B_s(r)$.

### The starting estimates

Uniformly on the compact parameter range, for each fixed
$-4\le l\le0$ one has
$$
 \sum_s |E_{l,s}|\ll_\epsilon t^{-1+\epsilon},\qquad
  |E_{l,s}|\ll_A t^{-1/2}(1+|s|)^{-A}\quad(A>0).                 \tag{3}
$$
For the second estimate use the compact-frequency pure
tail bounds of [JOINT (4)][J], including their version
with any one bounded count mark in [INVERSE §2][I].
These bounds hold on any fixed compact interval of positive
real base frequencies by the same proofs. In detail, put
$N=t+l,\ m=\lfloor N/2\rfloor$. If $|s|\le c_1 t$ for small
fixed $c_1>0$, we may approximate $H_{l,s}$ by
$$
  \mathbb E\left[\pi_{N-m}(D-s-Q_m)
                 e(3^s2^l a R-\{3^s2^l u Z\}_3)\right]
$$
with exponentially small error. Truncate first to m bits,
then sum the remaining count, then restore the infinite
intercept. The expected square root of the real tail is
$O(\rho^m)$ with $\rho=(1+\sqrt3)/(2\sqrt2)<1$ by
subadditivity, and trit error requires $Q_m<-s$.
Both errors after frequency scaling are exponentially small
for $c_1$ sufficiently small. The count mark is bounded by
$O(t^{-1/2})$, so the indicated marked tail estimate applies.
For $|s|>c_1t$, taking $c<c_1/4$, the count in H has an
exponentially small probability or is impossible. The
infinite term has the same rapid tails as before.

For the first estimate in (3) take $|s|\le t^\delta$,
and instead truncate to $m=\lceil C t^\delta\rceil$ bits
for a large fixed C. Both errors are smaller than any
inverse power of t. The mark in the last display differs
from $\pi_t(D)$ by $O(t^{-1+\delta})$ uniformly, by
the $O(1/t)$ bound for adjacent differences of a binomial
kernel of comparable length. This bound follows from
Fourier inversion and integration of $|x|e^{-c't x^2}$
on $[-\pi,\pi]$. One may compare different lengths by
convolving the shorter kernel with the missing bits.
Sum and use the second estimate outside this range,
choosing $2\delta<\epsilon$.

## 2. The derivative gain with the count present

We claim
$$
       \sup_{s,a,u}|E_{i,s}(a,u)|
                           \ll_\epsilon t^{-1+\epsilon}(1+i)^{-1}
                                                                    \tag{4}
$$
for $1/2\le a\le4$. Here i can increase with t. We specify
the adaptation of [JOINT §§2–4][J], since applying the
unmarked result to a conditional grade directly would lose
the gain from the dyadic derivative.

Write $\mathcal P g(s)=(g(s)+g(s+1))/2$. By (2),
$|E_l|\le\mathcal P^l|E_0|$ for $l\ge0$. Thus the first
estimate in (3) holds at every such l and the sum outside
$|s+l/2|\le\eta l$ is $O_{A,\eta}(l^{-A})$ for any fixed
$\eta>0$. The latter follows by the second estimate in (3)
and a binomial tail. Both assertions hold on $1/4\le a\le8$.

For a large horizon N, fix K and small $\eta$ as in JOINT.
If there is a quiet path in the strip in [JOINT §3][J],
on an interval $l\le j'\le r'$ of length
$\lfloor N/(4K)\rfloor$ in the second half, that argument
gives a positive integer h prime to three with
$a'=u'=h/2^l$, $1/4\le a'\le8$. At the midpoint b of
the interval, the row $E_b(a,u)$ differs from
$E_b(a',u')$ in $\ell^1$ by $O_{A,K}(N^{-A})$. Indeed on
the strip the trit characters agree and the real frequencies
differ by $O_K(e^{-c_K N})$ by the quiet-path calculation,
which only uses the phases in (2). The real square-root
moments are uniformly bounded for the finite and infinite
intercepts, and all count indicators and scalar weights are
bounded by one. Off the strip use the preceding tails.

For the second row, let $d=l-v_2(h)-1\ge-4$. At date d
the phase in (2) equals $1/2$ modulo one at **every** s,
since the two base arguments then agree at an odd half-integer.
At all later dates it is zero. Hence
$$
   E_b(a',u')=\tfrac12\mathcal P^{b-d-1}
                   \big(E_d(a',u')-E_d(a',u')(\cdot+1)\big).
$$
The $\ell^1$ norm of a unit difference of the binomial kernel
is twice its maximum, and $b-d\gg_K N$. The $\ell^1$ cost
at d is $O_\delta(t^{-1+\delta})$ by (3) and contraction,
including negative d. Thus in this case the last row at N
has norm $O_{\delta,K}(t^{-1+\delta}N^{-1/2})+
O_{A,K}(N^{-A})$.

Otherwise, start at the row at $\lfloor N/2\rfloor$. The
argument of JOINT §4 applies to (2). More explicitly, from
each white starting site use two steps at once, pairing
the mixed cases with identical destination. The absolute
weight then pays a factor at most
$\cos(\pi/20)<1$ for a mixed case. For paths remaining
inside the strip there are at least K two-step trials, by
the absence of a quiet interval. Keeping just the first K
costs at most $\rho_0^K$ with
$\rho_0=(1+\cos(\pi/20))/2$ by successive conditioning.
Paths leaving the strip cost $O_{A,K}(N^{-A})$ by the
binomial tail and (3) along the dominating chain, summed
over dates. These calculations depend only on (2), hence
are valid for the difference E.

For $M(N)=\sup_{a,u}\|E_N(a,u)\|_1$ on $1/2\le a\le4$
we therefore have, with K fixed so $\rho_0^K<1/4$,
$$
   M(N)\le \tfrac14 M(\lfloor N/2\rfloor)
     +C_{\delta,K}t^{-1+\delta}N^{-1/2}+C_{A,K}N^{-A}.
$$
At $N\le t^\delta$ use contraction directly. Above
$t^\delta$ choose A large enough to absorb the last error
in the preceding term. Induction yields
$M(N)\ll_{\delta} t^{-1+2\delta}(1+N)^{-1/2}$,
using the bound at the initial crossover. Smoothing over
the last half of i by the dominating binomial kernel
proves (4).

Return to $i=\lfloor\log_2 r\rfloor$ with $t,i\asymp j$.
Equation (4) gives an error $O_\delta(j^{-2+\delta})$
in **each** grade. To sum it use [TERMINAL (6)][T] for
the finite contributions and [PRIMITIVE (5)][P] for the
infinite ones. Each sequence decays faster than any inverse
power of its distance from some maximizing index, uniformly.
The maximizing indices need not agree. Sum (4) over both
windows of radius $j^\delta$ and discard the complement
by those two bounds. Use $2\delta<\epsilon$. This proves (1).


## 3. Exact frequencies of the two-bit observation

Take $j=7n$ or $7n+1$, $M=2^{2n}$, $P=2^{j+1}$, $L=P/M$.
For the center variable A of TWO define
$$
 Y_{n,j}(A)=\frac1M\sum_{v=0}^{M-1}
   (3\mathbf1_{3\mid AM+v}-1)\,\psi(v/M)
                        (-1)^{T^j((AM+v)/3^n)},
 \qquad \psi=\mathbf1_{[0,1/2)}-\mathbf1_{[1/2,1)}.
$$
For the linear observation $h(e_1,e_2)=e_1+e_2-1$,
the $Z_n(A)$ of TWO equals $-(Y_{n,7n}+Y_{n,7n+1})/2$.
There is an exact expansion
$$
 \begin{split}
  Y_{n,j}(A)&=\sum_{\substack{-3P/2<r\le3P/2\\(r,6)=1}}
                c_{n,j}(r)e(rA/(3L)),\\
  c_{n,j}(r)&=P_j(3^{n-1}r)\ W_M(r/(3P)),\\
  W_M(\theta)&=\frac{1}{M}\sum_{v<M}\psi(v/M)e(\theta v)
               =\frac{(1-e(M\theta/2))^2}{M(1-e(\theta))}.
 \end{split}                                                       \tag{5}
$$
The fraction is used off the integers. Indeed the terminal
sign has only odd Fourier indices by translation by $2^j$.
The two trit characters give frequencies
$[3^{-n}h]_P/P\pm1/3=r/(3P)\bmod1$ at odd index h.
These run once over the displayed r, with
$h=3^{n-1}r\bmod P$. Thus (5) keeps the different aliases
separate, even if two terms oscillate identically in A.
See [check_late_mask.py](check_late_mask.py) for the finite
frequency and grade identities.

### Sizes and classification

Uniformly over all indices in (5) one has
$$
     |c_{n,j}(r)|\ll n^{-3/2},\qquad
     \#\{r:|c_{n,j}(r)|\ge\epsilon n^{-3/2}\}
                                          \ll_\epsilon\sqrt n .   \tag{6}
$$
In fact $|W_M|\ll\min(|r|/L,L/|r|)$ by the geometric formula
or cancellation at zero. Outside $n^{-2}\le |r|/L\le n^2$
use $|P_j|\le1$, and inside use (1) and
[PRIMITIVE (1)][P]. At the indicated threshold we necessarily
have $|r|\asymp_\epsilon L$ and
$|G_r|\gg\epsilon/n$. By [INVERSE (1)][I], the positive r's
are among
$$
       r=2^{l+1}a+3^k b,\quad
        a,|b|>0\ \text{prime to six},\quad
        a+|b|+|l-5n|\ll_\epsilon1,\quad
        |2k-l|\ll_\epsilon\sqrt n.                              \tag{7}
$$
For the bounded displacement of l use
$3^k=2^{(\gamma/2)l+O_\epsilon(\sqrt l)}=o(2^l)$,
$\gamma=\log_2 3$. This proves (6).

The size bound in (6) is sharp. Write $j=7n+d$, $d=0,1$.
For each fixed a,b as in (7) and fixed integer m take
$l=5n+d+m$. Put $z=(2k-l)/\sqrt l$. With $\varphi$ the
standard normal density and
$w(v)=\int_0^1\psi(t)e(vt/3)\,dt$, one has
$$
 n^{3/2} c_{n,j}(2^{l+1}a+3^k b)
       =-\frac{2z\varphi(z)}{5\sqrt\pi}\,G_a G_b\,w(2^m a)+o(1)   \tag{8}
$$
uniformly for z in each fixed compact interval. Indeed
$\sqrt n\,\pi_t(n-1)\to1/\sqrt\pi$ since $t=2n+O(1)$
in (1), and $W_M\to w(2^m a)$ by Riemann summation.
Apply [PRIMITIVE (2)][P] for $G_r$, using subsequences for
uniformity. Some $G_a\ne0$ by [SIGNED][S]. Taking $m=0$,
$b=a$ and z near one gives the claimed sharpness because
$w(a)\ne0$.

### The largest terms cancel even before averaging the centers

For every fixed $\epsilon>0$ we obtain
$$
   \boxed{\displaystyle
     \sup_{2^n\le A<2^{n+1}}
       \left|\sum_{|c_{n,j}(r)|\ge\epsilon n^{-3/2}}
                c_{n,j}(r)e(rA/(3L))\right|=o_\epsilon(n^{-1}).} \tag{9}
$$
For (6) alone the elementary bound $O_\epsilon(n^{-1})$
already suffices to discard these modes in TWO. We give the
extra cancellation in (9) because the same argument applies
to whole symmetric ranges of k.

In (7) the finitely many choices of $(m,a,b)$ give disjoint
families for large n. Two distinct leading integers $2^{l+1}a$
would differ by $\gg_\epsilon2^{5n}$, and equality identifies
m and a by oddness, then k and b by removing powers of three.
Within one family,
$$
               e(rA/(3L))=e(2^m a A/3)+o(1)
$$
uniformly in the indicated A, since
$1+5\gamma/2-5<0$. Thus in any fixed symmetric window
$|z|\le C_\epsilon$, summation of (8) over k gives zero at
the leading order. The Riemann integral of $z\varphi(z)$
there vanishes. The threshold condition on the limiting
magnitude in (8) also selects a symmetric subset. For
positive threshold its boundary in z is finite, so the
same Riemann sum limit holds for the actual condition by
uniform convergence. Apply this to all the covering families
and use conjugation for negative r. This proves (9).

Consequently the equivalence of [TWO (1)](../trits/TWO.md)
holds unchanged if all the terms in (9) are omitted in both
rows before forming the mean square. In fact (6) implies
that omitting **any** $o(n^{3/4})$ individual summands per
row, even chosen separately for each A, costs $o(n^{-3/4})$
pointwise. For the mean square use the triangle inequality
in $n^{3/4}L^2$ and its boundedness from TWO. This leaves
the collective contribution of smaller terms, including
possible coherence among many aliases in (5), unresolved.

[J]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/JOINT.md
[I]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/INVERSE.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/PRIMITIVE.md
[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TERMINAL.md
[S]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/SIGNED.md

