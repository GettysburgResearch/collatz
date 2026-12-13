# Three starts with one prescribed sum, retaining all three odd counts

**Proposed written theorem, with the analytic inputs of
[FOUR_STARTS](FOUR_STARTS.md).** Three inputs suffice for the
conclusion of that note. Two do not suffice. The main change in the
proof is to split the chronological parity string into three blocks.
The last block is logarithmically short. We use its whole binary
frequency grid as the total count on the preceding blocks varies.
The middle block gives a matrix of small norm even though its
frequencies have a larger denominator than its own binary period.

For $T(2v)=v$, $T(2v+1)=3v+2$ on integers, let $Q_n$ count odd
departures in n steps and $p_n$ denote the fair binomial probabilities.
For independent starts $X_i$ uniform on $1,\ldots,2^n$ and arbitrary
odd integers $a_i$, put
$$
 D_{\mathbf j}(z)
 =2^n\Pr\left(Q_n(X_i)=j_i\ (1\le i\le3),
                    \sum_{i=1}^3 a_i X_i\equiv z\pmod{2^n}\right).
$$
There is an absolute $c>0$ such that
$$
 \boxed{\displaystyle
    \sum_{\mathbf j}\max_{z\bmod 2^n}
      |D_{\mathbf j}(z)-p_n(j_1)p_n(j_2)p_n(j_3)|\ll n^{-c}.}      \tag{1}
$$
The bound is uniform in the three coefficients. It permits z to be
chosen as any function of all the counts. In particular for independent
uniform X and Y, at any fixed integer z and any odd a and b, the
three counts of
$$
                        X,\quad Y,\quad z-aX-bY
$$
have joint law within $O(n^{-c})$ in total variation of three
independent fair binomials. These are actual shortcut counts even if
the last integer is negative. Indeed the n-step parity word depends
only on the initial residue, and the representative of the third
input under the constraint can be chosen exactly as displayed.

With two inputs and the constraint $X_1-X_2\equiv0$, the counts
agree surely, whereas independent counts agree with probability
$\sum_jp_n(j)^2=O(n^{-1/2})$. Thus three is sharp for this uniform
statement.

## 1. The spectral estimate

Use $e(x)=\exp(2\pi i x)$ and
$$
 B_n(u)_j=\mathbb E\,\mathbf1_{Q_n(X)=j}e(uX/2^n),\qquad
             M_n(u)=\sum_j |B_n(u)_j|.
$$
All frequency norms use counting measure. We prove
$$
               \sum_{u\ne0\bmod 2^n} M_n(u)^3\ll n^{-c}.          \tag{2}
$$
Fourier inversion of the congruence and the triangle inequality give
an error in (1) at most $\sum_{u\ne0}\prod_i M_n(a_i u)$. This is
bounded by (2) by Hölder and permutation.

We recall some elementary facts from FOUR_STARTS §1. Each length-d
parity word corresponds to one input modulo $2^d$ by successive lifting.
When $a=2^{n-d}u$ with u odd and $1\le d\le n$, conditioning on the
first d parities gives $B_n(a)=B_d(u)*p_{n-d}$ in the count index.
In particular
$$
 M_n(a)\le M_d(u),\qquad M_n(a)\ll\sqrt{d/(n-d)}\quad(d<n).
                                                               \tag{3}
$$
For the latter replace $p_{n-d}(j-Q_d)$ by
$p_{n-d}(j-\lfloor d/2\rfloor)$ in the expectation. The terms with
the replacement vanish. Its cost summed over j is at most twice
the maximum binomial atom times $\mathbb E|Q_d-\lfloor d/2\rfloor|$.
By Parseval,
$$
 \sum_a M_n(a)^2\ll\sqrt{n+1},\qquad
 \sum_{2^{n-k}\mid a}\sum_j |B_n(a)_j|^2
                =\sum_jp_{n-k}(j)^2\ll(n-k+1)^{-1/2}.             \tag{4}
$$
The first estimate uses the triangle inequality in frequency square
norm and $\sum_j\sqrt{p_n(j)}\ll(n+1)^{1/4}$. The second uses
conditional probabilities given the first k bits. In any such sum
we may restrict the j-sum defining $M_n$ to
$|j-n/2|\le\sqrt n\log n$ at a cost smaller than every negative
power of n in frequency square norm, by the same triangle inequality
and binomial tails.

