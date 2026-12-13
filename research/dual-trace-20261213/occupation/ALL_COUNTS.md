# Uniform point probabilities with all four counts retained

**Proposed written theorem.** We strengthen
[FINITE_SUMS](FINITE_SUMS.md) to an estimate with the **absolute
value inside the sum over the counts of odd steps**, with a
power error. It applies separately at every residue. This allows
a change of the target depending on the entire count tuple.

Let w be a uniform word on n bits, q its number of ones, and
$C=C_n(w)$ the affine numerator from FINITE_SUMS. Write
$p_{n,j}=2^{-n}\binom nj$, extended by zero. Use four independent
copies. For any choice of signs $\sigma_i\in\{1,-1\}$ put
$g_\sigma$ equal to the density of the signed sum of four
independent stationary endpoints on S as in [SOLENOID](SOLENOID.md).
It exists and is continuous by the fourth moment. For
$\mathbf j\in\{0,\ldots,n\}^4$ set
$p(\mathbf j)=\prod_i p_{n,j_i}$ and
$$
  D_{\mathbf j}(z)=2^n\Pr\left\{
       \mathbf q=\mathbf j,\ \sum_{i=1}^4\sigma_i C_i\equiv z
                                                    \pmod{2^n}\right\}.
$$
There is an absolute $c>0$ such that
$$
 \boxed{\quad
    \sum_{\mathbf j}\ \max_{z\bmod2^n}
        |D_{\mathbf j}(z)-p(\mathbf j)\,
                        g_\sigma(\tau(z/2^n))| \ll n^{-c} .\quad}    \tag{1}
$$
The following are specific consequences.

* With all signs positive or two of each, **for every residue z**
  the law of the four counts conditional on the sum at z is within
  $O(n^{-c})$ in total variation of four independent fair binomials.
  Indeed the limiting density has a positive minimum by SOLENOID.
* For those signs one may choose **any function** $z(\mathbf j)$.
  The probability of hitting this moving residue is between
  positive constants times $2^{-n}$ for large n. Conditionally
  the count weights are $p(\mathbf j)g_\sigma(\tau(z(\mathbf j)/2^n))$
  renormalized to total mass one, up to $O(n^{-c})$ in total variation.
* Except on a set of tuples of product binomial mass $O(n^{-c/2})$,
  the local limit given the four exact counts holds with uniform
  absolute error $O(n^{-c/2})$ in the normalized probabilities.
  This is Markov's inequality applied to (1). It gives no
  guarantee for a specific exceptional tuple, such as all counts
  exactly equal to the central value.

Sections 1–4 give the quantitative spectral statement. Section 5
derives (1). Section 6 gives an application to arbitrary prescribed
fibres including grade-dependent seed choices.

## 1. A vector for each frequency

Define a vector indexed by all integer counts j by
$$
 A_n(a)_j=\mathbb E[{\bf1}_{q=j}\ e(a C_n/2^n)],\qquad
                  M_n(a)=\|A_n(a)\|_1 .
$$
Use counting measure in all norms on frequencies. In particular
$\|A_n\|_{4,1}^4=\sum_{a\bmod2^n}M_n(a)^4$. Let $B_0=n^{.58}$.
For $H(r)\le B_0$ use $F_n([r]_{2^n})=f(r)$, and let $F_n=0$
on the remaining residues. Here f is the transform of $\nu$
on $\mathbb Z[1/3]$, with $H(r)$ as in SOLENOID. The small r are
distinct even modulo $2^{n-\lceil n^{.60}\rceil}$ for large n.

Our estimate is
$$
       \boxed{\quad
           \| A_n - F_n p_n\|_{4,1} \ll n^{-c}.\quad}                \tag{2}
$$
The proof keeps the choices of phases in a test of the count
arbitrary, even allowing different choices at each frequency.
This is stronger than a scalar bound with one test fixed throughout.

First,
$$
 \sum_{a\bmod 2^k} M_k(a)^2\ll\sqrt{k+1},\qquad
            \|M_k\|_4\ll(k+1)^{1/8}.                               \tag{3}
