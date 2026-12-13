# Two different limits of the integer cycle determinants

**Proposed written theorem.** This continues [PRIME](PRIME.md)
at 2 and 3. We obtain a p-adic limit with a coefficient bound
uniform in the tensor level. A second sequence of exponents gives
a completely explicit answer determined by the zeros of a single
polynomial. Its reductions at two and three need not even have
the same polynomiality behavior.

Fix $1\le q<n$, $a=3^q<b=2^n$. As in [BOUNDARY](BOUNDARY.md)
put
$$
 P(X)=\sum_w X^{C_w},\qquad C_w=\sum_{j=1}^q 2^{i_j}3^{q-j},
$$
where the one positions in a length-n word w are
$0\le i_1<\cdots<i_q<n$. Let $I=[\min C_w/(b-a),\max C_w/(b-a)]$.
Use the restricted matrices on the integers in $kI$,
$$
 U_k(x,y)=[X^{by-ax}]P(X)^k,\qquad F_k(z)=\det(1-zU_k).
$$
This restriction leaves the determinants of PRIME unchanged.
In a closed walk the least vertex has $b x_{\min}\ge a x_{\min}
+k\min C_w$ by the incoming edge, and the greatest vertex has
the reversed inequality with the maximum. Only unions of
disjoint cycles contribute to a determinant. The map corresponding
to $k=1$ is the positive integer shortcut
$T(2u)=u,\ T(2u+1)=3u+2$, sampled at n-step blocks containing
exactly q odd steps. Its determinant is the product of
$1-z^\ell$ over its cycles of block lengths $\ell$.

## 1. A limit that retains all ordinary cycles

Let $p=2$ or 3, and set $h=n$ or q respectively. Define
$$
 I_j=I\cap p^{-j}\mathbb Z,\qquad
 J_h=\sum_{j=0}^{h-1}|I_j|.
$$
For fixed $m\ge1$, for all $e\ge1$ there is a coefficientwise
congruence of **whole polynomials**
$$
          F_{m p^e}(z)\equiv F_{m p^{e-1}}(z)\pmod{p^e}.            \tag{1}
$$
For $m=1$ write $\mathcal F_p=\lim_{e\to\infty}F_{p^e}$.
Then for every $r\ge0$,
$$
 v_p([z^r]\mathcal F_p)
       \ \ge\ \sum_{j=0}^{h-1}(r-|I_j|)_+
       \ \ge\ h r-J_h .                                            \tag{2}
$$
The same first inequality holds at **every finite level** $p^e$.
Thus the limit is analytic for $|z|_p<p^h$. Its number of zeros
in the closed unit disk, counting multiplicity over the completed
algebraic closure, is exactly the number of ordinary positive
periodic vertices of the partial map. Each such zero is a unit.
Indeed reduction is $F_1\bmod p$, with top coefficient $\pm1$
and constant one, so the assertion follows from the Newton polygon
theorem on the closed disk. It also follows without any analytic
theorem that absence of ordinary cycles is equivalent to
$\mathcal F_p\equiv1\bmod p$.

### Proof

Frobenius followed by repeated powering gives
$$
           P(X)^{mp^e}\equiv P(X^p)^{mp^{e-1}}\pmod{p^e}.
$$
Use $A\equiv B\bmod p^d\Rightarrow A^p\equiv B^p\bmod p^{d+1}$
for $d\ge1$ by the binomial formula. In any surviving permutation
of a subset of vertices, $p\mid by-ax$ on every edge. This
forces every x divisible by p when $p=2$, and every y divisible
by p when $p=3$. Dividing all vertices by p gives exactly the
smaller determinant with the same signs, proving (1).

Now work at level $p^e$ and divide vertex labels by $p^e$ to
use the grid $I_e$. Write $d(x)=\min\{j\ge0:p^j x\in\mathbb Z\}$.
The edge from x to y has coefficient valuation at least
$d(by-ax)$. In fact with $i=p^e(by-ax)$ the coefficient times i
is divisible by $p^e$, by differentiating $P(X)^{p^e}$ and
multiplying by X. Out-of-range coefficients have infinite valuation.

