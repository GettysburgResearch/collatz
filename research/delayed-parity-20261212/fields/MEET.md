# Meeting in odd time and the cost of a quadratic coincidence

**PROPOSED written results.** As in [SYMBOLS](SYMBOLS.md),
$X,X'$ are independent uniform integers in $[N,2N)$,
$N=2^L$, and $z_j$ is the j-th odd state starting at index
zero of the positive shortcut trajectory. Let
$$
       F=\inf\{j\ge0:z_j(X)=z_j(X')\},\qquad
       b_f(N)=N\Pr(F\le f).
$$
We allow $F=\infty$. This is equality at equal **odd**
indices. The two shortcut dates need not agree by definition.

## 1. An early meeting asymptotic

Write $p_*=1-1/\sqrt 2$, $\Lambda=(6p_*^2)^{-1}
=(3+2\sqrt2)/3=1.942809\ldots$, and use the ternary
density $D_{p_*}$ of [TILTED](../trits/TILTED.md).
For $f\to\infty$, $f\le L/10$, we obtain
$$
     \boxed{\displaystyle
      b_f(N)\sim \frac{\|D_{p_*}\|_2^2}{4p_*\sqrt{\pi(1-p_*)}}
                             \frac{\Lambda^f}{\sqrt f}.}          \tag{1}
$$
The unconditioned inputs in this claim are whole octaves.
The analytic inputs are TILTED (1) and [BRIDGE (1)](../trits/BRIDGE.md),
including the stated dependencies there on PR 231. There is
also an elementary exact expression for the limit at fixed f.
Write $R_{t,f}$ for the density of the trits of a uniform
length-t binary word with f ones in BRIDGE. For $f=0$ take
$R_{t,0}=1$. With $b_{-1}=0$, set
$$
       b_f=\frac1{2\cdot3^f}\sum_{t\ge f}2^{-t}
                        \binom tf^2\|R_{t,f}\|_2^2 .               \tag{2}
$$
For instance $b_0=1$ and $b_1=5/3$. Uniformly for
$0\le f\le L/10$,
$$
                    b_f(N)=b_f+O(2^{-0.004 L}).                 \tag{3}
$$
In particular
$$
           K=\sum_{f\ge0}2^{-f}(b_f-b_{f-1})
                     =\tfrac12\sum_{f\ge0}2^{-f}b_f<\infty .     \tag{4}
$$

To prove (3), classify starts by the shortcut date t of
$z_f$ and the word of length t before it. For any such word
with f ones, impose the additional parity one at t. This
selects one input class modulo $2^{t+1}$. Its output is
one odd class modulo $2\cdot3^f$, with its ternary part the
residue represented by that word. On the octave its range
is the intersection of this class with
$$
            [3^f 2^{-t}N,2\cdot3^f 2^{-t}N)+\beta ,
$$
where $0\le\beta\le(3/2)^f-1$ from the affine steps.
Before these small translations, intervals at different t
are disjoint. Thus each ordered pair of words contributes
$O(1)$ pairs of starts if the dates differ, and
$N/2^{t+1}+O(1)$ if the dates and residues agree.
Different residues cannot agree at the output.
The number of ordered pairs of words with matching
residues at a common t is exactly
$\binom tf^2\|R_{t,f}\|_2^2/3^f$. This gives the
main term in (2). For $f=1$ the two residue classes count
the two parities of the single odd position, giving
$\lceil t/2\rceil^2+\lfloor t/2\rfloor^2$ matches.

The product identity
$$
  2^t z_f= 3^f X\prod_{i<f}(1+1/(3z_i))\le 4^f X
$$
gives $t\le T=L+2f+1$. The cumulative number of words
is $\binom{T+1}{f+1}$. By the binary entropy estimate,
$$
      \binom{T+1}{f+1}^2/N
          \le 2^{(2.4H_2(1/12)-1)L+O(\log L)}
          \ll 2^{-0.004L},
$$
since $2.4H_2(1/12)<0.994$. The tail in (2) after T
is at most $\tfrac12\sum_{t>T}2^{-t}\binom tf^2$
by counting all pairs of words. Consecutive terms have
ratio at most $0.65$ here for large L, so this tail
also fits the bound. This proves (3).

## 2. Why the tilt is $1-1/\sqrt2$

Let $p=p_*$ and
$U_p(t)=\binom tf p^{f+1}(1-p)^{t-f}$, the law of the
number of trials before the $(f+1)$-st success. Since
$(1-p)^2=1/2$, (2) becomes
$$
       b_f=\frac{\Lambda^f}{2p^2}
                    \sum_{t\ge f}U_p(t)^2\|R_{t,f}\|_2^2 .         \tag{5}
$$
For any bias v in $(0,1)$,
$\sum_t U_v(t)R_{t,f}=W_{v,f}$ in the notation of TILTED.
Indeed read a Bernoulli-v string from the output inwards.
Conditional on t trials before the $(f+1)$-st success the
t trial word is uniform of grade f. The first f successes
already fix the f trits, and any further zeros at the
inner end have no effect. As all the functions are
nonnegative,
$$
         \sum_t U_v(t)^2\|R_{t,f}\|_2^2\le\|W_{v,f}\|_2^2.
$$
This is bounded for fixed $0<v<1/2$ by TILTED.
Consequently in (5) any fixed deviation of $f/t$ from
p has exponentially small total contribution in the sum.
For example on $f/t\ge p+\epsilon$ compare $U_p(t)$
with $U_v(t)$ for $p<v<p+\epsilon$, $v<1/2$,
and on the other side take $p-\epsilon<v<p$.
The ratio decays exponentially in f by the binomial
likelihood ratio, with $\epsilon$ taken small and fixed.

In the central neighborhood of p, [BRIDGE (1)](../trits/BRIDGE.md)
gives $\|R_{t,f}-D_{f/t}\|_2=O(1/t)$ uniformly.
Using strong continuity from TILTED and shrinking that
neighborhood after taking the limit, the sum in (5)
is asymptotic to $\|D_p\|_2^2\sum_t U_p(t)^2$. Finally
$$
      \sum_t U_p(t)^2\sim\frac{p}{2\sqrt{\pi(1-p)f}}.
$$
For example by Parseval integrate
$|p/(1-(1-p)e^{iu})|^{2(f+1)}$ over $[-\pi,\pi]$
with normalized length. At zero the squared modulus
is $1-(1-p)u^2/p^2+O(u^4)$, and away from zero it is
strictly below one. This proves (1) and (4).

## 3. How low square rank detects genuine early meetings

For $d\to\infty$, $d\le L$, put
$R=\lfloor\min(d/3,\log_2 L)\rfloor$. Use
$\mathcal G$ of [RANK §1](RANK.md) with
$D=\lfloor\sqrt R\rfloor$ and fixed $A=2$. It has
density tending to one. For every $x,x'\in\mathcal G$
and large L, let $r=r_d(x,x')$ be the squareclass rank
of the d products $z_j(x)z_j(x')$. Then
$$
            \boxed{\min(r,F)\le R\quad\Longrightarrow\quad
                                  r=F.}                          \tag{6}
$$
Here F denotes the same first meeting for these fixed
inputs.

If $F\le R$ then $r\le F$ by all subsequent equalities.
Suppose $r\le R$. Restrict to the first $u=2r+2\le d$
indices, so the subspace of square masks there has
dimension at least $r+2>u/2$. Some mask contains two
consecutive indices. Otherwise the projection of the
subspace to each coordinate pair $(0,1),(2,3),\ldots$
would have dimension at most one, giving the opposite
inequality. By [RANK (5)](RANK.md) the ratios at these
two dates are equal to the same odd rational $a$.
The matching in that proof also gives equal valuation
gaps between these dates on the two paths, since
$t_i-t_i'$ is constant on the mask. The two recursions
therefore give $3az_i+1=a(3z_i+1)$, forcing $a=1$.
A meeting occurs within those u dates. If there were
any nonempty square mask before the first meeting,
adjoining that meeting index would still be a square
mask. Again RANK (5) would force equality already on
the earlier mask. Thus the first F product classes
are independent and all later ones are zero, proving (6).

## 4. A coincidence formula including the critical output

For this section use a random completely multiplicative
sign $\chi$, with independent uniform signs at each prime.
Equivalently, at fixed L average the Legendre symbol over
primes up to Z and send Z to infinity **first**, by quadratic
reciprocity, the Chinese remainder theorem and the prime
number theorem in fixed arithmetic progressions. Every
finite set of odd prime signs is uniform conditional on
each odd class modulo eight, and $\chi(2)$ is fair as well.
This order of limits avoids a claim of exact constants
for the finite prime range of [RANK](RANK.md).

Write $H(x)=(\chi(z_i(x)))_{0\le i<d}$, with the **same**
$\chi$ on both inputs. In all the following probabilities
use the original uniform inputs and include the event
$G=\{X,X'\in\mathcal G\}$ explicitly. Then
$$
 \boxed{\Pr(G, H(X)=H(X'))=
            2^{-d}\Pr(G)+\frac{K+o(1)}N .}                       \tag{7}
$$
Moreover for any date $n\to\infty$, put
$E_n=\{T^n X=T^n X'\}$. Then
$$
 \boxed{\Pr(G,E_n,H(X)=H(X'))=
            2^{-d}\Pr(G,E_n)+\frac{K+o(1)}N .}                   \tag{8}
$$
The term K is the same. The full strength of the
$1/N$ error here is only claimed with the indicated
density-one restriction. The square-mask estimates are
used after discarding exceptional paths.

To prove the formulae, for fixed $x,x'$ the chance of
matching is exactly $2^{-r}$ by independence of the prime
signs and linear algebra over $\mathbb F_2$. Subtract
$2^{-d}$ and sum over the good pairs, optionally restricted
to $E_n$. In the normalization $1/N$ for this sum, the
contribution with $r>R$ is
$O_A(2^{C_0D-0.1R})=o(1)$ by [RANK (2)](RANK.md),
since pairs of full rank contribute zero. On the
remaining pairs use (6). The contribution of each
$f=F\le R$ is bounded by $2^{-f}b_f(N)$, with uniformly
summable tails by (1)–(4).

For fixed f the good pairs with $F=f$ have count
$(b_f-b_{f-1}+o(1))N$. To justify discarding exceptional
inputs in this assertion, if the two dates t and t' of
$z_f$ lead to a meeting, the product identity of §1
bounds $|t-t'|\le1+f\log_2(4/3)$. For each input with
date t the number of partners is at most $O_f((1+t)^f)$,
by counting words and using injectivity on each word.
Under a uniform input, the mass with date t is at most
$\binom tf (2^{-t-1}+1/N)$ with $t\le L+2f+1$.
Hence the partner counts have uniformly small tails
as $t\to\infty$ and then $L\to\infty$, by summation.
For bounded t the $o(N)$ deleted inputs cost $o(N)$
pairs, using symmetry as well. This proves the assertion.

Also the pairs with $F=f$ and unequal shortcut dates
of that odd state cost $o(N)$ for fixed f. This follows
from the disjoint intervals and the word bound in §1,
or by first bounding t and t' and using $O(1)$ per
ordered word pair. The remaining bounded dates are
eventually below n and therefore imply $E_n$. Thus
the fixed-f contribution tends to $2^{-f}(b_f-b_{f-1})$
with or without $E_n$. Summation proves (7)–(8).

## 5. Relation to the unresolved meeting bound

At $n=\lfloor L/(1-\tfrac12\log_2 3)\rfloor$ the
[critical meeting proposal](../trace/MEET.md) gives
$\Pr(E_n)\to M\le1/8$, with equality precisely under
positive Collatz. For octaves this follows from (2)
there by subtracting the initial intervals through
$2N-1$ and $N-1$, since both normal arguments tend to
zero and the limiting atom profile is the same.
For $d=L-h$ with h fixed and nonnegative, (7)–(8) give
$$
    \Pr(E_n\mid G,H(X)=H(X'))
               \longrightarrow\frac{2^h M+K}{2^h+K} .
$$
The probability here averages over the random character
before conditioning. This expresses the effect of the
arithmetic selection in terms of a short-distance
constant and the original unknown M. It does not prove
the required lower bound on M.
