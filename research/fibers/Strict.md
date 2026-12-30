# Combining strict records with a following parity window

**Explore · PROPOSED, source-qualified.** Use the ordinary shortcut
and binary logs. Fix
$$
          \beta=.54,\qquad p_*=.50665.
$$
For a positive integer terminal $z$, define $A_z(t,k)$ to consist
of the positive starts $x$ with $T^t x=z$, $Q_t(x)=k$ and
$$
         \beta i-Q_i(x)<\beta t-k\quad(0\le i<t).
$$
Equivalently every nonempty parity suffix has grade fraction below
$\beta$. With $\gamma=\log 3$, $\alpha=1/\gamma$, binary entropy
$H$, $b_p=\log(p/(1-p))$, put
$$
 G(v)=H(v)-\gamma v,\qquad J_p(v)=H(p)-b_p(v-p)-\gamma v .
$$

## 1. Result and dependencies

For $0<p\le p_*$,
$$
                \# A_z(t,k)\le 2^{t J_p(k/t)+o(t)}. \tag{1}
$$
For $k/t$ in a compact subinterval of $(0,p_*]$, uniformly for
$z$ prime to three, the proposed matching formula is
$$
                \# A_z(t,k)=2^{t G(k/t)+o(t)}.
$$
The fixed-word frequencies on macroscopic intervals have the
same exponential concentration as [Pressure (4)][press].
The new part is the **upper bound**, with the same local uniformity
in $p$. The implications for the lower bound, frequencies and
positive orbits use the same additional inputs as specified below.

This continues [Two Entropies][two] (explicit $.50616$).
Compare [Records (2)][rec] and [Mixtures][mix], which go past a
contact value near $.506164$ without specifying the size of that
neighborhood. Here we combine the two entropy bounds with the
subsequent-window entropy of [Follower](Follower.md). In the old
optimization an almost lossless initial segment could consist
of two distinct biases. Such a mixture with little dependence
would force many subsequent fair bits, consuming its advantage.

For (1) we assume the cited arguments in Pressure and Two
Entropies, including the stationary inverse entropy input of
[Ergodic][erg], and the arithmetic and entropy arguments of
Follower. All are written proofs for review. The lower bound
additionally uses the supplied-state and block-density hypotheses
of Pressure. No lower bound is used to prove (1).

## 2. Product references for the two entropy bounds

Define $H_c(u)$ to be binary cross entropy from $u$ to its
projection onto $[1/3,2/3]$. Equivalently extend $H$ linearly
by tangents outside that interval. This function is concave.

Consider a random word $V$ of length $r\to\infty$ with fixed
grade fraction tending to $v$, all suffixes strictly below
$\alpha$, and a possibly correlated positive terminal $Z$.
Take the probability measure $\pi$ in [Two Entropies §1][two].
After passing to a subsequence it satisfies
$$
       v=\int u\,d\pi,\qquad
       \limsup H(V\mid Z)/r\le \int (G(u))_+\,d\pi,
                  \qquad 0\le u\le\alpha. \tag{2}
$$
We need the following detail of its construction. One can
specify product laws $Q_C$ on the letters with biases in
$[1/3,2/3]$ using a description $C$ of entropy $o(r)$ such that
$$
       \limsup r^{-1}\mathbb E[-\log Q_C(V)]
                  \le \int H_c(u)\,d\pi . \tag{3}
$$

Here is a verification, to make the compatibility with (2)
explicit. As in [Pressure §§2–3][press] at cutoff $\alpha$,
use gaps consisting of a one followed by zeros. Separate the
initial zeros and cut the gaps into pieces at first strict
crossings of $\alpha\cdot\text{length}-\text{grade}$ above zero,
resetting at each cut. Retain pieces of physical length at most
a slowly growing threshold for which the retained empirical
length distribution is tight when weighted by physical time.
Describe the initial zeros, positions and grades of nonretained
pieces with $o(r)$ bits by sorted endpoint lists. These contribute
their time-weighted atoms at their observed fractions to $\pi$.
Use the clipped bias for each.

