# Isolating one affine input by a binary prefix

**Explore · PROPOSED.** The binary construction below implies a
reduction valid over **every** field, including characteristics two
and three. The ordinary pair-law application is **SOURCE-QUALIFIED**.
Use the positive shortcut $T(2u)=u$, $T(2u+1)=3u+2$. A label f
takes the two values 0 and 1 and obeys $f(Tx)=f(x)$ for every
sufficiently large integer x. An affine input is $3^a n+b$ for
integers $a\ge0$ and b, considered on a tail of positive n.

## 1. Claim and consequence

For a finite list of distinct affine inputs, with at least two
members, there is a binary prefix $n=2^l m+r$, $0\le r<2^l$, such
that the functions
$$
                          m\longmapsto T^l(3^a n+b)
$$
are exactly two distinct affine inputs, and one of them occurs
**just once**. The arithmetic assertion uses no comparison law
or assumption on any label. The list is finite and fixed, and
the prefix may depend on the whole list.

It follows that the following two properties of f are equivalent.

1. For every pair of distinct affine inputs, their f values differ
   for arbitrarily large positive n.
2. For every field, the labels on every finite list of distinct
   affine inputs are linearly independent modulo eventual constants.

Indeed, consider a nontrivial relation on a tail with right side a
constant. Drop zero coefficients and subtract a translate $n\mapsto
n+h$ by a sufficiently large positive integer h that the two input
lists are disjoint. The result has nonzero coefficients, sum zero,
and right side zero, over the given field. Apply the prefix in the
claim. Through finitely many dates all intermediate ordinary values
grow with m, so every use of label invariance is valid on a tail.
The result is one nonzero scalar times the difference of the labels
on two distinct affine inputs. This contradicts property 1.
The converse is immediate.

Under the fixed-affine comparison with positive constant
[Labels (2)](Labels.md), property 1 holds. The binary distance H
there is positive on every pair. For unequal grades this follows
from the starting grade gap. For equal grades and unequal offsets
the two parity lists must differ by date $v_2(b_1-b_2)$, by the
parity bijection, giving a nonzero gap and hence positivity by
conditional Jensen. Thus under this input the real independence and
exact binary-rank statement of Labels extend to **any field**. In
particular the arithmetic sections of the ordinary label generating
function in characteristic three are independent over the rational
function field modulo rational functions. The shift argument in
Labels §2 works unchanged. For a nonconstant component
label, [Drift](Drift.md) proves property 1 directly with
[Predecessors](Predecessors.md), without the pair-law input.

## 2. Producing a large gap next to one arm

Choose **any least-grade arm** as arm 1, and put
$s=b_1/3^{a_1}$. For every t take $r_t\in[0,2^t)$ with
$r_t+s\equiv0\bmod2^t$. For $n=2^t m+r_t$ write
$$
 \beta_i=b_i-3^{a_i-a_1}b_1,\quad u_t=(r_t+s)/2^t,\quad
 g_i=a_i+Q_t(\beta_i).
$$
The residuals $\beta_i$ are **integers**, possibly negative. Extend
the shortcut to all integers by its same formulas and let $Q_t$
count odd departures. The parity of $3^{a_i}n+b_i$ agrees for t
steps with that of $\beta_i$, since their difference is divisible by
$2^t$. Thus
$$
        T^t(3^{a_i}n+b_i)=3^{g_i}m+c_i,\qquad
        c_i=3^{g_i}u_t+T^t(\beta_i).                               \tag{1}
$$
These intercepts are integers by ordinary iteration. The rational
$u_t$ has denominator a power of three by the choice of $r_t$.

When $\beta_i=0$ the grade remains $a_i$. Every nonzero integer
residual stays nonzero because the odd preimage of zero is $-1/3$.
Every odd step multiplies absolute value by at most two and every
even step halves. Therefore
$$
  g_i\ge t/2-O(1)\quad(\beta_i\ne0),\qquad
             \max_i\log(2+|c_i|)=O(t+1).                          \tag{2}
$$
The second bound follows also from bounded $u_t$ in (1). Constants
may depend on the original finite list.

If only arm 1 has zero residual we are ready. Otherwise perform
(1) with t large and fixed. All arms having zero residual have
distinct original grades, with arm 1 strictly lowest. They are
still below all the other grades by (2). Choose one more bit of m
to make $m+u_t$ odd. This makes every zero-residual arm odd at
once. Arm 1 remains the unique lowest grade, and every arm has now
had at least one odd departure. At that first departure the new
intercept became $2\bmod3$, and later intercepts are still units
modulo three. Indeed the grade is now positive, so adding the high
input bit times three to the power of the grade does not change
the intercept modulo three before each subsequent step.

Start (1) afresh with this list. Every other arm now has a nonzero
residual, since its new intercept is a unit and the grade difference
with arm 1 is positive. Duplications among the other arms are allowed.
Thus (2) applies to **all** arms except arm 1, which keeps its fixed
grade. In particular arm 1 has always remained a genuine singleton.
The preparation works for any specified arm of initially least grade.

## 3. A prefix merging all other arms

Use (1)–(2) after the necessary preparation, with t large and
fixed. Sort the r arms anew so that the remaining grades increase,
$g_1<g_2\le\cdots\le g_r$. On a fresh common binary tape run these
r arms. Let $G_i(k)$ be their grades after k further dates. From
[Ties (3)](Ties.md), for each fixed k the expectation of
$$
       D_k=|G_r(k)-G_1(k)|-
                         \sum_{j=2}^{r-1}|G_{j+1}(k)-G_j(k)|
$$
is at least
$$
 (g_r-g_1)-(g_r-g_2)-O_r(\sqrt{t+1})
                \ge t/2-O_r(\sqrt{t+1})-O(1).
$$
Only the fixed original arms enter the suppressed constants.
Choose t large enough that the lower bound is positive. There are
no uniform-in-t ordinary label estimates in this choice.

Let $E_k$ be the event of at least three distinct classes at k.
By [Ties (1)](Ties.md) and the stopped second moment there,
$$
 \mathbb E[1_{E_k}|G_r(k)-G_1(k)|]
                      \ll_{t,r} k^{-1/4}\longrightarrow0 .
$$
This uses Cauchy–Schwarz and takes k to infinity **after fixing t**.
Thus some finite binary prefix has $D_k>0$ and at most two distinct
classes. On such a prefix arms 2 through r are all together and
arm 1 is distinct. Indeed if any of the others shared the class
of arm 1, the sum of the intervening absolute differences would
already be at least the first absolute difference. This proves
the claim, including the case $r=2$ with an empty sum. Each tape
prefix represents a whole ordinary positive progression. No infinite
path on a completion is used as a witness.
