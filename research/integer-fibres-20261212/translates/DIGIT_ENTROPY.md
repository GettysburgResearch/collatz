# A digit entropy cost for a selected angular coefficient

**Proposed written theorem with a Lean-checked finite product.**
For consecutive odd Collatz states above S,
write $u_i=\{\log_2 x_i\}$, $y_i=2^{u_i}$ and
$\gamma=\log_2 3$. More generally assume just
$$
   0\le u_i<1,\quad y_i=2^{u_i},\qquad
   u_{i+1}=u_i+\gamma+e_i\pmod1,\qquad |e_i|\le1/S
                                                                 \tag{1}
$$
for $0\le i<N$ with the update through $N-1$. Put
$$
 D(v)=\sup_{I\subset[0,1)}
       \left|\frac1N\sum_{i<N}1_I(u_i)e(vy_i)\right|,
       \qquad e(t)=\exp(2\pi\mathrm i t).
$$
Use half-open intervals I. Entropies and unspecified logs are
in natural units. Let i be a uniform date and put $m=\lfloor v y_i\rfloor$.
For an integer $p\ge2$ write
$$
 \mathcal D_p(a,b)=(b-a)\log p-
               H(m\bmod p^b\mid m\bmod p^a)\quad(0\le a\le b).
$$

Suppose for a fixed $0<\epsilon<1$ that $D(v)\ge\epsilon$
and $0<v\le c\epsilon^3 S$, where c is a sufficiently
small **absolute** constant. Take nonnegative integer lag j,
positive integer H, and $J=j+H$ with
$$
         H\to\infty,\qquad J=o(\min(S,N)),\qquad \log J=o(H).
$$
Then for sufficiently large parameters
$$
 \boxed{\quad
    \mathcal D_2(\lfloor j\gamma\rfloor,\lceil J\gamma\rceil)
                             \ge \epsilon^2 H/16,\qquad
    \mathcal D_3(j,J)\ge\epsilon^2 H/16.\quad}                  \tag{2}
$$
These bounds hold separately at **every** admissible lag. In
particular one can work with $H$ arbitrarily large compared
with $S/v$. The two directions use the odd clock's forward
and backward translations. The bounds also give a surplus
of Fourier energy on a lower band, as in §4.

For comparison, [COEFFICIENT](../waves/COEFFICIENT.md)
uses repeated squaring with a packet of translates on the
scale $S/v$. Here we allow much longer translated lists
by coding the slowly varying phase error in each list.
The resulting contradiction needs additional information
on the distribution of the digits. The hypothesis includes
sparse lists for which the entropy loss can fit within the
cardinality bound. We do not prove pointwise cancellation
throughout this range.

## 1. A conditional product identity

Fix p and a sequence of positive precisions
$a=b_0<b_1<\cdots<b_H\le B$ where a may be zero. Take any
complex constants $|z_h|\le1$ for $1\le h\le H$ and
integers $A_h$ coprime to p. Put
$$
 w_h(r)=\Re\left(z_h e(A_h r/p^{b_h})\right).
$$
Under uniform r modulo $p^B$, even conditional on any fixed
residue modulo $p^a$, one has
$$
             \mathbb E\prod_{h=1}^H (1+t w_h(r))=1.               \tag{3}
$$
Indeed each $w_h$ has period $p^{b_h}$ and mean zero on
the extensions of **each** residue at precision $b_{h-1}$,
by the geometric sum. Remove the factors from last to first.
For $0\le t\le1/2$, $\log(1+tw)\ge tw-t^2$ for $|w|\le1$,
for example by integration of $1/(1+x)$. Consequently
$$
   \mathbb E\exp\left(t\max_{w\in\mathcal F}
                   \sum_{h=1}^H w_h(r)\right)
                   \le |\mathcal F|\exp(t^2 H)                    \tag{4}
