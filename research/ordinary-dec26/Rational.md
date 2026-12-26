# Rational affine rigidity and independent sums on the Collatz boundary

**Explore · PROPOSED.** Use the positive shortcut $T(2x)=x$,
$T(2x+1)=3x+2$. This note uses §§1–5 of [Boundary](Boundary.md).
It concerns the probability law of a real and a ternary series,
with the same bits in both coordinates. It does not make a
typicality assumption on the path of any integer.

## 1. Statements

For $0<p<\log_3 2$ let $X=\Pi(V)$ have the law $\mu_p$ of
Boundary §1, for independent bits with one probability p.
We work in $\mathbb R\times\mathbb Q_3$, with rational constants
acting in both coordinates.

1. **All rational affine maps.** For nonzero $r\in\mathbb Q$ and
   $t\in\mathbb Q$, the law of $rX+t$ is mutually singular to
   $\mu_p$ unless $r=2^a3^b$ with integral a,b and
   $t\in\mathbb Z[1/6]$. In the latter case Boundary (2)
   gives the entire absolutely continuous part.
2. **Independent sums.** For any $k\ge2$, nonzero rational
   $r_1,\ldots,r_k$ and rational t, and independent copies $X_i$,
$$
      \boxed{\displaystyle
       \mathcal L\left(t+\sum_{i=1}^k r_i X_i\right)
                         \ \perp\ \mu_p.}                          \tag{1}
$$
   The signs of the coefficients are arbitrary. In particular this
   holds for $\mu_p*\mu_p$ and for the law of $X_1-X_2$.

The elementary source of randomness is a parity computation going
**backwards** through the shift. With fair bits it gives martingale
increments of constant nonsingular covariance in k dimensions.
The measure they preserve could be infinite, but it has mass at
most $O(R^{k-1})$ in balls of radius R. The last part of the proof
rules this out using a strictly subharmonic test.

## 2. A space with a finite choice of roots

Use the group
$$
 G=(\mathbb R\times\mathbb Q_3)/\Delta\mathbb Z[1/3].
$$
This is the group in Boundary §5, since every representative
can be adjusted by a diagonal element to be integral at three,
uniquely modulo $\Delta\mathbb Z$. Write $[x]$ for projection.
Multiplication by three is invertible. Multiplication by any
positive integer b prime to three is onto with kernel of size b
given by the classes of $j/b$, $0\le j<b$. In particular
$[1/2]$ is the unique nonzero point of order two.

