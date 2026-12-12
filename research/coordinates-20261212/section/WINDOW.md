# Reading cycle basins from a real line in the solenoid

**PROPOSED written theorem with a Lean-checked finite exclusion.**
Use the finite projected functions $h_n$ of [CROSS](CROSS.md)
with **unit** seed. Use the indicated half-open rectangles
in defining their values, including on exceptional lines.
Here we sample a line of zero Haar measure. Write
$$
     f_n(u)=h_n(\pi(-u,0)),\qquad u>0,\qquad
     \nu=\log 2-\tfrac12\log3,\qquad L=2\nu=\log(4/3).
$$
These are natural logarithms. Let $p_1$ be the natural
density of positive integers reaching 1 under the shortcut T.
Set $\phi(s)=(1-|s|/L)_+$. For any sequence $r_n$ with
$r_n\to\infty$ and $r_n\le (\nu-1/9)n$, we claim
$$
 \boxed{\displaystyle
    \lim_{n\to\infty}\frac1L\int_0^\infty
          f_n(u)\phi(\log u+\nu n-r_n)\,\frac{du}u=p_1.}           \tag{1}
$$
The integral uses a window of **bounded** logarithmic width.
Under the positivity input below the conjecture is equivalent
to the limit being one, even along just one such sequence.
This is a different sampling regime from a Haar integral,
where the finite density always has mass one.

More generally for each positive integer cycle C write p for
its period, $k_C$ for the number of odd departures in a lap,
$$
     \nu_C=\log2-(k_C/p)\log3 ,
       \qquad p_C=\text{natural density of its basin}.
$$
The macroscopic version, for $0<b<a<\nu$, is
$$
 \boxed{\displaystyle
    \lim_{n\to\infty}\frac1n\int_{e^{-an}}^{e^{-bn}}
                           f_n(u)\,\frac{du}u
       =\sum_{C:\nu_C>b}\frac{\nu p_C}{\nu_C}
                        \big(\min(a,\nu_C)-b\big) .}              \tag{2}
$$
The sum is finite. The rates and the total basin mass at
each rate are recovered from the changes in slope, including
the ordinary cycle from the highest interval. Escape
contributes no positive rate.

