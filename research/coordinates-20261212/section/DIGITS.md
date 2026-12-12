# Ordinary digits on long stretches at comparable heights

**PROPOSED written theorem.** Consider any consecutive segment
of odd Collatz states $x_j$ satisfying
$$
  2^{L-o(L)}\le x_j\le2^{L+o(L)}\quad(0\le j<P),
                        \qquad P\ge2^{aL},                        \tag{1}
$$
as $L\to\infty$, with fixed $a>0$. There is no assumption on
the parity statistics or on whether these states are distinct.
Fix a base $b\ge2$, a nonempty word w of length r in that base
and $\epsilon>0$. With at most $P\,2^{-c L}$ exceptional dates,
the following holds for **every** interval of at least
$\epsilon L$ consecutive digit positions in the expansion of
$x_j$, for a fixed $c=c(a,b,w,\epsilon)>0$:
$$
 \left|\frac{\#\{\text{occurrences of w wholly in the interval}\}}
                    {\#\{\text{possible starts in the interval}\}}
                     - b^{-r}\right|<\epsilon .                    \tag{2}
$$
Count overlaps and use no leading zeros in the whole expansion.
The same result holds for $\lfloor u x_j\rfloor$ simultaneously
for any prescribed $2^{o(L)}$ positive multipliers u of size
$2^{o(L)}$ with reciprocals of size $2^{o(L)}$. It applies, for
example, to all fixed bases separately and to all fixed words
in each of them. Fixed polynomial choices of the number of
tests are harmless.

For comparison [PR 231, FULL_ROWS](https://github.com/GettysburgResearch/collatz/blob/73608c4b33c5d8ff533a2395225033d3d37ba054/research/ordinary-descent-20261212/noether/FULL_ROWS.md)
obtains nearly full **exponents** for occurrences in base two
on arbitrary distinct odd paths, including exponentially growing
escapes. Here the hypothesis on heights and duration is stronger
and the conclusion gives the actual limiting frequencies on long
subwords. The method is a real exponential sum on short pieces
of a rotation. The point is to reach frequencies nearly as large
as the height, beyond direct discrepancy of the rotation.

In particular, take positive integer cycles of minimum s, maximum
$s^{1+o(1)}$ and $s\to\infty$. Their least odd periods are
at least $s^{a_0}$ for some fixed $a_0>0$ by the logarithmic
forms bound below and the telescoping clock. So the conclusion
applies on one lap. In fact a putative cycle of this shape
can just be repeated to meet the length condition in (1), with
unchanged exceptional fraction. If the least period is shorter
than $2^{cL}$ then **every** state satisfies (2).

## 1. A rotation sum at exponential frequencies

Write $\gamma=\log_2 3$, $e(x)=\exp(2\pi i x)$ and
$\|x\|=\operatorname{dist}(x,\mathbb Z)$. We use the standard
consequence of the [Baker–Wüstholz logarithmic forms bound](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf)
that $\|h\gamma\|\gg h^{-B}$ for positive integers h and some
absolute $B\ge1$. This is the same input as
[PR 230, SUMPRODUCT §1](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/SUMPRODUCT.md).
For the assertion about periods p, the total number of halvings
on the lap is an integer at distance at most $Cp/s$ from
$p\gamma$, giving $p^{B+1}\gg s$.

For any fixed $a_1>0$, $0<d<1$, uniformly in $\theta$,
$2^{dL}\le|F|\le 2^{L}$ and integers $N\ge 2^{a_1L}$, we claim
$$
 \left|\frac1N\sum_{j<N} e\big(F\,2^{\{\theta+j\gamma\}}\big)\right|
                               \le 2^{-c_1 L}.                     \tag{3}
$$
We can reduce $a_1$ if needed. Choose $\kappa>0$ so small that
$(1+2B)\kappa<a_1/2$. By Dirichlet take $1\le h\le 2^{\kappa L}$
with $\delta=\|h\gamma\|\le 2^{-\kappa L+1}$. Thus
$u=-\log_2(\delta)/L\in[\kappa/2,2B\kappa]$ eventually.
Split the dates into progressions of step h. The angle along one
progression has step $\pm\delta$. Cut each at every wrap around
the circle. There are at most $O(h+N\delta)$ intervals in total,
each of length at most $2/\delta$.

Put $D=\log_2|F|/L$, $k=\lceil D/u\rceil+1$, so $2\le k\le K$
for a fixed K depending only on $\kappa$. Choose
$0<\tau<\min(\kappa/4,d/(2K))$. Ignore intervals shorter than
$2^{-\tau L}/\delta$, at relative cost $O(2^{-\tau L})$ since
$h/\delta=o(N)$. On a remaining interval of length U the real
phase is $f(t)=F 2^{v\pm t\delta}$, with the exponent in
$[0,1]$. Hence
$$
 |f^{(k)}|\asymp_K |F|\delta^k=:\lambda,\qquad
 \lambda\le2^{-\kappa L/2},\qquad
 U^k\lambda\ge2^{dL/2}.
$$
The derivative estimate gives a normalized sum $O(2^{-c_2 L})$.

For clarity the elementary estimate here holds whenever the
derivative has fixed sign and size comparable to $\lambda$
and all derivatives used are monotone, as for this exponential.
With $V=2^L$ assume $U,\lambda^{-1},U^k\lambda\ge V^c$.
For $k=1$ use the first derivative bound, since the successive
phase differences are monotone and at distance $\gg\lambda$
from integers. This follows by telescoping with reciprocals of
$e(f(t+1)-f(t))-1$, whose maximum and total variation are both
$O(1/\lambda)$. For higher k apply van der Corput with
$H=\lfloor V^{-c/4}\min(U,1/\lambda)\rfloor$. Shifts less than
$HV^{-c/4}$ cost $O(V^{-c/4})$ in the average. The others give
differenced phases with derivative of order $k-1$ of size
$\asymp h'\lambda$ at shift $h'$, by integration. These phases
are again exponentials. We have $h'\lambda\le V^{-c/4}$ and
$h'\lambda(U-h')^{k-1}\gg V^{c/2}$. Induct with a smaller
exponent and use that the square of the normalized sum is
bounded by a constant times $H^{-1}$ plus the mean absolute
normalized differenced sums. This proves (3). Compare the
polynomial calculation in [PR 230, POLYNOMIAL §2](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/ramanujan/POLYNOMIAL.md).

## 2. Returning from angles to ordinary digits

Write $z_j=2^{L+\{\log_2 x_j\}}$. For each fixed $0<d<1/4$
and uniformly for all real frequencies
$2^{-(1-d)L}\le|\omega|\le 2^{-dL}$, we have
$$
      \left|\frac1P\sum_{j<P}e(\omega z_j)\right|\le 2^{-c_3 L}.    \tag{4}
$$
Indeed use blocks of length $N=\lfloor2^{\lambda L}\rfloor$ with
fixed $0<\lambda<\min(a,d)/2$, dropping a final remainder.
In a block beginning at i the exact angle at step h is
$$
 \log_2 x_{i+h}\equiv \log_2 x_i+h\gamma+
            \sum_{j=i}^{i+h-1}\log_2(1+1/(3x_j))\pmod1.
$$
The unsigned error is $\le2^{-(1-\lambda)L+o(L)}$. Except near
the angle cut, replacing by the pure rotation therefore costs
$O(2^{-(d-\lambda)L+o(L)})$ in the phase. The exceptional dates
have proportion exponentially small in L. Indeed apply the
lower bound on $\|h\gamma\|$ within consecutive subblocks of
length $2^{\lambda' L}$ rounded down, where
$0<\lambda'<\min(\lambda,(1-\lambda)/(2B))$. At most one
rotation point per subblock can lie within the angle error of
the cut, and there is at most one partial subblock. Apply (3)
with $F=\omega2^L$ to each whole original block. This proves (4).

Let $b^j$ be between $2^{2dL}$ and $2^{(1-2d)L}$. For any
positive $v=2^{o(L)}$ with reciprocal $2^{o(L)}$, the
fractional parts of $v z_i/b^j$ have discrepancy
$O(2^{-c_4L})$, uniformly once $|\log_2 v|\le dL/4$.
Indeed apply the Erdős–Turán inequality with harmonics through
$\lfloor2^{dL/2}\rfloor$, using (4). This is a real estimate,
so no coprimality condition on v is needed.

Fix a length $m=\lfloor c_5 L\rfloor$ where $c_5>0$ is sufficiently
small that $c_5\log_2 b<c_4/2$. The m letters of
$\lfloor v z_i\rfloor$ immediately below the cut at digit j
are the first m fractional digits just tested. Equivalently
the integer block is $\lfloor b^m\{v z_i/b^j\}\rfloor$, with the
low end padded if necessary within the longer expansion.
Its distribution has total variation distance
$O(b^m 2^{-c_4 L})$ from uniform. For independent letters the
proportion of w differs from $b^{-r}$ by more than a fixed
positive tolerance with exponentially small probability in m:
split possible starts by their residue modulo r and apply
Hoeffding to the disjoint occurrences within each class.

For actual $u x_i$ take $v=u2^{\lfloor\log_2 x_i\rfloor-L}$.
This is **not** a constant in i. Use the exceptional bound
separately for every possible fixed choice of the exponent and
then take a union, without conditioning the rotation estimate
on the chosen octave. Together with the allowed choices of u
and the cuts j this costs only $2^{o(L)}$. For a given interval
in (2), discard digits very near the top and bottom (at most
$4dL/\log_2 b+o(L)$), then split the rest into m-blocks, losing
fewer than m further digits and $O(rL/m)$ boundary starts.
Take d small depending on $\epsilon,b$, then $c_5$ small and
the fixed tolerance less than $\epsilon/4$. This proves (2).

The same proof applies to positive rationals when ordinary
digits refer to the real integer parts and the odd-step map
uses an odd denominator. For sequences with no exact Collatz
rule it suffices that the angle increment is $\gamma$ modulo
one with errors at most $2^{-L+o(L)}$ at every date. The proof
does not resolve the low-order bits where the parity decisions
occur. It also needs exponentially many dates in L, so (2) is
not asserted for a general escaping orbit.
