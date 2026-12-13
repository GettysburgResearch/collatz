# Imperfect prefix squares on one ordinary path

**PROPOSED written theorem.** Use the positive integer shortcut,
departure parities and binary logs of [SCALES](SCALES.md).
Write $\gamma=\log 3$. A simple path here has distinct states
$x_0,\ldots,x_{2p}$. Compare the parity words of length p starting
at dates 0 and p. Suppose they have the forms
$$
   W_0 A_1 W_1 \cdots A_r W_r,\qquad
   W_0 B_1 W_1 \cdots B_r W_r ,
$$
allowing empty words. Write $q(w)$ for the number of ones in w,
$g=\sum |A_i|=\sum |B_i|$. Require
$$
 \begin{aligned}
  \sum_{i=1}^r \left(\big||A_i|-|B_i|\big|
                    +|q(A_i)-q(B_i)|\right)&\le r ,\\
  E:=\log x_0+\log(2p+1)+g+r+1 &\le 2^{-10r-40}p .
 \end{aligned}                                                     \tag{1}
$$

**Theorem.** For each integer $r\ge1$, the number of indices
$j\ge0$ such that some $2^j\le p<2^{j+1}$ and some simple path
admit this comparison is at most $2^{10^6 r}$. The locations
of the indices can be ineffective.

On any fixed escape take $r=\lfloor(\log L)/(2\cdot10^6)\rfloor$.
Among $L/2\le j\le L$ for large L, outside at most $\sqrt L$
indices, **every** p on the scale has the following properties.

* The Hamming and edit distances between the two words are
  $\gg\log\log p$. An edit can be a substitution, insertion
  or deletion. Indeed k edits give at most k gaps with total
  imbalance at most $2k$, and $g\le k$. Pad with empty gaps.
* Even with $g\le p/\log p$, deletion in at most r pairs of
  intervals cannot make the words equal if the total imbalance
  is at most r. Indeed $p/\log p+\log x_0+\log(2p+1)+r+1$
  is then below the second bound in (1).