$$
The proof of (4) in FINITE_SUMS already sums the norms of
the individual grades. Use $M_k\le1$ for the second assertion.
For odd a and any interval J of nonnegative integers of length
at most $k/4$, we also have
$$
              \sum_{j\in J}M_k(3^j a)^2\ll_\epsilon k^\epsilon       \tag{4}
$$
for every $\epsilon>0$. To check this detail, take a single
count v of mass p. The conditional distribution of $C_k$ has
density at most $1/p$ relative to uniform by distinctness within
a count. The diagonal moment proof in FINITE_SUMS §2 therefore
gives for that count, with its mass included, an $\ell^2(J)$
norm at most $C_h p^{1-1/(2h)}$, for any fixed sufficiently
large integer h. Indeed transfer the $2h$-th moment against
density at most $1/p$ before taking the root. Sum the bounds
over v and use $\sum_v p_{k,v}^{1-1/(2h)}\le (k+1)^{1/(2h)}$.

## 2. Splitting a word without changing the child denominator

This proof replaces the erroneous prefix split in the first version.
[Lean](AffineSplit.lean) checks the split, the top-bit pairing below
and a counterexample to shrinking the denominator. Use integer numerators before applying a
character. With t outer letters and $L=n-t$ inner letters one has
$$
               C_n=2^L C_t+3^{Q_t}C'_L.
$$
For real $\theta$ set
$V_L(\theta)_j=\mathbb E {\bf1}_{Q_L=j}e(\theta C_L)$.
Write $\mathcal T_q$ for translation on the count axis, sending
mass at j to mass at $q+j$. For integer a the split is
$$
  A_n(a)=\sum_q A_t(a)_q\,\mathcal T_q V_L(3^q a/2^n).               \tag{5}
$$
In particular the denominator in the last phase is still $2^n$.
We handle it by a spacing test on the **actual integers** $C_L$.
A second split used below is exact on the grid. If $0\le b\le n$,
then for $u\bmod2^{n-b}$,
$$
 A_n(2^b u)=\sum_q p_{b,q}\mathcal T_q A_{n-b}(3^q u).              \tag{6}
$$

We give the two auxiliary estimates needed for this argument.

**High powers of two.** For $N=b+D$, $b\ge N^{.98}$ and $D\ge1$,
$$
  \max_{u\ne0} M_N(2^b u)\ll N^{-.23},\qquad
  \left(\sum_{0\ne u\bmod2^D} M_N(2^b u)^4\right)^{1/4}
                  \ll N^{-.10}.                                   \tag{7}
$$
In fact, for uniform X modulo $2^D$ and $j\ge0$,
$$
 A_N(2^b u)_j=
    \mathbb E_X p_{b,j-Q_D(X)} e(-u3^j X/2^D).                     \tag{8}
$$
This follows by (6) and $C_D\equiv-3^{Q_D(X)}X\bmod 2^D$,
using the parity bijection. For u of order $2^k$ one can
use $D=k$ and $b=N-k$ here, with u replaced by its odd part.
Pair X with $X+2^{k-1}$ on this smaller grid. Their characters
are opposite for **each** j, and their counts differ by exactly
one since only the last parity changes. The first norm over j
is thus at most half the sum distance between adjacent translates
of $p_{N-k}$, which is $O(b^{-1/2})$ by unimodality. This
stronger bound implies the first part of (7).

For the second part, use the original D. By (8), Parseval and
the fact that $3^j$ is odd,
$$
          \sum_{u,j}|A_N(2^b u)_j|^2=\sum_q p_{b,q}^2\ll b^{-1/2}.
$$
On central counts $|j-N/2|\le\sqrt N\log N$, Cauchy–Schwarz
costs $O(\sqrt N\log N)$ in passing to the sum of $M_N^2$.
The rest is negligible to every inverse power by the per-count
Parseval bound in (3), the triangle inequality and binomial tails.
This proves (7), even with room in the exponents. We shall also
use the pointwise $O(b^{-1/2})$ without the restriction on b.

