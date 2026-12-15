# Exact finite modular laws for approximate eigenvectors

**PROPOSED written theorem.** Use the positive shortcut and weighted composition
$$
             T(x)=(3^e x+e)/2,\qquad V_s f(x)=(3^e/2)^s f(Tx),
                 \qquad e=x\bmod2 .
$$
Fix $s>0$, $1\le p<\infty$ and $\lambda\ne0$, and put $r=|\lambda|$, $a=2^{-s}$, $b=(3/2)^s$. We use ordinary counting measure for $\ell^p$. A unit vector $f$ has modular probability law $\sum_x |f(x)|^p\delta_x$ on the profinite integers $\widehat{\mathbb Z}$, which record all integer residues simultaneously. Weak convergence here means convergence at every fixed modulus. The inverse operator on continuous tests is
$$
     K g(y)=a^p g(2y)
                 +b^p\mathbf1_{y\equiv2\ (3)}g((2y-1)/3).           \tag{1}
$$
Division by three on the specified class is unique. These tests also make sense on just the trits or on all odd-prime coordinates.

## 1. All positive compact profiles are attainable

The possible weak limits of the modular laws of finite unit vectors with
$\|V_s f-\lambda f\|_p\to0$ are **exactly** the probability measures satisfying
$$
                               K^*\mu=r^p\mu .                     \tag{2}
$$
One may require the support to move arbitrarily far out. For positive $\lambda$ one may also require the vectors to be nonnegative.

In fact, for every measure in (2), any modulus $m\ge1$ and $N\ge2$ there is such a unit vector with the **exact** prescribed law modulo $m$, with
$$
         \operatorname{supp}(f)\subset [m\,4^N,\ 5m\,12^N],
      \qquad \|V_s f-\lambda f\|_p\ll_p r/N .                        \tag{3}
$$
At $p=2$ the residual in the construction is exactly $2r\sin(\pi/(2N))$. In particular, for the operator of [START §3](../START.md) there are nonnegative approximate fixed vectors with **independent biased input bits of mean $3/4$ and independent uniform trits** through a number of digits proportional to log of the support bound. The meaning is made exact in §3.

### Necessity

For each bounded continuous $g$,
$$
            \sum_y |f(y)|^p K g(y)=\sum_x g(x)\,|V_s f(x)|^p
$$
by the actual incoming edges. For unit vectors the right side differs from $r^p\sum_x g(x)|f(x)|^p$ by $o(1)$ when the residual tends to zero, by the triangle inequality for $p=1$ and the difference-of-powers bound with Hölder otherwise. Continuity of (1) permits passage to the weak limit.

### Sufficiency by superposition of full incoming trees

Let $M=m3^N$, $X=4\cdot2^N M$. For each residue $c\bmod M$ choose its unique ordinary representative $y_c\in[X,X+M)$. Grow **all** incoming trees from these roots through depth $N$. They are pairwise disjoint and have no internal identifications.

Indeed for any $y$ in this interval and $1\le h\le N$, writing $T^h y=(3^q y+C)/2^h$ with $0\le C\le 3^h$ gives
$$
                |T^h y-y|\ge(X-3^N)/2^N>M
$$
since $3^q\ne2^h$. An identification at unequal depths would give such a return to the interval by determinism. At equal depths the forward orbit determines both the root and the whole word. Every vertex $x$ lies in the interval in (3), using $T(x)+1\le(3/2)(x+1)$ and $T(x)\ge x/2$.

Give root $c$ raw value $\mu(c\bmod M)^{1/p}$. Extend to each child by
$$
                 F(x)=\frac{(3^e/2)^s}{\lambda} F(Tx).
$$
If $g$ is any test modulo $m$, the raw sum on the level of depth $j\le N$ is
$$
   \sum_{x\ {\rm at\ depth}\ j}|F(x)|^p g(x)
     =r^{-pj}\sum_c\mu(c\bmod M)K^j g(y_c)=\int g\,d\mu .          \tag{4}
$$
Indeed $K^j g$ needs only the residue modulo $m3^j$, as each inverse step uses at most one extra trit of precision. Thus **each** level alone has norm one and the prescribed modular law.

Multiply the values on level $j$ by $w_j=\sin(\pi j/N)$ and extend by zero elsewhere. The root and the last level now vanish. Every row reading a nonzero site is among the recorded children, so no other error occurs. The ratio of residual to norm is exactly
$$
         r \left(\frac{\sum_{j=1}^N|w_j-w_{j-1}|^p}
                         {\sum_{j=0}^N |w_j|^p}\right)^{1/p}.
