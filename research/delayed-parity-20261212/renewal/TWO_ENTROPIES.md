# Extending the sharp strict pressure by using the first bits twice

**PROPOSED written strengthening of [PRESSURE](PRESSURE.md).**
Under the same research inputs as that note one may use
$$
 \boxed{\quad \beta=.54,\quad 0<p\le.50616,\qquad
          \text{or}\qquad \beta=.55,\quad 0<p\le.50600 .\quad}    \tag{1}
$$
In each pair of ranges all of (1), (3), (4) and (10)
of PRESSURE hold, with the same local uniformity.
For example, at $\beta=.54$ every ternary-unit z and
$k/t=p$ in compact subintervals of $(0,.50616]$ give
$$
           \#A_z(t,k)= 2^{t(H(p)-p\log_2 3)+o(t)} .
$$
Here $H$ denotes binary entropy, and all logarithms use base two.
Use $\gamma=\log_2 3$, $\alpha=1/\gamma$, the tangent $J_p$
and $G(u)=H(u)-\gamma u$ from that note.

The initial parity bits of a long piece determine the start
up to a bounded number of choices. At the same time they
encode inverse choices given a variable intermediate terminal.
These two uses lead to a **simultaneous** entropy bound.
A cut of the initial bits at slope $\alpha$ limits the
range of stationary component frequencies that have to be
considered together.

## 1. A pair of entropy bounds at zero net growth

Let a random binary parity word W of length r with a fixed
number l of ones be realizable at a random positive terminal Z.
Require that every nonempty suffix of W have odd fraction
strictly below $\alpha$. No independence of W and Z is assumed.
Suppose $r\to\infty$ and $l/r\to v$. Passing to a subsequence,
there is a probability measure $\pi$ on $[0,\alpha]$ such that
$$
 \begin{split}
    v&=\int u\,d\pi(u),\\
    \limsup H(W)/r&\le\int H(u)\,d\pi(u),\\
    \limsup H(W\mid Z)/r&\le\int G(u)_+\,d\pi(u).                  \tag{2}
 \end{split}
$$
Here the same H denotes Shannon entropy on random variables.

Use the splitting and subsequence construction of PRESSURE
§§2–3 at slope $\alpha$. We give the changes. For a piece
of j gaps and total length s, truncate the last gap to
total $s_0=\lfloor\gamma j\rfloor+1$ as there. The inverse
scale $2^{s_0}3^{-j}$ is at most two. The affine displacement
is now at most $s_0/2$, since every suffix multiplier of
a strict word is at most one. So the number of choices at
fixed j,s and terminal is $O(1+s_0)$. Summed over the
nonretained pieces, the logarithmic cost is $o(r)$ by
concavity and the fact that their number is $o(r)$.
Without the terminal each such piece costs at most
$s H(j/s)$ by the binomial bound on physical words.
Record their physical lengths and gap counts as in that
note. Their weighted empirical measure, placing mass $s/r$
at $j/s\le\alpha$ and averaging over the random word,
has a weakly convergent subsequence by compactness.
Include its limit in $\pi$. Include also an atom at zero
with weight the limiting expected initial zero-run fraction.
The code of positions costs $o(r)$ in either entropy
calculation.

Use $\lambda,\kappa$ for the limiting expected retained
time and gap counts per physical date. If $\lambda>0$,
use the same stationary marked limit as PRESSURE §3
and its decomposition $\Pi$, writing $a_\xi,h_\xi$
for component mean gap and entropy rate of the gap law.
We have $a_\xi\ge\gamma$ and
$\kappa\int a_\xi\,d\Pi=\lambda$. Add to $\pi$
the measure placing weight $\kappa a_\xi\,d\Pi(\xi)$ at
$1/a_\xi$. Its contribution to the mean of u is exactly
$\kappa$. For the conditional entropy, use the same reverse
reading argument with Z given at the outset. For the
unconditional entropy use the same window bound without
conditioning on its trit output. The resulting upper bounds
on the retained contributions divided by r are
$$
       \kappa\int (h_\xi-\gamma)_+\,d\Pi,\qquad
       \kappa\int h_\xi\,d\Pi
$$
respectively, by ERGODIC (2) and the ordinary entropy-rate
formula as used there. Since $h_\xi\le a_\xi H(1/a_\xi)$
by the one-letter geometric bound, this proves (2).
If $\lambda=0$ the retained gaps cost $o(r)$ in both
calculations by the same composition bound. This proves
the claim for any joint laws, including varying terminals.

## 2. A scalar comparison

For the two choices of $(\beta,p_0)$ at the upper endpoints
of (1), put $g=1-\gamma\beta$. There are positive c,d with
$$
 g H(u)+c(G(u)_+-J_{p_0}(u))+d(u-\beta)
                  < J_{p_0}(\beta)\qquad(0\le u\le\alpha).       \tag{3}
