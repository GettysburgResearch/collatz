# Observing binary windows together with the exact future

**PROPOSED written estimate.** At an ordinary random start
$1\le x\le X$ use $T(2u)=u,\ T(2u+1)=3u+2$. Write
$Q_n=Q_n(x)$ for the number of odd departures before date n.
Use
$$
 L=\log_2 X,\qquad \gamma=\log_2 3,\quad
 \mu=1-\gamma/2,\quad t_*=L/\mu .
$$
We give a transfer in sum norm that pays for the number
of observed windows, allowing unbounded alphabets at the
terminal date. The inputs are the progression and trit
comparisons of [WINDOWS §3](WINDOWS.md), with their stated
dependencies. Compare [INTERIOR](../renewal/INTERIOR.md)
for relative estimates on inverse cells.

## 1. Joint transfer

Fix $0<\delta<1/3$. Take a date
$$
                   0\le D\le t_*-L^{2/3}/2
$$
and mark parity positions in $[0,D)$ lying in at most r
intervals of length at most $L^\delta$, where r is fixed.
Define $J=\lceil L^{1/3}\rceil$. First suppose $D\ge J$
and all marked positions are before $D-J$.
In the following model use independent fair bits through
$D-J$, with count S, and define the real width
$$
                        Y=X3^S2^{-(D-J)} .
$$
Take a fresh uniform integer $z\le Y$ and run J actual steps
from z. If $Y<1$ use arbitrary default data. Then for every A
the following laws differ in sum norm by $O_{A,r,\delta}(L^{-A})$,
uniformly in dates and positions,
$$
 \boxed{\begin{split}
 &(\text{marked bits from }x,\ Q_D(x),\ T^D x),\\
 &(\text{same positions of the fair bits},\
                           S+Q_J(z),\ T^J z).
 \end{split}}                                                       \tag{1}
$$
If the endpoint $T^D x$ is omitted, one may mark anywhere
in $[0,D)$ without the final gap, and compare with the marked
bits and total count of **D fair bits**, with the same errors.
This also works for $D<J$.

If $D\asymp L$ and the original gap condition holds, for any
event E of the marked bits and any event F of the terminal pair,
$$
 \boxed{\displaystyle
  \Pr_X(E,F)=\Pr_{\rm fair}(E)
           \big(1+O_r(L^{\delta-5/12})\big)\Pr_X(F)
                    +O_{A,r,\delta}(L^{-A}).}                    \tag{2}
$$
Constants in the relative error can also depend on the
comparison in $D\asymp L$. Thus the conclusion permits
conditioning on an arbitrary polynomially likely event
of the data $(Q_D,T^D x)$, including arbitrary future
events determined by that pair. It does **not** give a
relative bound if the marked pattern itself has exponentially
small probability.

## 2. Proof of the comparison

Read the input from left to right, replacing consecutive
pieces by fair bits. The width after j replaced letters with
count s is $W=X3^s2^{-j}$, with the unread path started
at a fresh uniform integer at most W. Under the independent
law the probability of ever having
$\log_2 W<cL^{2/3}$ before D is $O_A(L^{-A})$ for every A
and some fixed $c>0$, by the binomial tail and a union
bound. We may charge these exceptional prefixes at that
cost throughout. Formally define the remaining expected
test for each prefix, bounded by one in modulus, using
the actual experiment at width W. Each one-step or block
comparison below replaces it by the average for the extended
prefix. Telescope these errors under the fair law of the
prefix. Thus it suffices to bound the exceptional probability
under that law.

Let $H=\lceil L^\delta\rceil$. An unmarked step can be
peeled if at least H further unmarked steps remain before
the next mark or the terminal date. Indeed split by parity
and use [TAO (1)](../harmonic/TAO.md) on pieces of length
$2^H$ in the upper branch to remove its trit, as in
[WINDOWS §3](WINDOWS.md). The remaining test can be any
bounded function of the grade and state after H further
steps. The cost is $O_{A,\delta}(L^{-A})$ per replacement
for every A. The model then picks one fair bit and uses
the new width $W/2$ or $3W/2$.

When a marked window is within H steps include that initial
gap in the block to be replaced. We describe the grouping
so that a much longer unmarked interval immediately follows
the block. Merge overlaps first. Choose $\xi>0$ such that
$\delta+(r+1)\xi<1/3$. After including l windows,
the current block has length $O_r(L^{\delta+(l-1)\xi})$,
starting with $l=1$. If the gap to the next mark is at least
$B=\lceil L^{\delta+l\xi}\rceil$, stop. Otherwise include
the gap and the entire next window. The last window always
has enough spare steps because the final gap is at least J.
This yields the claimed arrangement, allowing fixed factors
depending on r in the initial window lengths.

For a grouped block of length k, the k actual parities of
a uniform start at width W have sum-norm error
$O(2^k/W)$ from fair. Given a word with q ones, the state
after k steps ranges uniformly in a single class modulo
$3^q$ in
$$
                 (\Delta,\Delta+W'],\qquad
       W'=W3^q 2^{-k},\qquad 0\le\Delta\le(3/2)^k .
$$
Removing the shift has exponentially small cost, as in
WINDOWS. In the output interval partition into pieces of
length $2^B$ with a shorter remainder. Replacing the
conditional class in each piece by the uniform law there
does not require any frequencies in the terminal test.
Indeed the next B steps have no marks, and
[PROGRESSIONS (1)](../local/PROGRESSIONS.md) preserves
**both** their grade and their endpoint. Its error is
$O_{A,r,\delta}(L^{-A})$ since
$(1+\log 3^q)/B\ll_r L^{-\xi}$. The normalized piece weights
differ by $O(3^q2^{-B})$ in sum, plus negligible end effects
since $\log_2 W'\gg L^{2/3}$. This permits restarting the
unread path immediately after the observed block with a
uniform integer up to $W'$. The B spare steps remain unread.

These replacements through date $D-J$ cost the stated
error in (1) after summation, increasing A. For the
count-only variant with unrestricted positions, the
binary period suffices if $D\le(3r+3)J$. Otherwise choose
an unmarked interval of length $2J$ among the last
$(3r+3)J$ steps, possible by the bound on the number
and lengths of windows. Cut inside it with J unmarked
steps on either side. Apply (1) at the cut, recording
the other marked bits after the cut from the terminal
state. In that model the last J steps to the cut and
the entire continuation have length $O_r(J)$. From the
fresh uniform integer they give independent fair bits
up to exponentially small error by the binary period
and the width bound. This proves that variant.

## 3. Relative comparison with a terminal test

In the model of (1) condition on any one prescribed pattern
of the m marked bits, with l ones. The only effect of this
pattern on the terminal pair is through
$S=l+{\rm Binomial}(D-J-m,1/2)$ in place of
$\operatorname{Binomial}(D-J,1/2)$. Let $n=D-J\asymp L$.
For any $s$ with $|s-n/2|\le L^{7/12}$ the ratio of point
masses is
$$
 2^m\,\frac{(s)_l(n-s)_{m-l}}{(n)_m}
                =1+O_r(L^{\delta-5/12}),
$$
using falling factorials. Indeed each of the m factors
differs from one by $O(L^{-5/12})$ after inserting its
factor two. The excluded tails are smaller than any
inverse power under either law since $m\le r L^\delta$.
Thus the conditional model probability of any F differs
from its unconditional value by at most its value times
the relative error plus a rapidly decaying absolute error.
Average over the patterns in E, then apply (1) to the
joint test and to F alone. This proves (2).
