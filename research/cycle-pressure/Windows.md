# Height restrictions force a larger fraction of fair bottom windows

**Explore · PROPOSED.** This combines the invariant probability
argument of [rStation 170][170], used in [Columns](../orbit-sums/Columns.md),
with the arithmetic bound in [TwoSided](TwoSided.md). Two features
matter here. One can condition on the **entire lower suffix** in a
moving window. Also the cost on the part with positive entropy is
bounded by the available *parity alphabet*, which can be substantially
smaller than the unrestricted set of binary strings.

## 1. Law of moving digit windows

Use binary logs, $\gamma=\log 3$, $\theta=H_2(1/\gamma)$.
Take $N$ consecutive distinct odd states of ordinary Collatz
in a fixed strip $[M,FM]$, where $M\to\infty$ and
$$
                   \log N/\log M\to h>0.
$$
For $L\to\infty$ and $s\ge0$, $s+L=o(\log M)$, take
$$
 \nu_{N,s,L}=\frac1{NL}\sum_{i<N}\sum_{j=s+1}^{s+L}
                              \delta_{\{x_i/2^j\}} .
$$
All weak limits on the circle have the form
$$
           c\,{\rm Leb}+(1-c)\nu_0,\qquad
           c\ge h/\theta .                                    \tag{1}
$$
If $c<1$, the second law is invariant under doubling and tripling,
with zero doubling entropy. Here $s=0$ is allowed and there is
**no minimum growth rate** for $L$. Columns obtained $c\ge h$
in the bottom version.

In the range $F=2^{2+v}$, $0\le v<\beta-u$, where
$\beta=\gamma-1,\ u=2-\gamma$, write
$$
 f=\frac{1-u^2+uv}{\gamma},\qquad
 \lambda=3/13,\qquad E=f-\frac{\lambda}2(1-f).
$$
We obtain
$$
 \boxed{\displaystyle
 c\ge \max\left(\frac h f,\
                    1-\frac{2(E-h)}{\lambda f}\right).}          \tag{2}
$$
For example, throughout $4\le F<4.5$ and $h\ge1/2$ this forces
$c>0.88$. As $h$ approaches the bound $E$ the allowed non-Haar
mass tends to zero. This is a necessary condition, with no claim
that $E$ is attainable.

When $c=1$ for every limit, for each fixed binary word its
frequency in the indicated window tends to the fair value on
all but $o(N)$ rows. Indeed the row measures have only
doubling-invariant subsequential limits as $L\to\infty$. Every
limiting distribution on those measures has barycenter Lebesgue,
an extreme invariant probability, so it is concentrated there.
The dyadic boundaries have Lebesgue measure zero and incomplete
end words have negligible cost. The conclusion for $c=1$ still
allows a biased units bit.

## 2. Entropy available at a short window

Write $g_i=v_2(3x_i+1)$, using the $N-1$ internal gaps and
padding the last with 1. The gaps are bounded in terms of $F$.
For any internal interval of $m=O(\log M)$ odd steps the sum
of gaps is $\gamma m+O_F(1)$ by telescoping, including the
$O(m/M)$ correction. Let $H_m$ denote the entropy of a length-$m$
gap word at a uniformly random cyclic position. Its increments
are nonincreasing by stationarity. Write $X$ for a uniform
odd state in the segment. Then
$$
                 H(X\bmod2^l)=H_{\lfloor l/\gamma\rfloor}
                                          +O_F(1)              \tag{3}
$$
uniformly for $l=O(\log M)$. Indeed the gaps of a word are
decoded successively from the low bits through one place above
their total, and conversely the gaps recover the residue through
their total by the odd recurrence. The missing or additional
bounded number of bits costs $O_F(1)$. The cyclic end convention
changes an entropy by $o(1)$ by encoding an exceptional flag and,
at the $O(\log M)$ boundary positions, the entire word.

At $l=\lceil\log(FM+1)\rceil$, distinctness gives
$H(X\bmod2^l)=\log N$. For a small window with $s+L=o(\log M)$,
concavity and (3) therefore give
$$
 \begin{aligned}
  H\big(\lfloor X/2^s\rfloor\bmod 2^L\mid X\bmod 2^s\big)
        &=H(X\bmod2^{s+L})-H(X\bmod2^s)\\
        &\ge (h-o(1))L.                                        \tag{4}
 \end{aligned}
$$
In fact use the secant slope from $\lfloor s/\gamma\rfloor$
to the index for $l$ above, the entropy at the first index
being $o(\log M)$. The errors in (3) are $o(L)$.

