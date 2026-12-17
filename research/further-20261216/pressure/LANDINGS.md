# Exact additive coincidences of parity words with a prescribed count

**Proposed written theorem.** We use [Grades](GRADES.md) and its
inputs. The count k can vary with n. We obtain an asymptotic on
every shifted grid at every real power $d\ge4$ when $k/n$ stays
sufficiently close to $1/2$. In particular we obtain the main
term for the number of quadruples with a prescribed integer
difference. The interval is ineffective and this argument does not reach
$k/n\to1/3$ at four. [Four](FOUR.md) reaches one third by a different argument and permits independent counts.

## 1. The two limiting measures

Use the notation of Grades. Let $p$ lie in a small interval
about $1/2$. On $\mathbb Z_2$ let $\eta_p$ be the law of a
starting value with iid Bernoulli-p parities. Independently,
on $\mathbb R\times\mathbb Z_3$ let $\mu_p$ be the law of the
intercept read in reverse order, using iid Bernoulli-p bits
$\epsilon_i$,
$$
          B=\sum_{i\ge1}\epsilon_i
                    3^{\epsilon_1+\cdots+\epsilon_{i-1}}2^{-i}.
$$
The series converges at both places by the strong law, as
$p\log_2 3<1$. Write $B_\infty,B_3$ for its two components. For
$\xi\in\mathcal D=\mathbb Z[1/2]/\mathbb Z$,
$a\in\mathcal T=\mathbb Z[1/3]$ and $z\in\mathbb R$ write
$$
  F_p(\xi)=\mathbb E_{\eta_p}e(\xi X),\qquad
  f_{p,z}(a)=\mathbb E_{\mu_p}
          e(-(a+z)B_\infty+\{a B_3\}_3).
$$
Here $\{r\}_3$ is the representative of a 3-adic number modulo
$\mathbb Z_3$ in $\mathcal T\cap[0,1)$. The index a is an actual
rational, not a class.

With $Q=k$ fixed choose a uniform parity word of length n. Put
$B_n=D(w)/2^n$ and
$$
       W_{n,k}(v+z)=\mathbb E[e(-(v+z)B_n)\mid Q=k].
$$
There exists a compact interval I containing $1/2$ in its
interior such that if $k/n\in I$ with $k/n\to p$, then
for every real $d\ge4$, uniformly on $0\le z\le1$,
$$
 \boxed{\displaystyle
   \sum_{v\bmod 2^n}|W_{n,k}(v+z)|^d
       \ \longrightarrow\
   \sum_{\xi\in\mathcal D}|F_p(\xi)|^d
                    \sum_{a\in\mathcal T}|f_{p,z}(a)|^d.}        \tag{1}
$$
Both series converge, the second uniformly. The proof gives
more, namely convergence in counting $\ell^4$ after indexing by
a growing set of distinct frequencies below. The same
unshifted conclusion holds at each $d>3$ on a possibly smaller
interval by Grades.

## 2. The limiting frequencies

Each fixed pair $(\xi,a)$ determines, for large n, a residue v
by the integer congruence
$$
           3^k v=2^n \xi+3^k a\pmod {2^n}.                      \tag{2}
