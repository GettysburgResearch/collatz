# Testing just two consecutive parity bits

**PROPOSED written theorem, source-qualified.** The trit and
binary sign of [WINDOW](WINDOW.md) can be tested against two
specified future bits. There is no first-hit predicate, root
height or running count in the statistic. We use
[ENTRANCE](ENTRANCE.md), [PAIR][P], [AFFINE][A] and
[RECORD_CONES][E] with their dependencies. The cancellation
criterion below is **open**.

## 1. Statement

Draw m uniformly from the integers in $[2^{3n},2^{3n+1})$.
Let $a=\lfloor m/2^{2n}\rfloor$,
$\chi(m)=3\mathbf1_{3\mid m}-1$ and
$\sigma(m)=(-1)^{\lfloor m/2^{2n-1}\rfloor}$. Write
$e_j$ for the parity of $T^j(m/3^n)$, with shortcut T.
Equivalently take the representative of $m\,3^{-n}$
modulo $2^{7n+2}$ and use ordinary integer parities.
Use either one of
$$
  h(i,j)=ij,\qquad h(i,j)=i+j-1.
$$
For each n set
$$
   Z_n(a)=\mathbb E[\chi(m)\sigma(m)h(e_{7n},e_{7n+1})\mid a],
       \qquad J_n=n^{3/2}\mathbb E_a Z_n(a)^2 .
$$
Then $J_n=O(1)$ and
$$
 \boxed{\displaystyle
    \text{all positive integers reach one}
   \ \Longleftrightarrow\ J_n\longrightarrow0\
   \Longleftrightarrow\
       \liminf_{N\to\infty}\frac1N\sum_{n=1}^N J_n=0 .}             \tag{1}
$$
In particular cancellation for a set of n of density one
suffices. In the failure case the energy exceeds a positive
constant on a set of n of positive **lower** density. We
make no assertion that each large n has large energy.

The second h is a linear combination of just two bits up
to a constant. The constant part contributes $O(2^{-2n})$
to $Z_n$, by the period-three sum on the two signed halves,
so it can also be omitted. The equivalent product test uses
the single event of two odd departures in succession.

## 2. A single central observation

For a positive rational x of denominator a power of three
write $H(x)=h(e(x),e(Tx))$ with $e(x)=x\bmod2$ and use
$L=5n$. The two h choices both vanish on the standard cycle
$\{1,2\}$ and equal one on consecutive odd departures.
Use [ENTRANCE §1](ENTRANCE.md) with $H_n=H$, and set
$$
    q_n=\Pr\{U_n(0)=1\},\qquad
    U_n(v)=H(T^{L-s}(3^{k_n(v)}w)),\qquad
               s=\lfloor n/2\rfloor .
$$
Here $k_n(v)=\lfloor s/2+v\sqrt n\rfloor$ and w is uniform
on $[2^{n-s},2^{n+1-s})\cap\mathbb Z$. Write F for the
indicator of ordinary failure and p for its natural density.
For every fixed v,
$$
 \Pr\{U_n(v)\ne0,\ F(3^{k_n(v)}w)=0\}\to0.                       \tag{2}
$$
Indeed [PAIR (1)][P] compares the terminal state in total
variation with that of a uniform integer in
$[X_v,2X_v)$, $X_v=3^{k_n(v)}2^{n-s}$. The spacing is a
power of three and the date $L-s$ exceeds
$\gamma k_n(v)/\mu$ by a linear margin, using
$\gamma=\log_2 3$, $\mu=1-\gamma/2$. The indicator F can
be read at the terminal integer. On the full interval,
successful starts reach $\{1,2\}$ with only negligible
exceptions by this date, by the successful record argument
in [WINDOW §3](WINDOW.md). In detail their record site lies
in a fixed finite set up to arbitrarily small probability,
and for each of those sites the record time is
$$
       (\log_2 X_v)/\mu+o_{\Pr}(n)=n/\mu-s+o_{\Pr}(n).
$$
From a fixed successful site the remaining time to the cycle
is bounded. This proves (2).

With $b_n=2^{-2n}\binom{2n}n$ one has
$Z_n(a)=b_n B_n(H\circ T^L,a)$, so the boundedness assertion
follows from [ENTRANCE §4](ENTRANCE.md) and
$nb_n^2\to1/\pi$. If $F=0$, (2) implies that every
subsequential limit kernel D vanishes. Then $J_n\to0$ by
the same result.

Suppose now there is a failure. We have $0<p<1$ by the
ordinary densities and positivity in [WINDOW](WINDOW.md).
Along **any subsequence**,
$$
                       J_n\to0\ \Longrightarrow\ q_n\to0 .       \tag{3}
$$
To prove this select a further subsequence with a limiting
kernel D. Positivity of $\beta$ and [ENTRANCE (2),(4)](ENTRANCE.md)
give $D=0$. Consequently for every fixed list of $v_i$,
the variables $U_n(v_i)$ agree with $U_n(0)$ with probability
tending to one. This follows by the definition of $D_n$ and
the discrete ranges of the tests. By (2), on $U_n(0)=1$,
outside negligible probability the starts $3^{k_n(v_i)}w$
must all fail.