## 2. A small matrix from the last two blocks

For $b$ fair chronological bits $w_0,\ldots,w_{b-1}$ put
$$
 Y_b=-\sum_{i<b}w_i 2^i3^{-\sum_{j\le i} w_j},\qquad
 A_{b,l}^{D}(u)=\mathbb E\,\mathbf1_{\sum w_j=l} e(uY_b/2^D)
                         \quad(D\ge b).
$$
Fractions with odd denominator inside the character denote their
reduction modulo $2^D$. In particular $A_{b,l}^b=B_b(\cdot)_l$.
The letter Y is used for a prefix formula here, independently of
the example following (1).

Put $d=m+t+K$ with
$$
 K=\left\lceil\log_2(100\sqrt d\log d)\right\rceil,\qquad
 d^{.9}\le t\le d/2 ,
$$
and take d sufficiently large, u odd. Denote by l and q the counts
in the first and second blocks. The starting residue is
$$
       Y_m+2^m3^{-l}Y'_t+2^{m+t}3^{-l-q}Y''_K\pmod{2^d}
$$
for three independent blocks. Taking the triangle inequality
after grouping counts gives
$$
 M_d(u)\le\sum_{l,q}|A_{m,l}^{d}(u)|\,
       |A_{t,q}^{t+K}(3^{-l}u)|\, M_K(3^{-l-q}u).                  \tag{5}
$$
We keep $|l-m/2|\le\sqrt d\log d$ and
$|q-t/2|\le\sqrt d\log d$, with error $O_A(d^{-A})$ for every A.
In particular all $s=l+q$ lie in an interval of length less than
$2^{K-2}$. The order of 3 modulo $2^K$ is $2^{K-2}$ for $K\ge3$
by repeated squaring, since $v_2(3^{2^j}-1)=j+2$ for $j\ge1$.
By (4) the vector with entries $M_K(3^{-s}u)$ on this interval
has square norm at most $C\sqrt K$, where here and below
**square norm** means the sum of squares.

Form the matrix
$$
             L_{s,l}=|A_{t,s-l}^{t+K}(3^{-l}u)|
$$
on the kept pairs and put zero elsewhere. Its Hilbert–Schmidt
norm satisfies, for every fixed $\eta>0$,
$$
                  \|L\|_{\rm HS}\ll_\eta d^\eta t^{-1/4}.         \tag{6}
$$
We give the details to account for the extra K bits in the denominator.

For a fixed q with $p=p_t(q)>0$, the conditional law of $Y_t$
on the group modulo $2^{t+K}$ has density at most $2^K/p$ against
uniform probability. Indeed all the contributing words are distinct
already modulo $2^t$. On the interval of l consider
$$
 P(z)=\sum_l c_l e(3^{-l}u z/2^{t+K}),\qquad \sum_l|c_l|^2=1 .
$$
For each fixed integer $h\ge1$, $\mathbb E_{\rm unif}|P|^{2h}\ll_h 1$.
To see this split l into a fixed number b of classes modulo b with
$3^b>4h$. In any class a signed sum of h frequencies minus h others
vanishes only on the diagonal of multisets. Multiply by the appropriate
power of 3 and divide by u, both units. The integer remaining has
magnitude at most $2h3^{2\sqrt d\log d+2}<2^{t+K}$, and its largest
uncancelled power dominates the rest. On the diagonal, expansion
gives the bound $h!(\sum|c_l|^2)^h$ in that class. The triangle
inequality combines the classes.

Transferring the moment by the density bound, taking the $2h$-th
root, and using duality gives
$$
      \left(\sum_l |A_{t,q}^{t+K}(3^{-l}u)|^2\right)^{1/2}
                       \ll_h p (2^K/p)^{1/(2h)} .
$$
Consequently
$$
    \|L\|_{\rm HS}^2\ll_h 2^{K/h}\sum_q p_t(q)^{2-1/h}
                    \ll_h 2^{K/h}t^{-1/2+1/(2h)}
