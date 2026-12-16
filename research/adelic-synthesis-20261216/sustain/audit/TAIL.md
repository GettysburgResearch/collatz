# An integer tail estimate for the maximum incoming gain

**PROPOSED.** This transfers the ternary Haar tail in
[Inverse](../dual/INVERSE.md) to the first X positive integers over
a range of growing thresholds. The main finite estimate uses the
elementary translated counting argument of
[Critical](../renewal/CRITICAL.md). A separate variant uses
[Window](../renewal/WINDOW.md) and its Diophantine input.
[Cutoff](CUTOFF.md) gives the joint limiting law with past trits
and future parity bits. The estimate leaves the pointwise extreme
at threshold comparable to X open.

## 1. Statement

Let $T(y)=(3^u y+u)/2$ with $u=y\bmod 2$ on positive integers.
For a word w of n departures and q ones let
$g_w=3^q/2^n$ and $F_w(y)=(3^q y+B_w)/2^n$ using the indicated
affine branches. Write
$$
 E_w=\{z\in\mathbb Z_3:2^n z\equiv B_w\bmod 3^q\},\qquad
 D(z)=\sup_{w:z\in E_w}g_w .
$$
Include the empty word. At a positive integer z these are exactly
the incoming paths of ordinary positive integers, by Inverse §1.
Let $\mu$ denote Haar probability on $\mathbb Z_3$ and put
$$
 \alpha=\log_3 2,\quad \theta=h_2(\alpha)\simeq0.949956,\quad
 L_X=1+\log X,\quad C=X/s .
$$
Here $h_2$ is binary entropy in bits. Uniformly in $X\ge2$ and
$1\le s\le X$,
$$
 \boxed{\displaystyle
 \left|\#\{1\le z\le X:D(z)>s\}-X\mu(D>s)\right|
 \ll \frac{X^\theta}{L_X^{3/2}}+C^\theta L_X^2 .}                 \tag{1}
$$
In particular
$$
 \#\{1\le z\le X:D(z)>s\}
 \ll X/s^2+X^\theta/L_X^{3/2}.                                    \tag{2}
$$
Indeed $\mu(D>s)\le s^{-2}$ by Inverse §2, and the second error
term in (1) is absorbed by the first one if
$s^\theta\ge L_X^{7/2}$, and by $O(X/s^2)$ otherwise.
For the constant $c>0$ of [Law (1)](../dual/LAW.md),
$$
 \#\{1\le z\le X:D(z)>s\}=(c+o(1))X/s^2
 \quad\text{when}\quad
 s\to\infty,\qquad s=o(X^{(1-\theta)/2} L_X^{3/4}).                \tag{3}
$$
The relative error from the second term of (1) is
$O(s^{2-\theta}X^{\theta-1} L_X^2)=o(1)$ in this range.

## 2. A finite collection of rays

Suppose a set S is the union of forward trajectories of at most J
positive launches. Then for any real interval I of length $Y\ge2$,
$$
                 \#(S\cap I)
       \ll Y^\theta/L_Y^{3/2}+J L_Y^2 .                           \tag{4}
$$
To obtain a partial injection on S, add the launches in order.
Follow each new trajectory until it first meets the earlier set or
repeats one of its new states, if either occurs. Retain just the
new distinct states and omit the outgoing edge at the last of them
in the finite case. This preserves a partial injection, loses at
most one departure per launch, and captures every state of S.

Here is the sharpening of [Critical §2](../renewal/CRITICAL.md)
used in (4). On intervals of length $2^k$ count only starts whose
first $k(k+1)/2$ partial steps are defined. The discarded starts
number at most $J k(k+1)/2$, by injectivity at each previous step.
In the first-crossing proof of Critical, the no-crossing starts
cost $O(F(k))$ where $F(k)=2^{\theta k}(1+k)^{-3/2}$. Each earlier
crossing at date $j\le k$ leaves at least $(k-1)k/2$ defined steps.
The image lies in one of at most five intervals of dyadic index
$$
       k'=k+1-\left\lfloor24+4\log_2(1+\min\{j,k-j\})\right\rfloor
                  \le k-1