Use $v_i=iR$, $1\le i\le r$ for fixed positive integers R
and r. The corresponding F indicators have means $p+o(1)$ by
PAIR and pairwise covariances at most $C e^{-c_0 R^2}+o(1)$
by [AFFINE (1)][A], since the grade separations are at least
$R\sqrt n-1$, offsets zero, and the logarithms in its
denominator are $O(n)$. Thus the variance of their average
is at most $1/r+C e^{-c_0 R^2}+o(1)$. Unanimous failure
requires a deviation from the limiting mean of $1-p>0$.
First let n grow, then r and R. This gives $q_n\to0$ on the
further subsequence, proving (3) by compactness. This argument
uses only two-arm correlations of the **invariant** F. It
does not require any independence hypothesis for the late bits.

## 3. The residual dates on a failing orbit

We show that a single failure would force
$$
                \liminf_N\frac1N\sum_{n=1}^N q_n>0 .              \tag{4}
$$
Choose a fixed failing integer $y\ge3$ prime to three.
Such a state can be reached by taking an odd departure
from a failure. Write $\mathcal K$ for the dates $k\ge0$
on its orbit with consecutive odd departures at k and $k+1$.
This set has lower density at least $9/35$. Indeed the
lower odd frequency is at least $22/35$ by
[RECORD_CONES §1][E], and in a binary word with j ones
and length t there are at least $2j-t-1$ pairs of adjacent
ones.

Again compare by PAIR with x uniform in $[X,2X)$,
$X=2^{n-s}3^{k_n(0)}$. The probability that
$H(T^{5n-s}x)=1$ there is $q_n+o(1)$. For each $k\in\mathcal K$
we seek starts reaching y by a strict record word of length
$$
        t=5n-s-k,\qquad |k-\alpha n|\le\sqrt n,\qquad
                           \alpha=5-1/\mu>0 .                    \tag{5}
$$
The point of keeping the starting octave fixed is that
at one exact time some grades need not hit that octave.
We give the phase restriction explicitly.

Choose a nonnegative Lipschitz function f bounded by one,
with positive integral against $\eta_y$ in
[RECORD_CONES (1)–(2)][E], supported on a compact subinterval
of $(0,\infty)$ whose binary logarithmic width is less
than $1/4$. This is possible by positivity and compact
support of that measure. Choose a nonempty interval I modulo
$\gamma$ such that if
$$
                \log_2 y+4n-k\pmod\gamma\ \in I,                 \tag{6}
$$
some integer j satisfies
$$
   0<\log_2 z+\log_2 y+4n-k-\gamma(j+k_n(0))<1
                                  \quad(z\in\operatorname{supp} f).
$$
Indeed the allowed interval before projection has length
greater than $3/4$ and at most $1<\gamma$. Thus all starts
in the strict record cell $A_y(t,j)$ with
$z=x/(y2^t3^{-j})$ in that support belong to $[X,2X)$.
Moreover
$$
       \gamma(j-t/2)=\mu(\alpha n-k)+O_y(1).
$$
For (5) the date t is comparable to n, so $0\le j\le t$
for large n and $2^{-t}\binom tj\gg_y 1/\sqrt n$ by
Stirling's formula. Formula (2) in [RECORD_CONES][E] with
f, scaled by a fixed factor to meet its Lipschitz bound,
gives
$$
       \sum_{x\in A_y(t,j)}\frac yx\,
            f(x/(y2^t3^{-j}))\gg_y 1/\sqrt n.
$$
Every summand is at most $y/X$, with nonzero terms all in
the required octave. This supplies a fraction
$\gg_y1/\sqrt n$ of the octave at each such k. These
fractions add because the record cells at a fixed site
$y\ge3$ are disjoint. In every cell used the residual date
k forces $H(T^{5n-s}x)=1$.

For large N take
$\alpha N/16\le k\le\alpha N/2$ in $\mathcal K$. There are
$\gg N$ choices by its lower density. For each k there are
$\gg\sqrt N$ consecutive n in $[N/32,N]$ meeting (5),
by taking n within a sufficiently small constant times
$\sqrt N$ of $k/\alpha$. A positive proportion of these n
satisfy (6), uniformly in k and the starting point of the
interval, by the irrational rotation of step $4/\gamma$
on a circle of length one. Uniformity also follows by
approximating a continuous minorant of the interval with
positive integral by trigonometric polynomials and summing
each nonzero mode as a geometric progression. Thus there
are $\gg_y N^{3/2}$ admissible pairs $(n,k)$. The fraction
just obtained for each is $\gg_y1/\sqrt N$, proving (4)
after summation and the $o(1)$ transfer per n.

Since $0\le q_n\le1$, (4) implies $q_n$ exceeds some fixed
positive constant on a set of positive lower density.
By (3) the $J_n$ on this set are bounded away from zero
for all large n. This proves (1).

[P]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[A]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/AFFINE.md
[E]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md

