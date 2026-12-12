# A positive decomposition with bounded error at every log width

**Proposed written theorem.** Here we scale reciprocal mass by
$\sqrt n$ before estimating errors. The error below stays bounded
as the window shrinks to a fixed ratio around $R=(4/3)^{n/2}$.
Use [TAO](../harmonic/TAO.md) and the calculation on strict cells
in [INTERVALS §1](../renewal/INTERVALS.md), with its external
input Tao's Proposition 7.3. We use natural logarithms.

## 1. Cutting at the first maximum

Let T be the shortcut map on the positive integers. Write
$q_t$ for the first t odd count, $r_t=2q_t-t$, and put
$$
 \beta=11/20,\quad\theta=2\beta-1=1/10,\quad
 a=\tfrac12\log3,\quad \nu=\log2-a,\quad
 R(t,h)=2^t3^{-h},\quad R=R(n,n/2)
$$
with n even. Write $\phi$ for the standard Gaussian density.

For an integer $y\ge3$, let $A_y(t,h)$ consist of starts x with
$T^t x=y,\ q_t(x)=h$ and
$$
         \beta t-h>\beta i-q_i(x)\qquad(0\le i<t).
$$
The empty path is included. These are strict cells. On such a path
set $U=x/(yR(t,h))$. Uniformly,
$$
        U\in[c_*,1],\qquad 1-U\ll 1/y,\qquad c_*>0.              \tag{1}
$$
Indeed every nonempty suffix has odd fraction below $\beta$.
Its homogeneous multiplier at length l is at most
$(3^\beta/2)^l$, so the accumulated positive affine correction
is bounded by an absolute constant. The path is simple. It never
hits the standard pair, and any repetition would make the last
lap a suffix of odd fraction greater than $\beta$, by
[CURRENT §4](../harmonic/CURRENT.md). The finite simple-path
reciprocal bound of [ONE_GRADE §1](../renewal/ONE_GRADE.md)
bounds the product of $3v/(3v+1)$ over all odd departures v
below by an absolute positive constant. This proves (1).

For a path of length n with $q_n=n/2$ and $T^nx>2$, cut at
the first maximum of $\beta i-q_i$ for $0\le i\le n$.
Write $t=n-j$ for the cut date and $y=T^t x$. The prefix lies
in $A_y(t,h)$ where $h=n/2-q_j(y)$. The suffix satisfies
$$
   T^j y>2,\qquad r_i(y)\ge\theta i\quad(1\le i\le j).             \tag{2}
$$
Conversely these conditions and the strict prefix give exactly
this cut. For fixed y the admissible j are an initial interval,
possibly infinite. Always impose $0\le j\le10n/11$ in addition,
since $\beta j\le q_j(y)\le n/2$. In particular $t\ge n/11$.

Put
$$
    v_j(y,U)=\log(yU)+a r_j(y)-\nu j.
$$
Then $\log(x/R)=v_j(y,U)$ exactly. Define the reciprocal row
of a strict cell by
$$
       B_y(t,h;I)=y\sum_{x\in A_y(t,h),\ U\in I}1/x .
$$
Here I is any real interval, and the row is zero at impossible
grades. Each contribution in the following decomposition will
be nonnegative for nonnegative terminal tests.

## 2. Uniform local estimate

There exist positive finite measures $\Lambda_y$ on $[c_*,1]$
of uniformly bounded mass such that for every fixed $N>0$,
$t=n-j$, $h=n/2-q_j(y)$ and all indicated j satisfying (2),
$$
 \boxed{\displaystyle
 \sqrt n B_y(t,h;I)=
  2\phi(r_j(y)/\sqrt n)\Lambda_y(I)
       +O_N\big(n^{-1/2}(1+j/\sqrt n)^{-N}\big).}                  \tag{3}
$$
In particular the error applies to **moving intervals**, uniformly
in the terminal integer. Also, with $A(y)$ the limit of the
strict rows in [TAO §4](../harmonic/TAO.md),
$$
 \Lambda_y(\mathbb R)=A(y)+O(1/y),\qquad
 \Lambda_y(\mathbb R)\gg1\quad(3\nmid y).                         \tag{4}
$$
The latter assertion follows by comparison with the unweighted
normalized counts, since $U\le1$. Recall that $A(y)$ is a
uniform limit of bounded functions periodic modulo powers of 3.

To verify (3), write $P f(h)=(f(h)+f(h-1))/2$.
With the test I held fixed there is an **equality**
$$
 B_y(l+1,\cdot;I)=P B_y(l,\cdot;I)+E_{l,y}(\cdot;I),
       \qquad \sum_h |E_{l,y}(h;I)|\ll_A (1+l)^{-A}               \tag{5}
$$
for every A. Here and below E may be signed. For details,
write the normalized counts with weight $1/U$ and normalization
$1/R(l,h)$. Prepending an even step preserves U. Prepending
an odd step to x replaces $x/R(l,h)$ by $(x-1/2)/R(l,h)$
and occurs only at $x\equiv2\bmod3$. Its weight multiplier
in the unmarked normalized count is $3/2$. The extra cost of
the U shift in the interval test is $O(1/R(l,h))$ by spacing.
The change in the $1/U$ factor costs the same by (1), the
bounded normalized counts and the mean value theorem. One may
extend $1/U$ constantly below $c_*$ before deleting invalid steps.
Since $R(l,h)\ge(2/3^\beta)^l$ in the old row these costs are
exponentially small. For the deletion at old score
$0<\beta l-h\le1-\beta$ use the exponential bound at low scores
in TAO §4. The signed cost of selecting the correct trit is
rapidly small in l by [INTERVALS (3)](../renewal/INTERVALS.md)
and partial summation with the monotone bounded factor $1/U$.
That argument at $\beta=11/20$ also follows directly from
TAO §4, splitting its enclosing interval at the two endpoints
of the test. Adjust A to absorb the number of grades. This
proves (5), including bounded l by changing constants.