Within the remaining stretches group retained gaps in consecutive
groups of $b$, using a common offset in gap indices. Include the
gap indices of the endpoints in the previous description. There
are at most $r/b$ groups. Record their physical lengths in
$O((r/b)\log(b+1))+o(r)$ bits by composition counting.
For fixed $b$, incomplete groups have $o(r)$ total expected
length by uniform integrability and the negligible number
of boundaries in the construction of (2). Mark them by their
lengths and assign fair bits. Use the clipped empirical grade
fraction on each complete group of length $s$.
Choose an offset with expected cost at most the average. By
averaging and the retained stationary gap law in that construction,
the complete-group cost per date tends, for the average offset, to
$$
    \kappa\,\mathbb E[(S_b/b)H_c(b/S_b)],
$$
where $\kappa$ is the limiting retained gap count per physical
date, $S_b$ the length of $b$ consecutive gaps. If there is
zero retained fraction this term is absent. The offset identity
counts each possible first gap of a complete group once across
$b$ offsets. Uniform integrability permits passing the unbounded
length factor to the limit. As $b\to\infty$ the ergodic theorem
and uniform integrability give the integral of $H_c$ against the
retained part of $\pi$, which weights each component by $\kappa$
times its mean gap and uses its reciprocal mean for the fraction.
Take $b$ to infinity slowly. This proves (3).

## 3. A core which would attain the largest violation

