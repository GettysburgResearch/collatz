# Separation at the minimum and after deleting several climbs

**Proposed written results using the external curve-period theorem**
cited in [NEAR](NEAR.md). We use its integer-vector version, not
just the irrationality exponent. We have not rebuilt that project.

Take a primitive positive odd cycle with
$2^{a_i}x_{i+1}=3x_i+1$. Put
$$
 s=\min_i x_i,\quad p=\text{odd period},\quad A=\sum_i a_i,
 \quad \delta=A\ln2-p\ln3=\sum_i\ln(1+1/(3x_i)),
 \quad R=1/\delta .
$$
Write $\gamma=\log_2 3$, $g=\gamma-1$. All asymptotics below
concern growing primitive cycles. In particular $s\to\infty$
since a minimum determines its cycle.

## 1. Additive separation from the predicted minimum

Suppose $p=s^{b+o(1)}$ for a fixed b. For $b\ge1$ define
$$
 e(b)=\min\left(g,\ \inf_{d=1,2,\ldots}
       \frac{g(1+1/d+d(b-1))}{g+1+1/d}\right).
$$
Then
$$
      \boxed{\qquad s-R\ge s^{1-e(b)-o(1)} .\qquad}              \tag{1}
$$
For $b<1$ one has $R=o(s)$ directly from [CLOCK](CLOCK.md).
Thus if $p=s^{1+o(1)}$, the minimum exceeds $1/\delta$ by at
least $s^{1/\gamma-o(1)}$. Taking $d=1$ improves the elementary
exponent whenever $1\le b<\gamma$. The other d allow the
transition down to $e(1)=1-1/\gamma$.

