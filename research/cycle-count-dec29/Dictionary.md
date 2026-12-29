# Bounded height from a finite list of offsets

**PROPOSED, written proof.** This extends the dictionary method of
[PR 250, Dictionary][dict] at the revision linked below. The
multipliers may now be different at every occurrence, with no
a priori bound on their number. The price is a height conclusion
instead of an exact state repetition. [Factors](Factors.md)
combines it with a second application at a larger scale.

All logs are binary. Write $H(r)=\max(|a|,b)$ for
$r=a/b\in\mathbb Q$ in lowest terms with $b>0$.

## 1. Statement

Let $n\to\infty$ along a sequence. For each $n$ take a sequence
of integers $x_j$ at dates $0\le j\le m(n)$, where
$m(n)\to\infty$, and suppose $\log H(x_0)\le Cn$. The index $n$
is suppressed on this data and may label just a subsequence of
possible sizes. With fixed $c,C>0$ suppose
$$
        x_j=A_{a_j}+z_j(B_{a_j}+x_{j+1}),\qquad
        z_j=2^{l_j}3^{-q_j},\qquad
        cn\le l_j\le Cn,\quad 0\le q_j\le l_j .                  \tag{1}
$$
Here $l_j,q_j$ are integers and $(A_a,B_a)$ run through a list
of bounded size of rational pairs of log heights at most $Cn$.
The list is allowed to change with $n$.

After passing to a subsequence there is a finite constant $K$
such that for each fixed integer $J$, eventually
$$
                        |x_j|\le 2^{Kn}\qquad(0\le j\le J).       \tag{2}
$$
In particular $K$ does **not** depend on $J$.
We assert no uniformity of the threshold in $J$.

If instead each label also specifies its multiplier, two distinct
fixed dates have identical states eventually on the subsequence.
In this case no such sequence exists with the states in every
finite trajectory distinct.

## 2. A ring of sequences

The only Diophantine input is the rational case of Schlickewei's
[$p$-adic Subspace Theorem][ST]. For each of the places
$\infty,2,3$ take a fixed basis of rational linear forms in dimension
$r\ge2$. Nonzero integer vectors $u$ for which the product of the
absolute values of all the evaluations at their indicated places
is below $\|u\|_\infty^{-\epsilon}$, $\epsilon>0$ fixed, lie in
finitely many proper rational linear spaces. Indeed use Theorem 1.1
of the linked notes with as many forms as variables. For its
primitivity condition, divide by the common gcd. The local
product cannot increase because the product of the indicated
absolute values of a nonzero integer is at least one, and the
negative-power threshold cannot decrease. We use
$|p|_p=1/p$.

Pass to a diagonal subsequence such that for each fixed $j$ the
label $a_j$ stabilizes and $l_j/n$ has a limit $\lambda_j\in[c,C]$.
Thin again on the countably many rational polynomials in all the
sequences $z_j,x_0,A_a,B_a$. Each polynomial is then eventually
zero or eventually nonzero. Up to eventual equality the generated
ring is a domain. Work also in its fraction field. Every fixed
nonzero rational expression here has log height $O(n)$.

Put $R=\mathbb Q[z_0,z_1,\ldots]$ in this domain, and give
$z_j$ weight $\lambda_j$. As in [PR 250 §2][dict] this is a
grading. To check it, a nonzero sum of monomials of weight $w$
has binary valuation $wn+o(n)$. The lower bound is immediate.
For the upper, rewrite it using a maximal independent subset
of the finitely many monomials involved, discarding any with
coefficient zero. If the sum has valuation $\ge(w+\eta)n$
infinitely often for fixed $\eta>0$, take the monomials as the
vector and replace one coordinate at two by that linear combination.
All the original monomials have product of local absolute values
one. The replacement gains a factor at most $2^{-\eta n+o(n)}$.
Multiply the vector by a common power of three to clear denominators
with no change to the product. The norm is $\le2^{O(n)}$ so the
Subspace Theorem gives a fixed dependence infinitely often, contrary
to the subsequence choice. One monomial by itself needs no theorem.
Distinct weights cannot cancel by the valuation of the lowest one.

Use also formal series of homogeneous elements having only finitely
many nonzero terms below any given weight. These multiply without
zero divisors by their lowest terms.

## 3. The formal identity

Choose a basis vector list $D=(D_i)_{1\le i\le e}$ from
$x_0,A_a,B_a$ for their span over $\operatorname{Frac}(R)$.
If the span is zero then all states are zero by (1).
Otherwise clear denominators to obtain
$$
 Qx_0=P_*\cdot D,\qquad QA_a=P_a\cdot D,\qquad
 QB_a=P'_a\cdot D
