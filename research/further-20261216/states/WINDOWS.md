# Weighted products of actual states identify a local window

**PC8, PROPOSED, written theorem.** Use the distinct positive odd states and total clock bound $\sum a_i\le CN$ of [PC1](INCIDENCES.md). The only external arithmetic input is rational abc through PC1 §1. Fix a positive integer $L$. A window consists of indices
$$
                      i=i_0<i_1<\cdots<i_{m-1}\le i+L
$$
on the path, with $m\ge2$. There need not be a bound on the individual gaps $a_i$.

For any integer $k\ge3$ choose coefficients $c_0,\ldots,c_{m-1}$ in $\mathbb Z/k\mathbb Z$. Require that **all are nonzero and at least two are distinct**. Equivalently start with any coefficient vector of span at most $L$ and drop its zero entries. Write
$$
           w_p(I,c)=\sum_{j<m} c_j v_p(x_{i_j})\pmod k .
$$
For two such weighted windows on the same path use the distance
$$
        \Delta((I,c),(J,d))=\sum_{p:\,w_p(I,c)\ne w_p(J,d)}\log p .
$$
All logarithms are natural. The two lengths, gap words and coefficient lists may differ. We use $[z]_k$ for the class of a positive rational number modulo positive rational $k$th powers.

## Conclusion

One may discard $o_{C,L}(N)$ starting dates so that on the remaining dates the following holds for all sufficiently large $N$, simultaneously for every $k$ and every choice of windows and coefficients. There exists $\eta=\eta(C,L)>0$ for which
$$
  \boxed{\quad
     \Delta((I,c),(J,d))\ge
                 \eta\max(\log x_{i_0},\log x_{j_0})
                  \quad}                                         \tag{1}
$$
unless **all** these conditions hold.

* The numbers of selected states agree. The relative indices $i_t-i_0$ and $j_t-j_0$ agree, as do the corresponding coefficients $c_t=d_t$.
* The numbers of halvings from $i_0$ to $i_t$ and from $j_0$ to $j_t$ agree for every $t$.
* For one common $\alpha\in\mathbb Q_{>0}$, $x_{j_t}=\alpha x_{i_t}$ for every $t$.

If either window contains two adjacent selected dates, or if the two full gap words are identical, these exceptions require the **same weighted window**. Indeed in the adjacent case the common step has $2^a y=3x+1$ on one side and $2^a\alpha y=3\alpha x+1$ on the other, forcing $\alpha=1$. With identical words the positive carry to the second selected date gives the same conclusion. Distinctness then identifies the indices.

Three useful cases follow.

1. With coefficients $(1,-1)$ the ratio classes $[x_i/x_{i+1}]_k$ on the remaining dates are all distinct for every $k\ge3$. Even deleting prime coordinates of total log weight less than the right side of (1) cannot create an equality for the tested pair. The square case is separate below.
2. For consecutive windows of length $m=L+1$, the number of different weighted product classes modulo $k$th powers is at least
   $$
           (N-o_{C,L}(N))\big((k-1)^m-(k-1)\big).
   $$
   The coefficient vectors are distinguished jointly with the starts.
3. On any marking of at least $\delta N$ dates, group the marks successively into disjoint $m$-tuples for any fixed $m\ge2$. At least a constant times $N$ of them have bounded total intervening clock, since their spans are disjoint. Retain one fixed bounded word and pattern of relative indices occurring a positive fraction of the time. After the deletions above these tuples still give $\gg_{C,\delta,m} N\big((k-1)^m-(k-1)\big)$ distinct classes, with the separation (1).

## 1. The typical starting dates

We will use sequential asymptotic notation with $C,L$ fixed. We can discard $o(N)$ starts uniformly in the paths so that, writing $X=x_i$ at a remaining start, $X\to\infty$ uniformly and
$$
 \sum_{t=i}^{i+L-1} a_t=o(\log X),\qquad
 \log(x_{i+s}/\operatorname{rad}x_{i+s})=o(\log X)
                        \quad(0\le s\le L).                     \tag{2}
$$
Omit the initial date and the last $L$ starts. Discard $X<\sqrt N$ by distinctness and discard clock sums above $\sqrt{\log N}$, at cost $O_L(CN/\sqrt{\log N})$. The recurrence gives $\log x_{i+s}=\log X+o(\log X)$. For each fixed positive error threshold, PC1 §1 removes $o(N)$ dates failing that threshold for the radical deficiency divided by the log of the state. A diagonal choice of thresholds tending to zero works uniformly. A bad date affects at most $L+1$ starts. These choices do not involve $k$.

