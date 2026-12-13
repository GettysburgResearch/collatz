# Exact largest trit cylinder and classification at its scale

**PROPOSED written theorem with a finite rational certificate.**
We work on $\mathbb Z_3$. The maximum, the classification and
the rational-address estimates use elementary arguments and
[check_maximum.py](check_maximum.py). Only the algebraic
strengthening in §6 uses the classical Subspace Theorem.
No hypothesis on positive trajectories is used.

## 1. Results

Read independent bits of mean p backwards, with
$0.49\le p<1$. As in [SPECTRUM §4](../harmonic/SPECTRUM.md),
the affine maps $F_b(x)=(3^b x+b)/2$ give a nested sequence
of ternary cylinders. Write $\mu_p$ for the law of their
intersection point. Equivalently use the series
$\sum_{j\ge1}3^{j-1}2^{-(G_1+\cdots+G_j)}$ with independent
$\Pr(G_i=g)=p(1-p)^{g-1}$. Define
$$
       f_k(y)=p^{-k}\mu_p(y+3^k\mathbb Z_3),\qquad z=1-p .
$$
Thus $f_0=1$. When $p=1/2$ this is $(2/3)^k W_k$ with the
geometric density $W_k$ of [INCREMENTS](../harmonic/INCREMENTS.md).
At $p=3/4$ it tests the law of the high-density limit of
[POLES](../harmonic/POLES.md).

**Theorem.** At every depth $k\ge1$ the unique largest cylinder
is the one containing $-1$. There is an absolute gap:
$$
  \boxed{\displaystyle
     y\not\equiv-1\pmod{3^k}\quad\Longrightarrow\quad
                     f_k(y)\le0.98 f_k(-1),\qquad
            1\le f_k(-1)\uparrow C(z)<1.6 .}                      \tag{1}
$$
The approach to $C(z)$ is exponentially fast uniformly in this
range. The one-dimensional limit at the largest cylinder also
determines **all** the limits:
$$
 \boxed{\displaystyle
 \lim_k f_k(y)=
 \begin{cases}
 C(z)\displaystyle\sum_{\substack{|v|=d\\F_v(-1)=y}}
                                     z^{d-q(v)}
       & y\in\mathbb Z[1/2],\ d=\min\{j\ge0:2^j y\in\mathbb Z\},\\
 0     & y\notin\mathbb Z[1/2].
 \end{cases}}                                                     \tag{2}
$$
Here the word v is in chronological order, $q(v)$ counts
ones and its affine map is the indicated composition **without**
parity restrictions. Thus the surviving sites are exactly the
unrestricted dyadic orbit of $-1$. These include positive fractions,
but the only surviving integer is $-1$. In particular every
other rational address gives exponential decay. For every
algebraic nonrational $y\in\mathbb Z_3$ the decay is faster
than every inverse power of k.

The word restriction underlying (1) is that there is a
unique negative ordinary trajectory from each negative
integer. Even if its basin is unknown, the weight from
large inverse inputs to $-1$ can be bounded at the required
precision. This theorem leaves open the much smaller scale
$\mu_{1/2}(y+3^k\mathbb Z_3)\asymp y/3^k$ moving with a
positive ordinary trajectory.

## 2. The signed inverse sum

In a k-gap word w there are k ones and $r(w)$ zeros, starting
with a one. The sum
$$
          f_k(y)=\sum_{\substack{w\ \text{k gaps}\\
                        y\in F_w(\mathbb Z_3)}} z^{r(w)}
$$
gives the recurrence
$$
 f_{k+1}(y)=\sum_{\substack{a\ge0\\2^{a+1}y\equiv1\bmod3}}
                z^a f_k((2^{a+1}y-1)/3).                          \tag{3}
$$
In particular $f_1(0),f_1(1),f_1(2)$ are respectively
$0,z/(1-z^2),1/(1-z^2)$.

Use the signed shortcut $T(2u)=u,\ T(2u+1)=3u+2$.
Write $\mathcal N$ for the negative odd integers x
reaching $-1$, including $-1$. Let $j(x),r(x)$ count
the odd and even departures through first arrival. Then
$$
   c_k:=f_k(-1)=
            \sum_{\substack{x\in\mathcal N\\ j(x)\le k}} z^{r(x)} .
                                                                    \tag{4}
$$
Indeed each legal inverse uses genuine negative odd parents
$(2^{a+1}y-1)/3$. Each negative odd start gives at most
one path to the target in k gaps. At $-1$ the loop is a
single one, so every earlier arrival can be padded.