For $p=2$, the depth inequality
$d(ax)\le\max(d(by-ax),d(by))$ gives
$$
               d(x)\ \le\ d(by-ax)+(d(y)-h)_+ .
$$
For $p=3$ interchange x and y. Summing around a permutation of
r vertices shows that its valuation is at least the sum of
$\min(d(x),h)$ over those vertices. Each depth cut j below h
contains at most $|I_j|$ of them. This proves (2), including
the finite version. The depth argument also works for the grid
$mI$ if m is retained, using $P^m$ in place of P.

Here is a bound near the origin of the coefficient polygon that
uses the length of ordinary transient paths. Suppose the ordinary
graph has no cycles, and any chain in it contains at most L
vertices. An edge between two depth-zero vertices whose
coefficient is a unit is an ordinary edge by Frobenius. A
nonzero nonunit coefficient can come from a mixed sum of digits.
If there are m positive-depth vertices and j
positive-valuation edges joining two depth-zero vertices, the
total valuation is at least $m+j$ by the same sum, since both
sides of the local depth inequality are zero on each such
depth-zero edge. The runs of ordinary unit edges on the
depth-zero vertices form at most $m+j$ chains, including isolated
vertices. There is no cycle of them by Frobenius and the assumption.
Consequently $r\le m+L(m+j)$ and the valuation is at least
$\lceil r/(L+1)\rceil$. This additional bound presumes absence
of cycles and is not being used to prove absence.

## 2. Traces and the limit on the finite-field side

Put $D_d=b^d-a^d$. For a $D_d$-th root of unity $\zeta$ let
$r\zeta=\zeta^{ab^{-1}\bmod D_d}$, and put
$B_d(\zeta)=\prod_{0\le j<d}P(r^j\zeta)$, taking the identity
map on the trivial group. The complete-root formula in
BOUNDARY §1 is an identity in characteristic zero,
$$
         \operatorname{tr}(U_k^d)
        =D_d^{-1}\sum_{\zeta^{D_d}=1}B_d(\zeta)^k .                 \tag{3}
$$
As $p\nmid D_d$, reduction identifies these roots bijectively
with the roots over $\overline{\mathbb F}_p$. Denote the
Teichmüller lift of a residue by brackets, with $[0]=0$.
In the logarithmic derivative $-z\mathcal F_p'/\mathcal F_p$,
the coefficient of $z^d$ equals
$$
      D_d^{-1}\sum_{\bar\zeta^{D_d}=1}[\bar B_d(\bar\zeta)] .        \tag{4}
$$
Indeed take $e\to\infty$ through multiples of the degree of a
finite residue field containing the roots. Raising to $p^e$
kills the principal unit part in the limit and sends nonunits
to zero. This proves (4) by (1) and (3). The sum belongs to
$\mathbb Z_p$ since Frobenius permutes its terms.

## 3. A limit seeing only where the polynomial vanishes

On the roots of unity over $\overline{\mathbb F}_p$ of order
prime to six, r acts by a permutation, using inversion of b
separately at each order. There are only finitely many orbits O
meeting a zero of $\bar P$. Let $\ell_O$ denote each such orbit's
length. Count each orbit once, regardless of the number of its
zeros or their multiplicities. Take any positive integers $k_i$
tending to zero in $\widehat{\mathbb Z}$, meaning eventually
divisible by every fixed integer. For example $k_i=i!$ works
simultaneously at both primes. Then the following are identities
of coefficientwise p-adic limits:
$$
 \begin{aligned}
 \lim_i F_{k_i}(z)
 &= (1-z)\prod_O\prod_{j\ge0}
       \left(1-\left(\frac{b^j z}{a^{j+1}}\right)^{\ell_O}\right)
                      &&(p=2),\\
 \lim_i F_{k_i}(z)
 &= (1-z)\prod_O\prod_{j\ge0}
       \left(1-\left(\frac{a^j z}{b^{j+1}}\right)^{\ell_O}\right)^{-1}
                      &&(p=3).                                    \tag{5}
 \end{aligned}
