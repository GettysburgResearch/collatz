# Prime squares along a prescribed parity word

**PROPOSED, source-qualified.** The inputs are the [local algebraic
restriction](CLUSTERS.md) using truncated Vojta and the [local
progression comparison (1)][prog]. [Prescribed first arrivals][arrive]
supplies an extra input in [the application](TARGETS.md). All three
dependencies are written mathematics. The statements here are about
ordinary positive integers. A joint law for many predecessors does not
supply a smaller predecessor of any specified target.

Use the shortcut map $T(2v)=v$, $T(2v+1)=3v+2$, and put
$Q_n(x)=\sum_{0\le i<n}(T^i x\bmod 2)$. The extension $T(0)=0$
is used only for residue representatives. All unmarked logarithms
are natural.

## 1. The comparison

For example, fix a parity word of length $r\le c\log N$.
Sample a start uniformly from the word's binary residue in a translated
interval of $N$ integers of magnitude at most $N^A$. For every date
$i=0,\ldots,r$, keep every odd prime occurring at least twice in
$T^i x$ and its exact exponent. One can also keep these data for
$(T^i x)^5+1$, or any fixed finite list of nonconstant squarefree
integer polynomials. The whole list has the following approximation
in joint law with the exact pair $(Q_n(x),T^n x)$ at every
$n\ge\lceil(\log_2 N)/2\rceil$.

Retain the real trajectory's terminal pair. At each odd prime draw
one fresh Haar-uniform $p$-adic input and run the affine formulas
specified by the given parity word on that input. Reuse that input
at all dates and for every polynomial. Different primes are independent.
For any fixed $B>0$, taking $c>0$ sufficiently small, the total
variation error is $O((\log N)^{-B})$. This permits conditioning on
a terminal event of probability at least any fixed inverse power of
$\log N$, after increasing $B$. It respects the correlations of prime
divisibility at different dates within one trajectory.

Here is a general version including several independent starting
integers. Fix $d\ge1$, $A>1$, $B,C>0$ and a finite family $\mathcal F$
of nonconstant polynomials in $\mathbb Z[X_1,\ldots,X_d]$ squarefree
over $\mathbb Q$. Put $L=\log N$. For all large $N$ choose the following.

* For $1\le i\le d$ take a positive integer interval $I_i$ of $H_i\ge N$
  elements in $[1,N^A]$, an arbitrary parity word $w_i$ of length
  $s_i\le cL$, and $n_i\ge\lceil(\log_2 H_i)/2\rceil$.
* Sample $X_i$ independently and uniformly from the integers in $I_i$
  with word $w_i$. Write $Y=((Q_{n_i}(X_i),T^{n_i}X_i))_{i=1}^d$.
* Make at most $CL\log L$ observations. Each uses $F_j\in\mathcal F$ and
  dates $0\le t_{ji}\le s_i$, giving
  $$
                 b_j=F_j(T^{t_{j1}}X_1,\ldots,T^{t_{jd}}X_d).
  $$
  The list is fixed given the words. For every $b_j$ keep $v_3(b_j)$
  and all pairs $(p,v_p(b_j))$ with $p\ge5$ and $v_p(b_j)\ge2$.
  Use a separate symbol for $b_j=0$. Call the record $D$.

Write $X_i=u_i+2^{s_i}V_i$ with $0\le u_i<2^{s_i}$ the unique
word residue. This existence and uniqueness follows one bit at a
time since the slope after $s$ prescribed steps is an odd integer
divided by $2^s$. The variable $V_i$ is uniform on an interval of
$K_i=H_i/2^{s_i}+O(1)$ consecutive integers. For observation $j$,
$$
     T^{t_{ji}}X_i=b_{ji}+a_{ji} V_i,\qquad
     b_{ji}=T^{t_{ji}}u_i,\qquad
     a_{ji}=2^{s_i-t_{ji}}3^{Q_{t_{ji}}(u_i)}.                    \tag{1}
$$
For each odd prime $p$ take independent Haar inputs
$V_{ip}^*\in\mathbb Z_p$, independent of $Y$. At $p$ evaluate
all the polynomials using (1) with $V_{ip}^*$ in place of $V_i$.
Use these orders to form $D^*$. The laws are supported on finite
lists almost surely by (7) of [Clusters](CLUSTERS.md). Then for
some $c>0$ depending only on the fixed parameters,
$$
 \boxed{\quad
 d_{\rm TV}\big(\mathcal L(Y,D),\mathcal L(Y,D^*)\big)
                                     \ll L^{-B}.\quad}            \tag{2}
