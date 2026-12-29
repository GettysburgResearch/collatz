# Polynomially many exceptional dyadic lengths

**PROPOSED, written proof.** Let $d$ be sufficiently large. At most
$$
                              O(d^{14})                            \tag{1}
$$
positive powers of two $M$ (including $1$) can have **any** of the
witnesses in [Gap, (1)](Gap.md). The count is over the union of all
parameter choices at each size. All internal exponents, the witness,
and the power of the exterior representation may vary with the size.
In particular this is not a subspace count for one fixed choice of
exponent ratios. Logs are binary.

This follows the multidegree strategy of
[PR 250, Grid][grid]. Its bound $\exp(O(\sqrt d\log d))$ used an
elimination step to control the dimension of the exterior power.
We instead permit the full dimension and change the polynomial space.
Our sole Diophantine approximation input in this argument is the grid
form of Roth's lemma in [Evertse–Ferretti, Proposition 12.1, p. 552][EF].

## 1. Assume many separated sizes

Let $t=\lceil C_0d^{13}\rceil$ be as in [Polynomial](Polynomial.md).
Put
$$
       g=1/(100d^3),\qquad \epsilon=\frac{g}{10^6 d\,2^d}.
$$
Suppose we have $t$ sizes $M_1<\cdots<M_t$ with witnesses,
$$
       \log M_1>C_2 d^{14},\qquad
       M_{h+1}/M_h\ge 8\,2^d t^2/\epsilon                         \tag{2}
$$
where $C_2$ is a sufficiently large absolute constant, chosen last.
For each block use the hyperplane $T_h$, its basis, the forms and
the bounds supplied by Gap. Write $N_h=\binom{d}{r_h}$. Apply Polynomial
with $M_*=M_t$ to obtain $P,L,Q_h,R_h$. Thus
$$
     S:=\sum_h R_h\le 2^{d+1} tL/M_1,\qquad
     \log\|P\|_1\ll d^2\log(d)S,\qquad
     R_h/R_{h+1}\ge 2t^2/\epsilon .
$$
The last inequality uses $R_h\in[N_hL/M_h,2N_hL/M_h]$ and (2).

## 2. A nonzero integer

Pad each block to the common dimension $N=\max N_h$ by unused
variables. Use the hyperplane $T_h\times\mathbb Q^{N-N_h}$ with
the original integral basis extended by coordinate vectors. Its
height is unchanged. As in the cited theorem work over the algebraic
closure with these rational coefficients and bases. We have
$$
   H_2(T_h)^{R_h}\ \ge\
     \big(e^S H_2(P)\big)^{(N-1)(3t^2/\epsilon)^t}.                \tag{3}
$$
Indeed the log on the left is at least $L/(32d)$ by Gap.
The log on the right is at most
$C_3 d^2\log(d)\, S\, 2^d(3t^2/\epsilon)^t$ using
$H_2(P)\le\|P\|_1$. On inserting the bound on $S$, the log of the
required lower bound on $M_1$ is $O(d+t\log(t/\epsilon))=O(d^{14})$.
This proves (3) by the choice of $C_2$.

By Proposition 12.1 with the grids of integer combinations of each
basis having coefficients bounded by $N/\epsilon$, there are grid
points $x_h$ and a multi-index $\alpha=(\alpha_h)$ with
$$
  \sum_h |\alpha_h|/R_h\le2t\epsilon,\qquad
  Z=[U^\alpha]P(x_1+U_1,\ldots,x_t+U_t)\ne0 .
$$
Here $Z$ is an integer. No derivative in a padded variable can
contribute. The original variables alone suffice for evaluating $Z$.

## 3. Contradiction from the product formula

Expand $P$ at each of the three places in the corresponding basis of
forms. The coefficients are integral by the inverse matrices. Before
removing any factors for the derivative, the total of the three
bounds in Polynomial (1), taking the appropriate monomial at each
place, is at most
$$
                       d S+3gtL/10^4
$$
because $\sum_{v,a}c_{hav}\le d$ in each block. At infinity the
discount of Gap (2) and Polynomial (2) subtract at least $gtL/400$.

On taking the coefficient of $U^\alpha$, each contributing monomial
loses $|\alpha_h|$ factors in each block. At any place each loss can
cost at most $6d M_h$ in these bounds, including any lost discount.
Across all three places the total charge is at most
$$
   18d\sum_h M_h|\alpha_h|
       \le 72 d\,2^d t L\epsilon .
$$
At the finite places there is no further cost by integrality and the
ultrametric inequality. At infinity each retained factor costs at
most an additional $3d^2+\log(N^2/\epsilon)$ by Gap and the grid.
Here the forms are the identity. The sum of absolute coefficients
including derivative choices is at most $2^S\|P\|_1$. Consequently
$$
 \sum_{v=\infty,2,3}\log|Z|_v
 \le O(d^2\log(d) S)+3gtL/10^4-gtL/400
                          +72 d\,2^d t L\epsilon<0 .
$$
The first term is $o(gtL)$ uniformly by (2). Other places contribute
at most zero. This contradicts the product formula.

## 4. Count

At most $O(d^{14})$ powers of two fail the first size threshold in (2).
After that, greedily keep the first available size and each next one
meeting the ratio threshold. Each selection consumes at most
$1+\lceil\log(8\,2^dt^2/\epsilon)\rceil=O(d)$ dyadic positions.
There are fewer than $t$ selections. Thus (1) follows.

[grid]: https://github.com/GettysburgResearch/collatz/blob/a3f79072713e6dcb5db169632efe0a3376f75fdb/research/tate-20261220/scales/GRID.md
[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=40

