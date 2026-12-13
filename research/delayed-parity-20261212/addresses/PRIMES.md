# How often does a large prime become a Collatz target?

**PROPOSED written theorem.** In [SAMPLE](SAMPLE.md) choose
a uniform prime y in $[Y,2Y)$ and keep the definitions
$P(y)=\nu y\delta_y$ and $B(y)=P(y)$ or $D(y)$.
Then $(D(y),P(y))$ converges in law to $(D(Z),D(Z))$ with
Z Haar conditioned to be a **ternary unit**. Uniformly in the
sequential sense for $t\to\infty$, $t\le Y^{10^{-6}}$,
$$
             \boxed{\displaystyle
           \Pr_{\rm prime}(B(y)>t)\ \sim\ \frac{3 C_*}{2t^2}.}     \tag{1}
$$
In particular the two capped moment formulas of SAMPLE are
multiplied by $3/2$. Here it is the **target** which is prime.
The density $\delta_y$ refers to ordinary starting integers.

There is a further independence assertion. For $t=Y^{o(1)}$
tending to infinity, require y to be in a fixed Collatz
component C as well. Its effect on (1) is multiplication by
the ordinary density $d_C$ for the **joint** probability.
One can further prescribe the component of $5y$ and obtain
the additional factor for it, even if the two components
prescribed are the same. Equivalently, conditional on the
large-value event, the components of y and $5y$ tend jointly
in total variation to two independent samples of the ordinary
component law. The same independence holds in the weak limit
for bounded continuous functions of the two displayed values.
For terminal times and prime **starts** see instead the
[prime first-visit results](../divisors/HITS.md).

## 1. The fixed power of three in the sampling proof

We use the classical estimates quoted by Banks and Shparlinski,
[arXiv:1605.07553v2, Corollary 3.4 and (3.3)](https://arxiv.org/pdf/1605.07553v2).
We give the calculation to make clear that a **relative** error
per reduced class is required. Set
$q=3^{\lfloor(\log_3 Y)/20\rfloor}$ and $T_0=Y^{1/10}$.
Then uniformly in $a$ prime to three,
$$
   \#\{p\in[Y,2Y):p\equiv a\bmod q,\ p\ \text{prime}\}
      =\frac{\operatorname{Li}(2Y)-\operatorname{Li}(Y)}
                  {\varphi(q)}(1+o(1)).                          \tag{2}
$$
Indeed Corollary 3.4 with $p=3$ and fixed height power
$C=4$ supplies the zero-free strip of width
$c(\log Y)^{-2/3}(\log\log Y)^{-1/3}$ for all the characters,
up through height $2T_0$ for large Y. For $\sigma\ge1/2$
the total number of zeros with real part above $\sigma$
through this height is
$\ll(qT_0)^{(12/5)(1-\sigma)}(\log Y)^{O(1)}$
by the cited Huxley estimate. For the other half use the
trivial $O(qT_0\log Y)$ count.
Consequently the sum over these zeros of $Y^{\Re s-1}$
is $O_A((\log Y)^{-A})$ for any A, by integrating the
count up to the strip boundary. Here
$(qT_0)^{12/5}\le Y^{0.36}$.

In the classical truncated explicit formula for a character
at $z\in[Y,2Y]$ one may take height between $T_0$ and
$2T_0$, with error $O((Y/T_0+1)\log^2(qY))$ per character,
using half-integer endpoints. Passing to the inducing primitive
character costs $O(\log Y)$ here. In the sum of zero terms
one may bound $1/|s|$ by a power of $\log Y$ by symmetry
and the same strip for the conjugate, or simply difference
the formula across the interval and integrate $v^{s-1}$.
Use the latter on $[Y,z]$. After character orthogonality
the total zero contribution is $o(Y/\varphi(q))$, and the
truncation error is smaller as well since $q/T_0\ll Y^{-1/20}$.
The principal character gives the interval length divided by
$\varphi(q)$. Prime powers cost $O(\sqrt Y\log^2 Y)$ and
partial summation proves (2). The same relative estimate holds
for every lower power of three by summing classes.

Now remove the exceptional integer sites in SAMPLE (2).
Their prime probability is $O(Y^{-1/25000}\log Y)$ by
the prime number theorem, negligible even relative to the
right side of (1). For the remaining sites the test of $U_k$
is a union of residue classes at the **same** q. The
uniform relative estimate in (2) holds for every such union
of reduced classes, however sparse. Apply the Haar comparison
of SAMPLE including its error, conditioning Haar on units.
Since D vanishes off the units the factor is precisely $3/2$.
This proves (1) and the weak convergence.

## 2. Conditional labels on prime targets

For the component assertion suppose $\log(2+t)=o(\log Y)$.
Take an integer k with
$$
     \log(2+t)+\log\log Y=o(k),\qquad k=o(\log Y).
$$
Use this smaller k with $n=\lfloor k/2\rfloor$ in SAMPLE.
The exceptional probability in passing to the first k trits
on either prime or Haar inputs is $O(e^{-c k})$ for some
$c>0$, and the relative error in the approximated variable
is $O_A(k^{-A})$. Indeed in SAMPLE (4) the first range
costs $O((\log Y)^2 2^{-0.007 n})$, all other exceptional
terms have a power saving in Y, and Markov's inequality
at a sufficiently small exponential threshold suffices.
The prime normalization costs a further factor $O(\log Y)$.
Thus even after restriction to the specified large-value set,
the omitted error is negligible.

Apply [PRIME_PREFIXES (2)](../slopes/PRIME_PREFIXES.md)
with additive frequency zero on each reduced class modulo
$3^k=Y^{o(1)}$. For the marks of y and $5y$ take the
common parameter $v=(y-a)/3^k$, slopes $3^k$ and $5\cdot3^k$
in that parameter, and the corresponding translations.
Their ratio is outside $2^\mathbb Z3^\mathbb Z$.
The difference from the product-density prediction per class
is $o(Y/(3^k\log Y))$ uniformly by that theorem. By (2) it
is little-oh of that class's prime count. Summing only the
selected classes keeps the relative precision. The two
thresholds differing by $1+O_A(k^{-A})$ have the same
asymptotic by the Haar tail, so the sandwich is valid also
for the joint events. For bounded continuous functions,
truncate the amplitudes first by tightness and use uniform
continuity on the compact part. Finally truncate the list of
components, whose ordinary densities sum to one. This proves
the assertions, using the stated dependencies of PRIME_PREFIXES.
