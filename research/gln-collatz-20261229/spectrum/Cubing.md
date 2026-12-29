# Linear rank at the other prime

**Explore · PROPOSED, elementary.** On ordinary positive integers let
$T(2u)=u,\ T(2u+1)=3u+2$. Use a label $a$ taking values in
$\mathbb F_3$, vanishing at 1 and 2. Set $f_t(x)=a(T^t x)$.
For $t\ge\lceil\log_2 N\rceil$ we prove
$$
 \boxed{\qquad
    \exists x\in[1,N]\quad f_t(x)\ne0
    \ \Longrightarrow\
    \operatorname{rank}_{\mathbb F_3}
                   (f_t(i+j+1))_{0\le i,j<N}\ge N/2048 .
       \qquad}                                                    \tag{1}
$$
This is the same order as the [characteristic-two result](Deadline.md).
There is an essential difference in the proof. Squaring frequencies
is inseparable in characteristic two. At three there are two distinct
square roots, and one **can** disappear. Instead we use the distant
one-step identification $T(2u+1)=T(6u+4)$ and Frobenius at three.
After reaching even order there can be at most three losses on any
nonzero line of descent. We give the calculation including the
dependence on the odd part of the frequency order.

Compare [PR 253, Quadratic][q] for local tests over every field
and [Contact](../independent/Contact.md) for the characteristic-three
differential identity for a single invariant sequence. Our estimate
concerns the initial interval, not arbitrary translates as in the local
test. The label need not be invariant and may change with the deadline.
The argument does not claim a bound over arbitrary characteristic.

## 1. Rank growth for recurrent sequences on the full integer line

For a sequence h indexed by $\mathbb Z$ over $\mathbb F_3$ whose
translates span a finite-dimensional space, write
$d(h)=\dim\operatorname{span}\{S^n(h(\cdot+1)-h):n\in\mathbb Z\}$
with S translation by one. Thus the translate dimension of h is
between $d(h)$ and $1+d(h)$. Put
$$
     (U h)(2u)=h(u),\qquad (Uh)(2u+1)=h(3u+2).
$$
Then for every integer $j\ge0$,
$$
                     d(U^j h)\ge 2^j d(h)/32.                     \tag{2}
$$
Every such sequence is periodic, since the shift is invertible on
a finite space. Its image by U is periodic as well.

Over $\overline{\mathbb F}_3$ write h as a sum of nonzero components
$$
       \lambda^u \sum_{l=0}^{m_\lambda-1} c_{\lambda,l}\binom ul,
          \qquad c_{\lambda,m_\lambda-1}\ne0.
$$
All frequencies are nonzero and of finite order. The expansion and
the sum-of-multiplicities formula for the translate dimension follow
by splitting the minimal polynomial of the shift and using the
binomial basis for each generalized eigenspace. Binomials are
evaluated at integers before reduction. For d, subtract one from
the multiplicity of frequency 1 if present. Cubing coefficients
and frequencies leaves h unchanged. Thus the multiplicities agree
at $\lambda,\lambda^3$ and the coefficients at the latter are
the cubes of those at the former.

Each frequency of $Uh$ above $\lambda$ is one of the two roots
$\eta^2=\lambda$. In fact on the even subsequence the contribution
is prescribed exactly by h. On the odd subsequence it comes from the
unique cube root of $\lambda$, at the same multiplicity before
substitution. Interleaving is invertible at each index of the
binomial basis, working down from the highest. The top coefficients
of $\binom{2u}l$ and $\binom{2u+1}l$ as functions of u are $2^l$,
and the two columns at that index have odd/even ratios $\eta,-\eta$.
No other parent can contribute on these two columns.

If $m_\lambda>1$, substitution of $3u+2$ in the odd part reduces
the top index $l=m_\lambda-1$ to at most $\lfloor l/3\rfloor$ by
$(1+z)^{3u+2}=(1+z^3)^u(1+z)^2$. Consequently **both** children
have multiplicity $m_\lambda$. This remains true at every subsequent
generation. Even for $\lambda=1$ their contribution to d after j
steps is $2^jm_\lambda-1\ge2^j(m_\lambda-1)$.