The prior [PR 237, OVERLAP](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/OVERLAP.md)
gives divergence of both distances along **all** lengths, and
allows an unbounded imbalance for a fixed number of short gaps.
See also [rStation 276](https://rstation.ai/problems/collatz/papers/276)
and [313](https://rstation.ai/problems/collatz/papers/313).
Here the number of errors can grow and the count of exceptional
scales is explicit. We use the same local affine price as in
[SCALES §§3–4](SCALES.md) and its Evertse–Ferretti (EF) inputs.
All matched pieces admit a common multiplier between copies,
up to small coefficients. Its real size permits a fixed order
on the translated columns through every dimension drop.

## 1. Height and a cut

Put $h_i=\log x_i$, $q_i=\sum_{t<i}e_t$, $V_i=2^i3^{-q_i}$,
$\rho=h_p$. On each interval $[a,b]$,
$$
  0\le h_b-h_a+(b-a)-\gamma(q_b-q_a)\le\log(2p+1).
$$
The error is a sum of $\log(1+e_t/(3x_t))$ over distinct positive
integers. Compare with the telescoping product of $1+1/k$.
At aligned cuts i and $p+j$ before or after gaps or within
matches, (1) therefore gives
$$
             |h_{p+j}-h_i-\rho|\le4E .                            \tag{2}
$$
Two distinct states beginning a common word of length l differ
by a nonzero multiple of $2^l$. Hence a match starting at i on
the first tape has $l\le \rho+h_i+4E\le \rho+i+5E$.
Each match sends its starting index i to an end index at most
$2i+\rho+5E$. With at most $r+1$ matches and g intervening bits,
$$
             p\le2^{r+1}(\rho+6E),\qquad
             \rho\ge2^{-r-2}p,\qquad E\le10^{-10}\rho .            \tag{3}
$$

Start just after the last date below log height $\rho/100$
before p. If necessary move to the end of a gap on the first
tape to be at an aligned cut $(s,p+s')$. This moves at most
g steps. Since a step changes height by at most one,
$$
    \frac{\rho}{100}\le h_s\le\frac{\rho}{100}+E,\qquad
         H:=p-s\ge0.98\rho .
$$
All heights from s to p are at least $\rho/100$. All heights
on the second tape are at least $\rho-5E$ by (2), allowing g
steps inside gaps. Put $U=V_p$. Then
$$
                        \log U\le-0.99\rho .                       \tag{4}
$$

## 2. The price of the shared pieces

Take $z=x_s$ and $Z=(V_{2p}/V_s)x_{2p}$. Use a label
for any chosen piece starting at date t, of length l,
$$
 b=(V_t/V_s)C/3^{q_{t+l}-q_t}
           =\sum_{t\le i<t+l}(V_i/V_s)e_i/3,
$$
where $2^l x_{t+l}=3^{q_{t+l}-q_t} x_t+C$ with $0\le C\le 3^l$.
Omit zeros. Each is integral outside $S=\{\infty,2,3\}$.
Write $\alpha=t-s,\ \beta=q_{t+l}-q_s$.
For its local log absolute values at $\infty,2,3$ use the
respective upper bounds
$$
                       (\alpha+\gamma l-\gamma\beta,\
                                  -\alpha,\ \gamma\beta).         \tag{5}
$$
The sum is $\gamma l$. Keep a separate label per piece even
if numerical values coincide.

Use the pieces on the first tape after the cut and the gaps
on the second tape after the paired cut. Use also a single
label $b_*$ for the second tape's initial $s'$ steps starting
at date p. For this last label improve the first bound in (5)
to
$$
                      H-\gamma(q_p-q_s)+10E .
$$
Indeed $\log(V_i/V_p)\le5E+\log(2p+1)$ for every second-tape
date, and we sum at most p terms. Its three bounds now sum to
$\gamma(q_{p+s'}-q_p)+10E\le s+h_s+12E$, by (1).

For a match starting at aligned dates i and $p+j$ the label
for its second occurrence equals the first label times
$U c$ where
$$
               c=2^{j-i}3^{q_i-(q_{p+j}-q_p)} .
$$
The rational log height of c is at most $3r$. Thus
$$
             Z=z+\sum_{\rm single} b
                      +\sum_{\rm matched}(1+cU)b,\qquad
                       v_2(Z)\ge p+H .                            \tag{6}
$$
Singles include $b_*$ and the gaps on either tape after
the cut. Independently of (5), every label used has
$\log |b|\le3E$, since
$\log(V_i/V_s)\le h_s-h_i+\log(2p+1)\le2E$
on the full segment. This real estimate protects the leading
columns in the following argument.

## 3. One translation variable

Use $R=16$. Take the following nonzero S-integer coordinates.

* Take $U^a z$ and $U^a b$ for each single label, $0\le a<R$.
* For each matched label take $U^a b$ for $0\le a\le R$.

The dimension is at most $D=100(r+1)$. Order by **decreasing**
a, breaking ties by placing the label columns first in tape
order and the z column last. In particular all columns used
in the expansion of $U^a(Z-z)$ precede $U^a z$. By (3)–(4)
and the real bound on labels, every column preceding $U^a z$
is at most $2^{-\rho/200}$ times its size.

Start with the full coordinate space and at each stage consider
a fixed rational subspace containing this vector, parametrized
by some of its own coordinates as in SCALES §6. Set
$T=2^{\lfloor\log H\rfloor}$. Initially keep only
$$
                         T\ge D^{100D^2}.                         \tag{7}
$$
Use an entry log height bound K starting at $4r$ and allow it
to be multiplied by $D^{20D}$ after each strict dimension drop,
at most D times.

Greedily select a basis of the coordinate forms restricted to
the subspace in the specified order. **Every z column is selected.**
Otherwise it would be a combination of earlier columns with
coefficients of log height at most $D^4K$ by Cramer's rule.
But $D^4K+\log D<\rho/200$ by (3), (7) and $H\le p$.
This contradicts the real separation.

At two replace each $U^a z$ by $U^a Z$ using (6). The form
matrix in the selected coordinates is triangular with diagonal
one, with entry heights at most $D^6K$ by summing the earlier
coordinate expansions. Use the unchanged basis elsewhere.

## 4. Upper bounds through all dimension drops

Use the three scores from (5), modified for $b_*$, on each
selected label column, adding the local logs of $U^a$, namely
$a(p-\gamma q_p,-p,\gamma q_p)$. For the z column, already
accounting for its replacement at two, use the scores
$$
                (h_s,-(p+H),0)+a(p-\gamma q_p,-p,\gamma q_p).
$$
Each label costs a nonnegative sum, so the total over the
selected basis and the three places is at most
$$
 R\big(h_s-(p+H)+s+h_s+12E+2\gamma g\big)
                       +(R+1)\gamma H < -H .                       \tag{8}
$$
Here the matched lengths total at most H. The strict bound
uses $H=p-s\ge0.98\rho$, (3) and $\gamma<1.6$.

Fix upper scores divided by T to precision $1/(100D)$ as
explained below. They lie in $[-W,W]$, $W=2^{r+20}$, since
$p/T\le 2^{r+4}$. Use the same upper scores at every stage,
restricted to the selected columns. Thus the rounded total
is still below $-1/10$. The argument of SCALES §4 applies
with normalization T and this W. In detail, for basis size
$l\ge2$ center the scores at each place, divide by $P=8W$,
and take $Q=2^{PT}$, $\delta=1/(100DP)$ and $R_{\rm EF}=2D$.
Use zero weights elsewhere. The proof needs only upper scores
since its twisted height uses a maximum. Their bounded range
ensures the EF weight normalization. All forms are fixed when
the coefficient pattern, subspace and scores are fixed. By (7)
the startup is met, since $T\ge D^{20}D^6K$. As in SCALES §4,
outside the distinguished subspace the number of possible
dyadic T is at most
$$
 (2+\lceil\log(\delta^{-1}\ln(6D))\rceil)
 \left\lceil 10^5\,2^{2D}D^{10}\delta^{-2}
                         \ln(6D/\delta)\right\rceil
                       \le 2^{1000r}.                             \tag{9}
$$

On the distinguished subspace descend strictly in dimension.
The parametrization bound in SCALES §§4,6 applies unchanged,
giving entry heights at most $D^{20D}K$ in the original
coordinates. In dimension one (8) contradicts the product
formula. Dimension zero is impossible. For fixed upper scores
and data there is a **single** distinguished subspace at each
step. Hence there are at most D applications of (9) and no
new choice of scores or data on descending.

## 5. Counting the arrays and the scales

There are at most $2^{100r}$ choices of the discrete data
needed for (6) and the order. These consist of the cut position
among gaps and matches, zero flags, and the r signed pairs
of changes of length and odd count across gaps. The latter
choices number at most $2^{2r}\binom{3r}{r}$ by (1).
These choices fix the sequence of coefficients c. The lengths
of the pieces themselves are used only in the scores.

We describe a mesh with at most $2^{50000r}$ arrays. Divide
all variables by T and use enclosing intervals of width
$1/(10^6D)$. Take global variables
$$
           p,H,s,s',q_p,q_s,q_{p+s'},h_s,E .
$$
These have normalized range $[0,2^{r+6}]$, with at most
$2^{1000r}$ choices of intervals altogether. For the local
variables use two lists, one for pieces of the first tape
after the cut, the other for gaps of the second tape after the
paired cut. In each list take the three arrays
$$
      t-t_0,\qquad q_{t+l}-q_{t_0},\qquad
                 \text{cumulative lengths through the piece}
$$
in tape order, where $t_0$ is s or $p+s'$ respectively.
These are nondecreasing, of length at most D and normalized
range $[0,4]$ since $p-s'\le H+r$. They give all the local
variables in (5) by addition and subtraction. The length l
uses successive cumulative lengths. Each array has at most
$\binom{(4\cdot10^6+2)D}{D}\le2^{24D}$ mesh choices by
counting nondecreasing grid indices. There are six arrays.
Use the upper endpoint of the interval evaluation for each
score. All scores are linear in the listed variables with
sum of absolute coefficients below 200, so the error is
below $1/(100D)$ as required.

Finally, (7) costs at most $1+100D^2\log D$ dyadic T values
before any of these choices. Each T corresponds to at most
$r+6$ original dyadic indices since $1\le p/T\le2^{r+4}$.
Thus the number of indices j is bounded by
$$
  (r+6)\left(1+100D^2\log D+2^{50100r}D\,2^{1000r}\right)
                         \le2^{10^6 r}.
$$
The argument concerns a single pair of adjacent blocks at
the start. It allows trajectories with very different blocks
and gives no descent criterion for general positive integers.

[Finite controls](check_edits.py) test exact lifts, shifted
copies, cuts, label bounds and the translated identity, with a
numerical check of the interval count at sampled dimensions.
The lifted starts can violate the height condition in (1).
The checks have no role in the proof.
