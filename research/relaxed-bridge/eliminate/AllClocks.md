# An unrestricted comparison clock on a growing initial run

**Explore · PROPOSED.** This extends [Kraft](Kraft.md) using
elementary binary statistics and a deterministic count of visits.
No results about the density of eventual convergence are assumed.

Take $X\to\infty$ and any integer
$1\le B\le (\log_2 X)/100$. Sample uniformly from

$$
    X\le n<2X,\qquad 2^B\mid n+1.
$$

**Theorem.** A fraction at least $177/640-o(1)$ have the following
property. At every date $0\le b\le B$ of the unedited trajectory
and every trajectory with just one violation, the endpoint $Y$ has
**no** ordinary predecessor $0<m<n$ at **any** comparison clock.
Dates are counted in halvings, using the conventions of
[Kraft](Kraft.md). The error tends to zero uniformly over this range
of $B$.

For $B\ge55$ every one of these starts has a two-violation meeting
below itself within 55 halvings by [Two](Two.md). This separates
one edit from two even when the ordinary comparison clock is
unrestricted. The forward horizon remains bounded by $B$. The
fraction is relative to the given progression.

## Typical short falls on two ranges

Write $R=\lfloor X^{0.98}\rfloor$ and
$L=\lfloor 0.6\log_2 X\rfloor$. Among **all** positive integers
up to $Z=100X^{1.006}$, only $O(X^{0.989})$ fail to hit $[1,R]$
within $L$ ordinary shortcuts. The same estimate with $O(X^{0.983})$
holds up to $2X$.

Indeed every complete block of $2^L$ consecutive integers realizes
every length-$L$ parity word once. Inductively the two lifts of a
binary prefix differ at the next departure because after that prefix
their values differ by a power of three, which is odd. Thus the fraction with
more than $3L/5$ odd departures is at most $\exp(-L/50)$ by
Hoeffding's inequality. This is $O(X^{-0.017})$ since
$\log 2<0.7$. The incomplete block costs at most $2^L$.

A start avoiding the small interval through date $L$ with at most
$3L/5$ odd departures would end at most at

$$
     Z\cdot 2^{-L}3^{3L/5}\exp(L/(3R)).
$$

Each odd step contributes a relative correction at most
$1+1/(3R)$. Using $\log_2 3<27/17$, the display is $o(R)$,
a contradiction.

## Removing long histories without any independence hypothesis

For a fixed terminal date and edit choice, the endpoint $Y$ in our
progression is injective in $n$. It has the form
$3^a(n+1)/2^b-c$ of [Kraft](Kraft.md), with $a\le b+2$,
$c\ge1$. In particular

$$
     0<Y\le 9(2X+1)(3/2)^B \le Z.
$$

Call a seed small if it is at most $R$. Take the set of all small seeds
and all exceptional starts up to $2X$ from the short-fall estimate.
Its size is $O(X^{0.983})$. Any point reached from $m\le 2X$ after
at least $L$ ordinary steps lies in the forward union of these seeds.
Either $m$ was exceptional or it passed a small seed by then.

For each seed follow its unique ordinary trajectory until the next
positive-time visit to $[1,R]$, stopping just before that visit. Include
the initial seed. This segment can be infinite. The union of the segments
covers the entire forward union, since every later low value is itself
a seed. On each segment, at most $L$ positions above $R$ can be
within $L$ steps of their next low visit. These are among its last $L$
positions. An infinite segment contributes none of them.
Consequently the number of distinct points in the union up to $Z$ is
at most

$$
       R+O(LX^{0.983})+O(X^{0.989})=O(X^{0.989}).
$$

This deterministic argument also handles cycles. It does not charge
an unbounded number of visits to any exceptional seed.

By injectivity, all comparison clocks at least $L$ together cost at
most $O(X^{0.989})$ starts for the fixed endpoint choice. A union bound
over even $O((1+B)^2)$ choices costs $o(X/2^B)$ since
$X/2^B\ge X^{0.99}$. In fact the final date $B$ suffices by continuing
both paths ordinarily after any earlier meeting.

Finally take $\epsilon=1/20$ in [Kraft](Kraft.md). Its
$D=\lfloor (19/20)\log_{57/20}(X/2^B)\rfloor$ is at least $L$
since $\log_2(57/20)<1.55$. Comparison clocks below $L$ have at most
$D$ odd inputs, so that theorem handles them. This proves the stated
bound with no restriction on the comparison clock.
