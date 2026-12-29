# Ordinary first-visit counts close to the typical time

**Explore · PROPOSED.** The lower bounds use [Coefficient](Coefficient.md)
and the upper bounds use [Cone](Cone.md). The main point is a
quadratic power saving for the **slow** side under a finite
logarithmic bound in a single basin. [Dichotomy](Dichotomy.md)
only requires some power saving. We give the leading constant,
matching the inverse construction. We do not assert the finite
logarithmic bound, including at target one.

## 1. Two tails

Use $T(2v)=v,\ T(2v+1)=3v+2$ and let $\tau_y(x)$ be the first
time at the fixed positive odd unit $y$, taken to be infinite
if there is no visit. Put
$$
 L=\log2,\quad D=\log3,\quad G=2L-D=\log(4/3),\quad
 \gamma=D/L,\quad c_0=2/G.
$$
In this note $x$ ranges over $[X,2X)$ and **only finite visits
are counted**. Let $F_+(c),F_-(c)$ be the limsup of
$\log(1+\#)/\log X$ for the tests
$\tau_y(x)>c\log x,\ \tau_y(x)<c\log x$ respectively. Write
$\underline F_\pm$ for the liminf. Use
$$
 a(c)=\frac{cD}{cL-1},\qquad
 H(a)=a\log a-(a-1)\log(a-1),\qquad
 E(c)=\frac{H(a(c))-D}{a(c)L-D}.
$$

1. For $1/L<c<c_0$ we have
   $\underline F_-(c)=F_-(c)=E(c)$.
2. Suppose there is a constant $C_y<\infty$ with
   $\tau_y(x)\le C_y(1+\log x)$ whenever the visit is finite.
   For $t\downarrow0$ we have
   $$
   \begin{aligned}
       E(c_0+t)&\le\underline F_+(c_0+t)\le F_+(c_0+t)\\
         &\le E(c_0+t)+O_y(t^3\log(1/t)),\\
       E(c_0+t)&=1-\frac{G^3}{4D^2}t^2+O(t^3).
   \end{aligned}                                                  \tag{1}
   $$
3. If that hypothesis fails, $F_+(c)=1$ for every $c>c_0$
   by [Dichotomy](Dichotomy.md).

These conclusions hold with each fixed residue class imposed.
The order of limits in (1) is first $X\to\infty$ at fixed $t$.
We make no uniform estimate for shrinking $t$.

## 2. Clock identities, lower bounds and the fast side

On any path to first visit with $q$ odd departures and $k$
shortcuts the exact identity is
$$
    kL-qD=\log(x/y)+\sum_{\text{odd departures }v}
                                 \log(1+1/(3v)).                 \tag{2}
$$
The final sum is $O(\log(q+1))$ by distinctness. When
$k=O(\log X)$, writing $B=\log(2X)$, the threshold for $q/B$
therefore tends to $u(c)=(cL-1)/D$. The lower bounds for both
sides follow from the construction in [Coefficient §2](Coefficient.md).
For the slow side take the construction parameter $a$ slightly
below $a(c)$, still above $a_*$. For the fast side take $a$
slightly above $a(c)$. In that construction $q/B$ tends to
$1/(aL-D)$ as the fixed cost tolerance tends to zero after
$X\to\infty$. Indeed there are exactly $n+1$ odd departures
in the word before placement. With a fixed modulus,
[Residues](Residues.md) uses a bounded number of additional odd
departures, the extra length coming from doublings within a gap.
Thus (2) gives the strict tests for sufficiently small tolerances.
Let $a\to a(c)$.

For $s>0$ put
$$
  \theta=1-2^{-s},\qquad \psi(s)=\log(2^s-1)-(s-1)D.
$$
With this geometric gap tilt an inverse word of $q$ gaps, total
$S$, has normalized weight
$$
        3^q (2^s-1)^q 2^{-s S}
                   =\exp\{q\psi(s)-s(SL-qD)\}.                  \tag{3}
$$
For $0<s\le1$, [Local (3)](../grid/Local.md) gives total
normalized weight $e^{o(q)}$ as an upper bound at $y$, since
it is a positive integer unit. The inverse word followed by
$k-S$ initial forward halvings specifies the launch. In the
fast count $k=O(B)$, and we sum over only polynomially many
triples $k,S,q$. By (2)–(3) and $\psi(s)<0$ for $s<1$,
$$
                F_-(c)\le s-\psi(s)u(c) .
$$
At $s=\log_2(a(c)/(a(c)-1))<1$ the right side equals $E(c)$
by substitution. The same identity holds near $c_0$ on the
slow side with $s>1$. Here $\psi'(s)=a(c)L-D=1/u(c)$,
$\psi(1)=0,\ \psi'(1)=G,\ \psi''(1)=-2L^2$. Differentiating
the identity at $c_0$ gives the expansion in (1).

## 3. An inverse bound on a segment

Take a finite forward segment of $k$ shortcuts with $q_i$ odd
departures through step $i$, and put
$$
             A_i=iL-q_iD,\qquad q=q_k .
$$
Require $A_k=\max_{0\le i\le k}A_i$. Inverting from its endpoint,
we have $q$ positive gaps, followed by possible doublings at
the launch end. Each reverse odd step uses its one inverse
shortcut and any doublings before it, giving the inverse
letter $v\mapsto(2^g v-1)/3$ for a gap $g$. Every prefix of
the gap word has excess $LS_i-iD\ge0$ by the maximum condition.

Fix $\widehat a\in(\gamma,2)$. For an integer $m\ge 2$ let $R$
be the largest total length of a collection of disjoint intervals
of the parity word of the segment, each of length at least $m$
and with odd proportion at least $1/\widehat a$.
There is $s_0>1$ such that for fixed $1\le s\le s_0$,
endpoint, $k,q$ and $R\le R_0$, the number of possible launch
integers is bounded by
$$
 \exp\{s A_k-q\psi(s)+\psi(s)R_0+\epsilon_m k+o_m(k)\},
                    \qquad \epsilon_m\to0.                      \tag{4}
$$
All errors are uniform over the endpoint and the specified
counts, at fixed $s$. The $o_m(k)$ may be taken bounded for
bounded $k$. At $s=1$ there is no restriction on $R$.

Here are the details. Split the inverse word at the last minimum
of $LS_i-iD$ over $m\le i\le q$. The remaining suffix has the
same prefix nonnegativity, so continue until fewer than $m$ gaps
remain. Each completed block of length $j$ is as in
[Cone §2](Cone.md) with $\sigma=\gamma$ and initial cutoff $m$.
Give each such block of total $U$ the weight
$$
               \min\big((2^s-1)^j 2^{-sU},3^{-j}\big).
$$
For a prescribed list of these lengths of sum $n$, total weight
on integral strings from any endpoint is at most $3^{-n}e^{o_m(n)}$.
Indeed the proof of [Cone §§2–5](Cone.md) applies with these
subprobabilities. The block maximum $3^{-j}$ is built in, the
geometric law has the required exponential tail and the final
segment restriction is at $\gamma$ regardless of $s$.
The polynomial count by numerator residues in Cone §2 uses only
this final restriction. Submultiplicativity, the convolution
argument and the distinct-carry count there use only these
three bounds and independent multiplication for a fixed list.
The cone slope stays at $\gamma$ even above the fair parameter.

Choose $s_0$ close enough to one that
$0\le\psi(s)<s(\widehat a L-D)$ throughout. The truncation
increases the log cost of a block by at most $j\psi(s)$ by (3)
and prefix nonnegativity. It does so only for $U<\widehat a j$.
Such blocks correspond to disjoint intervals in the parity word
of length $U\ge j\ge m$ with $j$ odd departures, so their sum of
$j$'s is at most $R_0$. Restoring original normalized weights
therefore costs at most $\exp(\psi(s)R_0)$. The uncompleted tail
costs at most $3^m$ in normalized mass by ignoring integrality.
Choosing the cuts in at most
$\sum_{i\le k/m}\binom{k}{i}$ ways costs $\exp(\epsilon_m k+o_m(k))$.
Each original normalized weight is at least
$\exp(q\psi(s)-s A_k)$ since $S\le k$, so (4) follows.


## 4. Forward cuts and the discarded count

Assume the bounded-time hypothesis in §1. Fix $0<t<1/2$ small,
$c=c_0+t$, and let $s$ be the optimizer in §2. In particular
$1<s\le s_0$ and $\psi(s)=O(t)$. Start with the size bound
$b=B$ for the natural log of the launch and use the following
procedure on its remaining trajectory to the first visit.

If $b\le M t^2 B$, stop, with $M$ a sufficiently large absolute
constant and $t$ sufficiently small after fixing $M$. Otherwise put $K=\lfloor b/L\rfloor$
and choose $k$ at the maximum of $A_i$ for
$0\le i\le\min(K,\text{time remaining})$, using the notation
of §3 on this segment. Count the segment through step $k$.

* When time remaining is at most $K$, the new state is at most
  $y$. Indeed the multiplier through the rest of the path is at
  least one by maximality, with nonnegative offset. Stop with
  this new state.
* Otherwise retain the launch only if $A_k\ge\eta b$, for a
  sufficiently small positive constant $\eta$ fixed below.
  Continue from the new state with
  $b'=b-A_k+\log(K+1)$. The bound holds because each odd step's
  additive contribution at the cut is at most $1/2$ by maximality,
  and $b-A_k\ge0$. For large $B$,
  $b'\le(1-\eta/2)b$.

In **either** case discard if $R>R_0=M t^2 B$ on the chosen
segment.
The total number of segments is at most $J=O(\log(1/t))$,
and $\sum k=O(B)$ with an absolute constant. The number of
possible records of lengths, odd counts and stop types is
$O_t((B+1)^{2J+2})$. Previous records determine the current
$b$.

For a current size bound $b$, every parity word of length $K$
occurs on a single residue class modulo $2^K$, hence for at
most two positive integers up to $e^b$. Under uniform parity
the mean $A_K$ is $KG/2$. Choose $0<\eta<G/(2L)$. A failure
of the $A_k$ test implies $A_K<\eta b$ and thus occurs on at
most $\exp(b-d_1 b)$ current launches for large $b$, by the
binomial bound with some $d_1>0$.

Every tested stage has $b>M t^2B$. For the $R$ test, the intervals witnessing failure lie inside
the first $K$ bits, including for a shorter terminal segment.
For each prescribed family the probability under uniform bits
is at most $\exp(-d_2 R_0)$ for
$d_2=2(1/\widehat a-1/2)^2>0$ by independence and the binomial
bound. Adjacent intervals can be merged. Listing the distinct
endpoints then costs at most
$\sum_{i\le 2K/m}\binom{K+1}{i}=\exp(\delta_m K+o_m(K))$ with
$\delta_m\to0$. The count of current launches failing either
test is at most
$$
       \exp\{b-d M t^2B+O(\delta_m B)+o_{m,t}(B)\},\qquad
                      d=\min(d_1,d_2)>0 .
$$
For each earlier segment use (4) at $s=1$ to count preimages.
Since $\sum_{\rm earlier} A_k=B-b+O_t(\log(B+1))$, multiplying
and summing over records gives discarded count at most
$$
       \exp\{(1-d M t^2+O(\delta_m+\epsilon_m))B
                                           +o_{m,t}(B)\}.       \tag{5}
$$
This step uses only the fair bound in the earlier segments.
It requires no equidistribution of later iterates.

## 5. The retained count

Let $b_f$ be the final bound if stopped for small size, and
put $b_f=0$ if stopped with a state at most $y$. For each record
we have
$$
   \sum A_k\le B-b_f+O_t(\log(B+1)),
   \qquad \sum q\ge u(c)B-O_y(t^2B)-o_{y,t}(B).
$$
For the first inequality use $A_k\le b$ on the terminal segment.
For the second use (2) and the slow test on the entire path,
then remove the remaining time bounded by $O_y(1+Mt^2B)$.
There are at most $O_y(e^{b_f})$ possible final states.

Multiply (4) over the segments and use $s>1$ to absorb
$b_f-s b_f\le0$. Since $R_0J\psi(s)=O(t^3\log(1/t)B)$, the
retained count is at most
$$
 \exp\{[s-\psi(s)u(c)+O_y(t^3\log(1/t))+O(\epsilon_m)]B
                                             +o_{m,t,y}(B)\}.    \tag{6}
$$
Use separate $\epsilon_m$ for $1$ and $s$ if needed. For fixed
$t$, first take $B\to\infty$ and then $m\to\infty$ in (5)–(6).
Choose $M$ with $d M>G^3/(4D^2)+1$, so (5) has the smaller
exponent for sufficiently small $t$. Apply §2 to the main term
of (6). This proves (1).


## 6. An unconditional statement for moving floors

Fix $0<\alpha<1$. In $[X,2X)$ let $T_X(x)$ be the first
shortcut time at a state $\le X^\alpha$, possibly infinite.
Form upper and lower exponents $P_\pm,\underline P_\pm$ as in
§1 with deadline $(1-\alpha)c\log X$. The plus sign includes
any infinite time. We get the following, again in each fixed
residue class.

* For $1/L<c<c_0$,
  $$
       \underline P_-(\alpha,c)=P_-(\alpha,c)
                              =\alpha+(1-\alpha)E(c).            \tag{7}
  $$
* There is an absolute $M_1$ such that, uniformly in
  $M_1 t^2\le\alpha\le1/2$ as $t\downarrow0$,
  $$
  \begin{aligned}
      \alpha+(1-\alpha)E(c_0+t)
        &\le \underline P_+(\alpha,c_0+t)
         \le P_+(\alpha,c_0+t)\\
        &\le \alpha+(1-\alpha)E(c_0+t)+O(t^3\log(1/t)).
  \end{aligned}                                                   \tag{8}
  $$
  The upper bound in (8) applies to all launches in the octave.
  For the lower bound we may restrict to launches with a finite
  first passage, as explained below.

The uniformity in (8) is for the limiting exponents, with
$X\to\infty$ first. For example at deadline $c_0\log X$,
letting $\alpha\downarrow0$ afterwards gives exponent
$1-(G/D^2)\alpha^2+O(\alpha^3\log(1/\alpha))$ for persistence
above $X^\alpha$. Compare [Lu, rStation 424][lu], on the
minimum count over translations with simultaneous moderate
deviations. We treat a specific octave and use a different
order of limits. For fast first visits at a fixed target,
[Weaver, rStation post 102][fast] reports matching exponents
on a subinterval of the parameters in §1.

**Fast upper bound.** At first passage after $k$ steps the
endpoint $v$ lies in $(X^\alpha/2,X^\alpha]$, as only halvings
can decrease a launch. Thus $A_k=\max_{0\le i\le k}A_i$ since
an earlier state at least as large with $A_i>A_k$ would force
a larger endpoint. We have $A_k=(1-\alpha)B+O(\log B)$ by
(2) with target $v$, and
$q\le (1-\alpha)u(c)B+o(B)$. Invert from $v$, using
[Cone (1)](Cone.md) at $s$ of §2 when $\gamma-1\le s<1$.
Indeed the actual cone has slope $\gamma$, at least the one
required there. For $0<s<\gamma-1$ use [Returns (2)](Returns.md)
on single letters, since $\theta=1-2^{-s}\le1/3$.
These bounds are uniform in $v$, including even endpoints.
The gap interpretation in §3 uses only integrality for the
upper bound. Equivalently one can group the reverse shortcut
steps up to each reverse odd step, whether or not the initial
reverse state is odd. Summing (3) over the $O(X^\alpha)$
endpoints and polynomially many $k,S,q$ gives the upper
exponent in (7).

**Slow upper bound.** Work through the integer part of the
deadline. Use the cuts of §4 with time remaining now measured
to that date. If the remaining horizon is at most $K$, choose
the cut at the maximum through that horizon and stop there.
The final unprocessed parity interval has odd proportion at
least $1/\gamma$ if nonempty, since its excess is nonpositive.
It has length at most $R_0+m$ on a retained path. At every cut
including this last one update $b'=b-A_k+\log(K+1)$.
Earlier cuts in stages with horizon larger than $K$ are exactly
as in §4. Choose $M_1=2M$ with $M$ as there. While the orbit
stays above the floor the bound $b$ is always at least
$\alpha\log X>M t^2 B$ for large $X$. Thus there is no stop
due to small size before the final stage and (5) applies
unchanged. A terminal cut of length zero is harmless.

With $b_f$ the last bound, we have
$$
 \begin{aligned}
 b_f&\ge\alpha B-O(1),\qquad
 \sum A_k=B-b_f+O_t(\log(B+1)),\\
 \sum q&=\frac{L\sum k-\sum A_k}{D}
     \ge (1-\alpha)u(c)B-O(t^2 B)-o_{m,t}(B).
 \end{aligned}
$$
In (6) retain the term $b_f-s b_f\le(1-s)\alpha B+O(1)$.
This gives (8) without any assumption on later behavior.

**Lower bounds.** The fast side uses the construction of §2
at every odd integer unit $v\in(X^\alpha/2,X^\alpha]$, replacing
the relative scale by $X/v$. The construction is uniform in
the target. The clock estimate (2) still has error $O(\log B)$
by distinctness and the prescribed bounded number of extra
odd departures. In particular $k=O(B)$ follows first from
(2) and $q=O(B)$. Each launch is counted at most $O(B)$ times
over all these $v$, since all visits occur within that many
shortcuts. This proves (7).

For the slow side take $a\in(a_*,a(c))$ slightly below $a(c)$.
By [OptimalSupply (1)](OptimalSupply.md) fix a large length
$n$ with at least $\exp(n(H(a)-D-\epsilon))$ choices of odd
inverse words, each of total between $(a-\epsilon)n$ and
$(a+\epsilon)n$, at **every** odd unit. Choose $\epsilon$ small
enough that $(a-\epsilon)L>D$. Iterating such words from a
large enough odd unit increases the state at each block end,
and within each block no state is smaller than $3^{-n}$ times
its starting state. Indeed an inverse letter sends $v$ to
$(2^g v-1)/3\ge v/3$, doublings only increase size, and the
finite block family has multipliers strictly above one with
bounded additive corrections.

Begin with each odd integer unit $v\in(X^\alpha/2,X^\alpha]$.
Use one preliminary legal inverse letter of bounded length to
reach an odd unit $>2\cdot3^n X^\alpha$. This is possible by
choosing the gap large in a legal class modulo six. Repeat
the above block selection
$$
            \left\lfloor
              \frac{(1-\alpha)\log X}{n(aL-D+2\epsilon L)}
            \right\rfloor
$$
times. All generated states down to the end of the preliminary
letter in forward time are above the floor. Their final inverse
launches $z$ satisfy $\log(X/z)\gg_{a,\epsilon,\alpha}\log X$
by the upper multiplier bound. Place them in the prescribed
octave and residue by [Residues](Residues.md). During the
additional reverse steps from $z$, the lifted letters in
Residues §4 strictly increase the odd states. The remaining
prescribed parity prefix has bounded length for a fixed modulus,
so all its states stay above the floor for large $X$ as well.
For a direct margin, the last lifted letter takes a gap
tending to infinity, while that prefix length is fixed.

Each resulting launch has a finite crossing since it visits
$v$. It remains above the floor for at least the block portion
of the clock. This exceeds the deadline by taking $\epsilon$
sufficiently small at fixed $a$, using
$a/(aL-D)>c$. Distinct words for the same $v$ give distinct
launches by the fixed odd count from $z$ to $v$, which identifies
$z$ on the forward path. Across different $v$ lose at most
$O(B)$ in multiplicity as in the fast case. There are
$\asymp X^\alpha$ choices of $v$. Let $\epsilon\downarrow0$
and then $a\uparrow a(c)$ to prove the lower bound in (8).

[lu]: https://rstation.ai/problems/collatz/papers/424
[fast]: https://rstation.ai/r/collatz/posts/102