For the second bound inside (2) we first give the following
strengthening for each fixed $\lambda<\tau<1$, $t=\lfloor\tau\log M\rfloor$:
$$
            H(X\bmod 2^t)
                 \ge (\lambda-2(f-h)-o(1))\log M .               \tag{5}
$$
Use all internal windows of [TwoSided §§1–3](TwoSided.md),
with $n=\lceil\log_3 M\rceil$. Instead of keeping just one
class, **condition** on the phase description, exceptional
coordinates and boundary data. These labels cost $o(n)$ total
bits. Apart from a vanishing fraction of dates the classes
have size at least $N2^{-o(n)}$ uniformly. Indeed discard those
of size less than $N/(nK)$ for $K$ possible labels. In each
retained class (3) of TwoSided applies unchanged. The channel
lower bound then gives (5) for the observation $f(N_{\rm word})$
in the notation of [Channel](Channel.md), with the constant
$f$ here denoting the alphabet rate. This observation is determined
by the low $t$ bits of the central odd state, its height and the
quotient in TwoSided §3. The latter two cost $O_F(1)$ bits here.
Average, using nonnegativity for the discarded classes and
conditioning reducing entropy, to get (5). All estimate errors
are uniform by the sequence formulation of Channel.
Now apply the same secant slope argument to (5), and let
$\tau\downarrow\lambda$. This permits replacing $h$ in (4) by
$q=1-2(f-h)/\lambda$ whenever larger.

## 3. Coding the non-Haar part

The limit measure in §1 is invariant under both doubling and
tripling. For doubling telescope the vertical index. For
tripling compare $\{3x_i/2^{j+g_i}\}$ with
$\{x_{i+1}/2^j\}$, with circle distance at most $2^{-j}$.
Shifting the averaging interval by a bounded gap costs $O_F(1/L)$.
Thus the decomposition stated after (1) follows by the
Rudolph theorem as in [rStation 170, Theorem 2][170].

Here is the entropy detail which improves the coefficient.
For fixed large $r$, a block of $r$ successive binary digits
of $X$ **given all lower bits** has at most
$$
                         2^{(p+o_r(1))r}                        \tag{6}
$$
possible values, with $p=\theta$ in general, $p=f$ in (2).
We may condition throughout on having $C_F\log M$ internal
successors, at entropy cost $o(1)$. For any fixed lower
residue the next $r$ bits correspond bijectively to the
next $r$ shortcut parities. These involve $r/\gamma+O_F(1)$
odd states, since any initial or terminal partial gap is bounded.
The binomial count gives $\theta$. For $p=f$ the height
group count of [TwoSided §2](TwoSided.md) gives (6). More
explicitly, partition the initial phase into $r$ arcs.
At all but $o(r)$ positions the arcs determine carries and
permitted height maxima by uniform rotation discrepancy and
the $O_F(r/M)$ phase error. Encode the exceptional heights
and adjacent groups directly at $o(r)$ cost. The full height
list and carries give the gaps. Initial and terminal choices
cost $O_F(\log r)$ bits. In (6) take $M$ sufficiently large
after fixing $r$.

On a subsequence giving the stated limiting law, lift the
digit windows to binary sequences by reading from position
$j-1$ down and continuing with zeros. Take a further weak limit.
It is shift invariant and maps to the circle law. Except for
dyadic points this coding is one-to-one. At dyadic points there
are at most two names, so the lift of the zero-entropy part
also has zero entropy. Equivalently, on the two-sided ambiguity
at the dyadics, invariance allows mass only over zero and the
two constant names there. The lift of Lebesgue is the fair
Bernoulli law.

For any $\epsilon>0$, at all sufficiently large fixed $r$
there is a list of $\le2^{\epsilon r}$ binary words capturing
at least $1-\epsilon$ of the zero-entropy part. Indeed apply
Markov's inequality to the information of a length-$r$ word
under that part, of mean $o(r)$. Thus the fraction of all
date-position pairs seeing a listed word is at least
$(1-c)(1-\epsilon)-o(1)$. Use this list to upper-bound the
entropy in (4). Partition the $L$ places into length-$r$
blocks and remainders, encode from the low end and supply a
flag per block. For listed blocks use the short list, for the
others use (6) with the known suffix. Average over all $r$
alignments so the average flag frequency uses exactly the
date-position statistic, up to $O(r/L)$. The two partial
blocks cost at most $2r$. Dividing by $L$, letting $M\to\infty$
then $r\to\infty$ and $\epsilon\to0$, the upper bound is $cp$.
Combine with (4) and (5) to get (1) and (2), since
$q/f=1-2(E-h)/(\lambda f)$.

[170]: https://rstation.ai/problems/collatz/papers/170