$$
This proves (3) after normalization, including the exact value at two by the sine recurrence. Equation (4) also proves exact matching after normalization. Taking increasing moduli eventually divisible by every fixed integer proves sufficiency. The construction works above arbitrary fixed cutoffs.

## 2. Binary digits are forced by the odd-prime law

Take a probability satisfying (2) on the odd-prime coordinates alone. There is a **unique** extension satisfying (2) on the full space. For a finite test $g$ using at most $j$ binary digits, the integral must be $r^{-pj}\int K^j g\,d\mu_{\rm odd}$. This is defined because the $j$ inversions make the output binary residue independent of the terminal binary coordinate. For a word with $q$ ones and affine offset $C$, it is $-C 3^{-q}\bmod2^j$. The formula is consistent on increasing $j$ by the assumed eigenmeasure equation. It yields consistent probability laws on finite residue rings, hence the required probability, with (2) by construction.

The same proof applies from the trits alone to the joint binary and ternary space. One can always lift a trit solution to the full space by first adjoining independent Haar coordinates at primes other than two and three. Both inverse branches preserve Haar there and the legality condition uses only trits. In particular for $ps>1$ the set of positive parameters $r$ admitting probability solutions of (2) even just on the trits is exactly
$$
                              \{a\}\cup[\beta,b],
$$
with $\beta$ as in [ANNULUS](ANNULUS.md). This follows by (3) in one direction and by taking a weakly convergent subsequence of approximate vector profiles in the other.

## 3. A fully independent finite law at the Hilbert parameter

On the odd-prime coordinates take Haar probability. It satisfies (2) at
$$
                  r^p=a^p+b^p/3,\qquad
                  \theta=\frac{b^p/3}{a^p+b^p/3}.
$$
Indeed the first inverse is Haar preserving, and the second is Haar preserving after conditioning the input on the allowed trit class of mass $1/3$. Therefore in the binary extension, the successive inverse branch choices have independent probabilities $1-\theta,\theta$ and the odd-prime coordinates after any prescribed choices still have Haar law. Each inverse word fixes the corresponding forward shortcut parities in reverse order. Thus the binary **shortcut parity tape** has independent bits of mean $\theta$ and is independent of the odd-prime coordinates. These bits are generally different from the ordinary base-two digits.

For $s=1,p=2$ this gives $r=1$ and $\theta=3/4$. Use $m=6^N$ and $\lambda=1$. The nonnegative finite vector in (3) is supported in $[24^N,5\cdot72^N]$. Under its squared masses every length-$N$ forward word with $q$ ones has probability $(3/4)^q(1/4)^{N-q}$, independently of **every** initial residue modulo $3^N$, which has uniform probability. Parity prefixes are determined by the binary residue modulo $2^N$, so these assertions are exact. This gives simultaneously a small residual, a highly biased parity process up to the indicated depth, and complete trit uniformity there. It makes no assertion about infinite frequencies from one positive launch.

## 4. The distinguishing atom

Suppose $ps>1$ and $r=1$. An ordinary positive escape exists if and only if some probability in (2) has an atom at a **positive integer in its binary projection alone**.

For necessity take an exact ordinary eigenvector from [WEYL §1](WEYL.md) and normalize its $p$-th powers. For sufficiency denote the binary projected mass at an ordinary integer $n$ by $h(n)$. Equation (2) gives
$$
                    h(n)\le (3^{n\bmod2}/2)^{ps}\,h(Tn).
$$
Indeed precisely one inverse branch can have binary output $n$, and its input must have binary coordinate $Tn$. The extra trit condition can only reduce the available mass. A positive atom propagates forward. It cannot enter a positive ordinary cycle, by the strictly subunit product of homogeneous multipliers around that cycle. This proves the equivalence.

In terms of a trit eigenprobability $\nu$, the binary cylinder mass of the first $j$ parities of $n$ is exactly
$$
      (3^{Q_j(n)}/2^j)^{ps}
             \nu\{y:y\equiv T^j n\bmod 3^{Q_j(n)}\},
$$
where $Q_j(n)$ counts odd departures. The allowed terminal class follows by peeling the prescribed inverse word. The limit is $h(n)$ by the binary parity dictionary. This is a boundary requirement on **one coherent ordinary tape**. The preceding finite constructions show why obtaining compact stationary laws, even together with ordinary approximations to every fixed precision, does not settle it.

[profiles.py](profiles.py) checks (4) in §3's example for $N=2,3,4$ with integer masses after clearing denominators. At $N=4$ the five raw levels contain 1,012,176 distinct positive sites. The script checks every joint parity-word and trit cell at each level. It does not test the limiting spectral statements.