$$
by the largest binomial atom. This proves (6) by taking h large.
The remaining vector in (5) has sum of squares at most
$C d^{-1/2}\sum_l|A_{m,l}^d(u)|$, since $m\asymp d$. Thus by
Cauchy–Schwarz and (6), absorbing $K^{1/4}$ into any power loss,
$$
 \boxed{\displaystyle M_d(u)\ll_\eta
 d^\eta(dt)^{-1/4}
       \left(\sum_l|A_{m,l}^d(u)|\right)^{1/2}+O(d^{-10}).}       \tag{7}
$$
In particular taking $t=\lfloor d/3\rfloor$ and bounding the sum
by 1 gives the unconditional primitive estimate
$M_d(u)\ll_\eta d^{-1/2+\eta}$. This part uses neither of the
analytic inputs below.

## 3. Saving outside the critical arc

Use $\mu=1-\frac12\log_2 3$. There is an absolute $c_0>0$ such
that for every sufficiently large d, even $m\in[d/2,d-4]$, and
u odd, one has
$$
                  \sum_l |A_{m,l}^d(u)|\ll d^{-c_0}               \tag{8}
$$
unless for some $0\le j\le d^{.01}$,
$$
               \|2^j u/2^d\|\le 2^{-\mu m+d^{.78}}.               \tag{9}