$$
The first product is p-adically entire. The second gives a
meromorphic function on the p-adic plane. Indeed the factors of
the denominator product likewise converge on every bounded disk.

To see this, use (3) again. All units tend to one after powering
and all nonunits to zero. Every root of order dividing $D_d$ has
order prime to six, and an orbit belongs to this set precisely
when its length divides d. Thus the limiting trace is
$$
                    1-\frac1{D_d}\sum_{\ell_O\mid d}\ell_O .
$$
For each d the first d traces determine the determinant through
degree d over $\mathbb Q_p$, by the identity
$\log F_k=-\sum_{d\ge1}z^d\operatorname{tr}(U_k^d)/d$.
In $\mathbb Q_2$ use
$1/D_d=-\sum_{j\ge0}(b^j/a^{j+1})^d$ and in $\mathbb Q_3$ use
$1/D_d=\sum_{j\ge0}(a^j/b^{j+1})^d$. Substitution proves (5).

A useful consequence needs only exponents **prime to p**. Put
$M_E=p^{E!}-1$. By (1), $F_{M_E}$ modulo p agrees with
$F_{p^E M_E}$ modulo p. The latter exponents tend to zero in
$\widehat{\mathbb Z}$ by Euler's theorem at every integer prime
to p and the explicit p-power factor. Hence coefficientwise
over the residue field,
$$
 \begin{aligned}
 \lim_E F_{M_E}(z)&=(1-z)\prod_O(1-z^{\ell_O}) &&(p=2),\\
 \lim_E F_{M_E}(z)&=(1-z)\prod_O(1-(z/b)^{\ell_O})^{-1} &&(p=3).
 \end{aligned}                                                     \tag{6}
$$
In particular at 3, if there is more than one bad point in
the union of these orbits, the degree after reduction is
unbounded along this sequence. The same holds for one bad
point if $b\not\equiv1\bmod3$. A bounded degree would give a
polynomial for the limit, which is impossible by the denominator.
Coefficientwise convergence to a polynomial at 2 does not imply
a uniform bound on the degrees at 2.

For example $(n,q)=(3,1)$ gives $P=X+X^2+X^4$ and $I=[1/5,4/5]$,
so $F_1=1$. At 3 the only zero of order prime to six is 1.
Indeed $1+X+X^3=(X-1)(X^2+X+2)$ over $\mathbb F_3$, and the
remaining roots have order dividing eight and are not 1.
Thus the second limit in (6) is $(1-z)/(1+z)$. Even a
cycle-free alphabet has this infinite reduced tail.

## 4. The unresolved distinction

The zero-set product (5) is explicit but forgets the nonzero
values in (4). At the same alphabet, (1) and (2) give a controlled
disk for the character retaining those values. A proof that its
unit zeros are absent for every $5n<8q$ in this setting would
exclude the extra positive cycles: the odd integers through 31 all hit 1 by
direct iteration. For every remaining odd state x one has
$(3+1/x)^5\le(100/33)^5<2^8$. Telescoping the odd-step
ratios gives $5n<8q$ for its period n with q odd departures.
The disk bound alone does not evaluate the unit zeros and
the limit (5) cannot be substituted for (4).

## Checks

[DepthCost.lean](DepthCost.lean) uses Std on Lean 4.36.0. It
proves the depth and cut summations from the local premise and
cardinality hypotheses, and the small numerical checks in §4.
[check_lifts.py](check_lifts.py) uses Python 3 and SymPy to
compare integer determinants across levels, check (2) and
compare small complete traces at residue exponents with the
finite-orbit counts in §3. These are finite checks.