We use [MARKED](MARKED.md), including its external input
from Tao, and the natural density consequence of
[RENEWAL](RENEWAL.md) for first visits. As there, positivity
of the density of a failed basin if a failure exists uses the
[ProofAtlas fixed-target result](https://www.proofatlas.ai/proofs/artifact.collatz.predecessors_positive_lower_density.v001.html).
Only this last step needs that external result, whose Lean
build is not replayed here. The estimates do not require (S).

## 1. An exact formula and a finite moving cutoff

For an integer x put $K_n(x)$ equal to its number of odd
departures in n shortcut steps and set $A_n(x)=3^{K_n(x)}/2^n$.
Then
$$
        f_n(u)=\sum_{x\ge1}
                  1_{\,A_n(x)(x-1)<u\le A_n(x)x}.                \tag{3}
$$
To see this, take a word with slope A and intercept
$I/2^n$ as in CROSS. The trit coordinate of a lift of the
target is an integer y. The decoded seed has trit coordinate
$x=(2^n y-I)/3^d$, necessarily an ordinary integer by trit
integrality. Its real coordinate $x-u/A$ lies in $[0,1)$
just on the indicated interval. The word is forced by x
in physical order and $y=T^n x$. Conversely every such
integer gives one lifting word and point. Thus the formula
holds with the stated endpoint convention. For a fixed d
there is at most one possible x. For instance at
$u=3^j2^{-n}v$ the count is exactly the number of integers
l with
$$
            l+K_n(\lceil 3^l v\rceil)=j ,
$$
so this uses just one string of ternary digits at varying
lengths.

There is an exact range of stability:
$$
    6u\le(9/10)^n\quad\Longrightarrow\quad
              f_{n+2}(3u/4)=f_n(u).                              \tag{4}
$$
Every contributing x on either side already has $T^n x$
in $\{1,2\}$. Indeed otherwise all odd inputs before n
are at least three, so $T^n x\le A_n(x)x(10/9)^n$.
As $x-1\ge x/2$, the left endpoint in (3) is at least
$\tfrac12(9/10)^n$, and it decreases by at most a
factor four in two more steps. This excludes both
contributions. On the cycle the slope over two steps
is $3/4$. [Window.lean](Window.lean) checks the exclusion
and equality separately for each x for rational u by
clearing denominators, building after Section.lean.
The displayed argument applies to arbitrary real u.

## 2. Harmonic mass at a fixed first-entry time

Here we give the marked assertion needed for a bounded
width in (1). Fix one cycle C, and for x in its basin let
t be the first entry time and y the point of entry. Put
$$
 c(x)=\begin{cases}1&2\mid x,\\3x/(3x+1)&2\nmid x,\end{cases}
 \qquad
 d_t(x)=\sum_{i<t}\log c(T^i x).
$$
At all first entries $-C_0\le d_t(x)\le0$ with an absolute
constant. Indeed the preceding states are distinct and
the interval packing in [CLOCK §3](CLOCK.md) bounds the
sum of their reciprocals by an absolute constant on
summing over octaves. Use the finite measures
$$
            P_{t,y}=\sum_{x:\ {\rm first}\ (t,y)}
                              \frac1x\,\delta_{d_t(x)} .
$$
There are limits $P_y$ in bounded Lipschitz norm with
$$
       \sum_{t\ge0}\sum_{y\in C}
                   \|P_{t+1,y}-P_{t,y}\|_{\rm BL}<\infty ,
                 \qquad \sum_{y\in C}P_y(1)=\nu p_C.              \tag{5}
$$

For the first assertion take the two possible predecessors
of each z at first entry label $(t,y)$. Their weights are
$1/(2z)$ and $1_{z\equiv2\bmod3}3/(2z-1)$. Exclude the
predecessor on the cycle itself at time zero. The change
in the mark is at most $O(1/z)$, and replacing $2z-1$
by $2z$ in the denominator also costs a summable error
in the weighted difference. We are left with the labels
of z weighted by
$$
            \frac{3\,1_{z\equiv2\bmod3}-1}{2z}.
$$
On the octave $X=2^m\le z<2X$ this costs $O_A(m^{-A})$
in the sum of bounded Lipschitz norms for every A.
Here are details of the use of the extra trit.

Separate $z=2^i w$ with w odd, discarding $i>m/4$ at
exponentially small cost. Take $h=\lfloor m/32\rfloor$
odd transitions from w. Outside an exponentially small
proportion the total divisions through h are at most
$m/2$, by the binary period test on the w interval.
All states through the cut are then at least $2^{m/4}$,
so they have not visited the fixed cycle for large m.
We may drop their contribution to the mark with error
$O(m2^{-m/4})$. The remaining first visit decision,
time, target and mark are determined exactly by the
output and the total at this cut, given i. The centered
initial trit of z is just a permutation of the initial
trit test of w. Apply MARKED as in [SURVIVAL §3](SURVIVAL.md)
on this w interval, of length at least $2^{3m/4}$.
One may partition it into polynomially many equal pieces
to freeze $1/z$ with relative error $O_A(m^{-A})$.
The comparison errors for incomplete periods and shifted
endpoints remain exponentially small. Choosing an
independent bounded Lipschitz test for each label gives
the asserted norm bound. This proves summability, and
compact support gives the claimed limiting measures.

For identification of the mass use $H(s)=\sum_{x\to C}
x^{-1-s}$ for real $s>0$. Natural density gives
$sH(s)\to p_C$ by partial summation. The density exists
by RENEWAL applied to the finite set of odd representatives
of C in the erasing section. Reaching that set implies
eventual entry to C by the section rule. Conversely the
section visits each next odd representative after its
finite string of erasures. Removing the initial even
steps is handled by the geometric tail of the valuations.

Let $B_t(s)$ be the sum defining $H(s)$ restricted to
first-entry time t and put
$$
        m(s)=2^{-1-s}+\tfrac13(3/2)^{1+s}.
$$
Then
$$
     (1-m(s))H(s)=B_0(s)+
                     \sum_{t\ge0}(B_{t+1}(s)-m(s)B_t(s)).
$$
The right side tends as $s\downarrow0$ to
$\lim_t B_t(0)=\sum_y P_y(1)$. Indeed the very same
predecessor calculation leaves only an absolutely summable
correction and the centered trit times $z^{-1-s}$
with bounded coefficient, grouped by octaves. The
summable bounds above are uniform for $0\le s\le1$
by freezing this weight in place of $1/z$. They justify
continuity of the sum with the labels retained. Since
$1-m(s)=\nu s+O(s^2)$ this proves (5).

## 3. The full range of cycle rates

Telescoping $A_n(x)x=T^n x\,\exp d_n(x)$ gives
$$
         \nu_C=-\frac1p\sum_{y\in C}\log c(y)>0.
$$
In particular $\nu_C\le 1/(3\min C)$, so only finitely
many cycles can attain any given positive lower bound.
The cycle of 1 has rate $\nu$ and all others have rate
at most $\log(10/9)<1/9<\nu$, by the lower bound three
on their odd states.

If no state has repeated by time n then (3) with $x>1$
has lower endpoint bounded below absolutely by packing
as above. If the cycle was entered at $t\le n$, packing
up to t and the nonpositive correction over at most one
partial lap (also bounded by packing) give
$$
        A_n(x)(x-1)\ \ge\ c_* e^{-\nu_C(n-t)}
                       \qquad (x>1)                              \tag{6}
$$
with absolute $c_*>0$. Hence only cycles with
$\nu_C\ge b/2$ can appear for large n in (2).
For any of this fixed finite list of cycles, the upper
endpoint is also at most $O_C(e^{-\nu_C(n-t)})$.
The interval for $x=1$ is below the window for large n
since $a<\nu$.

For each contributing x the length in logarithmic
measure is $\log(x/(x-1))=1/x+O(1/x^2)$. Apart from
$O_C(1)$ dates t at the boundaries, we can therefore
test just $bn\le \nu_C(n-t)\le an$ and count mass
$B_t(0)$. The boundary costs are bounded by (5) and the
sum of all $1/x^2$ errors is bounded. Now average the
convergent masses in that interval of dates to get (2),
also when an endpoint equals a cycle rate.

## 4. The single period test

On the support in (1) the finite cutoff (4) applies for
large n because $\log(10/9)<1/9$. The input one and
every fixed input visiting the ordinary cycle eventually
leave the window as $r_n\to\infty$. Write $y\in\{1,2\}$
for the first point hit, and for $l\ge0$ let
$$
         B_l^*(y)=e^{\nu l} A_l(y).
$$
This has period two. The logarithm of the upper endpoint
of (3), plus $\nu n-r_n$, is exactly
$$
      \nu t-r_n+\log(y B_{n-t}^*(y))+d_t(x).
$$
The test is Lipschitz, so it suffices to put mass $1/x$
at this endpoint with error $O_L(1/x^2)$ per input
$x>1$. The sum of errors tends to zero by the fixed-input
observation and dominated convergence. All relevant
values of t differ from $r_n/\nu$ by a bounded amount,
tend to infinity, and stay away from n by a growing
amount. Replace the finitely many $P_{t,y}$ by $P_y$
at cost $o(1)$ by (5). Extend the test sum over t to
all integers, interpreting $B_l^*$ periodically. For
each parity, y and mark, the sum of the tests is one
because
$$
                  \sum_{i\in\mathbb Z}\phi(s+iL)=1.
$$
Thus the unnormalized answer is $2\sum_yP_y(1)+o(1)$,
which proves (1). A failure to reach one supplies an
odd trit-unit target in the failed orbit; all positive
predecessors fail. As in RENEWAL §4 the cited fixed-target
positivity gives $p_1<1$. The converse is immediate.
Neither (1) nor (4) supplies an evaluation of the integral
at the required limiting mass.