$$
Finitely many such pairs give distinct frequencies for large n.
For two of them reduce modulo $2^{n-H}$ where the dyadic orders
divide $2^H$. Then $3^k(a-a')=o(2^{n-H})$ and is divisible by
$2^{n-H}$, so the two a must agree, then the two $\xi$.

At this frequency the integrand in W equals
$$
                e(\xi X(w))\,e(-(a+z)B_n+\{a B_n\}_3).         \tag{3}
$$
Indeed, with $e_2(r)=e(r-\{r\}_3)$,
$$
 e(-vD/2^n)=e_2(-3^{-k}\xi D)\,e_2(-aD/2^n).
$$
The discarded multiple of $D/3^k$ belongs to $\mathcal T$.
The first factor is exactly $e(\xi X(w))$. Incorporating the
real shift gives (3).

For fixed $\xi$ the first factor uses only finitely many initial
bits. A fixed terminal block, in reverse order, has an
asymptotically independent iid law jointly with these bits.
It approximates both components of $B_n$ in probability as its
length tends to infinity, uniformly in n and the allowed k.
For the real tail choose $0<s<1$ small enough that
$(1-p+p3^s)2^{-s}<1$ uniformly for $p\in I$. The expected
$s$-power of $3^{Q_j}/2^j$ over j sampled bits without
replacement is bounded by the j-th power of this same
expression at $p=k/n$, by the elementary symmetric mean
inequality. Sum using subadditivity. For the trit tail one
only needs the terminal number of ones to exceed a fixed
bound, by the same sampling estimate applied to $3^{-Q_j}$.
Thus (3) gives the pointwise limit $F_p(\xi)f_{p,z}(a)$,
uniformly on the indicated z interval.

## 3. Tightness with a bounded terminal mark

First take $z=0$ and allow a multiplier h as in Grades with
fixed J. For every $\epsilon>0$ a finite set of pairs in (2)
captures the fourth moment, up to an error $\epsilon$
uniformly in h for all sufficiently large n. We give the details
since bounded fourth moment alone would allow other frequencies.

Pass to the primitive estimate of Grades, with $u=3^k v$ and
$p'=k/n$. The probabilities removed in normalizing each
coefficient cost $O(\sqrt n)$, so the fourth powers cost
$O(n^2)$. Work first at odd u. Below the polynomial cutoff
of Grades §4 the total normalized contribution tends to zero
by taking B large. Above that cutoff apply (8)–(10) there
with $g$ concentrated at k. One may restrict to the following
finite ranges with error tending to zero as R tends to infinity.

* Require $U/2^l$ to have order at most $2^R$. The cost for
  the discarded frequencies, after normalization, is bounded
  by a constant times $\sum_{s>R}V_s(4)$ by the prefix sum in
  Grades (9)–(10).
* Require the suffix shell index $\ell$ of $y_i=3^r m$ to
  be at most R. The cost is bounded by the same tail, by
  Grades (6) and $t-\ell\gg n$.
* In the proof of Grades (6) require $|r-q|\le R$. The cost
  is bounded by a constant times
  $\sum_{|b|>R}(1+|b|)^{-2}$, keeping the full convexity
  denominators in the upper estimate.

These are bounds on the positive summands *after* convexity.
For each surviving summand $j=k-i-q$ lies in $[0,\ell]$ and
$$
    u=2^t U+3^i y_i
      =2^n(U/2^l)+3^k(3^{r-q-j}m).
$$
Thus u belongs to the claimed finite collection. In particular
any u outside that collection has only discarded summands.

For a nonprimitive u of exact level s, Grades §5 bounds the
discarded region $R<s\le n/2$ by a constant times the same V
tail, and $n/2<s<n-R$ by a constant times
$\sum_{b\ge R}(1+b)^{-3/2}$ for $R>J$. For $s\le R$ take
$a=0$. For $s\ge n-R$ condition on the last $n-s$ bits. Their
grade b is bounded. Apply the primitive argument to the length-s
word with grade $k-b$, keeping $p'=k/n$ throughout. The proof
uses only the $O(\sqrt n)$ normalization of the original grade.
Lifting back multiplies the second parameter a by $2^{n-s}3^{-b}$,
which still gives a finite collection. This proves tightness.
The proof works identically at any $d>3$ in Grades, with the
tail exponent $(d-1)/2$ in place of $3/2$.

## 4. Uniform control of the real shift

We show that the real shift multiplier can be truncated to
a terminal block in fourth-power norm. We use base-two entropy
$H(x)$ and binary relative entropy $K(x\mid p)$. For all
$m,b$ let
$$
 L(m,b)=\left(\sum_{v\bmod2^m}|W_{m,b}(v)|^4\right)^{1/4}.
$$
Use $L(0,0)=1$. There is a fixed interval $I_0$ around the
fair source on which $L(m,b)\ll1$ for $b/m\in I_0$, by
Grades (3). At every grade the words give distinct D modulo
$2^m$, so by Parseval
$$
         L(m,b)\le(2^m/\tbinom mb)^{1/4}.
$$
Choose I strictly inside $I_0$ so small that for all $p'\in I$
and $x\notin I_0$,
$$
                K(x\mid p')\ge\tfrac34(1-H(x)).
$$
This is possible by compactness and $K(x\mid1/2)=1-H(x)$.
The binomial coefficient lower bound
$\binom mb\ge2^{m H(b/m)}/(m+1)$ now gives, with absolute
constants for the chosen intervals,
$$
             L(m,b)\le C\,2^{mK(b/m\mid p')/2}.                 \tag{4}
$$
Outside $I_0$ the positive entropy margin absorbs the polynomial.

Let $R_j$ be the number of ones in the last j bits and
$B^{(j)}$ the corresponding intercept with $B^{(0)}=0$.
At each grade $R_j=r$ the fourth norm on the length-n grid of
the conditional characteristic function is at most
$$
                         L(j,r)L(n-j,k-r).                       \tag{5}
$$
Indeed the numerator is $2^{n-j}D_{\rm last}+3^r D_{\rm first}$,
and the two blocks are independent given the two counts.
For fixed $v\bmod2^j$ the first block sees a complete
length-$(n-j)$ grid shifted by a real constant, since $3^r$
is odd. Its fourth power sum on any such shift is bounded by
the unshifted sum. Expand and impose the one congruence by
orthogonality, then take absolute values of all the remaining
phases. Sum next over $v\bmod2^j$ to obtain (5).

The same bound times M applies after inserting any multiplier
of modulus at most M, even if it depends on both blocks. This
follows by expanding the fourth moment of the full conditional
sum first and using positivity of the counting measure.

Write $\pi_j(r)=\Pr(R_j=r\mid Q=k)$. If $0<j<n$ put
$$
 E=jK(r/j\mid p')+(n-j)K((k-r)/(n-j)\mid p'),\qquad p'=k/n ,
$$
dropping any zero-length terms at the endpoints. Then
$$
           \pi_j(r)\ll\sqrt{1+j}\,2^{-E}.                        \tag{6}
$$
For $j\ge c n$ this follows from binomial upper bounds divided
by the central atom of order $1/\sqrt n$. For $j<c n$ with c
sufficiently small, the second proportion stays bounded away
from zero and one, so its binomial atom includes an extra
factor $O(1/\sqrt n)$ by Stirling. This proves (6) throughout.

The increment
$e(-z B^{(j)})-e(-z B^{(j-1)})$
has absolute value at most $C\min(1,3^r2^{-j})$ on that
grade, uniformly for $0\le z\le1$. Apply (4)–(6), then
the triangle inequality over r. The fourth norm of the
transform with this increment inserted is at most
$$
     C\sqrt{1+j}\sum_r 2^{-E/2}\min(1,3^r 2^{-j})
                                  \ll \exp(-c'j).                \tag{7}
$$
Indeed below any fixed proportion strictly between the top of
I and $\log_3 2$ the minimum is exponentially small, and above
it the entropy cost is linear in j. Thus we can replace
$e(-z B_n)$ by $e(-z B^{(J)})$ in fourth norm with error
$O(\exp(-c'J))$. This is a bounded terminal mark, so §3 applies.
Tightness and the pointwise limits prove (1) for $d=4$ by
truncation, with uniform convergence of the limiting series by
the same bounds. Use $|W|\le1$ for every $d\ge4$.

## 5. An ordinary integer local limit

Let $d=2b\ge4$ be even. Draw d independent words with exactly k
ones. Write $C=\sum_{i=1}^b D(w_i)-\sum_{i=b+1}^{2b}D(w_i)$.
The probability of a prescribed value h has the following
asymptotic **uniformly in all integers h**:
$$
 \boxed{\begin{aligned}
   2^n\Pr(C=h)={}&
     \left(\sum_{\xi\in\mathcal D}|F_p(\xi)|^d
                              e_2(3^{-k}\xi h)\right)\\
    &\ \cdot
     \left(\sum_{a\in\mathcal T}\int_0^1 |f_{p,z}(a)|^d
          e\left((a+z)h/2^n-\{a h/2^n\}_3\right)\,dz\right)
       +o(1).
 \end{aligned}}                                                  \tag{8}
$$
Here $e_2(x)=e(x-\{x\}_3)$ on rationals with denominator
dividing a power of six. In particular the first factor is
independent of the choice of representative of $\xi$, since
$e_2$ is one on $\mathcal T$.

To prove (8), ordinary Fourier inversion gives exactly
$$
 \sum_{v\bmod 2^n}\int_0^1 |W_{n,k}(v+z)|^d e((v+z)h/2^n)\,dz .
$$
On a frequency (2) its last phase equals the product of the
phases in (8). This follows by applying $e_2$ to
$v h/2^n$, using (2). All phases have modulus one. The uniform
tightness and termwise convergence proved above apply with no
dependence on h. This proves (8).

The second factor is a continuous density for the signed sum
of d copies of $\mu_p$, evaluated at the diagonal
$(h/2^n,h/2^n)$ in the real and trit coordinates. Indeed
$(a,z)$ parametrizes the entire real frequency line for
each trit class of a, with multiplicity one off the endpoints.
The first factor is the corresponding density for the signed
sum of d binary sources at $-3^{-k}h$. At $h=0$ the limit
constant is finite and strictly positive, by the terms
$\xi=0$, $a=0$ and continuity near $z=0$. Thus the number of
quadruples with two equal ordinary sums is asymptotic to that
positive constant times $\binom nk^4/2^n$.

The statement is an additive coincidence estimate on ensembles
of words. Nothing in it forces a matching tuple on a particular
ordinary orbit. The argument at (5) uses the fourth power in an
essential way for shifted grids.

## 6. Positivity on a full interval of integer differences

There are $c,\delta>0$ such that, uniformly for $k/n$ in a
sufficiently small fixed closed neighborhood of $1/2$ and
$n$ sufficiently large, **each** integer $|h|\le\delta 2^n$
has at least
$$
                   c\,2^{-n}\binom nk^4                         \tag{9}
$$
ordered representations $D_1+D_2-D_3-D_4=h$. With six words
and three terms on each side, the corresponding lower bound
with exponent six holds for $|h|\le R2^n$ for every fixed R,
with c depending on R.

Here we justify in particular why no trit class has to be
excluded. Write $\nu$ for the law of the difference of two
independent intercepts in $\mathbb R\times\mathbb Z_3$.
It has a nonnegative $L^2$ density g by (1) at four integrated
over z and Plancherel. Its autocorrelation
$$
        f(x,y)=\int g(t,u)g(t-x,u-y)\,dt\,du
$$
is the continuous four-term density of (8), where $du$ is
trit Haar probability. We claim
$$
                         f(0,y)>0\qquad(y\in\mathbb Z_3).        \tag{10}
$$
We first obtain a single unit value. Integrate g over
$u\in3\mathbb Z_3$ and its complement to get functions
$g_0(t),g_1(t)$. Both have positive integral since both
possible nonzero residues of $B_3$ have positive probability,
as seen from the position of the first one. Both functions
are even by symmetry. The essential positivity set of $g_0$
is invariant in the forward direction under multiplication
by $1/2$ and by $3/2$. Indeed, require the same initial reverse
bit on the two copies, equal to zero or to one, respectively.
The two additive constants cancel, and the trit difference
in $3\mathbb Z_3$ stays there.

It follows that $g_0>0$ almost everywhere. On the positive
half-line use log coordinates. The two increments generate
a dense additive semigroup in $\mathbb R$ by the irrationality
of $\log 3/\log 2$. The indicator inclusion for translations
by this semigroup passes to all translations by continuity
in local $L^1$. The set is therefore null or conull by
Fubini, and positive mass excludes the former. Symmetry
handles the negative half-line.

Thus $\int g_0(t)g_1(t)\,dt>0$. By Fubini this gives
$f(0,y)>0$ at some trit unit y. Requiring four initial zeros
propagates positivity to $(0,y/2)$, and four initial ones
propagate it to $(0,3y/2)$. Indeed these events give positive
multiples of pushforwards of the full density, so the
inequalities of continuous densities hold throughout the
respective open images. Since positivity is open and
multiplication by two cycles through all units modulo every
$3^j$, the first propagation gives positivity at all units.
For the cycling assertion use $v_3(4^{3^i}-1)=i+1$ by induction.
The second propagation reaches each finite trit order, and
$f(0,0)=\|g\|_2^2>0$. This proves (10).

For six words the density is $f*\nu$, positive everywhere.
In fact the support of $\mu_p$ is
$[0,\infty)\times\mathbb Z_3^\times$. The real support contains
zero and is closed under the two branch maps. It contains
$2^{-l}((3/2)^m-1)$ for all nonnegative l and m, hence all
nonnegative reals by the same irrationality. To prescribe a
trit unit through j digits, choose the first j positive gaps
in the series, at each stage sending the remaining unit u to
$(2^a u-1)/3$ still a unit. This is possible modulo nine,
with arbitrarily large a by periodicity. The initial real
sum can be arbitrarily small. Its positive multiplier on
the remaining real tail allows approximation of any prescribed
positive real value while retaining the j digits. Taking
differences proves that $\nu$ has full support, as every trit
is the difference of two units.

Finally the binary factor in (8) is at least $1/2$ on a
smaller closed interval by Fair (1) at four. For each p the
four-term density has a positive minimum on a sufficiently
small real neighborhood of zero times the full trit group, by
(10) and compactness. Uniformity in p follows either from
uniform finite-frequency approximation in §§2–4 or by
contradiction. In the latter argument take a subsequence
$k/n\to p$ and $|h|/2^n\to0$ along which the normalized count
tends to zero. Equation (8) and compactness in the trit
coordinate contradict (10). For the six-term claim use
compactness of $[-R,R]\times\mathbb Z_3$ in the same argument.

[Finite checks](check_landings.py) verify the phase changes
with exact rationals and compare small fourth moments on
shifted grids with direct integer counts.
