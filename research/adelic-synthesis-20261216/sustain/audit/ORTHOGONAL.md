# An orthogonal lift, a separate prime and the first missing halving

**PROPOSED.** The mixed matrix in [Mixed](MIXED.md) has an orthogonal
decomposition by birth depth. In the new basis, columns from too far
back vanish exactly on every positive representative. The only new
prime is 17 and its full Smith cost can be computed. For the positive
density the residual is an unsigned sum over a simple progression.
Subtracting its first term tests exactly those launches whose most
recent departure used at least two halvings.

On a fixed positive escape this latter test must be large at an
unbounded number of dates in **every** late proportional interval
$[q,cq)$ for $c>\log_2 3$. The trajectory restriction also follows from
[Weaver 174, Theorem 5](https://rstation.ai/problems/collatz/papers/174).
We include a short independent proof by the classical $p$-adic
Subspace Theorem. We do not obtain a conflicting upper bound.

## 1. Two copies of the same trit space

Use the trit lattices $L_q$, ranks $n_q$ and doubling operator
$Uf(z)=f(2z)$ of Mixed. We use counting inner products. Write
$\widetilde L_j$ for the zero-lift-sum lattice on **all** residues
at depth j, so $\widetilde L_1=L_1$ and for $j\ge2$ we have the
orthogonal direct sum $\widetilde L_j=L_j\oplus D_j$, with $D_j$
supported on the nonunits. Put $D_1=0$. For $q\ge2$ split the units
modulo $3^q$ into pairs
$$
           A_y=(3y+1)/2,\qquad B_y=3y+1
                      \quad (y\bmod 3^{q-1}).
$$
Every triple lies wholly in one of the two lists and corresponds
to a triple in the source. Hence $L_q$ is integrally the sum of
two copies of $\widetilde L_{q-1}$. Denote the embeddings by J
and $U^{-1}J$, with J on the A list. Their restrictions to
$L_{q-1}$ have the same names.

Put $A=4-U$ and $R=J^* A/9$ using the restricted J. On the two
copies of $L_{q-1}$ this sends $(a,b)$ to $(4a-b)/9$, and on
the copies of $D_{q-1}$ it is zero. In particular
$$
 RR^*=\frac{17}{81}I,\qquad K=\frac9{17} A^*J,\qquad
 RK=I,\qquad K^*K=\frac{81}{17}I .
$$
The range of K and the kernel of R are orthogonal. Whenever
$Af_q=9Jf_{q-1}$, we have
$$
 \boxed{\quad
 f_q=K f_{q-1}+G_q,\qquad G_q=\frac4{17}(U+U^{-1})f_q
                                         \in\ker R .\quad}       \tag{1}
$$
Indeed $K f_{q-1}=A^* A f_q/17$. Each old column of Mixed satisfies
this rule. For $h_q$ of [Mass](../dual/MASS.md), the same formulas
hold in the full function spaces on the two lists for $q\ge1$,
including a single pair at depth one. We use $h_0=1$. In particular
$G_q$ for this density is nonnegative.

For later use, on the paired lists write $P f(y)=f(4y+1)$. We have
$2 B_y=A_{4y+1}$. With $a(y)=f_q(A_y)$, the branch equation gives
$$
          f_q(B_y)=P a(y)/4,\qquad
          a=36(16-P)^{-1}f_{q-1}.
$$
Consequently $G_q$ has pair coordinates $(r,4r)$ with
$$
           r=\frac{36}{17}(1+P)(16-P)^{-1}f_{q-1}.             \tag{2}
$$
Here P acts on *all* source residues. The permutation $y\mapsto
4y+1$ is a single cycle by $v_3(4^k-1)=1+v_3(k)$. In particular
$1+P$ is unimodular on $\widetilde L_{q-1}$, since its determinant
is 2 both on all residues and on the quotient by that lattice.
The corresponding determinant of $16-P$ on this lattice is
$(16^{3^{q-1}}-1)/(16^{3^{q-2}}-1)=3P_q$ with $P_q$ as in Mixed.

## 2. Exact cost of using orthogonal lifts

Start $W_1=F_1$ as in Mixed. In $W_q$ first take $K W_{q-1}$, then
a basis of the integral kernel of R. Use $(a,4a)$ for each basis
element of $L_{q-1}$, followed by separate bases in the two copies
of $D_{q-1}$. Distinct birth depths give orthogonal subspaces since
K preserves orthogonality. Write $m_j=2\cdot3^{j-1}$ for $j\ge1$
and $m_0=n_0=0$. Then
$$
 |\det W_q|=9^{m_{q-1}}/5,\qquad
 |\det (W_q^{-1}F_q)|=5/B_q ,
$$
where the integer $B_q$ in the second formula is the denominator
bound of Mixed.

At three, $W_q$ has the same Smith orders as $F_q$. At five it has
one order $-1$ and all others zero. The remaining orders away from
17 are zero. At 17 the orders consist of

* $+1$ with multiplicity $n_{q-1}$,
* $-(q-l)$ with multiplicity $b_l$ for $1\le l\le q$, including
  the zero order at $l=q$.

Here $b_1=n_1$ and $b_l=n_l-2n_{l-1}+n_{l-2}$ for $l\ge2$.
The sum of the absolute values of all negative orders at 17 is
$n_{q-1}$. Moreover **every entry** of $W_q^{-1}F_q$ has 17-order
at least $-1$, regardless of age. No $B_q$ is divisible by 17.

For the determinant, each paired old basis direction and its kernel
partner have matrix
$$
                \begin{pmatrix}36/17&1\\-9/17&4\end{pmatrix}
$$
of determinant 9 before the change of old basis by $W_{q-1}$.
Now use $\sum_{l<q}n_l=m_{q-1}$ and [Mixed (1)](MIXED.md). To
check the local orders, put $W_{q-1}$ in local Smith form, using
the same row change on each copy and compensating by a column
change on the kernel partners. Thus an old order e simply multiplies
the first column in the displayed block by $p^e$. At three the
orders in the block are $0,e+2$, since $e\ge0$. Outside 3 and 17
they are $0,e$. At 17 they are
$$
                     d=\min(0,e-1),\qquad e-d.
$$
So each old direction produces one positive order $+1$. An old
positive order gives zero as its other order, and an old nonpositive
order is decreased by one. Unpaired directions give zeros. This
proves the list by induction. Since 4 has order 4 modulo 17, it
cannot have order dividing $m_q$, so $17\nmid B_q$. By Mixed,
$F_q$ is a unit matrix over $\mathbb Z_{17}$ in the sense of being
invertible there. The orders of $W_q^{-1}F_q$ are therefore the
negatives of those of $W_q$, proving the entry bound.

## 3. Localization on ordinary positive integers

For a positive ordinary integer z, the evaluation $(K f)(z)$ uses
only one of the following arguments, or is zero on nonunits.
$$
 (K f)(z)=
 \begin{cases}
 (36/17) f((2z-1)/3) & z\equiv2\bmod3,\\
 -(9/17) f((z-1)/3) & z\equiv1\bmod3 .
 \end{cases}
$$
The argument y is a nonnegative integer and $y+1\le2(z+1)/3$.
In particular **every column of $W_q$ of age $a>\log_{3/2}(z+1)$
vanishes at z**, with no condition on its coefficients.

There is also a uniform real bound independent of the size of z.
For $f(0)=0$ and $z>0$, division by $z^2$ gives respective factors
$16/17,-1/17$ multiplying $f(y)/(y+1/3)^2$. At depth $j\ge1$ we
have $h_j(0)=0$ and $\sup_{z>0}h_j(z)/z^2\le \pi^2/8$ by Mass on
odd z and $h_j(2z)\le4h_j(z)$ on every z. Thus for $1\le a<q$,
$$
 \sup_{z>0}\frac1{z^2}
 \left|h_q(z)-\sum_{i=0}^{a-1}(K^i G_{q-i})(z)\right|
               \le \frac{\pi^2}8(16/17)^a .                      \tag{3}
$$
Here and below products of lifts use the appropriate successive
depths. The bound follows by applying the preceding estimate to
$K^a h_{q-a}$. It shows that a moving normalized atom requires
recent residuals.

## 4. What the residual counts

For $y\ge0$ integral set $p(y)=4y+1$ and
$w_q(y)=h_q(y)/(y+1/3)^2$. Expansion of (2) gives
$$
 \boxed{\qquad
 \frac{G_{q+1}(3y+1)}{(3y+1)^2}
       =\frac{w_q(y)}{17}+\sum_{k\ge1}w_q(p^k y).
                                                        \qquad} \tag{4}
$$
Indeed $p^k y+1/3=4^k(y+1/3)$ and
$(1+P)(1-P/16)^{-1}=1+17\sum_{k\ge1}16^{-k}P^k$.
The second term on the right equals $h_{q+1}(3y+1)/(3y+1)^2$
also by (1). The normalized residual has the same value at $A_y$
whenever the latter is integral.

Write $S$ for the next odd map, $a(x)=v_2(3x+1)$, $a_i(u)=a(S^i u)$
and $H_j(u)=2^{\sum_{i<j}a_i(u)}3^{-j}S^j u$ for odd positive u.
Define
$$
       E_q=\sum_{z>0\ {\rm odd}}\frac{h_{q+1}(2z)}{(2z)^2}.
$$
This scalar has three equivalent evaluations.
$$
 \begin{split}
 E_q
 &=\sum_{\substack{y\ge0\\y\not\equiv1\bmod4}}
 \left(\frac{G_{q+1}(3y+1)}{(3y+1)^2}-\frac{w_q(y)}{17}\right)\\
 &=\sum_{\substack{x>0\ {\rm odd}\\a(x)\ge2}} w_q(x)
  =\sum_{\substack{u>0\ {\rm odd}\\a_q(u)\ge2}} H_{q+1}(u)^{-2}.
                                                               \tag{5}
 \end{split}
$$
For the first equality $3y+1$ is odd for even y and twice an odd
number for $y\equiv3\bmod4$. Their odd parts give each positive
odd unit once. In the odd case $3y+1\equiv1\bmod3$ so doubling
keeps the density divided by the square unchanged. Nonunits give
zero. For the second equality in (5), every odd $x$ with $a(x)\ge2$
has exactly one presentation $x=p^k y$ with $k\ge1$ and $y\ge0$
as in the sum. Indeed $k=\lfloor a(x)/2\rfloor$, so stripping
$4^k$ from $3x+1$ leaves a positive integer congruent to 1 modulo
three with binary order zero or one. Use (4) and then
[Mass (2)](../dual/MASS.md), since $w_q(x)$ is exactly the
one-step reweighting of $h_q(x)/x^2$.

## 5. A necessary supply of off-diagonal terms

Fix one positive escaping odd trajectory $x_i=S^i u$. If $s\to\infty$,
$t>s$, and for some fixed $\delta>0$
$$
         A:=\sum_{s\le i<t}a_i(u)>(1+\delta)\log_2(x_s+1),
$$
then
$$
                  \#\{s\le i<t:a_i(u)\ge2\}\longrightarrow\infty.
                                                                    \tag{6}
$$
The windows need not begin at minima. To recover (6) from Weaver
174, if the exceptional count were bounded, mark all rise groups
and all falls in that theorem. With $H=\log_2(x_s+1)$ and $P$ the
number of rises, its inequality reduces to $A\le H+o(H+P)$.

For a direct proof we use the classical
$p$-adic Subspace Theorem in the form of
[Evertse, Theorem 9.2](https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf).
The argument is related to [Compression](../bridge/COMPRESSION.md).
It uses the actual state at the start of the window and permits
arbitrarily large individual halving counts.

Suppose the cardinality in (6) stays bounded on a subsequence.
Write $A_i=\sum_{s\le j<i} a_j(u)$. The identity
$2^{a_i}(x_{i+1}+1)=3(x_i+1)+2^{a_i}-2$ gives
$$
 x_s+1+\sum_{\substack{s\le i<t\\a_i\ge2}}
 \left(\frac{2^{A_{i+1}}}{3^{i+1-s}}
              -\frac{2^{A_i+1}}{3^{i+1-s}}\right)
          =\frac{2^A}{3^{t-s}}(x_t+1).                           \tag{7}
$$
Take $v_0=x_s+1$ and one coordinate for each of the two positive
monomials in every parenthesis. Pass to fixed dimension. All
coordinates other than $v_0$ are units away from two and three.
Each is $o(v_0)$ at infinity. In fact
$$
 \frac{2^{A_{i+1}}}{3^{i+1-s}}
 =\frac{x_s}{x_{i+1}}\frac{H_{i+1}(u)}{H_s(u)} ,
$$
the corrected heights converge to a finite positive limit on
escape by [Edge §2](../rigid/EDGE.md), and $\min_{j\ge s}x_j\to
\infty$. The other term is smaller.

At infinity and three take all coordinate forms. At two replace
the zeroth form with the left side of (7). The product of the
absolute values of all the forms at their places is at most
$$
             2^{-A}v_0 |v_0|_3
             \le 2^{-\delta A/(1+\delta)} .
$$
Multiplying all coordinates by $3^{t-s}$ preserves this product
and makes them integral with log height $O(A)$, since $t-s\le A$.
In dimension at least two the Subspace Theorem gives a fixed
rational linear relation on an infinite further subsequence.
The coefficient on $v_0$ must be zero by real domination.
Eliminate one other coordinate in the form at two by this relation,
retaining coordinate forms elsewhere and retaining coefficient one
on $v_0$. This keeps the small linear form exactly unchanged in
value. Dropping the coordinate costs no product factor. Repeat in
lower dimension. In dimension one (7) would force
$2^A\mid v_0$, contradicting $0<v_0<2^A$. This also handles a
window having no exceptional departures. This proves (6).

For $c>\log_2 3$, take $s=Q,\ t=\lceil cQ\rceil$. Since
$x_Q+1\le(3/2)^Q(u+1)$ and $A\ge t-Q$, (6) applies with a fixed
$\delta>0$. At every exceptional date q in this interval, (5)
gives $E_q\ge H(u)^{-2}$, where $H(u)=\lim_j H_j(u)$. Thus
$$
 \boxed{\quad
 \text{no positive escape}\quad\Longleftrightarrow\quad
 \liminf_{Q\to\infty}\;\max_{Q\le q<cQ} E_q=0 .
 \quad}                                                         \tag{8}
$$
For the forward direction use $E_q\le M_{q+1}(2)$ and Mass.
On escape even the number of dates exceeding a fixed positive
threshold in each window must tend to infinity. In particular
$\sum_{q<N} E_q/\log N\to\infty$ by summing over successive
disjoint windows, for example with $c=2$. The stronger prior
estimate in [Weaver 174, Theorem 1](https://rstation.ai/problems/collatz/papers/174)
would give $\sum_{q<N} E_q\gg_u (\log N)\log\log N$ on escape
because every pair of consecutive rise groups is separated by at
least one exceptional departure. We have not independently checked
that quantitative theorem.

The exact zero in §3 is for old *orthogonal components*. The
density at a moving positive representative still receives the
fresh off-diagonal sum in (4). We have no proof of the right side
of (8), and this criterion makes no exclusion of positive cycles.

[check_orthogonal.py](check_orthogonal.py) checks the orthogonal
lifts, determinant and Smith orders through depth five, uses a
complete finite period for (4) and tests the presentation in (5)
and the sparse identity (7) on 300,000 ordinary departures.