$$
for any finite nonempty family of such lists, which may
use different intermediate precisions but the same a, B.
This estimate is still conditional on the given lower digits.

[DigitEntropy.lean](DigitEntropy.lean) verifies the conditional
geometric sum given the order conditions on a root, and (3)
in unnormalized form through the last precision for arbitrary
periodic zero-mean factors. Extra unused upper digits simply
repeat the sum. Use Lean 4.36.0 with Mathlib and
`lean -DwarningAsError=true DigitEntropy.lean`.

## 2. Encoding the error on a long list

Choose an interval I and a unit complex number z such that
the real part of the defining average multiplied by z is
at least $0.99\epsilon$. Fix one sign $\sigma=+1,-1$ at a
time. Use translates by $\sigma h$ with $j<h\le J$. For a
date i with all these times in the list set
$$
 \delta_h=\begin{cases}
     \sum_{i\le r<i+h}e_r & (\sigma=+1),\\
    -\sum_{i-h\le r<i}e_r & (\sigma=-1),
 \end{cases}\qquad
 L_h=\lfloor u_i+\sigma h\gamma\rfloor,\qquad
 \beta_h=2^{\sigma h\gamma-L_h}.
$$
The floor uses the initial angle alone. Except for $o(H)$
terms uniformly in i, both the true floor and the interval
test agree with the unperturbed ones, since $|\delta_h|\le J/S$.
Indeed the unperturbed angles on these H consecutive times
have interval discrepancy tending to zero uniformly in
the initial angle, by irrational rotation. Apply it at
distances at most $J/S$ from the two endpoints and the seam.

On each remaining term the exact phase is
$$
         v y_{i+\sigma h} =\beta_h (m+s_h),
   \qquad s_h=\{v y_i\}+v y_i(2^{\delta_h}-1).
$$
For large parameters, $1/2<\beta_h<2$ and
$$
 |s_h|\le1+4(v/S)J,\qquad |s_{h+1}-s_h|\le4v/S .                 \tag{5}
$$
In the forward direction use $p=2$, $b_{h-j}=L_h$,
$A_{h-j}=3^h$, $a=\lfloor j\gamma\rfloor$ and
$B=\lceil J\gamma\rceil$. The precisions increase strictly
since $\gamma>1$. In the backward direction use $p=3$,
$b_{h-j}=h$, $A_{h-j}=2^{-L_h}$, $a=j$, $B=J$. Thus
$\beta_h=A_{h-j}/p^{b_{h-j}}$ in either direction.

For fixed I all the floor lists and unperturbed interval
tests together have $O(H+1)$ possibilities. Partition the
initial angle at the shifted endpoints of I and shifted
seams, keeping singletons if necessary. For any of these
lists use $\eta=\epsilon/1000$ and round $s_h$ to a
multiple of $\eta$ at the beginning of each consecutive
piece of length $\lfloor\eta S/(8v)\rfloor$, keeping a final
short piece if needed. This length is at least one for c
sufficiently small. Repeat that rounded value throughout
the piece. By (5) the error is at most $\eta$, and after
the first rounded value each next one has at most five
possibilities. The number of choices for the first one is
$O((J+1)/\eta)$. Denote the resulting list by $s_h^*$.
For each allowable combination build the factors of §1 with
$$
 z_{h-j}=z\,\mathbf1_I(\{u_i+\sigma h\gamma\})
                                     e(\beta_h s_h^*).
$$
In this display only the selected mask and floor list are
needed, so the same finite family $\mathcal F$ works for
all i. It satisfies
$$
        \log |\mathcal F|\ll\log((J+2)/\epsilon)
                                   +\frac{Hv}{\epsilon S}.        \tag{6}
$$
All constants are absolute. This is the point at which
the long cumulative drift is allowed. Only its rate of
change enters the term linear in H.