$$
Use the following exact decimals.
$$
 \begin{array}{cc|cc|c}
 \beta & p_0 & c & d & w\\ \hline
 .54&.50616&.30676&.049535&.5232123\\
 .55&.50600&.2228&.04692&.5269413
 \end{array}
$$
For a finite check, in the branch using $G(u)$ bound
both occurrences of H by the tangent at w. In the branch
using zero bound H by its tangent at $.63093>\alpha$.
Both resulting affine inequalities hold at 0 and $.63093$,
with margin greater than $10^{-7}$. See
[check_pressure.py](check_pressure.py) for rational enclosures.
In particular $gH(\alpha)<J_{p_0}(\beta)$. Indeed the
second branch at $\alpha$ has the extra positive terms
$-cJ_{p_0}(\alpha)+d(\alpha-\beta)$, since $J_{p_0}(\alpha)<0$.

By (2)–(3), if $v\ge\beta$ and
$\liminf H(W\mid Z)/r\ge J_{p_0}(v)$, then
$$
                \limsup g H(W)/r < J_{p_0}(\beta).                \tag{4}
$$
This conclusion also follows without the first extraction,
by applying it to a subsequence attaining the limsup.
For $0<p\le p_0$ and $v\ge\beta$,
$J_p(v)\ge J_{p_0}(v)$ by monotonicity.
Thus (4) also applies when the hypothesized lower bound
is $J_p(v)$.

## 3. Ruling out a maximizing long piece

Fix a pair in (1). Define
$$
    L=\max\left(0,\limsup_{t\to\infty}
       \sup_{z,k}\left\{t^{-1}\log_2\#A_z(t,k)-J_p(k/t)\right\}\right),
$$
with empty cells contributing $-\infty$. This is finite by
the parity count. A *core* is one piece truncated to
$t=\lfloor k/\beta\rfloor+1$ physical steps, as in PRESSURE §2.
It is strict and has $q_i\ge\beta i$ on every proper prefix.
We claim that at any prescribed terminal the exponential
rate of the number of such cores stays uniformly below
$J_p(\beta)+L$.

Otherwise take a sequence of nonempty core families with
rate tending to $J_p(\beta)+L$. The upper limit cannot be
larger by definition of L. Let $m=\lfloor gt\rfloor$.
Each start x in the family lies in an interval of length
$O_\beta(2^m)$ by the affine displacement bound and $k=\beta t+O(1)$.
On the first m bits cut at the first maximum r of
$i-\gamma q_i$ for $0\le i\le m$. Fix r and $l=q_r$
at a cost of only a polynomial factor in the count.
Pass to a subsequence with $r/t\to a$. Use a uniform start
on the retained family and write W for the first r bits
and $Z=T^r x$. The first m bits determine x up to bounded
multiplicity by the parity dictionary. The last $m-r$
of these m bits have at least $\alpha(m-r)$ ones by
the choice of r, hence
$$
          H(x)\le H(W)+(m-r)H(\alpha)+O(1).                       \tag{5}
$$
In particular $a>0$, since $gH(\alpha)<J_p(\beta)+L$.

Take $l/r\to v$ on a subsequence. Then $v\ge\beta$ by
the core condition and $v\le\alpha$ by the strict cut.
Every Z is a start of a $\beta$-strict suffix with fixed
terminal, date $t-r$ and grade $k-l$. Hence
$$
       H(Z)\le (t-r)\left[J_p((k-l)/(t-r))+L\right]+o(t)
$$
by the definition of L. Since Z and W determine x, the
rate of $H(x)$ and linearity of the tangent give
$$
           \liminf H(W\mid Z)/r\ge J_p(v)+L .
$$
But W is $\alpha$-strict and (4) now applies. Substituting
it into (5) gives a rate for $H(x)$ strictly smaller than
$J_p(\beta)$, a contradiction. This proves the claim.

## 4. Completion

Thus for sufficiently large cores the log count divided
by core length is at most $J_p(\beta)+L-\delta$ for
some $\delta>0$. Adding a bounded constant to the log
covers shorter cores. In (6) of PRESSURE replace the
left hand side by this new log count, and $U_p$ on the
right by $U_p+L$. The same positive saving follows,
since $U_p+L>0$. On the retained part the original bound
$U_p\lambda+V_p\kappa$ still holds since $J_p(\beta)>0$.
Therefore (9) of that note becomes
$$
    \limsup t^{-1}\log_2|\mathcal F|
     \le J_p(b)+L-(U_p+L)a_0
               -c'(1-a_0-\lambda)-L\lambda
$$
for some $c'>0$. If $L>0$ the three subtracted terms
have sum at least $\min(U_p+L,c',L)>0$, contradicting
an extremizing sequence. Thus $L=0$, giving the upper
bound and the same equality rule as PRESSURE. Its lower
bound and pattern statements now apply, since the specified
range lies strictly below the positive zero of G.