$$
All constants are uniform over the choices above. At odd primes,
$u_i+2^{s_i}V_{ip}^*$ is Haar, explaining the starting-point
description. These affine formulas are evaluated on the given
word. There is no $p$-adic parity choice for odd $p$.

## 2. Odd residues with the terminal test retained

The input [local progression comparison (1)][prog] states that for
every $B>0$, a uniform point in any translated positive integer
interval of length $M$ and a uniform point in any one residue of
odd modulus $q\le M^{c_B}$ have joint grade and state laws at
each date $t\ge\lfloor(\log_2 M)/4\rfloor$ within
$O_B((\log M)^{-B})$ in total variation.

Choose $B_0>B+3$. For some $\delta>0$, by taking $c$ small enough,
the following holds for each odd $q\le N^\delta$. Write $V=(V_i)_i$.
For a test $|G|\le 1$ of $Y,V\bmod q$ supported in its residue
argument on any $R\subseteq(\mathbb Z/q)^d$,
$$
 \left|\mathbb E G(Y,V\bmod q)-\mathbb E G(Y,U_q)\right|
                      \ll L^{-B_0}|R|q^{-d},                      \tag{3}
$$
where $U_q$ is independent and uniform.

Indeed at time $s_i$ the image of a $V_i$ interval has step
$3^{h_i}$, with $h_i$ the number of ones in $w_i$. Use the ambient
interval of length $M_i=3^{h_i}K_i$ beginning at its first image.
A prescribed $V_i\bmod q$ selects one residue modulo $3^{h_i}q$.
By choosing $\delta,c$ small we have
$3^{h_i}q\le M_i^{c_{B_0}}$ and
$n_i-s_i\ge\lfloor (\log_2 M_i)/4\rfloor$. Compare both this
residue and the original residue modulo $3^{h_i}$ to the whole
ambient interval, adding back the known grade $h_i$. The marginal
probability of any prescribed class of $V_i$ is
$q^{-1}(1+O(q/K_i))$, with a power-saving relative error.
Take the product over $i$ and sum the individual class errors on
$R$ to obtain (3). The factor $|R|q^{-d}$ will be needed when
many different moduli occur.

## 3. Removing very large primes

Fix $K>B_0+4$. The probability that any $b_j$ is zero or has
a repeated prime $p>L^K$ is $O(L^{-B_0})$. In the comparison law
this follows by summing the first estimate of [Clusters (7)](CLUSTERS.md)
over these primes and the $O(L\log L)$ observations, since $p\ge5$ makes
all slopes in (1) units. For the real sample the same argument works
up to $p\le N^{1/8}$ by counting complete residue classes with
bounded endpoint loss, since $K_i\gg N^{1/2}$.

For larger primes use [Clusters §1](CLUSTERS.md) with
$X=N^{A+1}$, $\gamma=1/(8(A+1))$ and a common admissible $J$.
Cut the $V$ box into cubes of side $\lfloor N^\sigma\rfloor$
for sufficiently small fixed $\sigma>0$. Since $a_{ji}\le3^{s_i}$,
we can and do choose $c,\sigma$ small enough that each image cube
has coordinate diameters at most $X^{1/J}$. The upper bound on the
states is $X$ by $T(x)+1\le(3/2)(x+1)$. The diagonal affine
substitution (1) has all slopes nonzero. Thus for each observation
only an $O(N^{-\sigma})$ fraction in each full cube can be bad.
The clipped ends cost $O(N^\sigma/\min_i K_i)$ in all. This proves
the bound after summing over $j$, even for the chosen words.

## 4. Finitely many prime powers

Put $e=\max_{F\in\mathcal F}\deg F$ and choose $K'$ sufficiently
large relative to $K,B_0,e$. For $5\le p\le L^K$ use precision
$$
 l_p=\left\lceil K'\frac{\log L}{\log p}\right\rceil,
 \qquad
 l_3=\left\lceil de\,cL+K'\frac{\log L}{\log 3}\right\rceil .