Write $W(r)=\max_{w\in\mathcal F}\sum_{h=1}^H w_h(r)$.
Changing phases by at most $2\eta$ costs at most $4\pi\eta$
per term in the real part. The bad floors or cutoffs cost
$o(H)$ uniformly, and at most J dates near an end of the
list were not included. Averaging over i, each translate
of the original interval test has average real part at
least $0.99\epsilon-O(J/N)$ up to these omissions.
At omitted dates use $W\ge-H$. It follows that
$$
                     \mathbb E_i W(m)\ge3\epsilon H/4            \tag{7}
$$
for sufficiently large parameters.

## 3. Entropy and the exceptional residue sets

Let P be the law of $m\bmod p^B$. Let Q keep its exact
lower digits through precision a and use independent
uniform higher digits. Then
$$
        \mathcal D_p(a,B)=\sum_r P(r)\log(P(r)/Q(r))
         \ge t\mathbb E_P W-\log\mathbb E_Q e^{t W}
$$
by Jensen's inequality, dropping zero masses of P.
Take $t=\epsilon/4$. Equations (4) and (7) give the lower
bound $\epsilon^2 H/8-\log|\mathcal F|$. Now use (6) and
choose c sufficiently small. This proves (2).

There is also a local version that does not require the
global assumption $D(v)\ge\epsilon$. Under the same other
hypotheses, all dates i with each translated time available
and
$$
       \sup_I\left|H^{-1}\sum_{j<h\le J}
            1_I(u_{i+\sigma h})e(v y_{i+\sigma h})\right|
                                                 \ge\epsilon
$$
have $m\bmod p^B$ in a fixed exceptional set containing at
most
$$
                  p^{B-a}\exp(-\epsilon^2 H/16)                   \tag{8}
$$
extensions of each prescribed lower residue. In fact allow
all angular intervals by taking all cyclic consecutive
sublists of the unperturbed sorted angles, at cost
$O((H+1)^2)$ in the number of masks. Use also a fixed
sufficiently fine net of possible phases z. This changes
only the absolute constant in (6). Every such date has
$W(m)\ge3\epsilon H/4$. Apply (4) and Markov's inequality
in the single prescribed lower residue class, decreasing c
if needed.

## 4. Lower frequencies

For example take $j=0$, $q=3^H$ and assume $q\le v$.
Put $\Delta=\epsilon^2 H/16$ and
$K=\lfloor q\exp(-\Delta/2)\rfloor$. Then (2) implies
$$
       \sum_{1\le l<K}\left|\frac1N\sum_{i<N}e(lv y_i/q)\right|^2
                          \gg\exp(\Delta/2).                     \tag{9}
$$
Thus even after lowering the frequency ceiling by an
exponential factor there must be a surplus in the **sum**
of energies, with spacing $v/q\ge1$.

Indeed, if $P_r=\Pr(m\equiv r\bmod q)$, Jensen gives
$\sum P_r^2\ge\exp(-H(P))\ge\exp(\Delta)/q$, where
$H(P)$ denotes the Shannon entropy of that distribution.
Two independent dates have equal residues and fractional
parts of $v y$ in the same half of the unit interval with
probability at least $\frac12\sum P_r^2$. On these pairs
the distance of $v(y_i-y_{i'})/q$ to the nearest integer
is at most $1/(2q)$. The Fejér kernel
$K^{-1}|\sum_{0\le l<K}e(lx)|^2$ is nonnegative everywhere
and at least $4K/\pi^2$ on that range by the sine bounds.
Averaging and removing the unit constant term gives (9).
The same argument applies at $q=2^{\lceil H\gamma\rceil}$,
or at the product of the two moduli with twice the entropy
loss by subadditivity and the Chinese remainder theorem.

A coefficient at a bounded gap from the integer scale need
not contradict any of these bounds for a sparse list. In
particular (9) alone gives no uniform positive lower bound
on an individual coefficient in the smaller band. Neither
a universal limit for the lowest bits nor descent follows
from this argument.