## 2. A precise cancellation condition

At multiplicity one, let c be the coefficient at $\lambda$ and
$c'$ the coefficient at a chosen child $\eta$. The even and odd
equations, cubed in the field of characteristic three, give
$$
       (c')^3=-(c^3+\eta c).                                    \tag{3}
$$
Indeed the odd coefficient before interleaving is
$c^{1/3}\lambda^{2/3}$ and the even coefficient is c. To get the
child, add the even coefficient to the odd one divided by $\eta$
and divide by two. Thus one child is lost exactly when $c^4=\lambda$.
In that case the surviving child is $\eta=c^2$ with coefficient c.
Two successive losses are impossible unless $\lambda=1$, as a
second loss requires $c^4=\eta$.

For a frequency of order $2^e M$ with $e\ge1$ and M odd, put
$s=v_2(\operatorname{ord}_M 3)$, taking $\operatorname{ord}_1 3=1$.
Every child has the same M and raises e by one. A loss requires
$$
                               e\le s.                            \tag{4}
$$
To see this let $D=[\mathbb F_3(\lambda):\mathbb F_3]$, the lcm of
the orders of 3 modulo $2^e$ and M. Since $c^{3^D}=c$, the
equality $c^4=\lambda$ implies $2^{e+2}\mid 3^D-1$. For odd D
the valuation is one. For even D it is $2+v_2(D)$ by successive
squaring, starting at $3^2-1$. Hence $v_2(D)\ge e$.
But the order at $2^e$ divides $2^{e-1}$, proving (4).

## 3. Losses must be far apart

Let losses occur at the parents at dates 0 and b on a surviving
path with $e\ge1$ at date zero. Use $\lambda_i,c_i$ on this path
and $t=\lambda_b$. Then $b\ge2$, $\lambda_i=t^{2^{b-i}}$ and
$c_1=\pm t^{2^{b-2}}$ by the first loss. Define polynomials over
$\mathbb F_3$ starting with the matching sign by
$$
 C_1(X)=\pm X^{2^{b-2}},\qquad
 C_{i+1}(X)=-C_i(X)^3-X^{2^{b-i-1}3^{i-1}}C_i(X)
                       \quad(1\le i<b).
$$
By (3), $C_i(t)=c_i^{3^{i-1}}$. The degree of $C_i$ is exactly
$2^{b-2}3^{i-1}$ by induction, since the second term has lower
degree than the first. The second loss implies
$$
          C_b(t)^4=t^{3^{b-1}}.
$$
This is a nonzero polynomial equation of degree $6^b/3$. The
degree of t over $\mathbb F_3$ is at least $2^s$ from its odd
order part. Thus
$$
                       b\log_2 6\ge s+\log_2 3.                  \tag{5}
$$
Four losses would require three such spacings, totaling more
than s, which is impossible by (4). This gives at most three
losses on every surviving branch of even order. A uniformly
chosen child at each split thus survives j steps with probability
at least $1/8$. Formally distribute mass equally on **surviving**
children only. Each leaf at depth j receives at most $8/2^j$
and their masses sum to one.

For $\lambda\ne1$ of odd order, among its two children one has
even order. If that child is missing, the surviving odd child has
both its children by §2. Thus within two steps we reach at least
one even-order child, retaining the bound $2^j/32$ for the number
at depth j (for $j<2$ one suffices). None of these descendants
is 1. Distinct starting frequencies have disjoint descendants
because the parent is the square. The simple frequency 1 costs
nothing in d. This proves (2).

## 4. From local data to a full line

Let r be the rank on the right of (1), and suppose $r<N/2048$.
As in [Deadline §§1–2](Deadline.md), use the first nonzero
site $m_t$. If $m_t\ge N/16$, reversal of the leading
$m_t$-square minor immediately contradicts the rank. Otherwise
take J with $L=2^J$, $m=m_{t-J}\ge3$ and
$$
                  N/16\le Lm<5N/24.
$$
There is a two-sided g of translate dimension at most r agreeing
with $f_t$ on $[b+1,b+N]$, $0\le b\le r$, by extending a
recurrence from the first $r+1$ columns. This includes the
zero extension if only one tap is active.

Put $g_j(u)=g(2^ju)$, so on the scaled interval this equals
$f_{t-j}(u)$. We show $g=U^jg_j$ for $0\le j\le J$.
At the inductive stage $j<J$ set $V=2^j$. By (2),
$d(g_j)\le32r/V$. The sequence
$$
              g_j(2u+1)-g_j(6u+4)
$$
has translate dimension at most $2+64r/V$. It vanishes
on all integers $u\ge0$ satisfying
$$
               (b/V-1)/2 < u \le ((b+N)/V-4)/6,
$$
because the two inputs have the same first shortcut and $t-j\ge1$.
The number of such consecutive integers is at least
$N/(6V)-b/(3V)-7/6$, which exceeds $2+64r/V$ using
$N/V>144/5$ and $b\le r<N/2048$. The zeros therefore propagate
in both directions by the invertible shift on the translate span.
The displayed identity everywhere, with the even subsequence,
gives $g_j=Ug_{j+1}$, completing the induction.

At J this gives $d(g_J)\le32r/L<m/4$. But $g_J$ is zero from
$\lfloor b/L\rfloor+1$ to $m-1$ and nonzero at m, with $b/L<m/8$.
Its difference has at least $m-2-\lfloor b/L\rfloor\ge m/4$
consecutive zeros before a nonzero value. This is impossible
for that dimension, proving (1).

## 5. Consequences and limitation

For the binary miss label a single exception forces the first
$\lceil N/2048\rceil$ Smith factors of the integral Hankel matrix
to be units at both two and three by (1) and Deadline. Indeed
each reduction counts the factors prime to that prime, and the
integer factors form a divisibility chain. This makes **no**
assertion of a single coordinate minor invertible at both primes.
Equivalently the ideal generated by the minors of that order is
coprime to six. The interpretation for the bare convolution tensor
is given by [PR 244, Smith cost][sm] when its full-rank and
size hypotheses hold.

For labels with values in $\{0,\pm1\}$ the characteristic-three
result also detects signs by reduction, including the observable
$a(y)=(-1)^y$ for $y>2$ and zero otherwise. It does not supply
a rank upper bound for late times. A long transient can force the
same lower bound as a failure.

[q]: https://github.com/GettysburgResearch/collatz/blob/770dc7a3deeadf5bb3620dec50860d8a7e45462f/research/hankel-disagreement-20261221/QUADRATIC.md
[sm]: https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/powers/HANKEL_SMITH.md

## 6. Why one must allow repeated losses

[check_cubing.py](check_cubing.py) works in the field generated by
a root t of
$$
       X^8-X^7-X^6+X^4+X^3+X^2+X+1\quad\bmod3.
$$
It checks irreducibility, order 1640, the second loss identity
$(t^3+t^2)^4=t^3$, and the dimensions by polynomial gcd.
Take $h(n)=\operatorname{Tr}_{\mathbb F_{3^8}/\mathbb F_3}(t^{4n+1})$.
Start at $\lambda=t^4$ of order 410 with coefficient t. The
survivor of the first loss is $t^2$ with coefficient t. At its
child t the cubed coefficient is $-t^3-t^2$, so there is a second
loss. The sequence of $d(U^jh)$ through $j=4$ is $8,8,16,24,48$.
For a sequence of period D, the translate span of its difference is
the ideal generated by its difference polynomial modulo $X^D-1$.
Its dimension is D minus the gcd degree. This example concerns
the abstract growth estimate, not the existence of a failing orbit.