$$
with $0\ne Q\in R$ and polynomial rows over $R$, all given by
polynomials in finitely many generators with integer coefficients.
Put $Z_j=\prod_{i<j}z_i$ and $w_j=\sum_{i<j}\lambda_i$.
We claim the formal vector
$$
         G=P_*-\sum_{j\ge0}(Z_jP_{a_j}+Z_{j+1}P'_{a_j})
$$
is zero. Let $G_m$ denote the truncation at $j<m$. Then
$$
              G_m\cdot D=Q Z_m x_m,\qquad
              v_2(G_m\cdot D)\ge w_m n+o(n)                     \tag{3}
$$
for each fixed $m$, using integrality of the actual states.

Suppose some component of $G$ starts at weight $w$. Fix a large
$m$ for which that component of $G_m$ also starts at $w$.
Use the **finitely generated** subring $R_m$ generated by the
$z_j$ in $Q$, all the polynomial rows and $Z_1,\ldots,Z_m$.
In the last group include every factor $z_0,\ldots,z_{m-1}$.
If $b_m$ generators are used, the dimension $H_m(L)$ through
weight $L$ is at most $(1+L/c)^{b_m}$. With $W$ bounding all
weights in $G_m$, choose $L$ arbitrarily large such that
$H_m(L+W)\le 2H_m(L)$, possible by polynomial growth.
The number $b_m$ can depend on $m$. The order of choices matters.

Take a homogeneous monomial basis through weight $L+W$.
The vector of all $D_i t$ over these monomials $t$ is rationally
independent as sequences. Multiply by a common integer $d_0$,
the product of all denominators of the $D_i$, and then by a
power of three to make all entries integral. Before any
replacements the product of the coordinate evaluations at the
three places is at most
$$
             2^{C_1 n e H_m(L+W)}
$$
with $C_1$ **independent** of $m,L$, since $d_0D_i$ are integers
of log size $O(n)$ and each monomial and the common power of
three are units away from two and three.

At two, for each basis monomial $t$ through weight $L$ take the form
expressing $tG_m\cdot D$ (with the same clearing factors).
In the chosen component its first parts $t(G_m)_w$ are independent
at each fixed weight of $t$, by injectivity of multiplication by
a nonzero homogeneous element. Choose pivot coordinates in this
component at weight $\mathrm{wt}(t)+w$ using a nonsingular minor
for each weight. The combined minor is block triangular. Replace
these $H_m(L)$ coordinate forms by the indicated forms and keep
all others. This is a fixed invertible system.

The new valuations are at least
$(\mathrm{wt}(t)+w_m)n+v_2(d_0)+o(n)$ by (3).
The replaced ones were at most
$(\mathrm{wt}(t)+w+C_2)n+v_2(d_0)+o(n)$ with $C_2$
independent of $m,L$ from the heights of the $D_i$.
The log product is thus at most
$$
              (2C_1e-w_m+w+C_2+o(1))\,n H_m(L).
$$
Take $m$ sufficiently large before choosing $L$, using $w_m\ge cm$.
The coefficient is strictly negative, and the vector norm is at
most $2^{O_{m,L}(n)}$. The Subspace Theorem in this fixed
dimension gives a fixed rational dependence infinitely often,
impossible. This proves $G=0$.

## 4. A uniform bound despite variable multipliers

Let $s$ be a fixed integer with $cs$ exceeding every weight in
the polynomial rows. In $G_m$ all homogeneous parts below $w_m$
vanish identically since $G=0$. For $m>s+1$, only the last
$s+1$ summands can contribute to the remaining parts. Divide
these by $Z_m$ to recover $Qx_m$ by (3). The resulting expression
is a sum of boundedly many terms of the form
$$
       - (Z_i/Z_m)\,P^{\rm high}\cdot D,\qquad m-s-1\le i\le m.
$$
Here $P^{\rm high}$ is a row from the finite list with just those
homogeneous parts of weight at least $w_m-w_i$ retained.
The rows so obtained have only finitely many possibilities.
Each $Z_i/Z_m$ uses at most $s+1$ inverse multipliers, so its
log height is bounded by a fixed constant times $n$ independently
of $m$. The same holds for $1/Q$ and the other factors.
This proves (2), including the first $s+1$ dates by (1).

If each multiplier is determined by the label, the expression
depends only on the last $s+1$ labels, including all weight
differences that determine truncations. Two fixed indices have
identical suffixes. Their states agree eventually, as claimed.

[dict]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/DICTIONARY.md
[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