$$
Take $K'>2K$. In both laws the probability of any observed order
reaching its precision is $O(L^{-B_0})$. For $p\ge5$ the second
bound of Clusters (7) gives $O(L^{-K'/e})$ per observation and
prime. At 3 the product of the densities of the $d$ affine images
with respect to Haar is at most $3^{dcL}$ by (1), which the added
precision pays for. These estimates for the real sample follow
by counting residues with bounded endpoint losses since $p^{l_p}$
is at most $N^{1/3}$ for $c$ small and $N$ large.

Take $P=\eta L$ for a sufficiently small constant $\eta>0$.
By the elementary bound $\pi(u)\ll u/\log u$, the modulus
$$
             M=\prod_{3\le p\le P}p^{l_p}
$$
is at most $N^{\delta/2}$, after decreasing $\eta,c$ if necessary.
Keep the entire residue modulo $M$. For each remaining prime
$P<p\le L^K$ keep its full residue modulo $p^{l_p}$ only on the
event $A_p$ that some observation is divisible by $p^2$. Otherwise
write an empty symbol. In the independent model write
$\theta_p=\Pr(A_p)$. By Clusters (7) and $\sum_{p>P}p^{-2}\ll 1/(P\log P)$ by dyadic summation of the prime counting bound,
$$
             \theta_p\ll L\log L/p^2,\qquad \sum_{P<p\le L^K}\theta_p\ll1.
                                                                    \tag{4}
$$
The implied constant can depend on $\eta$. Up to the errors already
bounded, this record determines the required observations, and no
aggregate modulus over all these primes is assumed small.

## 5. The sum over active primes

Let $\mathcal P=\{p:P<p\le L^K\}$ and
$m=\lfloor\delta L/(2(K'+K)\log L)\rfloor$.
Together with $M$, any at most $m$ of these prime-power moduli have
product at most $N^\delta$.

Fix any bounded test $|G|\le1$ of the terminal data and the retained
residues. Write $G_S$ for its value when only the primes in
$S\subseteq\mathcal P$ are allowed to report, keeping the small
residues and $Y$ unchanged. Put
$$
             \Delta_S=\sum_{J\subseteq S}(-1)^{|S|-|J|}G_J .
$$
Then $\sum_{S\subseteq\mathcal P}\Delta_S=G$ by cancellation.
Moreover $|\Delta_S|\le 2^{|S|}$ and $\Delta_S=0$ unless
every $p\in S$ is active. For $|S|<m$, (3) applies with
the joint modulus and the residue subset where all those primes
are active. By the Chinese remainder theorem its fraction is
$\prod_{p\in S}\theta_p$. The total discrepancy on these terms
is at most
$$
              O(L^{-B_0})\prod_{p\in\mathcal P}(1+2\theta_p)
                                     \ll L^{-B_0}                 \tag{5}
$$
by (4).

For completeness let $a$ denote the number of active primes.
The omitted part vanishes if $a<m$. Otherwise bound it using
$G-\sum_{|S|<m}\Delta_S$ by
$$
    1+\sum_{j<m}\binom aj2^j \le
                         2\cdot 3^m\binom am .
$$
Indeed $\binom aj\le\binom am\binom mj$ for $j\le m\le a$.
By (3) at $|S|=m$ and by independence in the model, in either law
$$
   \mathbb E\binom am
       \le (1+O(L^{-B_0}))
         \sum_{|S|=m}\prod_{p\in S}\theta_p
       \le (1+O(L^{-B_0}))\frac{(\sum_p\theta_p)^m}{m!}.
$$
Stirling's bound makes the tail smaller than any fixed inverse
power of $L$. Combining this with (5) and the two truncations
proves (2).

## 6. What the comparison can and cannot tell us

One can include the empty word and one observation at the start.
For fixed $F$, taking all odd-prime orders below two gives
the usual odd Euler product for squarefree values. For $F=X$ one
can also prescribe the input modulo four to handle 2. The
[subsequent application](TARGETS.md) handles exact dyadic orders
of polynomial values by a common extension of the parity word.

The comparison retains the actual terminal pair. It does not
equidistribute that pair itself. In particular it does not say that
every terminal pair is attained, or that a terminal event of probability
much smaller than the error has the indicated law. The [earlier
factor comparison][signs] covers signs and the multiset of exponents
of a shifted input in its stated size range. Here the observations
keep the prime labels of repeated factors along many dates.

[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[arrive]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/arrival/FLOOR.md
[signs]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/divisors/SIGNS.md