This addresses the concentrated-correction question of
[Solomon 310](https://rstation.ai/problems/collatz/papers/310)
for actual full cycles. The elementary estimate there comes from
the first run and its reset. Here a near equality would require
both a long first run and an unusually good approximation to the
clock by a rational with a large power of two in its denominator.

## 2. A relative estimate away from the nearest returns

For this lemma $p,A$ need only be positive integers with
$\delta=A\ln2-p\ln3>0$, $R=1/\delta\to\infty$ and $p=R^{b+o(1)}$,
$1\le b<\infty$. Let $r(n)$ be n with all factors from a fixed
finite set of primes S removed. For every fixed integer $d\ge1$
and fixed C, uniformly for $1\le P,Q\le R^C$ integral,
$$
 \boxed{\quad
 \left|1-\frac{P}{Q\delta}\right|r(P)r(Q)^{1+1/d}
        \ \ge\ R^{-d(b-1)-o(1)} .\quad}                         \tag{2}
$$
No coprimality is needed. In the case $b=1$ one may replace
$1+1/d$ by one by taking d arbitrarily large.

Indeed suppose the inequality fails by a fixed power on some
sequence. In particular $P/Q\sim\delta$. Use the $2d+1$ integer
coordinates
$$
      Qp^{d-j}A^j\quad(0\le j\le d),\qquad
      Pp^{d-1-j}A^j\quad(0\le j<d).
$$
No fixed nontrivial rational linear relation recurs. A nonzero
rational homogeneous polynomial of degree k in $(p,A)$ has
absolute value asymptotic to a positive constant times $p^k$,
since $A/p\to\gamma$ and $\gamma$ is transcendental by
Gelfond–Schneider. With both blocks present a relation would
therefore require $P/Q\asymp p$.

Use coordinate forms at S. At infinity replace A by $\delta$
in each block, an invertible change over the indicated external
field. For $1\le j\le d$ change the first-block row to
$$
             p^{d-j}\delta^{j-1}(Q\delta-P)
$$
by subtracting a second-block row. These are independent forms.
The product over the tested places is bounded by
$$
  r(Q)^{d+1}r(P)^d\,
     (p\delta)^{d^2}\left|1-\frac{P}{Q\delta}\right|^d.
$$
Since $p\delta=R^{b-1+o(1)}$, failure by a fixed power in (2)
gives a negative fixed power of R. Heights are at most a fixed
power of R. The cited Subspace Theorem gives a recurring relation,
a contradiction. The use of **two adjacent homogeneous degrees**
avoids any moving-target assumption.

## 3. Proof at the minimum

Begin at $s$. Let $k=v_2(s+1)-1$. These first k odd departures
all have $a_i=1$, ending at $y=(3/2)^k(s+1)-1$ with $a_k\ge2$.
The correction product up to y is $(1+1/s)/(1+1/y)$.
From any odd state z, the next h corrections have product at
least $1+(1-(2/3)^h)/z$. Indeed the j-th departure is at most
$(3/2)^j(z+1)-1$ by induction and the comparison product
telescopes. Use $z=x_{k+1}\le(3y+1)/4$ and $h=p-k-1$, and
include the correction from y. This gives
$$
 s(e^\delta-1)\ge 1+\frac{2-4(2/3)^h}{3}(2/3)^k.
$$
For $b\ge1$, $h\to\infty$ since $k\le\log_2(s+1)$.
Taking logarithms of this lower bound on $e^\delta$ yields
$s\delta-1\gg (2/3)^k$ since $1/s=o((2/3)^k)$.

It suffices to consider $R\sim s$, since otherwise the elementary
estimate already implies the claim on subsequences avoiding that
limit. Pass to a subsequence with $k/\log_2 s\to t\in[0,1]$.
Apply (2) with $P=1,Q=s+1$, $2\in S$. Here $r(Q)\le s^{1-t+o(1)}$.
Since $1/s=o(s\delta-1)$, the relative error is comparable to
$s\delta-1$. The two estimates give
$$
   s\delta-1\ge
     s^{-\min(gt,\ d(b-1)+(1+1/d)(1-t))-o(1)} .
$$
Maximize the minimum over $0\le t\le1$ and then optimize d.
Since $s-R=R(s\delta-1)$ this proves (1).

## 4. Deleting climbs with arbitrary starting integers

Now assume $R\to\infty$, $p=R^{1+o(1)}$, equivalently the
harmonic mean is $p^{2+o(1)}$. Fix a positive integer k. Remove
at most k disjoint stretches of odd departures with $a_i=1$,
merging adjacent stretches first. Let W be the sum of $1/x_i$
over the remaining odd departures. Define positive constants by
$$
 L_1=1,\qquad
 L_j=(3+2\gamma/g)L_{j-1}+2\quad(j>1),\qquad
 \beta_j=\frac{g L_j}{g+L_j}<g.
$$
Then
$$
            \boxed{\qquad W\ge R^{-1-\beta_k-o(1)}.\qquad}        \tag{3}
$$
In particular $\beta_1=1-1/\gamma$. Merely following the first
climb from a state of order R to its maximum possible height
would give exponent g in place of $\beta_1$. The exponent gain
in (3) decreases with k. The stronger estimate of
[RECIPROCALS](RECIPROCALS.md) applies to sufficiently smooth
starts. Here there is no such restriction.

More generally each stretch may be any number of whole copies
of an increasing valuation word with **sum of letters in one
copy** $o(\log R)$. The words can vary with R. In this version
require at least one undeleted departure between stretches,
including cyclically. Increasing means $3^q>2^a$ for q letters
of sum a. The proof does not bound the intervening heights
or the duration of the remaining excursion.

### Proof of (3)

Suppose on a subsequence $W\le R^{-1-e}$ for some
$\beta_k<e<g$. Put $D=1-e/g$ and $B_j=L_jD$, so
$B_j\le B_k<e$. There is at least one removed stretch since
$\delta\le W/3$ otherwise. Fix their number m by passing to a
subsequence, and order them by increasing starting value $z_i$.
Write $y_i$ for the endpoint of stretch i, hence an undeleted
state with $y_i\ge R^{1+e}$. Every state is $\gg R$ since its
single correction is at most $\delta$.

For one copy, write the affine map as
$$
       \lambda(x+c)-c,\qquad
       \lambda=3^q/2^a,\qquad c=C/(3^q-2^a)>0
$$
where C is the integer translation numerator. The numerator and
denominator of c are $R^{o(1)}$ by composition and the denominator
is odd. For r copies with total halving count $K=ar$,
$$
   y+c=\lambda^r(z+c),\quad
   v_2(z+c)\ge K,\qquad \lambda^r\le 2^{gK}.
$$
Here q and a are local to the word. Taking logs of its full
clock contribution gives
$$
  \ln(1+c/z)-\ln(1+c/y)
      =\frac{c}{z+c}+O(R^{-2+o(1)}+R^{-1-e+o(1)}).
$$
Thus the positive terms $c_i/(z_i+c_i)$ sum to $\delta$ up to
$O(R^{-1-e+o(1)})$. In particular $z_1=R^{1+o(1)}$.

Pass to a subsequence on which
$\log_R z_i\to 1+h_i$, allowing infinity, with $h_1=0$.
For finite $h_i$ fix limits $t_i=\lim K_i/\log_2 R$.
These exist after further passage since $2^{K_i}$ divides
the numerator of $z_i+c_i$. By the endpoint lower bound,
$$
        u_i=1+h_i-t_i\ge0,\qquad
        u_i\le D+(\gamma/g)h_i .                                  \tag{4}
$$
For finite $h_i$ write the i-th term as $P_i/(2^{K_i}Q_i)$ with positive
$P_i=R^{o(1)}$ and $Q_i=R^{u_i+o(1)}$ by the preceding divisibility.

We claim that the relative error of the first j terms is at least
$R^{-B_j-o(1)}$. Start with $j=1$. By (2) with $S=\{2\}$ and
$b=1$ the relative error is at least $R^{-u_1-o(1)}$, proving
the claim. The cost here is the exponent of the product of
the odd parts of our numerator and denominator.

Inductively suppose this cost for the first $j-1$ terms was
at most $B_{j-1}+o(1)$. Since $B_{j-1}<e$, the still missing
terms must supply at least $R^{-1-B_{j-1}-o(1)}$, so
$h_j\le B_{j-1}$ by the ordering. Use common denominator
$$
           2^{\max_{i\le j}K_i}\prod_{i\le j} Q_i .
$$
With $U_j=\sum_{i\le j}u_i$, the odd part of this denominator
has exponent at most $U_j+o(1)$, and its numerator has exponent
at most $U_j+B_{j-1}+o(1)$ since $\max_{i\le j}t_i\le 1+B_{j-1}$
and the partial sum is $O(1/R)$. We maintain $U_j\le B_j$
as well. Indeed (4) gives
$$
   2U_j+B_{j-1}
      \le (3+2\gamma/g)B_{j-1}+2D=B_j
$$
using $U_{j-1}\le B_{j-1}$. All required heights are polynomial
in R. Apply (2) to this fraction to complete the induction.
At $j=m$ the approximation from the clock is more accurate than
the claim permits. This proves (3).