For the first window put $s_t=i_t-i_0$, $A_s=\sum_{u<s}a_{i+u}$ and
$$
 \rho_s=3^{-s}\sum_{u<s}3^{s-1-u}2^{A_u},
 \qquad x_{i+s}=3^s2^{-A_s}(X+\rho_s).
$$
Then $\rho_0=0$, the $\rho_s$ increase strictly, and $v_3(\rho_s)=-s$ for $s>0$, since the last numerator term is a unit at three. In particular the sums of two disjoint nonempty subsets of the selected $\rho_s$ cannot agree. In their difference the summand of least 3-adic order is unique.

Let $M_X=\prod_{t<m}x_{i_t}$. Then
$$
    \log M_X=m\log X+o(\log X),\qquad
    \log(M_X/\operatorname{rad}M_X)=o(\log X).                  \tag{3}
$$
For the latter estimate add the single-state deficiencies and the log gcds of all pairs. Each gcd divides the positive carry of the intervening word. Its log is $O_L(1+\sum_{u=i}^{i+L-1}a_u)$, so (2) applies.

## 2. From prime data to two small rational ratios

Suppose (1) fails with distance $o(H)$ on a sequence of growing paths, with $Y=x_{j_0}$ and $H=\max(\log X,\log Y)$. We show that all the exceptional conditions must hold eventually. This sequential implication proves the uniform bound by contradiction.

Use (3) for both windows. Put into a set $E$ the primes counted by the distance and all primes occurring to order at least two in either $M_X$ or $M_Y$. Then
$$
       \sum_{p\in E} \big(v_p(M_X)+v_p(M_Y)\big)\log p=o(H).
$$
Indeed the sum of $\log p$ over $E$ is $o(H)$ by (3) and the distance hypothesis. The additional orders cost at most the two deficiencies. Outside $E$, every prime dividing either product occurs exactly once on **both** sides and at the same nonzero coefficient. Hence $|\log M_X-\log M_Y|=o(H)$, and both $\log X$ and $\log Y$ are $\gg_L H$. Every selected state has some prime outside $E$. Thus the lists of coefficients have the same set of distinct values.

Choose any one of those values $b$. Let
$$
 F_X(T)=\prod_t(T+\rho_{s_t}),\qquad
 G_X(T)=\prod_{t:\,c_t=b}(T+\rho_{s_t}).
$$
Define $F_Y,G_Y$ by the second window with its own transported shifts. Each $G$ is a nonconstant proper subproduct. The coefficients of all four monic polynomials have logarithmic rational height $o(H)$ by (2). The height of a rational in reduced form is the log of the larger absolute value of its numerator and denominator. Also
$$
              \lambda=\frac{F_Y(Y)}{F_X(X)},\qquad
              \mu=\frac{G_Y(Y)}{G_X(X)}                          \tag{4}
$$
have heights $o(H)$. This follows first for the ratios of the actual state products since the primes outside $E$ cancel, also in the chosen coefficient group. The change to the monic polynomials costs only the bounded powers of three and the powers of two in (2).

## 3. The transport polynomials recover their variable

Here is the elementary function field fact we need. Let $F(Z)$ be a monic polynomial split over $\mathbb Q$ with distinct roots, such that two disjoint nonempty subsets of its roots never have equal sums. Let $G$ be any nonconstant proper monic subproduct. For an indeterminate $Z$,
$$
                    \mathbb Q(F(Z),G(Z))=\mathbb Q(Z).           \tag{5}
$$

Write $K$ for the smaller field. The minimal polynomial $P(W)$ of $Z$ over $K$ divides both $F(W)-F(Z)$ and $G(W)-G(Z)$. Its coefficients belong to $\mathbb Q[Z]$. Indeed they are rational functions of $Z$ integral over $\mathbb Q[Z]$, since all the roots are integral as roots of the first monic equation. The polynomial ring is integrally closed. The divisions by $P$ remain valid over $\mathbb Q[Z]$ by monic division.

The sum of the roots of $P$, a coefficient up to sign, has degree at most one in $Z$. To see this specialize $Z$ to positive real $z$ tending to infinity. Every solution of $F(w)=F(z)$ has $|w|=O_F(z)$ by comparison of leading terms. This bounds the sum linearly. If this coefficient is nonconstant, it recovers $Z$ from $K$, proving (5). If it is constant, specialize first at a root of $G$ and then at a root of $F$ outside $G$. In each case the specialized $P$ is a nonconstant monic divisor of the squarefree $F$. The first root set belongs to the roots of $G$, and the second avoids them by the other divisibility. Their sums agree, a contradiction. This proves (5), which applies to each of the two windows by §1.

## 4. A specialization with no change of rank

Form the two polynomials in $Z$ over $\mathbb Q[T]$
$$
    P=F_Y(Z)-\lambda F_X(T),\qquad
    Q=G_Y(Z)-\mu G_X(T).