We follow the extremal argument in [Two Entropies §3][two].
For a fixed $p\le p_*$ let
$$
 L=\max(0,\limsup_{t\to\infty}\sup_{z,k}
          \{t^{-1}\log\#A_z(t,k)-J_p(k/t)\}).
$$
Use $-\infty$ for empty cells. A core is a word of length
$t=\lfloor k/\beta\rfloor+1$ with grade $k$ and every
proper prefix satisfying $Q_i\ge\beta i$. In particular it is
strict. Suppose core families at fixed terminals attain rate
$J_p(\beta)+L$ along a sequence of increasing lengths.

Write $g=1-\gamma\beta$ and $m=\lfloor gt\rfloor$.
The starts lie in an interval of length $O(2^m)$ by the suffix
bound on the additive part, as in Pressure §2. Among the first
$m$ steps cut at the first maximum of $i-\gamma Q_i$, including
zero. Fix its date $r$, its grade, and the grade at $m$ at a
polynomial factor cost. Use a uniform start on the resulting
family. Its initial $m$ parities $W$ determine it up to bounded
multiplicity by the binary bijection. Thus the maximum atom
condition of Follower holds and
$$
    h:=\lim H(W)/m=(J_p(\beta)+L)/g
                     \ge h_*:=J_{p_*}(\beta)/g>.99023. \tag{4}
$$

Take subsequences with $r/m\to a$. Write $v,w$ for the limiting
fractions on the two parts, choosing $w=\alpha$ if the second
has negligible length. We have $w\ge\alpha$ by the maximum
property, so $a>0$ by (4) and binomial counting. Also
$\beta\le v\le\alpha$. The first $r$ letters $V$ have every
suffix strictly below $\alpha$. Given the state $Z=T^r X$ and
$V$ one knows the start. The possible $Z$ in turn are a subset
of a strict cell of length $t-r$ at the original terminal.
Subtract the upper bound for their log count from the full log
count, using the definition of $L$ and affinity of $J_p$.
This yields
$$
          \liminf H(V\mid Z)/r\ge J_p(v)+L\ge J_{p_*}(v),
$$
since $v>p_*$. Hence by (2),
$\int G(u)_+\,d\pi\ge J_{p_*}(v)$.

Use (3) on $V$ and a clipped reference of its own fraction on
the rest of $W$. Conditional divergence is expected cross entropy
minus $H(W\mid C)=H(W)-o(m)$. By Follower (2) with
$\lambda=.30$ (indeed $(4/9)L_0(h_*)>.306$),

$$
 \begin{split}
      h&\le a\int A(u)\,d\pi+(1-a)A(w)-\Delta,\\
      A(u)&=H_c(u)+\tfrac9{14}b_\beta(u-\beta),\qquad
      \Delta=\tfrac9{14}\cdot .30 I(\beta).
 \end{split} \tag{5}
$$
All needed dates are strictly before the core's end.
Using the entire $m$-letter word here matters. The post-cut part
can carry a large unrevealed input quotient at time $r$.

## 4. A strict scalar margin

Set $c=.2942261$, $d=.0493426$. For all $0\le u\le\alpha$
we have
$$
 g H_c(u)+c(G(u)_+-J_{p_*}(u))+d(u-\beta)
                   < J_{p_*}(\beta)+g\Delta . \tag{6}
$$
In the branch using $G(u)$ bound both entropies by the tangent
to $H$ at $.5239516$. In the branch using zero take the tangent
at $.63093$. These dominate $H_c$ as well by concavity.
Both affine comparisons hold at 0 and $.63093$, as verified
by the rational [checker](check_strict.py). The check includes
$d>g(9/14)b_\beta$ and $A(\alpha)<h_*+\Delta$.

Integrate (6). The $c$ term is nonnegative in expectation.
Since $v\ge\beta$ we may replace $d$ by $g(9/14)b_\beta$.
This gives $\int A(u)\,d\pi<h_*+\Delta$. For $w\ge\alpha$
the function $A$ is decreasing so $A(w)<h_*+\Delta$ too.
By (5), $h<h_*$, contradicting (4).

## 5. Returning to the full count

We have proved a fixed strict loss below $J_p(\beta)+L$
for the exponential rate on cores. As in Two Entropies §4
this implies $L=0$. In detail, split a strict word at slope
$\beta$ by the same first-crossing procedure as in §2. Every
long piece of length $s$ and $l$ ones becomes a core by removing
$s-\lfloor l/\beta\rfloor-1$ final zeros. The terminal of the
core is fixed by the terminal and the removed length.

Thus each such piece has log count at most
$s(J_p(l/s)+L-\epsilon)+O(1)$ for some fixed $\epsilon>0$,
since $J_p(0)>0$. These pieces enter with a strictly negative
correction. On the retained fraction the limiting component
fractions $u$ are at most $\beta$, so $G(u)_+\le J_p(u)$.
Consequently if $L>0$, in the comparison with $J_p+L$ there is
a strict loss on every part including initial zeros, impossible
for maximizing cells. This proves (1). Local uniformity follows
by compactness in $p$ and uniform continuity of its tangent on
compact parameter sets. The same inequalities persist in some
neighborhood above $p_*$ by the strict margins. Pressure's proof
of the lower and word-frequency assertions therefore applies
through $p_*$.

In particular the full [Prefix](../adversarial/Prefix.md)
conclusions extend to $1/2<\theta\le.50665$ under their other
inputs. For the upper proof substitute (1) at $\beta=.54$ and
note $c_\theta>.196$, $I_\theta<.00013$ in its (3).
For the lower proof the preliminary reserve from its §3 is
still sufficient on using $\epsilon=.0002$ throughout that
section for the early-dip test in place of $.001$, with unchanged
strict inequalities in the argument and a smaller exponential
saving. Indeed $1.03-.50665\cdot2.03-.0002>.001$.
For its §4 take the intermediate slope strictly between
$\theta$ and the slightly extended upper endpoint given above.
Thus if ordinary Collatz is false, the count of integers at
most $X$ in **each** missing component with $Q_i\ge\theta i$
for every $i$ has exponent
$$
                       \frac{H(\theta)-\gamma\theta}{1-\gamma\theta}.
$$
This is still a conditional count. There is no proof of the
absence or presence of a missing component.

[press]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md
[two]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/TWO_ENTROPIES.md
[rec]: https://github.com/GettysburgResearch/collatz/blob/b1b011d240304efe80d87aa6547e15de7fcf023a/research/dec12_integral_orbits/independent/RECORDS.md
[mix]: https://github.com/GettysburgResearch/collatz/blob/b1b011d240304efe80d87aa6547e15de7fcf023a/research/dec12_integral_orbits/independent/MIXTURES.md
[erg]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/surplus/ERGODIC.md