Take the good set of codes in Boundary additionally requiring
limiting digit frequency p. This condition survives all prefix
operations. Let C be its projected image. It has a unique decoding,
and $3^g C$, $g\in\mathbb Z$, are pairwise disjoint. Write
$\mathcal A=\bigcup_g3^g C$. Every member U of this union has
a unique expression $3^g [Y]$, with Y the value of a good code.
If w is the first bit of this code and $Y'$ is the next tail, then
$$
                           2U=3^{g+w}[Y'] .
$$
Conversely **both** halves of every member $3^h[Y']$ lie in
$\mathcal A$. The two are $3^h[A_0 Y']$ and
$3^{h-1}[A_1 Y']$, using $A_j(x)=(3^j x+j)/2$. Their difference
is the point of order two. Thus membership in $\mathcal A$ is
unchanged by multiplication by two or by three.

Fix nonzero signed integers $a_1,\ldots,a_k$ and positive b, all
prime to six. Use independent input codes and independently use
counting measure on $K=(K_2,\ldots,K_k)\in\mathbb Z^{k-1}$,
setting $K_1=0$. For $k=1$ this means a single point.
Take U uniformly among the b roots of
$$
                    bU=\sum_{i=1}^k a_i 3^{K_i}[X_i] .             \tag{2}
$$
All sets and maps used here are measurable by the Borel
description in Boundary and the finite root formula above.

Shift the input sequences once. If $u_i$ are their first bits,
the transformation of the other data is
$$
                   K_i'=K_i+u_i-u_1,\qquad U'=3^{-u_1}2U.
$$
This preserves (2). For every fixed bit vector u the change of
K is a translation, and U maps bijectively between the root sets,
since doubling permutes the kernel for odd b. Hence this is a
measure-preserving shift. In the reverse direction, given the
entire new state (including the new sequences), the preceding u
are independent bits of bias p. This follows directly by first
choosing u, translating counting measure, and carrying uniform
measure on one root set onto the other.

Restrict the measure to $U\in\mathcal A$. The restriction is
invariant in both directions, so the same reverse rule applies.
On this restriction write $U=3^g[Y]$, $U'=3^{g'}[Y']$. We have
$$
                          g'=g+w-u_1,                             \tag{3}
$$
where w is the first output bit. The output code shifts as well.

## 3. The parity of the missing bit

Given the new state, the output digit w has the form
$$
                       w=f\oplus u_1\oplus\cdots\oplus u_k,         \tag{4}
$$
where f is a bit depending on the new state alone. Indeed multiply
(2) by $3^{-u_1}$ and expand the first bit of each code. The right
side is
$$
        \sum_i a_i3^{K_i'}[X_i'/2]+\sum_i u_i[1/2].
$$
The left side is $b3^{g'}[Y'/2]+w[1/2]$, by (3). Halves inside
brackets use the actual representatives supplied by the codes.
The contributions of the bits have these coefficients since all
the multipliers of the order-two point are odd units at two.
Subtracting gives (4).

For $k=1$, the restricted measure is finite. If it has positive
mass normalize it to probability. When $p\ne1/2$, (4) and equality
of the two bit means force $f=0$ almost surely. Equality of means
follows from stationarity and limiting frequency p, using bounded
convergence of empirical frequencies. For $p=1/2$ let
$p_j=\Pr(g'=j,f=1)$. In a reverse step g stays still unless
$f=1$, in which case it moves one unit in either direction with
equal probabilities. Stationarity therefore gives
$2p_j=p_{j-1}+p_{j+1}$. A summable nonnegative solution vanishes.
In both cases all output bits equal the input bits almost surely,
by stationarity. Equation (2) now gives $(b3^g-a_1)[X_1]=0$.
Every nonzero multiplier of this form has a finite kernel after
clearing powers of three, and the projected law is nonatomic by
injectivity. Thus $b3^g=a_1$ and $Y=X_1$ almost surely on the
restriction.

For $k\ge2$ and $p\ne1/2$, the conditional mean of $w-u_1$ in
a reverse step has a strict sign with magnitude uniformly bounded
below. Indeed the probability of an odd sum of the k input bits
is $(1-(1-2p)^k)/2$, and both this number and its complement are
strictly between p and $1-p$. For n reverse steps, except with
probability $O(\exp(-c n))$, the absolute change in g is at least
$c n$ for some fixed $c>0$. This follows by the bounded-increment
martingale inequality after subtracting the conditional means.
At any fixed initial K for the **forward** traversal the terminal K
is in a box of $O((n+1)^{k-1})$ possibilities, each of mass at most
one. Integrating the reverse estimate over that box gives vanishing
mass with sublinear change. Yet by (3) and the frequencies of the
two codes the forward change is $o(n)$ almost surely. This proves
that the restriction is zero.

## 4. The fair case for several copies

Take $p=1/2$ and $k\ge2$. In reverse time the vector of increments
of $(K_2,\ldots,K_k,g)$ is
$$
                 (u_1-u_2,\ldots,u_1-u_k,u_1-w).
$$
Given the new state the $k+1$ bits in this expression are pairwise
independent and fair, by (4). Thus the conditional mean is zero
and the covariance is the fixed positive definite matrix
$(I+\mathbf1\mathbf1^T)/4$. Apply a linear change of variables to
give identity covariance, and write z for the transformed position,
h for an increment. The increments are bounded. The pushforward
measure m of the restriction has
$$
                        m(B_R)\ll(1+R)^{k-1}
$$
because the original mass over each K is at most one. We do not
need the position alone to be Markov.

Set $\alpha=5/2-k$ and for a sufficiently large fixed A use
$$
             F(z)=\operatorname{sgn}(\alpha)
                         (A^2+|z|^2)^{\alpha/2}.
$$
Its Laplacian is
$$
 |\alpha|(A^2+|z|^2)^{\alpha/2-2}
               (k A^2+(k+\alpha-2)|z|^2)
                      \gg_k (A+|z|)^{\alpha-2}.
$$
Its third derivatives on a bounded increment neighborhood are
$O_k((A+|z|)^{\alpha-3})$. Taylor's formula, the zero mean
and identity covariance imply
$$
       \mathbb E(F(z+h)-F(z)\mid\text{new state})>0
$$
everywhere for A sufficiently large.

Multiply F by a smooth cutoff equal to one on $B_R$ and zero
outside $B_{2R}$, with derivatives of order j bounded by
$O_j(R^{-j})$. The integral of the conditional change of the
cutoff function times F (taking the change of the **product**) is
zero by stationarity. In the transition annulus enlarged by the
increment bound, the expected change is $O_k(R^{\alpha-2})$ by
Taylor to second order and zero mean. Its integral in absolute
value is $O_k(R^{k-1+\alpha-2})=O_k(R^{-1/2})$. Inside, away from
the annulus, the change has strictly positive conditional mean.
Any fixed ball of positive mass would contradict the vanishing
annular bound as R tends to infinity. The restriction must vanish.

## 5. Returning to rational affine maps

Test whether $Y=t+\sum_i r_i X_i$ lies in the good image of the
output code. Fix n large enough that $2^nt$ has odd denominator
and $m_i=n+v_2(r_i)\ge0$. Delete n output bits and $m_i$ bits
of input i. For each fixed tuple of prefixes v and $w_i$ the
resulting tail relation is
$$
 Y'=C_0+\sum_i 2^{n-m_i} r_i 3^{q_{w_i}-q_v} X_i',
 \qquad
 C_0=\frac{2^nt+\sum_i 2^{n-m_i} r_i D_{w_i}-D_v}{3^{q_v}} .
$$
Here $D_w$ is the numerator from Boundary §1. The translation
has odd denominator. Choose a common positive b prime to six
such that $b C_0\in\mathbb Z[1/3]$ and
$b 2^{n-m_i} r_i=a_i 3^{l_i}$ with $a_i$ integers prime to six.
Put $h_i=l_i+q_{w_i}-q_v$. Project to G, and divide by
$3^{h_1}$. This is (2) with $K_i=h_i-h_1$ and
$U=3^{-h_1}[Y']\in\mathcal A$.

For each fixed tuple the input tails start with the independent
product law, before testing the output prefix. Existence of even
one suitable root on positive probability would give the restriction
positive mass, because every root has conditional probability $1/b$.
This is impossible for $k\ge2$, proving (1) by the finite union over
prefixes. For $k=1$ we proved that $a_1=b3^g$ and the decoded output
tail is the input tail. Here $g=-h_1$, so the entire tail coefficient
is one and $C_0=0$. Unwinding gives $r_1=2^{m_1-n}3^{q_v-q_{w_1}}$
and $t\in\mathbb Z[1/6]$, as asserted.

**Limit of the argument.** The independent-sum statement concerns
membership of an independent sum in a particular full-measure set.
A deterministic selection of related codes can satisfy affine
identities on every sample. Diagonal integer codes, in particular,
remain outside this probability argument. No cycle exclusion follows.

## 6. Even a translation outside the rationals

Here keep the slope r rational and nonzero, but allow t to be
**any** point of the product space. A necessary condition for
nonsingularity of the two measures in the sense of having a
nonzero common part is
$$
                            r=\pm2^a3^b.
$$
Indeed choose a full-measure set B for $\mu_p$ disjoint from
each of its translates by a rational outside $\mathbb Z[1/6]$.
This uses the first theorem simultaneously for countably many
translations, intersecting the full sets and removing their null
exceptions. Suppose $rX+t\in B$ on an event A of positive
probability. Swapping positions $n+1,n+2$ in V preserves its law
and changes A by a set of probability tending to zero, by
approximation with cylinder events. The probability of A and
a mixed pair in these positions tends to $2p(1-p)\Pr(A)>0$
by the same approximation. Thus one can find a mixed pair with
both words in A. Their two image values differ by
$\pm r3^q/2^{n+2}$, where q is the number of ones in the first
n positions, by expanding the two terms of the series. Thus
$r\in\mathbb Z[1/6]$. A common part also gives a common part
after applying the inverse affine map, forcing
$1/r\in\mathbb Z[1/6]$. This proves the condition. It does not
claim sufficiency for either sign.
