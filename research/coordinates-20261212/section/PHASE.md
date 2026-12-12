# Rapid logarithmic Fourier decay with all first visits and clocks retained

**PROPOSED written theorem.** We get a power of the frequency in a
window around its natural height, using elementary cancellation even
after conditioning on the exact integer endpoint. We then get **every
inverse power of the logarithm** uniformly up to arbitrarily high starts,
using [the signed trit estimate](MARKED.md) with its stated input from
Tao. The latter step makes no claim of a power of the frequency.

For comparison, [PR 215, ordinary log Fourier bound](https://github.com/GettysburgResearch/collatz/blob/121054cf6569859585ede5c2d6e024eb2d97bbc5/research/astra-nine-hour-20261128/escape/phase6/LOCAL_TRIT_AND_RAJCHMAN.md)
gives $(\log|\tau|)^{-1/2+\epsilon}$ for the mean, using agreement
of all the paths on a short interval. Here some paths can disagree at
every depth. We split the low digits by their actual output and vary
the **high** digits in a second moment calculation.

## 1. Statement

For positive odd $x$ put
$$
     g(x)=v_2(3x+1),\qquad Sx=(3x+1)2^{-g(x)},\qquad
     \ell(x)=\log(1+1/(3x)).
$$
Logarithms are natural unless marked. Fix $0<\eta\le1$ and a set V
of positive odd integers with
$$
                       |V\cap[1,Y]|\le C Y^{1-\eta}                  \tag{1}
$$
for all $Y\ge1$. Also fix finitely many integer functions of g, of
at most linear growth. Count the sums of these functions as well as
the number of gaps and their total length. We call this vector of
integers the marks.

Let v on positive odds take values of norm at most one in a complex
Banach space. Suppose there are linear contractions $U_g$ such that
$$
                       v(x)=U_{g(x)}v(Sx)\qquad(x\notin V),          \tag{2}
$$
and a product along any gap word is determined by its marks. The
space, operators, V and v can vary with the frequency. For $t=|\tau|$
sufficiently large there exist $\delta,\epsilon>0$ independent of t
such that
$$
 B(Y)=\frac2Y\left\|\sum_{\substack{Y\le x<2Y\\x\ \mathrm{odd}}}
                                      x^{-i\tau}v(x)\right\|
 \ \ll\
 \begin{cases}
       t^{-\epsilon}& t\le Y\le t^{1+\delta},\\
       (\log t)^{-A}&Y\ge t
 \end{cases}                                                       \tag{3}
$$
for **every** fixed A. Constants may depend on (1), the chosen mark
functions, and in the second bound on A. No dimension or number of
targets enters. Uniformity over a single defect at an arbitrary
location uses $(C,\eta)=(1,1)$.

In particular, from each x first hitting V at a, let $L(x)$ consist of
a and the marks to the first hit. Let $R(x)$ be the sum of $\ell$
strictly before that hit. Both sums below omit starts missing V.
The same two bounds hold for
$$
       \frac2Y\sum_{\lambda}
              \left|\sum_{\substack{Y\le x<2Y,\ x\ \mathrm{odd}\\
                                     L(x)=\lambda}}
                                             e^{i\tau R(x)}\right|. \tag{4}
$$
Indeed take $v(x)=x^{i\tau} e^{i\tau R(x)}\mathbf e_{L(x)}$ in
counting $\ell^1$, with zero for failure. Each $U_g$ shifts the
marks and multiplies by $(2^g/3)^{i\tau}$. The identity
$x e^{\ell(x)}=(2^g/3)Sx$ proves (2). In particular one may take
$V=\{1\}$ or the set of all odd orbit minima, the latter by the
geometric tail argument of [FLOW §1](FLOW.md) at a complete odd epoch.

One may also use the **whole infinite** R on the escaping set, with
a separate coordinate for each escaping component, and zero elsewhere.
This uses (2) everywhere with the same scalar factors and no mark
shift. Simple paths have bounded reciprocal sum as recalled
in [RUNS §3](RUNS.md). Thus (3) holds for the sum of the absolute
Fourier amplitudes of all **unnormalized** escape laws on a common
octave. Dividing by the mass of an unknown escape set is unnecessary.

## 2. An elementary oscillatory estimate

Let M be a positive integer, $Y\ge t\ge2$, and $M\le t^{1/4}$.
For $E\subset[0,M)\cap\mathbb Z$ sum over u such that
$[Mu,Mu+M)\subset[Y,2Y)$. Then
$$
 \sum_u\left|\sum_{r\in E}(Mu+r)^{-i\tau}\right|^2
     \ll \frac YM\,|E|\left(1+\frac Yt\log(2M)\right).              \tag{5}
$$
Expand the square. For distinct r and s the derivative in u of
$\tau\log((Mu+r)/(Mu+s))$ has fixed sign, monotone magnitude,
and size between $tM|r-s|/(4Y^2)$ and $t M^2/Y^2\le t^{-1/2}$.
The inner exponential sum therefore has size
$O(Y^2/(tM|r-s|))$. To see this directly the successive phase
increments are monotone in magnitude in the same bounds. Telescope
successive exponentials after dividing their differences by
$e^{i\Delta}-1$. The supremum and total variation of this reciprocal
are bounded by a constant over the smallest magnitude of an
increment, by integration of $O(|\Delta|^{-2})$. A single summand
satisfies the bound as well. Summing over distances and including
the diagonal proves (5).

It follows that for **any** partition of some of the M residues
into at most D groups E, allowing vectors $b_{E,u}$ of norm at most
one to vary arbitrarily with group and high digits, we have
$$
 \frac1Y\left\|\sum_{E,u} b_{E,u}
                    \sum_{r\in E}(Mu+r)^{-i\tau}\right\|
        \ll\left(\frac DM\left(1+\frac Yt\log(2M)\right)\right)^{1/2}.
                                                                       \tag{6}
$$
Take the triangle inequality in the outer sum, then Cauchy–Schwarz
over at most $DY/M$ pairs and use $\sum |E|\le M$. In particular no
Hilbert space assumption on the vectors is involved.

## 3. The groups on a real orbit

Let $\alpha=\eta/10$, $m=\lfloor\alpha\log_2 t\rfloor$,
$M=2^{m+1}$ and $k=\lfloor m/3\rfloor$. Ignore the at most $2M$
inputs in incomplete blocks. Read the first k odd gaps on odd
residues $1\le r<M$. Retain totals
$$
                        9k/5\le s\le m .
$$
The fraction discarded is $O(e^{-c k})$. Each word with total
$s\le m$ occurs with probability exactly $2^{-s}$ by
[Gaps.lean](Gaps.lean), theorem gaps_lattice. Compare the retained
probability with that for k iid geometric gaps. The exponential bound
follows by the exponential moment method on either side of their mean 2.

On every retained residue the k gaps are fixed under the lift
$r\mapsto Mu+r$, and
$$
               S^k(Mu+r)=3^k2^{m+1-s}u+S^k r .
$$
Group by the marks and the integer $S^k r$. These groups are
independent of u. For a fixed s the output on r satisfies
$$
          S^k r\le 3^k2^{-s} M+(3/2)^k
                         \le 3\cdot 3^k 2^{m-s}.
$$
Here the additive part is bounded by using only gaps one.
Thus the total number D of groups satisfies
$$
             D/M\ll (1+m)^{C_1}2^{-k/5},                             \tag{7}
$$
since $\log_2 3<8/5$, and there are polynomially many marks.
For each group and u use the common product of the operators
applied to the common terminal vector. This is a vector as in (6).

The substitution is exact unless a defect is encountered before
the k-th arrival. All exposed shortcut times are at most m.
There are at most $2^j$ preimages per target at shortcut time j,
and all exposed states are at most $4Y2^m$. Hence by (1) the
fraction charged for encounters is
$$
                    O(2^m(Y2^m)^{1-\eta}/Y)\ll Y^{-\eta/2}.
$$
For $\delta=\alpha/200$, (6) and (7), the discarded residues,
incomplete blocks and defective paths now prove the first bound of
(3), with some $\epsilon>0$. This part is independent of the
analytic estimates on trits.

## 4. The upper range

Write $L=\log(Y/t)$ and take $Y>t^{1+\delta}$. For every fixed
$P>0$ we claim
$$
 B(Y)\le \sum_{g\ge1} 2^{-g} B(3Y/2^g)+O_P((1+L)^{-P}).              \tag{8}
$$
The bounds $B(W)\le 6$ for all $W>0$ and $B(W)=0$ for $W\le1/2$
will be convenient. Use only $g\le G=\lfloor L/(4\log 2)\rfloor$
at first. The number of inputs with $g>G$ is $O(Y2^{-G}+1)$ by
a single congruence. We lose $O(Y^{-\eta})$ at V.

For a fixed g, $x\mapsto y=Sx$ identifies this part with the odd
y in the interval $[W,2W)$, $W=3Y/2^g$, satisfying
$2^g y=1\bmod3$, up to at most two endpoints. The inverse
$(2^g y-1)/3$ is then a positive odd integer and the oddness
of y makes the valuation exact. Replace $x^{-i\tau}$ by
$(2^g/3)^{-i\tau}y^{-i\tau}$ with error $O(t/Y)$ per term.
After pulling out the common phase and operator we need only
remove the trit restriction with factor $1/3$.

Here are details uniform in V. Take
$H=\lfloor(W/t)^{1/3}\rfloor$ consecutive odd integers per block
and discard an incomplete block. Freezing $y^{-i\tau}$ costs
$O(tH/W)$ per term. Set $q=\lfloor(\eta/100)\log_2 H\rfloor$.
On each block reconstruct v from q gaps by (2), ignoring defects
for the moment. The reconstructed vector is a function of the
marks and the exact output alone. For the centered trit indicator
its average over the block is $O_P((1+\log H)^{-P})$ in norm by
[MARKED §§1–4](MARKED.md). This uses total variation, which
controls any vector test of norm at most one. The additional mark
functions survive the same proof, because a swap of gaps 1 and 2
leaves all their sums unchanged and at bounded total there are
only polynomially many mark values.

The proportion with total gap beyond $4q$ is $O(e^{-c q})$ on
each block, by exact periods and the geometric bound. On the
rest the number of affected starts across **all** the blocks in
$[W,2W)$ is $O(2^{4q}(W2^{4q})^{1-\eta})$ by the shortcut argument
of §3. This costs $O(W^{-\eta/2})$ after normalization. Thus no
estimate of local density of V inside an individual block is needed.
Since $\log(W/t)\ge3L/4$, all errors in the trit replacement
normalized by W are $O_P((1+L)^{-P})$. In B they are weighted by
$W/Y=3\cdot 2^{-g}$. Summing over g gives (8), with the omitted
tail of its nonnegative main term restored.

Iterate (8) by taking independent gaps of law $2^{-g}$ until
log height is at most $h=(1+\delta)\log t$. The increment
$Z=\log3-g\log2$ has strictly negative mean, hence the stop is
almost surely finite. Uniformly in the initial height, the expected
number of visits to any log interval of length one is bounded.
Indeed after the first visit, a return j steps later requires
$\sum_{i\le j} Z_i\ge-1$, with probability at most
$e^\lambda(\mathbb E e^{\lambda Z})^j$ for sufficiently small
positive $\lambda$ giving a ratio less than one. This bound
includes the unrestricted continuation.

Summing errors over the successive unit strips above h therefore
costs $O_P((\log t)^{1-P})$. A jump from the strip beginning at
$h+j$ to below $\log t$ has probability $O(e^{-j}t^{-\delta})$.
The same occupation bound controls the entire overshoot error.
At every remaining terminal height §3 applies. One may first
truncate the iteration at a deterministic date and use bounded
convergence. Taking $P>A+1$ proves (3).

## 5. What survives in the limit

For a fixed target or the escape law, any limiting finite measure
under the indicated octave normalization inherits the logarithmic
bound by testing the continuous phase. For a common limit over
countably many fixed labels use finite subsums first. For initial
segments instead of octaves subdivide dyadically and discard an
initial segment of length $O(t)$ before taking the height to
infinity for each fixed t. For all positive starts split off the
initial power of two, which changes no odd correction.

A useful quantitative form of (4) is stability to a decision made
**after seeing every mark**. At a fixed t, write $m_\lambda$ for
the fraction of starts on label $\lambda$, normalized by $2/Y$.
For positive masses let $b_\lambda$ be the conditional Fourier
coefficient of the log correction. The total mass of labels with
$|b_\lambda|>(\log t)^{-D}$ is $O_{A,D}((\log t)^{-A})$ for
every fixed $A,D>0$. Apply (4) with exponent $A+D$. No lower
bound on any individual clock probability is assumed.

This result concerns oscillation at high frequency. An escape
component could still have positive mass at frequency zero.
Neither absolute continuity of a single log correction law nor
the absence of escapes follows from (3).

## 6. Finite checks

[Phase.lean](Phase.lean) proves the simultaneous lift and output
bound for every such word, the fifth-power inequality for (7),
and an exact identity for the successive phase ratios. Compile
Gaps.lean and its dependencies to local oleans as in MARKED,
then run `lean -DwarningAsError=true Phase.lean`.
[check_phase.py](check_phase.py) independently enumerates the
retained counts, checks three high-digit lifts of each residue
and groups them by total gap, erasure count and endpoint at
$m=6,12,15,18$. Neither verifies the analytic steps.