$$
Let $m',n'$ be their positive degrees in $Z$. The matrix over $\mathbb Q[T]$ of
$$
       (U,V)\longmapsto UP+VQ,\qquad
       \deg_Z U<n',\quad \deg_Z V<m',\quad\deg_Z(UP+VQ)<m'+n'
$$
in monomial bases has the same rank over $\mathbb Q(T)$ as after $T=X$. Indeed every minor has degree bounded in terms of $L$ and coefficient heights $o(H)$ by §2, since there are only boundedly many arithmetic operations. A nonzero minor cannot vanish at $X$. After clearing the boundedly many denominators its integer coefficients have size $\exp(o(H))$, whereas $\log X\gg_L H$. One may divide out the largest power of $T$ and use the integer root theorem.

Over either field the kernel dimension equals the gcd degree. After dividing $P,Q$ by the gcd, all syzygies are polynomial multiples of the pair of coprime quotients in reverse order with opposite signs. The degree restriction bounds the multiplier degree strictly below the gcd degree. The individual degrees are preserved on specialization because $P,Q$ are monic in $Z$.

At $T=X$ there is the common root $Y$ by (4). Thus generically there is a common root $z$ over $\mathbb Q(T)$ in an algebraic closure. It is transcendental over $\mathbb Q$ by the first equation. Identity (5) gives
$$
       \mathbb Q(z)=\mathbb Q(F_Y(z),G_Y(z))
              =\mathbb Q(F_X(T),G_X(T))=\mathbb Q(T).
$$
Moreover $z$ is integral over $\mathbb Q[T]$ and $T$ over $\mathbb Q[z]$ by the first equation. Therefore each is polynomial in the other, giving $z=\alpha T+\beta$ with rational $\alpha\ne0,\beta$. The same rational expression recovering $z$ from $F_Y(z),G_Y(z)$ in (5) works for any transcendental common root. Hence there is only one. It is simple in $P$ since $F_Y'$ cannot vanish at a transcendental element. The generic gcd has degree one and the same holds at $T=X$. The affine root specializes to a common root there, so
$$
                  Y=\alpha X+\beta,\qquad
                  F_Y(\alpha T+\beta)=\lambda F_X(T).            \tag{6}
$$

## 5. Returning to the integer path

The affine map in (6) bijects the two root sets. Both have largest root zero. If $\alpha<0$ it would send $X>0$ to a negative number. Thus $\alpha>0$, $\beta=0$, $Y=\alpha X$ and corresponding shifts in increasing order obey $\rho'_{s'_t}=\alpha\rho_{s_t}$. Both starts are units at two and three, after omitting the initial date. So is $\alpha$. The 3-adic orders in §1 give $s'_t=s_t$. Since $v_2(X+\rho_{s_t})=A_{s_t}$, the selected accumulated clocks agree too. The transport formulas now give $x_{j_t}=\alpha x_{i_t}$.

The rational height of $\alpha$ is $o(H)$ using the ratio of the first positive shifts. Add the primes in its numerator and denominator to $E$, at log cost $o(H)$. There is still a prime outside this set in every selected state by (3) and $\log X,\log Y\gg_L H$. Each such prime occurs in the corresponding state of the other window and nowhere else in either product, so the coefficients agree position by position. This proves every exception listed after (1).

## 6. What remains for square classes of a transition

With $k=2$ there is only one nonzero coefficient. The function field step cannot recover the variable from a single product. Nevertheless on the same remaining starts
$$
        [x_i(3x_i+1)]_2\ \text{are pairwise distinct},\qquad
        [x_i x_{i+1}]_2\ \text{have multiplicity at most two}.     \tag{7}
$$

For $F(X)=X(3X+1)$, (2) gives $\log(F(X)/\operatorname{rad}F(X))=o(\log X)$ using $\gcd(X,3X+1)=1$. If $F(X)=D u^2$ with $D$ squarefree then $u=X^{o(1)}$ and $D=X^{2-o(1)}$. A second start $Y>X$ with $F(Y)=D v^2$ therefore has $v=D^{o(1)}$ too. Put $P=6X+1$, $Q=6Y+1$, so $P^2-12D u^2=Q^2-12D v^2=1$. Then
$$
               (Pv-Qu)(Pv+Qu)=v^2-u^2>0.
$$
The first factor is a positive integer. Consequently $v^2>Pv$ and $v>P$, a contradiction for large starts. This proves the first part of (7). Since $x_i(3x_i+1)=2^{a_i} x_i x_{i+1}$, fixing the parity of $a_i$ suffices for the second part.

These are statements about local products. They do not imply pairwise distinct classes of individual states.