**Truncation with all high frequencies present.** Suppose
$s\to\infty$, $H(r)=o(s)$, $s\le b\le n$. In the first character
of
$$
              e([r]_{2^n} C_n/2^n)\, e(2^b u C_n/2^n)
$$
one may replace $C_n/2^n$ by the outer $C_s/2^s$, taking
$[r]_{2^s}$ there, with expected absolute error $O(e^{-c s})$.
Indeed except with exponentially small probability the first s
letters have count q between $.45s$ and $.55s$. In the solenoid
character on the remaining increment the ternary character then
vanishes and the real frequency is
$|r|3^q/2^s\le 2^{H(r)}3^{.55s}2^{-s}$. Use
$|e(z)-1|\ll |z|^{1/2}$ and the bounded half moment of
$C_j/2^j$ for every j, from [TWO_COPIES §1 and the introduction](TWO_COPIES.md).
The same argument with the infinite tail gives
$\sum_q A_s(r)_q=f(r)+O(e^{-cs})$.

The vector obtained by the replacement is
$$
  \sum_q A_s(r)_q\,\mathcal T_q
                   A_{n-s}(2^{b-s}3^q u).                         \tag{9}
$$
Importantly, **even if the u-grid is much longer than $2^s$**,
the error for fixed r has norm
$O(\sqrt{n+1}\, e^{-c's})$ in $\ell^2(u;\ell^1(j))$.
For each final count j take Parseval over the full frequency grid
modulo $2^n$ on the difference of the two first characters times
the count indicator. This is legitimate since within this count
all the $C_n$ are distinct modulo $2^n$. Restrict the frequencies
to the subgroup $2^b u$, sum over j, and use Cauchy–Schwarz on
the count coordinate. The squared absolute difference has
expectation exponentially small as well. This proves the stated
norm bound and also bounds the fourth norm.

## 3. An early split and a rational alternative

Take t even, $t=2\lfloor n^{1-\eta}/2\rfloor$, with
$0<\eta<.005$ fixed sufficiently small below, and put
$L=n-t$, $K=\lceil\log_2 t\rceil$, $b=t-2K$.
The two sets to be retained are
$$
 \begin{array}{ll}
 \mathcal P:\ & a=r+2^b u\pmod{2^n},\quad H(r)\le t^{.01},
                         \quad u\bmod 2^{n-b},\\
 \mathcal R:\ & a=[r]_{2^n},\quad H(r)\le 3t .
 \end{array}                                                       \tag{10}
$$
In the first line the r term denotes its binary reduction.
Each line has unique parameters for large n by clearing denominators
and bounding the difference. We claim for some absolute $\delta>0$
$$
                M_n(a)\ll n^{-1/4-\delta}
                        \quad(a\notin\mathcal P\cup\mathcal R).     \tag{11}
$$

### 3.1. The prefix estimate

There is an absolute $c_0>0$ such that
$$
                      M_t(a)\ll t^{-c_0}\quad(a\notin\mathcal P).
                                                                    \tag{12}
$$
Use $m=t/2$ pairs of outer bits, their independent counts
$l_i\sim\mathrm{Bin}(2,1/2)$ and $S_i=\sum_{j<i}l_j$. Put
$r_i=\langle 3^{S_i}a/4^{i+1}\rangle$, with centered fractional
part, and $I_i=3^{S_i}a/4^{i+1}-r_i\in\mathbb Z$. Then
$$
 4r_{i+1}=3^{l_i}r_i+w_i,\qquad
 4I_{i+1}=3^{l_i}I_i-w_i,\qquad w_i\in\mathbb Z,\quad |w_i|\le7 .
$$
As in [TWO_COPIES §§3–4](TWO_COPIES.md), reordering mixed
pairs bounds $M_t(a)$ by the expected product of
$|\cos(\pi r_i)|$ at mixed pairs. This already allows the
absolute value at each final count, since that count is fixed
by the pair counts. A source is hot if $|r_i|\ge1/32$. More
than $c_1\log t$ hot sources cost a power for any fixed $c_1>0$,
by multiplying each hot row by a fixed factor greater than one
that leaves its conditional expected discount at most one.
Cold-to-cold edges have zero wrap.

On the remaining paths a run of at least $\lceil t^{.002}\rceil$
cold sources starts at a date $j\le t^{.004}$. Among the first
$1+\lfloor c_1\log t\rfloor$ cold beginnings, condition on the
history at one such beginning j, a stopping time, without
conditioning on the future run length. If $I_j=0$ or
$B=\lfloor v_2(I_j)/2\rfloor\ge m-j-K-1$, then
$$
            a\equiv (4^{j+1}r_j)/3^{S_j}\pmod{2^{t-2K}}.
$$
The numerator is an integer of magnitude at most $4^{j+1}$,
giving membership in $\mathcal P$. Otherwise the run requires
$\lceil t^{.002}\rceil-1\le B<m-j-K-1$. As in (10)–(11) of
TWO_COPIES, except on an exponentially unlikely event in B the
real lift $3^{S_{j+B}-S_j}4^{-B}r_j$ is cold. The complementary
integer lift remains integral up to B. Fixing the K labels
following B, each wrap string there confines the binomial count
on the B intervening pairs to one value, since the period of
three after removal of at most one factor two is at least
$2^{2K-3}>2B$. This costs $O(B^{-1/2})$. At most $2c_1\log t$
wraps can be nonzero, giving at most $t^{.0005}$ possible
strings by the binomial bound for sufficiently small $c_1$.
Summing over beginnings proves (12).

### 3.2. The spacing test at the true denominator

In (5) take $|q-t/2|\le\sqrt t\log n$, discarding a
superpolynomially small error. For every $\epsilon>0$, either
$$
       \left(\sum_{q\ \mathrm{retained}}
                       \|V_L(3^q a/2^n)\|_1^2\right)^{1/2}
                                      \ll_\epsilon n^\epsilon,      \tag{13}
$$
or there are integers $Q,z,h$ with
$$
          Qa=z+2^n h,\qquad
          1\le Q\le 2^{2t},\quad |z|\le2^t,\qquad (h,Q)=1.         \tag{14}
$$

Here is a proof. Choose a sufficiently large fixed integer H
depending on $\epsilon$. Split the retained q's into classes
modulo a fixed g with $3^g>4H$. In each class consider unordered
sums with repetition of H frequencies $\theta_q=3^q a/2^n$.
If the circular distance between sums from two different multisets
is at most $2^{-L}$, the integer difference between the
corresponding sums of $3^q$ is nonzero by domination of the
largest uncancelled term. Its absolute value is at most $2^{2t}$
for large n. This gives (14), dividing by the common factor of
h and Q if necessary.

Otherwise, on any interval of $2^L$ consecutive integers,
the uniform $2H$-th moment of
$P(x)=\sum c_q e(\theta_q x)$ with $\sum|c_q|^2=1$ in a
single class is $O_H(1+L)$. Expand the H-th power. The grouped
coefficients have squared sum at most $H!$ by the multinomial
formula. The Gram matrix on the grouped frequencies has absolute
row sums $O(1+L)$ by spacing and the geometric sum bound
$\min(1,1/(2^{L+1}\|\theta-\theta'\|))$.
For each terminal count j of the child, duality allows a
separate such P. In the interval $[0,n^{20}2^L]$, the unnormalized
law at that count gives mass at most $2^{-L}$ at each integer.
Thus its contribution to the dual bound is at most
$$
             p_{L,j}^{1-1/(2H)}\{C_H n^{20}(1+L)\}^{1/(2H)}.
$$
Sum over j using $\sum_j p_{L,j}^{1-1/(2H)}\le (L+1)^{1/(2H)}$.
The omitted tail costs $O(\sqrt n\,n^{-10})$ in total by the
half moment and $|P|\le\sqrt n$.
The triangle inequality across grades and the fixed number of
classes proves (13).

In the case (13), Cauchy–Schwarz in (5), using
$\max_q |A_t(a)_q|\ll t^{-1/2}$ and (12), gives
$$
                 M_n(a)\ll_\epsilon t^{-1/4-c_0/2}n^\epsilon
$$
off $\mathcal P$. Fix $\eta$ and then $\epsilon$ small enough
in terms of $c_0$ to obtain (11) in this case.

### 3.3. When spacing fails

In (14) write $Q=2^k3^m v$ with $(v,6)=1$ and set $r=z/Q$.
If $v>1$, we get a saving faster than every power of n.
Indeed at each pair source $i$ with $C t\le i\le n/3$ the
phase is the centered reduction of
$$
           3^{S_i}r/4^{i+1}
               +3^{S_i}h 2^{n-2i-2}/Q .                          \tag{15}
$$
For a sufficiently large constant C, except with probability
$O(ne^{-ct})$, the first term has absolute value less than
$2^{-2t-2}$ at **all** these dates. This follows by the binomial
bound $S_i\le1.1 i$, since $3^{1.1}<4$. The second term has
reduced denominator divisible by v and at most $2^{2t}$, so
$|r_i|\ge2^{-2t-1}$ at those sites. Also, outside an event with
the same error bound, on each interval of $\lceil C t\rceil$
edges inside this range the total number of ones is at most
$1.1\lceil Ct\rceil$. If every site of such an interval were
cold, the wrap recurrence in §3.1 would shrink the phase by at
least the factor $(4/3^{1.1})^{\lceil Ct\rceil}>2^{2t+2}$,
a contradiction. Thus there are $\gg n/t$ hot sources, giving
the asserted saving by the row discount over the entire word,
pairing all but at most one letter. Here $n/t\asymp n^\eta$.

If $v=1$, then $r=a-2^n h/Q$ belongs to $\mathbb Z[1/3]$ and
$H(r)\le3t$ for large n, since $|3^m r|\le 2^t$ and
$3^m\le2^{2t}$. For $k=0$ we are in $\mathcal R$.
For $k>0$ we have
$$
                a=r+2^{n-k}u \pmod{2^n},\qquad u\ \text{odd}.
$$
Apply the pointwise version of (9) with $s=\lfloor n/2\rfloor$
and $b=n-k$. Here $H(r)=o(s)$ and $k\le2t=o(n)$.
By the pairing in (8) every inner vector has sum norm
$O(n^{-1/2})$. The coefficients of the outer sum have absolute
sum at most one. This proves (11) in the last case.

## 4. Summing over the two remaining sets

By (3) and (11), the fourth power sum off $\mathcal P\cup\mathcal R$
is $O(n^{-2\delta})$. For the part of $\mathcal P$ with $u\ne0$
take $s=\lceil n^{.02}\rceil$ in (9). Its truncation error is
negligible in the mixed norm even after summing over r, by the
full-grid Parseval estimate after (9) and the bound
$\#\{H(r)\le t^{.01}\}\le \exp(O(t^{.01}))$. For each fixed r
the remaining norm over $u\ne0$ is at most
$O(n^{-.10}) M_s(r)$ by (7), the triangle inequality and the
permutations $u\mapsto3^q u$. Here $b-s\ge(n-s)^{.98}$.
The r's are distinct modulo $2^s$, so the fourth norm in r of
$M_s(r)$ is $O(s^{1/8})$ by (3). This gives a power saving.
The subcase $u=0$ belongs to $\mathcal R$.

For $\mathcal R$ take $s=\lceil n^{1-\eta/2}\rceil$. Use
(9) with $b=n,u=0$, and the approximation there to $f(r)$.
These estimates cost exponentially little after summing over
r because $t=o(s)$ and the count of r's is $\exp(O(t))$.
We have to bound in fourth norm over r the expressions
$$
        \sum_q A_s(r)_q (\mathcal T_q p_{n-s}-p_n)
$$
with first norm on the count axis. If $|q-s/2|\le\sqrt s\log n$,
the first norm of the parenthesis is
$O(\sqrt{s/n}\log n)$ by the variation of a binomial under
translation, comparing with the average over $p_s$.
On the remaining counts the contribution is negligible in
the mixed norm, since the r's are distinct modulo $2^s$ and
$\|A_s(\cdot)_q\|_4\le\sqrt{p_{s,q}}$ by Parseval. Thus the
cost is
$$
                  O(\sqrt{s/n}\log n)\,\|A_s\|_{4,1}.
$$

For clarity, uniform boundedness is a consequence here.
With $X_n=\|A_n\|_{4,1}$, the preceding estimates and
$\|f\|_4<\infty$ give
$X_n\le C+C\sqrt{s/n}\log n\,X_s$ for all sufficiently large n.
The coefficient of $X_s$ is eventually at most $1/2$ and $s<n$,
so induction gives $X_n=O(1)$. Substitution proves the power
approximation to $f(r)p_n$ on $\mathcal R$, with power-small
mixed norm off $\mathcal R$. Finally restrict to $H(r)\le B_0$,
using the power tail from [SOLENOID §1](SOLENOID.md). This is (2).

## 5. Inversion

At frequency a the vector on quadruples is the tensor product
of four copies of $A_n(a)$ with conjugation in the negative
positions. The sum norm of a tensor product is the product
of the sum norms. By (2), telescoping over the four factors
and applying Hölder over a, the total first norm of the
replacement by $F_n(a)p_n$ in each factor is $O(n^{-c})$.
Here $\|F_n\|_4$ is bounded by SOLENOID, hence $\|A_n\|_{4,1}$
is bounded as well. By inversion this controls the sum of
the maxima in (1). Extending the Fourier series of the limiting
density from $H(r)\le B_0$ costs only $O(n^{-c})$, since
the dyadic proof of (1) in SOLENOID gives a power tail in the
height. This proves (1).

## 6. Each prescribed solenoid fibre

Take any $\psi_i\in S$, possibly depending on n. As in
[the earlier finite table](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/SOLENOID.md)
write $Z_{i,q}=(x_{i,q},z_{i,q})\in[0,1)\times\mathbb Z_3$
for the representative of $3^{-q}\psi_i$. For independent
words take
$$
   P_i=\pi\big((3^{q_i}Z_{i,q_i}+C_i)/2^n\big),
                 \qquad 2^n P_i=\psi_i,
$$
where the numerator $C_i$ is added in both coordinates.
Then uniformly over all these fibres,
$$
   \sum_{\mathbf j}\ \max_{2^n y=\sum_i\sigma_i\psi_i}
     \left|2^n\Pr(\mathbf q=\mathbf j,\ \sum_i\sigma_iP_i=y)
                             -p(\mathbf j)g_\sigma(y)\right|
                                    \ll n^{-c}.                    \tag{16}
$$
Indeed, for each tuple the fixed shifts
$d_{i,j_i}=\pi(3^{j_i} Z_{i,j_i}/2^n)$ turn the equation into
a single numerator residue at
$\tau(a/2^n)=y-\sum_i\sigma_i d_{i,j_i}$. Apply (1).
For $.45n\le j_i\le.55n$ all shifts have exponentially
small real representatives and ternary components divisible
by $3^{\lfloor.45n\rfloor}$. In the Fourier series for
$g_\sigma$ the terms of height at most $B_0$ therefore
change by at most exponentially small times the absolute
coefficient sum. The remaining tail has the power saving
used above, and the other tuples have exponentially small
product probability. This proves (16).

The restriction to the indicated representatives can also
be relaxed to any lifts with real coordinates bounded by
$2^{\kappa n}$ for fixed $\kappa<1-(\log_2 3)/2$, and integral
ternary coordinates. The proof uses a sufficiently small fixed
neighborhood of half in place of the displayed count range.
It still applies when the representatives depend on the entire
tuple of counts.

In particular the all-positive version of (16) gives a local
limit with the same limiting density on **every** specified
fibre. This still averages over four independent histories.
No lower bound on the probability for a single prescribed
history is deduced.