$$
Here $\|\cdot\|$ denotes distance to the nearest integer.
We spell out the change of horizon in FOUR_STARTS §3. It uses
precisely the same input, the one-segment estimate (5) in
[DYADIC §§2–5](https://github.com/GettysburgResearch/collatz/blob/50af3ef79bc1843d02a494f2842566f43ad48fb0/research/ordinary-rigidity-20261212/jets/DYADIC.md)
at fair bias.

Use the walk on the full d-bit conductor and group the first m bits
into pairs. With the first i pairs containing $S_i$ ones, the phase
is the centered representative of $4^i3^{-1-S_i}u/2^d$. Conditional
on all pair counts, averaging over orders of mixed pairs bounds the
left side of (8) by the expected product of the absolute cosines
at mixed pairs as in FOUR_STARTS. At a hot source, of absolute
phase at least $1/32$, the conditional mean of the next factor is
at most $(1+\cos(\pi/32))/2<1$. Thus paths with more than
$c_1\log d$ hot sources in the first $m/2$ pairs cost a negative
power for any fixed $c_1>0$, by multiplying the factors by a fixed
exponential of the accumulated hot count.

Otherwise a cold run of length $\lceil d^{.002}\rceil$ begins by
date $d^{.004}$ among at most $1+\lfloor c_1\log d\rfloor$ candidate
cold beginnings. Condition on the history at each such stopping time i.
Do not condition on the length of the next run. A run that long
requires the dyadic scale R of its first return or division to be
at least $d^{.002}/3$. For the segment extended by the rule of
DYADIC §2, let J count its hot destinations. The cited estimate
bounds $\mathbb E[\mathbf1_{\rm scale\ R}\exp(-J)]\ll R^{-c_2}$
uniformly in the remaining walk for some $c_2>0$. If the segment
ends strictly before $m/2$, then $J\le c_1\log d$ on the retained
paths. The dyadic sum and the union over beginnings cost a negative
power on choosing $c_1$ sufficiently small.

Otherwise the unwrapped real lift has not returned or undergone
division through $h=\lfloor m/2-d^{.71}\rfloor$ further pairs,
since the extension lasts only $O(d^{1/8}+\log d)$ edges.
Writing $r_i$ for the phase at the beginning, this implies
$|4^h3^{-(S_{i+h}-S_i)}r_i|<1/32$. Except with exponentially
small probability $S_{i+h}-S_i\le h+d^{.6}$ by the binomial
bound. Multiplication by $3^{1+S_i}\le 3^{1+2i}$ gives (9) with
$j=2i$, since $4^{-h}3^h=2^{-2\mu h}$. All bounds are uniform
over the stated m, which proves (8).

Choose $0<\beta<\min(.05,c_0)$ and take
$t=d^{1-\beta}+O(1)$, rounded to make m even in §2. Equations
(7) and (8) give
$$
                      M_d(u)\ll d^{-1/2-c_0/8}                    \tag{10}
$$
outside (9), taking $\eta$ small and decreasing $c_0$ if necessary.

## 4. Energy on the exceptional arcs

We use the other input of FOUR_STARTS, namely
[WINDOW (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/WINDOW.md)
for the single precritical count on a translated interval in one
prescribed odd class. We retain no other observations. The analytic
inputs to that result and DYADIC are external to this calculation.

For $n-n^{1-\beta}<d\le n$ and $a=2^{n-d}u$ condition (9) puts
$a/2^n$ in
$$
  \mathcal E_n=\{v:\|2^b v\|\le 2^{-\mu n+4 n^{1-\beta}}\},
               \qquad b=\lceil n^{.01}\rceil.
$$
Indeed $n-m\le 3n^{1-\beta}$ for large n and $j\le b$.
As in FOUR_STARTS §4,
$$
       \sum_{a/2^n\in\mathcal E_n}\sum_j|B_n(a)_j|^2
                                 \ll n^{-\beta/2}\log n.           \tag{11}
$$
Here are the parameters and the bound. Average the start over
translations by $2^b Y$ for uniform $0\le Y<U$, with
$U=\lfloor 2^{\mu n-5 n^{1-\beta}}\rfloor$. The multiplier has
modulus at least $1/2$ on the indicated set. Hence by Parseval
the left side is at most
$$
          4\mathbb E_X\sum_j\Pr_Y(Q_n(X+2^bY)=j)^2 .
$$
For fixed X the first b parities are fixed. If their count is v
the remaining input traverses $T^b X+3^v Y$. Set
$s=n-\lceil(10/\mu)n^{1-\beta}\rceil$. Apply WINDOW with
$\alpha=.1$ at date $s-b$ on this class in an interval of
length $3^v U$. Indeed the log length is
$L=(\mu n-5 n^{1-\beta})\log 2+O(n^{.01}+1)$, the modulus
is at most $\exp(L^{.1})$, and
$(s-b)\mu\log 2\le L-L^{.6}$ for all sufficiently large n.
Thus the conditional $Q_s$ law is a translated fair binomial
up to $O(n^{-2})$ in total variation, uniformly in X.

The maximum probability in an interval of length
$3\sqrt{n-s}\log n$ in that law is $O(n^{-\beta/2}\log n)$.
Unconditionally $X+2^b Y$ is uniform modulo $2^n$, so the
total probability that its last $n-s$ parities deviate from
their mean by more than $\sqrt{n-s}\log n$ is smaller than
every inverse power. For each X bound the sum of squared
probabilities by the largest atom, and this atom by the
interval bound plus the conditional deviation probability.
Averaging in X proves (11).

## 5. Completion

The part $1\le d\le n-n^{1-\beta}$ of (2) is contained in a
single subgroup, excluding zero. By (4) and the central count
restriction, the sum of $M_n^2$ on this subgroup is
$O(n^{\beta/2}\log n)$. On the nonzero elements the maximum of
$M_n$ is $O(n^{-1/4+\eta})$ by (3) for $d\le\sqrt n$ and the
unconditional primitive estimate of §2 for larger d. This suffices.

For the remaining d outside $\mathcal E_n$, use (3), (10) and
the global square sum in (4). On $\mathcal E_n$ with those d,
(11) and the central count restriction give a square sum
$O(n^{1/2-\beta/2}(\log n)^2)$. Multiply by the unconditional
primitive estimate $O_\eta(n^{-1/2+\eta})$ with $\eta<\beta/4$.
This proves (2), hence (1).

The proof also gives a power saving in (2) at some exponent
$3-\delta$ with $\delta>0$ by interpolation with (4). For a
system of m congruences, the argument of FOUR_STARTS §6 works
with **three** pairwise disjoint invertible blocks of m columns.
The error bound becomes $(1+C n^{-c})^m-1$ by Hölder with
exponent three.

These are comparisons of several simultaneous trajectories.
Even prescribing the sum at a fixed integer does not prescribe
the trajectory of that integer.

## Finite replay

The [standard-library Python checker](check_three_starts.py) verifies
the three-block identity for every start and every positive block
split through ten bits, 59,384 cases in total. It also compares all
186 finite constrained count distributions through five bits for
three choices of signed coefficients against direct evaluation at
the ordinary complement. Run `python3 check_three_starts.py`.
These tests concern the finite formulas only.
