# Two-sided bound beyond four times the odd minimum

**Explore · PROPOSED · written proof for review.** This uses the
finite-place Subspace Theorem via [Channel](Channel.md). The
application to arbitrary large primitive cycles also uses the
[irrationality input](Occupancy.md) in §4 of that file.
The argument adapts [Plasma AI's entropy replacement][pl] from
a different problem. The result allows cycles.

Write $\gamma=\log_2 3$, $\beta=\gamma-1$, $u=1-\beta$.
For $0\le v<\beta-u$ put
$$
         F=2^{2+v},\qquad H=1-u^2+uv,\qquad
         E(v)=\frac{29H-3\gamma}{26\gamma}.
$$
Take $k$ consecutive **distinct odd states** $x_i$ of the
ordinary Collatz map with $x_i\ge M$, $M\to\infty$.
If only $o(k)$ of them exceed $FM$, then
$$
                       k\le M^{E(v)+o(1)}.                       \tag{1}
$$
In particular a segment confined to $[M,4M]$ has length
at most $M^{0.467124+o(1)}$. Counting words in just one
direction as in [Strip](Strip.md) at $4M$ gave exponent
$(1-u^2)/\gamma=0.522248\ldots$.

For distinct odd segments with $k\to\infty$, $M\le k^{2+o(1)}$,
the fraction above $FM$ thus has positive lower limit for each
fixed $0\le v<v_*$, where
$$
     v_*=\frac{16\gamma/29-1+u^2}{u}=0.11256379\ldots .
$$
Indeed a subsequence with vanishing fraction forces $M\gg k$
by distinctness, and $E(v)<1/2$ contradicts (1).
Using $\mu(\log_2 3)=2$ as in [Occupancy §4](Occupancy.md),
any sequence of primitive positive integer cycles with growing
odd period satisfies
$$
    \liminf \frac{\max x_i}{\min x_i}
       \ \ge\  4\cdot2^{v_*}=4.32459129\ldots
$$
on odd states, and at least $12.97377387\ldots$ for the raw
map by taking the successor $3x_i+1$ at the odd peak. There is
no numerical onset in this argument.

## 1. Many windows with a common phase description

Use $\log=\log_2$, $n=\lceil\log_3 M\rceil$ and fix
$\lambda=3/13<\tau<1$. We can assume $k/n\to\infty$ by passing
to any sequence violating (1). Choose a window start among the
$k-O(n)$ dates with $n$ preceding states available and with the
next $n+m+1$ states available, where $m=\lceil\tau n\rceil$.
By averaging, a proportion $1-o(1)$ of these extended windows
have at most $o(n)$ states above $FM$, uniformly on that collection.
For example exclude those with an exceptional fraction exceeding
the square root of the global fraction, allowing the zero case.

Index a retained window from $0$ through $n+m$, and put
$$
 y_i=\log(x_i/M)=h_i+\theta_i,\quad
 h_i=\lfloor y_i\rfloor,\quad
 \epsilon_i=\log(1+1/(3x_i)).
$$
If $2^{l_i}x_{i+1}=3x_i+1$ at the odd step, then
$$
   c_i=\lfloor \theta_i+\beta+\epsilon_i\rfloor,\qquad
   \theta_{i+1}=\{\theta_i+\beta+\epsilon_i\},\qquad
   l_i=1+c_i+h_i-h_{i+1}.
$$
Here $c_i=0$ or 1 and $h_{i+1}\le h_i+c_i$. Every height
in the retained window is $o(n)$ uniformly: in the preceding
$n$ dates there was a state below or at the threshold, and a
run above it can climb by at most the run length.

Partition by $\theta_0$ in $n$ equal arcs and use the irrational
rotation by $\beta$ from the left endpoint of an arc as reference.
Every phase differs on the circle by at most $1/n+O(n/M)$.
Aside from $o(n)$ positions near $0,u,v$ in the reference rotation,
all carries and the maximum permitted height under the threshold
are determined by the reference phase. The count near a cut
is uniform by equidistribution, first using fixed neighborhoods
then shrinking them. We may record the actual carries and mark
the dates above the threshold at cost $o(n)$ bits, since
$\sum_{j\le o(n)}\binom{O(n)}j=2^{o(n)}$. Recording heights
on marked dates also costs $o(n)$ bits. For a run of $q$ such dates
the first height is at most 3 if preceded by an unmarked date,
and later increments are at most 1. There are at most $2^{O(q+1)}$
choices by counting the nonnegative downward deviations from unit
increments, whose sum is at most $q+3$. For a run starting at 0
we can include the marked part of the preceding $n$ dates in
this count. In particular a long but infrequent excursion is allowed.

## 2. Exact independent reference alphabets

Consider first an ideal reference segment, ignoring the few marked
and ambiguous dates. For a phase $\theta$ the carry is zero for
$\theta<u$, one otherwise. The height choices are 0 and 1, with
2 also allowed for $\theta<v$.
Pair every zero carry with the next date. These pairs are disjoint
since $u<\beta$, and the second phase is $\theta+\beta$.
Whenever $\theta<v$ also attach the preceding date. Its phase is
$\theta+u\in[u,\beta)$ since $v<\beta-u$. This date is a singleton
before attachment, since second dates of pairs have phase at least
$\beta$. The resulting groups are disjoint.

For length-one groups the exponent $a=1+c$ is 2 and there are
two choices. Pairs have exponents $(1,2)$ with three possible
height words $(0,0),(1,0),(1,1)$. Triples have exponents $(2,1,2)$
and eight possibilities: the two possible first heights allow
respectively three and five continuations. All crossing edges
allow every choice at the next group's first date, since the
carry is one and the first height is at most one.
The log count per date is therefore
$$
    (1-2u-v)+(u-v)\gamma+3v=H.
$$
The frequencies follow from uniform equidistribution. The
description applies separately to the first $n$ and the next $m$
departures. Discarding cut groups costs $O(1)$ positions.
Declare entire groups touching a marked or ambiguous position
exceptional, recording all their heights at $o(n)$ additional
cost because the unmarked heights are bounded. Broken end groups
and the last endpoint can be recorded the same way.
Thus we can fix all this data on at least $k\,2^{-o(n)}$
windows by pigeonholing. On these windows, the log sizes of the
product alphabets on the two portions are respectively
$Hn+o(n)$ and $Hm+o(n)$. Ignoring any remaining crossing
restrictions can only enlarge the alphabets. Every interval of
exponents $a_i=1+c_i$ has sum $\gamma$ times its length plus
$O(1+n/M)$, by telescoping the phases.

## 3. The two observations of the middle state

Choose uniformly among the windows just fixed. For a common
integer $L\ge2$ bounding all their heights with $L=o(n)$ put
$$
               w_i=2^{L-h_i}x_i,\qquad b_i=2^{L-h_i}.
$$
Now
$$
          2^{a_i} w_{i+1}=3w_i+b_i,\qquad
          2^L M\le w_i<2^{L+1}M .                               \tag{2}
$$
This is the reason for changing the scale using the **integer**
height. The coefficient of $w_i$ is always three and the
denominator is fixed by the common phase description. The digit
$b_i$ is additive and depends only on the height.

Let $W$ be the height choices on the standard groups of the
first $n$ dates. They determine $N$ of Channel and
$w_n\equiv y(N)\pmod{3^n}$ by (2). This gives at most $2^{o(n)}$
possible values of $w_n$ for any $W$. Each such integer gives
only one odd part $x_n$, which occurs at most once among all
our window centers. Hence
$$
              H(W)\ge\log k-o(n),\qquad
              D(W\Vert Q)\le nH-\log k+o(n).                    \tag{3}
$$
Here $H(W)$ denotes entropy, distinguished from the number $H$.

Conversely the next $m$ heights determine $w_n\bmod 2^t$ for
$t=\sum_{n\le i<n+m} a_i=\tau\gamma n+o(n)$ by unrolling (2)
and inverting $3^m$. The quotient $(w_n-y(N))/3^n$ takes at most
$2^{o(n)}$ values. Thus the next $m$ groups and $o(n)$ further
bits determine $f(N)$, so
$$
                        H(f(N))\le \tau n H+o(n).                \tag{4}
$$
Applying [Channel (2)](Channel.md) to (3) and (4) yields
$$
       2\log k\le (2H+\tau H-\lambda\gamma)n+o(n).
$$
Take the upper limit after dividing by $2\log M$, then send
$\tau\downarrow\lambda$. This gives exactly (1).

[pl]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L14335_binary_followers_from_correlated_digits/_proof.md