More generally suppose $y=-1+3^s v$ for a ternary unit v and
$s<k$. The last s gaps have the same legality as at $-1$.
Removing them gives
$$
           f_k(y)=\sum_{\substack{x\in\mathcal N\\j(x)\le s}}
                     z^{r(x)} f_{k-s}(x+2^{s+r(x)}v).             \tag{5}
$$
The perturbation of the inverse input uses all the s odd
departures, including any padding.

## 3. A finite certificate for the tail

Put $z_0=51/100$, $\lambda=-\log_2 z_0$, $R=32$, $M=27$.
We claim
$$
 \sum_{\substack{x\in\mathcal N\\r(x)>R}}z_0^{r(x)}
 \le E:=2^{M-1}z_0^{R+1}+
          z_0 \frac{[z_0(1+17/25)]^{M-1}}{1-z_0(1+17/25)} .       \tag{6}
$$
The first term covers $|x|<2^M$. On $2^m\le|x|<2^{m+1}$
with $m\ge M$, the first m shortcut steps finish no later
than arrival, because magnitude never decreases faster than
a factor two per step before arrival. With h odd inputs in
these steps,
$$
               2^{r(x)}\ge |x|(3/2)^h\,(2/3).
$$
In fact each odd step before arrival multiplies magnitude by
$(3/2)(1-1/(3|T^i x|))$. On the first m steps the product
of the corrections is at least $2/3$ since
$|T^i x|\ge2^{m-i}$. Later odd steps cannot decrease magnitude.
The parity bijection on this full period of signed inputs
shows that summing $z_0^{r(x)}$ over odd starts costs at most
$$
    z_0^m(3/2)^\lambda (2/3)^\lambda
             (1+(2/3)^\lambda)^{m-1}.
$$
The prefactor $(2/3)^\lambda$ before the parentheses is for
the required initial odd step. Since $\lambda\ge24/25$ and
$(2/3)^{24/25}<17/25$, summation proves (6).

Let $w_i$ be the sum of $z_0^{r(x)}$ for $x\in\mathcal N$
with $r(x)\le R$ and $x-(-1)^{r(x)}\equiv i\bmod3$.
Set
$$
       l_1=\frac{z_0}{1-z_0^2},\qquad
       l_2=\frac{z_0+z_0^5 l_1}{1-z_0^6}.
$$
The three rational comparisons needed are
$$
 \begin{split}
 w_0+w_1+w_2+E &<1.583355,\\
 z_0 w_1+w_2+E &<0.931243,\\
 l_2 w_1+w_2+E &<0.967638.                                        \tag{7}
 \end{split}
$$
[Exact certificate](check_maximum.py) enumerates 216,477
vertices from $-1$, adding children $(2^g x-1)/3$ when
integral and $r+g-1\le R$, skipping the self-loop.
This is exhaustive and terminates. A run of zero-cost
children has $g=1$ and strictly decreasing magnitude away
from $-1$. Each child has a unique parent in the tree by
forward determinism, and a reverse path with no loop
cannot revisit a vertex. There is no depth cutoff on odd
departures. The comparison uses rational arithmetic with
the displayed values rounded **up** to millionths.

## 4. Proof of the gap

Induct on k. The depth-zero maximum is one. At all smaller
depths the bound is $c_k$ by induction and monotonicity
in (4). For input residue one a row with depth at least one
and at most k is at most $l_1 c_k$ by (3). At depth at
least two this improves to $l_2 c_k$. Indeed the allowed
a in (3) are odd, and increasing a by two sends the parent
u to $4u+1$, cycling the residues by one. The bounds in
residues $2,0,1$ are $1,0,l_1$ times $c_k$. The largest
weighted sum over a cyclic choice of starting residue
uses this order since
$1+z_0^4 l_1\ge\max(l_1+z_0^2,z_0^2 l_1+z_0^4)$.
One may first increase z to $z_0$ in the weights.
This proves the improvement, including the case of depth k
in residue one since only smaller depths were used.

In (5), if $2^s v\equiv1\bmod3$ the $x=-1$ term vanishes.
When $s\ge1$ the remaining terms cost at most
$(C(z)-1)c_k<0.59c_k$ by (7). For $s=0$ the sum is zero.
Otherwise $2^s v\equiv-1\bmod3$. When $k-s=1$ divide
by $c_k\ge1/(1-z^2)$ and apply the exact first row and
the second bound in (7). When $k-s\ge2$ use the bounds
$0,l_2,1$ times $c_k$ according to residue $0,1,2$ and the
third bound in (7). If $s=0$ in this last case only the
residue-one estimate is needed. This proves (1) by induction.

## 5. The limit sites

