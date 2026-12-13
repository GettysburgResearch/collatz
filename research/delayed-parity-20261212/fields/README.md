# Characters along ordinary Collatz trajectories

**PROPOSED written results.** A transfer of the punctured-line
argument in [Jared Duker Lichtman, A short proof of the twin prime
and Goldbach conjectures over finite polynomial rings, §§4–5](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
Here the free parameter is the high part of an **ordinary integer**
whose first parity decisions are fixed. On that parameter every
tested Collatz state becomes an affine linear polynomial over a
prime field, with its actual carries retained. The resulting
character estimate uses the classical Weil bound. No conjecture
about primes or new cohomological estimate is assumed.

## Reading guide

The results here are proposed written arguments. Collatz
remains open. The distinction between a fixed orbit, a changing
finite path, a uniform input and a sampled character matters.

**Shortest tests for positive Collatz.** From x uniform
up through X take the odd part $z_0$, then $z_{j+1}$
the odd part of $3z_j+1$. Read just one state at
$m=\max\{j:4^j\le3^jX\}$. In [ODD](ODD.md),
a liminf of at most one third for $z_m\equiv2\bmod3$,
or one quarter for $z_m\equiv3\bmod4$, would suffice.
[FOUR](FOUR.md) gives a centered test with four scores.
Read $a=\min(4,v_2(3z_m+1))$ and score it by
$(5,0,-7,-13)$ in that order. The liminf of its mean is
at least one sixth the natural density of starts missing
one. A nonpositive liminf would prove positive Collatz.
This step remains open. The proof averages a cutoff
internally, leaving the date and the test fixed.

[CENTERED](CENTERED.md) and [SIXTEEN](SIXTEEN.md)
give other centered scores modulo 64 and 16 using
finite inequalities checked by the supplied exact Python
scripts. [EIGHT](EIGHT.md) gives an explicit obstruction
to pushing the argument of SIXTEEN to modulus 8 with
only its stated transition and mean clock constraints.
[PAIR](PAIR.md) reaches modulus eight by retaining two
sample sizes at one date or using one harmonic interval.
Its third section explains the limitation for one sample
size after averaging the cutoff.

**Ordinary integer information.** [FAILURE](FAILURE.md)
adds a computable correction to the terminal state. The
correction is zero on unrepeated paths and on paths
reaching the standard cycle. The entropy of this corrected integer
at late dates has coefficient $(1-d_1)/2$ on
$\log_2\log_2 N$, with $d_1$ the density reaching one.
A sublogarithmic estimate in that scale remains missing.
[RADICAL](RADICAL.md) proves that, with high probability
on a uniform octave, all sufficiently large prime factors
of each odd state are simple and disappear through the
first visit to an arbitrarily slowly growing floor.
The theorem leaves fixed exceptional starts uncontrolled.

**One prime shared by many observations.** Below we fix
an initial parity word, retain its high integer parameter,
and use the classical Weil bound. With a much larger prime,
[SYMBOLS](SYMBOLS.md) and [RANK](RANK.md) give a sharp
threshold for reading the first odd states as Legendre
signs. [SUFFIX](SUFFIX.md) handles arbitrary schedules.
At the critical spacing the obstruction involves the
maximum of a Brownian motion. [MEET](MEET.md) calculates
an early coincidence law at equal odd indices.

**One long simple path.** [ORBIT](ORBIT.md) bounds the
rank of prime valuations on any positive-density set of
dates, modulo every prime. Here N counts odd states,
with starting log height $O(N)$. The rank is at least
a constant times $(\log N)^{3/2}\sqrt{\log\log N}$.
[STEINHAUS](STEINHAUS.md) gives a single computable
completely multiplicative circle character with all
finite blocks distributed like independent Haar on any
escaping path. [MODULUS](MODULUS.md) gives versions
with a uniform finite-field character, including a
polynomial bound on the size of the field.

**A prescribed growing modulus, allowing repeated states.**
At primes, [RATIONAL](RATIONAL.md) and [BLOCKS](BLOCKS.md)
identify the complete joint limits of the exponents and
character values via rational periodic words. Their
resonances may include negative or nonintegral phases on
changing positive paths. [CLOCK](CLOCK.md) separates the
character of the cumulative power of two from these limits.
At powers of two or three, [WILD](WILD.md) shows that
the first nonzero derivative of each rational product
changes the required precision. A single-coordinate
test can miss strong dependence. [DEPTH](DEPTH.md)
solves the realization problem at two when the conductor
exponent is sublinear in the sample size. [INCOMING](INCOMING.md)
exhibits a further dependence on the preceding word at three.

Each note gives the map, quantifiers and proof inputs.
The finite checks here can be run in this directory
with assertions enabled.

```sh
for test in check_*.py; do python3 -B "$test" || exit 1; done
```

These are bounded algebra and counting tests, including
the two finite inequality certificates. For
example `check_wild.py` computes exact finite character
errors by orthogonality and `check_incoming.py` samples
finite backward words to test the ternary entry identity.
They do not certify the asymptotic estimates or any all-time
claim about a positive orbit.

## 1. A sharp limit on the number of independent readings

Take $N=2^L$ consecutive positive integers $X=A+U$, with
$0\le U<N$ uniform and $A\ge1$ arbitrary. Use
$T(2v)=v$, $T(2v+1)=3v+2$. Record the word W of the first
$k\le L$ departure parities, and let $Q_i$ count odd departures
before date i. Put $M=N/2^k$. Take a prime $p\ge5$ with
$M\le p\le 2M$ and a fixed number r of nonnegative integers
$u_1,\ldots,u_r$ distinct modulo p. Follow the r starts
$$
                       X+2^k u_i .
$$
All have exactly the recorded word. On each trajectory read
the Legendre symbol modulo p of the state **just after every
odd departure**, ignoring departures in the first
$b=\lceil L^{1/3}\rceil$ steps. Additional halvings would
only multiply a symbol by $(2/p)$. For $r=1$ one can set
$b=0$ and include the initial state as well.

For $\mu=1-\tfrac12\log_2 3$ and fixed C, also record
$$
       Y=(Q_n(X),T^n X),\qquad n\ge L/\mu-C\sqrt L .
$$
The comparison law keeps the actual joint law of $(W,Y)$
and replaces **all** the read symbols by independent fair signs
of the indicated number, independent of everything else given
their number. Use total variation distance D between the two
joint laws, counting zeros of the Legendre symbol as discrepancies.

For any diverging positive $v_L$, uniformly over the stated choices,
$$
 \begin{aligned}
   k\le\frac{2L}{r+2}-v_L\sqrt L &\quad\Longrightarrow\quad D\to0,\\
   k\ge\frac{2L}{r+2}+v_L\sqrt L &\quad\Longrightarrow\quad D\to1 .
 \end{aligned}                                                     \tag{1}
$$
In particular the single trajectory allows nearly $2L/3$
initial parity decisions along with roughly $L/3$ quadratic
characters. Two shifted trajectories allow nearly $L/2$
parity decisions and roughly $L/4$ quadratic characters
on **each**, even with the state and odd count of X at
a critical or later date supplied. The shifts need only be
distinct modulo p after removing $2^k$. The full future
trajectory of X from n is a deterministic function of Y.

The first line uses [MULTISCALE (1)](../renewal/MULTISCALE.md),
including its stated inputs. The second line is elementary.
If Y is omitted, only the classical character estimate is
needed, and at $k=2L/(r+2)+s\sqrt L+o(\sqrt L)$ the distance
without Y tends to
$$
      \Phi\left(\frac{(r+2)^{3/2}}{r\sqrt 2}s\right),             \tag{2}
$$
where $\Phi$ is the standard normal distribution function.

These are average statements in the input. Recording W means
that the distance is averaged over W, with the correct weights.
They impose no uniformity on a particular prescribed rare word.
For example, the all-even word leaves no odd departures.
They do not determine the unknown marginal law of Y. In
particular a test that always retains its existing mass on
an escaping component could still pass the comparison.

## 2. The actual affine forms and their punctures

Let $w=(w_0,\ldots,w_{k-1})$ be a given word and
$q_j=\sum_{t<j}w_t$. Write
$$
 C_j=\sum_{t<j}w_t 2^t3^{q_j-q_{t+1}},\qquad
                 T^j x=(3^{q_j}x+C_j)/2^j.                       \tag{3}
$$
Use $C(w)$ for $C_k$, also applying this definition afresh
to subwords. Each length-j word fixes exactly one integer
residue class modulo $2^j$. Inductively the next two lifts
give opposite parities since their date-j difference is
$3^{q_j}$. Thus W is a fair word. Given W, write
$X=x_w+2^k z$ with $x_w$ the first start in its class in
the sampling interval and $0\le z<M$ uniform. The tested
forms in $\mathbb F_p$ are
$$
   F_{ij}(z)=3^{q_j}2^{k-j}(z+u_i)+T^j x_w .
$$
Their slopes are units. For any selection of dates and
arms one may identify equal roots, using one random sign
per root and multiplying by the Legendre symbol of each
slope. This gives the exact forced relations except at
zeros. For (1) we must show that the selected roots are
distinct with probability tending to one.

Consider dates $a<a+\ell\le k$. Given that the latter
follows an odd departure, $C=C(w_{[a,a+\ell)})>0$. Equality
of the roots on arms i at a and j at $a+\ell$ is equivalent to
$$
                C= 2^{k-a}3^{q_{a+\ell}}(u_i-u_j)
                             \pmod p.                             \tag{4}
$$
Indeed the difference of the affine constants normalized
by their slopes is $2^{a-k}C/3^{q_{a+\ell}}$. At equal
dates the distinct arms have distinct roots. For fixed
word length $\ell$ and fixed number of ones h, the possible
constants C are distinct modulo $2^\ell$ by (3) and the
unique residue rule. Also for a fair word of that length
$$
       0\le C\le 3^\ell-2^\ell,\qquad
                         \mathbb E(C/2^\ell)=\ell/4 .            \tag{5}
$$
The first bound is attained by all ones, using
$C_{j+1}=3^{w_j}C_j+2^j w_j$. The second follows by
averaging that recursion.

Fix the prefix to a, and consider (4) separately for
$0\le h\le\ell$ ones in the subword. The right side is fixed
for each h. The number of possible constants in
$[1,2^\ell\sqrt p]$ per h is at most $1+2^\ell/\sqrt p$.
By (5) larger constants occur with probability at most
$\ell/(4\sqrt p)$. Hence the collision probability is at most
$$
       O((\ell+1)(2^{-\ell}+p^{-1/2})).                           \tag{6}
$$
On a single arm the term $2^{-\ell}$ can be dropped, since
positive multiples of p start at p. This proves the single-arm
claim for $p$ larger than a sufficiently large power of L.
For several arms and $\log_2 p\gg L$, (6) disposes of all
$\ell>5\log_2 L$ with total cost $o(1)$ after summing the
$O_r(L^2)$ pairs.

For shorter lengths on distinct arms, fix the actual subword
pattern of length $\ell$ ending in a one. Its constant is
positive and below p for large L. The possible pairs
$(a,q_a)$ in (4) with $0\le a\le k,\ 0\le q_a\le a$ lie
on one level of $2^a3^{-q_a}$ modulo p. There are $O(1)$
such pairs, uniformly when $\log_2 p\gg L$. In fact distinct
pairs differ in at least one coordinate by at least
$(\log_2 p)/4$, since otherwise clearing negative exponents
would equate two positive integers less than p, contrary to
unique factorization. Packing boxes proves the bound.
For each possible pair with $a\ge b$, $q_a$ has point mass
$O(1/\sqrt b)$ and is independent of the specified next
pattern. Multiply by $2^{-\ell}$ and sum over all patterns
and lengths. This costs $O_r(\log L/\sqrt b)=o(1)$.
The deletion near the start has a purpose. At dates zero
and one, choosing $3\cdot2^k(u_i-u_j)=1\bmod p$ forces
a collision whenever the first departure is odd.

## 3. The character comparison on a word

Assume the $d=d(w)$ forms have distinct roots. Write
$e(t)=\exp(2\pi i t)$, and replace each zero symbol by one
for now. For any nonempty product H of the resulting signs
the complete twisted bound is
$$
   \max_{h\bmod p}\left|p^{-1}\sum_{z\bmod p}H(z)e(hz/p)\right|
                          \le 2d/\sqrt p .                        \tag{7}
$$
Indeed the selected product of linear forms has simple roots.
Before the zero modifications, the classical Weil bound for
mixed additive and quadratic characters gives at most
$d\sqrt p$ for the unnormalized sum. One way to see the
constant is to take the rank-one quadratic Kummer sheaf
of the product on the affine line with its m roots removed,
tensored with the linear Artin–Schreier sheaf for the twist.
It is nontrivial at a root, so compactly supported cohomology in
degrees zero and two vanishes. The Euler characteristic formula
gives first dimension $m-1+\mathbf1_{h\ne0}$, since only the
nontrivial linear twist contributes a Swan conductor, one at
infinity. The weight bound gives (7), allowing up to m changes
at roots. This is the one-dimensional character step suggested
by Lichtman's Lemma 3, with no comparison of differing ambient
dimensions needed.

Fourier expansion modulo p gives, for arbitrary real $\lambda$,
$$
  \left|M^{-1}\sum_{0\le z<M} H(z)e(\lambda z)\right|
       \ll d\left(\frac1{\sqrt p}+\frac{\sqrt p\log(2p)}M\right)
       =: \mathcal E_d .                                      \tag{8}
$$
Indeed the sum over $h\bmod p$ of the absolute normalized
geometric sums at $\lambda-h/p$ is $O(1+p\log(2p)/M)$,
by ordering the distances from the nearest integer.
The probability of any zero is at most $d(1/p+1/M)$.

For a weight $g$ on the M points, form the complex measure
on sign vectors with mass $\mathbb E_z g(z)$ in total
by pushing forward $g(z)/M$. Its difference from the
constant measure of this same mass has sum norm at most
$$
  \left(\sum_{S\ne\varnothing}
             |\mathbb E_z g(z)H_S(z)|^2\right)^{1/2},             \tag{9}
$$
by Cauchy–Schwarz and Walsh Parseval, with $H_S$ the product
on S. In particular a single phase in (8) costs at most
$O(2^{d/2}\mathcal E_d)$ in sum norm.

## 4. Keeping an arbitrary late output

For each value y let $f_y(U)=\mathbf1_{Y=y}$ and use normalized
Fourier coefficients on $\mathbb Z/N\mathbb Z$. Suppose a
common list $\Lambda$ of frequencies gives squared error at
most $\delta$ for **every** test $g(Y)$ with $|g|\le1$.
Project $f_y$ to the list as $a_y$. Averaging the projection
error of $\sum_y \epsilon_y f_y$ over independent signs gives
$\sum_y\|f_y-a_y\|_2^2\le\delta$.

The useful approximation is by the **squares**
$g_y=|a_y|^2$. Since $f_y=f_y^2$, Cauchy–Schwarz gives
$$
   \sum_y\|f_y-g_y\|_1\le2\sqrt\delta,\qquad
   \sum_y\|\widehat g_y\|_1
        \le\sum_y\|\widehat a_y\|_1^2\le |\Lambda| .             \tag{10}
$$
Here physical norms use the uniform probability measure,
and Fourier norms use counting measure. There is no factor
for the number of output labels. Replacing $f_y$ by $g_y$
costs the first bound in (10) in each of the two joint
measures, integrated over W. Each frequency restricts on a
word to a single phase of z times a constant phase. Thus
for **any** family of words with distinct roots and
$d\le D_0$, the total variation contribution on that family
is at most
$$
  2\sqrt\delta + D_0(1/p+1/M)
                 +O(|\Lambda|2^{D_0/2}\mathcal E_{D_0}) .         \tag{11}
$$
This follows from (8)–(10) by the triangle inequality.
For a trivial output use $|\Lambda|=1,\delta=0$.
The probability of the complementary words can simply be
added. More generally the same proof works for the root
identification rule in §2, using the number of distinct
roots for d and correcting zeros before multiplying by
the slope signs.

For a lower bound, on each W the sign vector can take at
most $\min(p,M)$ values, even before conditioning on Y.
Therefore
$$
                  D\ \ge\ \mathbb E(1-2^{-d}\min(p,M))_+ .        \tag{12}
$$
The statement uses the requested number d of independent
signs, whether roots coincide or not.

## 5. The threshold

For the first line of (1), $\log_2 p\gg_r L$. The
collision estimate applies and
$d=rk/2+O_{\Pr,r}(\sqrt L)$ by the fair word distribution,
including the deletion of the first b steps. With probability
tending to one, $d\le\log_2 M-v_L\sqrt L/2$. Take the integer
part of the latter as $D_0$ in (11). By MULTISCALE, for any
fixed $\delta>0$ we may take $|\Lambda|\le 2^{O_{C,\delta}(\sqrt L)}$.
Thus the last term in (11) tends to zero. Let $\delta$ tend
to zero. The second line follows from (12) and the same
concentration estimate. As usual take no readings from the
first k steps when $k<b$ under the deletion rule.

Without Y the change from the upper to the lower bound is
within a strip of $O(\log L)$ about $d=\log_2 M$, by
(11)–(12). In the scaling of (2), the centered and scaled
quantity $(d-\log_2 M)/\sqrt L$ converges in law to a normal
with mean $(r+2)s/2$ and variance $r^2/(2(r+2))$.
The strip has vanishing probability, which proves (2).

The distance at a specific critical output Y inside this
last transition window can depend on how much of the input
that output still reveals. The preceding proof of (1)
makes no assertion there.