The measures $\sum_h B_y(l,h;\cdot)$ converge uniformly on
intervals by (5). They have bounded mass and largest atom
$O((l+1)(3^\beta/2)^l)$ since for a fixed grade a fixed U
determines at most one start. The limit is therefore an
atomless measure $\Lambda_y$, by uniform convergence of the
distribution functions. This gives (4) by (1).

For clarity, the binomial expansion of (5) yields, for
$w=(2h-t)/\sqrt t$ and $\pi_s(b)=2^{-s}\binom sb$ extended by zero,
$$
 B_y(t,h;I)=\frac{2\phi(w)}{\sqrt t}\Lambda_y(I)
                    +O_N\big(t^{-1}(1+|w|)^{-N}\big).
$$
Indeed each signed coefficient injected at row $l\le t/2$ and
grade $0\le v\le l$ multiplies $\pi_{t-l}(h-v)$.
Stirling's formula in the central range and the binomial tail
outside give the Gaussian approximation with pointwise error
$O_N(t^{-1}(1+|w'|)^{-N})$ for $w'=(2h-2v-t+l)/\sqrt{t-l}$.
For example apply Stirling for $|w'|\le t^{1/12}$, and use
the exponential tail elsewhere. Replacing $\sqrt{t-l}$ by
$\sqrt t$ and $w'$ by w costs
$O_N(t^{-1}(1+l)^{N+2}(1+|w|)^{-N})$, by the mean value
theorem and $|w|\le |w'|+O(l)$. Sum by (5), including the
initial row. Terms injected later cost $O_A(t^{-A})$ for any
A, also in the total limiting mass. This argument applies
for $|h|\le 12t$, sufficient here, so the rapid error fits
the displayed bound. Finally $2h-t=-r_j(y)$,
$\theta j\le r_j(y)\le j$ and $t\ge n/11$. In the leading
Gaussian, changing t to n in the scale and argument costs
$O_N((j/n)(1+j/\sqrt n)^{-N-1})$ after multiplication by
$\sqrt n$. This proves (3).

## 3. Summing at the scale of one octave

Take any interval J in $[-B,B]$, $1\le B\le\sqrt n$, and
$|F|\le1$ on positive integers. Write $M_n(F,J)$ for
$$
      \sqrt n\sum_{\substack{q_n(x)=n/2,\ T^nx>2\\
                              \log(x/R)\in J}}\frac{F(T^n x)}x .
$$
For every y at least 3 retain just the j in §1. Then
$$
 \boxed{\displaystyle M_n(F,J)=
    \sum_{y\ge3}\frac1y\int\sum_j
     2\phi(r_j(y)/\sqrt n)F(T^jy)\mathbf1_{\{v_j(y,U)\in J\}}
                                     \,d\Lambda_y(U)+O(1).}       \tag{6}
$$
In fact the part of the error with $j\ge\lfloor\log_2 y\rfloor$
and $y\ge Y$ is $O(Y^{-\eta})$ for some fixed $\eta>0$.
For the other part it is $O((1+B)/\sqrt n)$.

To see this insert (3) in the exact cut. Call a term **late**
if $j\ge i=\lfloor\log_2 y\rfloor$, **early** otherwise.
For late terms, eligible y satisfy (2) through i. A complete
binary period therefore bounds their count on the octave by
$O(2^{(1-\eta)i})$ for some $\eta>0$ by a binomial tail.
Summing $n^{-1/2}(1+j/\sqrt n)^{-2}$ in j costs a constant,
and the sum of $1/y$ over eligible y with $y\ge Y$ is
$O(Y^{-\eta})$. For early terms $v_j\ge i\log2-\nu j+\log c_*$,
so only $O(1+B)$ octaves occur. For each such octave and
$j<i$ the harmonic mass of y satisfying (2) is $O(e^{-c j})$
by the parity bijection at length j. This proves (6).
The two estimates also apply before any cancellation in F.

## 4. Early terms

For $J=(-B,B]$, as $B\to\infty$ with $B\le\sqrt n$,
the early part of the sum on the right of (6) has size
$O(B)$ for $F=1$ and is $o(B)$ for $F(y)=2(y\bmod2)-1$.
For F equal to one the part is also $\gg B$ by j equal to
zero and (4). For the signed claim, the tail past j equal
to L costs $O(B e^{-cL})$. At fixed j, ignore bounded y
and replace the test by $\log y\le B$, losing $O_j(1)$ by
(1). Replace the mass by $A(y)$ using (4), again at bounded
cost. The mask of (2), apart from the automatic $T^jy>2$
for large y, depends on the first j bits of the parity word.
The next sign has average zero on every such mask, even
after multiplication by a bounded periodic function of
period a power of three, by the parity bijection and Chinese
remaindering. This applies also with the Gaussian multiplier
depending on the first j bits, uniformly in n at fixed j.
The harmonic sum of each fixed zero-mean periodic test is
bounded. Take successively arbitrarily close uniform periodic
approximations to $A(y)$ and then let L grow. This proves
the two assertions.