$$
for k sufficiently large. Thus the same recursion, with these
survival requirements built into the smaller scales, has no
additional deletion cost. The contraction
$5\sum_{j=1}^k F(k')\le F(k)/2$ of Critical gives $O(F(k))$ by
induction. Small indices use the trivial interval count.
Adding back the initial discarded starts and rounding Y up proves
(4). This argument makes no injectivity assertion for the whole
predecessor population.

## 3. Split the inverse cylinders at the integer scale

Use the **strict** stopping line
$$
 {\cal W}=\{w:g_w>s,\ \text{all proper suffix gains are at most }s\}.
$$
Then $\{D>s\}=\bigcup_{w\in{\cal W}}E_w$ exactly, including
thresholds that equal a possible gain. For each such word,
$$
  s<g_w\le3s/2,\qquad g_{\text{prefix}}>1
       \text{ for every nonempty prefix}.
$$
The latter follows by division by the complementary suffix.
There is at most one length n at each q. At that length
the number of possible words is at most
$2^{\theta n}\le(3^q/s)^\theta$ by the binomial upper tail,
since $q>\alpha n$. Also
$$
                  \sum_{w\in{\cal W}}\mu(E_w)\le s^{-2}.
$$
Indeed $g_w^2\mu(E_w)=3^q/4^n$ is the stopped-word probability
under independent reverse bits of mean $3/4$.

Call a word shallow if $3^q\le X$. Their cylinders are nested
or disjoint, so the shallow union uses at most
$$
                 \sum_{3^q\le X}(3^q/s)^\theta\ll C^\theta
$$
disjoint cylinders. On each, ordinary counting differs from X
times Haar mass by at most one. For the complementary depths the
total Haar contribution is bounded by
$$
           X\sum_{3^q>X}3^{-q}(3^q/s)^\theta\ll C^\theta.
$$
Ordinary hits from these deep words require a different argument.

At a deep hit $1\le z\le X$ there is a positive launch $y\le C$
since $z\ge g_w y$. The word length satisfies
$$
                   n>\log_2 C-\log_2(3/2).
$$
Put $h=\max(0,\lfloor\log_2 C\rfloor-1)$. The first h bits of y
have gain above one if $h>0$. Thus there are at most $2^{\theta h}$
possible prefixes, each fixing y modulo $2^h$. Each residue has
$O(1)$ representatives in $[1,C]$ by the choice of h, also when
$h=0$. All deep hits therefore lie in the union of $O(C^\theta)$
forward trajectories. Apply (4) with $Y=X$. Combining both
parts of the split proves (1).

The same proof of (4) applies to the union of all rays from
$1\le y\le A$, giving the translated estimate
$$
 \#\{z\in I\cap\mathbb Z_{>0}: D(z)\ge z/A\}
                 \ll Y^\theta/L_Y^{3/2}+ A L_Y^2
                  \qquad(A\ge1).
$$
Here use a maximizing path at z to see $y\le A$.
For fixed A this still permits infinitely many exceptional points.

## 4. Uniformity for a prescribed binary future

For $k,d\ge0$, put $H=X/2^k\ge1$. Choose **any** residue j
modulo $2^k$, equivalently any k-bit shortcut future, and any
union B of trit cylinders of depth d. Then
$$
 \begin{aligned}
 &\left|\#\{1\le z\le X:z\equiv j\bmod 2^k,\ z\in B,\ D(z)>s\}
                      -H\mu(B\cap\{D>s\})\right|\\
 &\hspace{15mm}\ll 3^d/s^2+ X^\theta/L_X^{3/2}+C^\theta L_X^2 .
 \end{aligned}                                                    \tag{5}
$$
For the shallow/deep split now use $3^q\le H$. On the shallow
union, cylinders with $q<d$ need only be refined to depth d, using
at most $3^d\sum_w3^{-q}\le3^d/s^2$ cells. The rest use
$O((H/s)^\theta)$ cylinders. Apply the Chinese remainder theorem
to each disjoint cell with the given binary residue. The deep
Haar cost after multiplication by H is $O((H/s)^\theta)$.

At an ordinary deep hit, $n+k\ge h$ for the same h as in §3.
If $n\ge h$, the previous launch count applies. Otherwise fix n.
There are at most $2^{\theta n}$ prefix words w and each must
continue with the first $h-n$ bits of the prescribed binary future.
The concatenation fixes y modulo $2^h$. Summing the geometric bound
over $n<h$ again leaves $O(C^\theta)$ possible launches, so (4)
proves (5).

For example if $s\le X^\xi$, $2^k\le X^\lambda$ with
$2\xi+\lambda<1-\theta$ and $3^d=o(H)$, the error in (5)
is $o(H/s^2)$ uniformly in the **particular** future j and the
trit test B. This is stronger than a statement averaged over j.
The joint averaged result in [Cutoff](CUTOFF.md) permits many
more binary digits.

## 5. A version with a power saving

If one uses [Window (1), §4](../renewal/WINDOW.md) with
$\beta=\theta-2^{-39}$, then the right side of (4) may be replaced by
$O(Y^\beta+J L_Y)$. Indeed at most $29kJ$ vertices are lost
at the given linear clock and the others have distinct images.
Consequently (1) holds with error
$O(X^\beta+C^\theta L_X)$, and the last two terms of (5) may
be replaced by those terms too. This gives (3) for
$s=o(X^{(1-\beta)/2})$. The contribution from the candidate
launches is still negligible because
$(1-\beta)(2-\theta)/2<1-\theta$.
This variant depends on the effective separation theorem used in
Window. The elementary estimate (1) needs no such input.

## Limitation

At $s$ comparable to X the Haar prediction $X/s^2$ is below
one, but (1) leaves a growing error. A pointwise exclusion of
the extreme hits of [Inverse §4](../dual/INVERSE.md) is still
missing. None of the counts concerns a complete nontrivial cycle
denominator.