By the strict margins in the rational bounds in §3 and in
the elementary comparisons, the proof of (1) holds with
$z_0$ increased slightly to a fixed $z_1>z_0$. We use
$\theta=z_0/z_1<1$. Consequently, uniformly in y and k,
the contribution from words with at least R' zeros is at
most $1.6\theta^{R'}$. The same holds in (4) without any
restriction on $j(x)$. Every odd step before first reaching
$-1$ has initial magnitude at least three, hence multiplier
at least $4/3$. Thus $r(x)\ge j(x)\log_2(4/3)$ and the
approach to $C(z)$ in (4) is exponentially fast.

If $\limsup f_k(y)>0$, some sequence of increasing k
has legal words with boundedly many zeros. Taking
successive subsequences on each fixed number of last
gaps gives a legal infinite backwards path with finitely
many zeros. The all-ones tail has limiting trit address
$-1$, since $F_1(x)+1=(3/2)(x+1)$. Therefore y is
$F_v(-1)$ for a finite word v. After discarding initial
ones either v is empty or it starts with a zero. That zero
gives $-1/2$ and each later unrestricted bit doubles the
reduced denominator.

Now let y be dyadic of reduced denominator $2^d$, including
$d=0$. For $k>d$ remove the last d raw bits in each word.
The prefix still begins with a one, and its grade is positive.
Thus exactly
$$
   f_k(y)=\sum_{\substack{|v|=d\\y\in F_v(\mathbb Z_3)}}
                 z^{d-q(v)} f_{k-q(v)}(I_v y).
$$
All the inverse inputs in this formula are signed integers
by the affine equation and legality. Only inverse input
$-1$ can have a nonzero limiting value, which proves (2).

## 6. Rates at arithmetic addresses

For rational $y=m/q$ in lowest terms with positive odd q
prime to three, other than $-1$, a legal k-gap path lifts to
a path on integer numerators under the shortcut
$u\mapsto(3u+q)/2$ on odds, $u\mapsto u/2$ on evens.
The last state need not be odd. This follows by exact
inversion of the affine maps since all denominators of
the inverse steps divide q. No state can equal $-q$,
which would continue at $-q$. At odd steps $|u+q|$
is multiplied by $3/2$. At even steps the ratio is
$|u+2q|/(2|u+q|)\ge1/(2q+2)$ since the numerator is
a nonzero integer. Hence a word with r zeros has
$$
                (3/2)^k\le |m+q|(2q+2)^r .
$$
This gives exponential decay by the uniform bound in §5.
For even denominators remove the number of raw bits equal
to the two-adic order of the denominator as in §5. This
gives a finite list of odd denominators and the same claim
of exponential convergence to (2).

Finally suppose y is algebraic and nonrational. If a
k-gap word with r zeros is legal, put
$a_1\le\cdots\le a_r<k$ equal to the numbers of ones to
the right of those zeros, listing zeros from right to left.
The shifted coordinate $x+1$ changes to $(x+1)/2+1/2$ or
$3(x+1)/2$ according to the bit. Applying the word to $-1$
therefore gives
$$
       y+1\equiv\sum_{j=1}^r 2^{-j}(3/2)^{a_j}\pmod{3^k}.
$$
Take $a_{r+1}=k$. The sum through i, $1\le i\le r$, has
denominator $Q=2^{i+a_i}$ and numerator $P\le2^i3^{a_i}$.
The numerator is odd since the last term has an odd numerator
and all earlier ones have smaller dyadic denominator. Also
$|P-(y+1)Q|_3\le3^{-a_{i+1}}$.
For each $\epsilon>0$ the classical Subspace Theorem over
$\mathbb Q$ with algebraic local coefficients gives
$$
                    a_{i+1}\le(1+\epsilon)a_i+O_{y,\epsilon}(i+1).
$$
Indeed take forms $P,Q$ at infinity and two, and
$P-(y+1)Q,Q$ at three. The product of their absolute values
is at most $P 3^{-a_{i+1}}$. A product below
$\max(P,Q)^{-\epsilon}$ is possible only on finitely many
rational lines. Since the pairs are primitive and positive
and $y+1$ is irrational, each line contributes at most one
pair with bounded valuation in the displayed approximation.
Otherwise take logarithms and use $\max(P,Q)\le2^i3^{a_i}$.
The starting $a_1$ is bounded by $v_3(y+1)$, also bounding
k if $r=0$. Iterating the inequality gives
$k\ll_{y,\epsilon}(1+\epsilon)^r$. As $\epsilon$ is arbitrary
this forces the minimum possible $r/\log k$ to tend to
infinity. Apply the uniform geometric tail in §5.
No effective constants from the Subspace Theorem are claimed.
