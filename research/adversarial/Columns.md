# How much of the higher bits can a parity history predict?

**Explore · PROPOSED, source-qualified.** Read a binary numeral
of each state with positions numbered from zero at the right.
When following a long ordinary trajectory, each position gives a
time series. Under a fixed bound on the ratio of heights,
we bound the prediction advantage **totalled over arbitrarily
many widely separated positions**, even with the entire parity
history of a limiting process as side information. This applies
at positions receding arbitrarily slowly from the units bit.

Use [Endpoint][e] with its quantitative counting input.
[Prediction](../edge-digits/Prediction.md) gives a rate and
growing lengths for one column farther from the edge.
[Rajchman §3][r] treats fixed observations followed by growing
denominators in a *fixed limiting profinite law*. Here we let
the positions vary with the actual integer array. This
distinction matters for the observation of the low bits on
that array.

## 1. A total entropy bound

Use binary logs. Put $\gamma=\log 3$ and
$\theta=H_2(1/\gamma)=0.9499555\ldots$, with $H_2$
the binary entropy function. Let $M\to\infty$ and take
$N\ge M^\eta$ successive states of the shortcut
$$
       T(2u)=u,\qquad T(2u+1)=3u+2
$$
in $[M,FM]$ for fixed $F,\eta>0$. This includes a lap of
every sufficiently large primitive cycle with odd states in a
fixed ratio strip, increasing F if necessary, by [Orbits §3][o].
No distinctness is needed for the estimates here.

Take a finite or countable list of position sequences $j_a$ with
$$
    j_a\to\infty,\quad \log M-j_a\to\infty,\qquad
    |j_a-j_b|\to\infty\quad(a\ne b).                             \tag{1}
$$
At a uniform **shortcut** date, take a stationary local limit
on any subsequence of
$$
              W_i=x_i\bmod2,\qquad
              U_i^a=\lfloor x_i/2^{j_a}\rfloor\bmod2 .
$$
That is, take limits of all fixed windows at the random date,
ignoring boundary effects. We may adjoin arbitrary auxiliary
marks in a fixed finite alphabet and take their joint limit.
Write $h$ for entropy rate. Let $\mathcal B$ be the full
two-sided history of W, optionally enlarged by any invariant
sigma-field of zero process entropy. More generally we can
add the histories of any stationary finite-alphabet side
processes included in the limit, paying for the joint entropy
rate $h(\mathcal B)$.

**Theorem.** For any disjoint nonempty finite groups $G_l$
of the indices, put $U^{G_l}=(U^a)_{a\in G_l}$. Then
$$
 \boxed{\displaystyle
      \sum_l\big(|G_l|-h(U^{G_l}\mid\mathcal B)\big)
                      \ \le\ h(\mathcal B).}                    \tag{2}
$$
For the parity history alone, or with the zero entropy addition,
the right side is at most $\theta$. We may replace each summand
by the smaller quantity
$$
          |G_l|-t_l^{-1}H(U^{G_l}_{[0,t_l)}\mid\mathcal B)
$$
for arbitrary positive integers $t_l$. In particular, if $b_a$
is the least probability of error in predicting the present bit
of column a from the entire parity history **and the entire
strict past of that column**, then
$$
 \sum_a(1-H_2(b_a))\le h(W)\le\theta,\qquad
                  \sum_a(1/2-b_a)^2\le\tfrac12\theta\ln2.        \tag{3}
$$
Thus even a single such column has strictly positive error.
For each fixed nonzero advantage there can only be finitely
many such columns attaining it. These are conclusions about
prediction *in the limit*. At finite size a sufficiently long
future parity word determines the full input integer.

A direct finite-size consequence in §4 is ordinary digit
normality on **every growing window**, including the bottom
$L$ bits for any $L\to\infty$ up to the bit length.
In the setting here this gives the full Lebesgue conclusion
$c=1$ in [Windows (1)](../cycle-pressure/Windows.md).
The fixed-ratio hypothesis will be varied in [Drift](Drift.md).

## 2. Joint atoms of arbitrary finite words

In every such limiting law, for any r chosen indices and
any $t\ge1$,
$$
       \max_{w,u}\Pr\{W_{[0,t)}=w,\ U_{[0,t)}^{[r]}=u\}
                                     \le C_F\,2^{-rt}.            \tag{4}
$$
Relabel the r indices as $[r]$. In particular the constant
does **not** grow with r or t.

Start at odd dates $y_i$ in the sample, numbering these dates
in order. The number of shortcut departures from $y_i$ through
arrival at the next odd date is bounded in terms of F. This
also gives a bound for any final truncated run and the initial
even steps. In fact successive halvings inside the strip take
at most $\log F$ steps. Write
$$
    s_i=\lfloor\log(y_i/M)\rfloor,\qquad
    m_i=2^{\{\log(y_i/M)\}},\qquad y_i=2^{s_i}M m_i .
$$
The angle of $m_i$ advances by $\gamma+O(1/M)$ modulo one.
Any sampled shortcut date except the initial even run may
be represented as a fixed distance d since such an odd date.
At that date the value is
$$
       z=\lambda M m_i+c,\qquad
       (\lambda,c)=
       \begin{cases}
         (2^{s_i},0)&d=0,\\
         (3\cdot 2^{s_i-d},2^{-d})&d>0.
       \end{cases}
$$
For each of the boundedly many choices of $s_i,d$, consider
the following expression over **all** odd dates i, without any
restriction on the level or d. The vector
$$
                 \left(\left\{\frac{\lambda M m_i+c}
                                        {2^{j_a+t}}\right\}\right)_{a\le r}
$$
converges to uniform measure on the r-torus. Indeed by the
Weyl criterion each nonzero integer harmonic vector k needs
the [Endpoint (2)][e] estimate at frequency
$S=\lambda M|\sum k_a2^{-j_a-t}|$. The smallest position
used dominates all others by (1). Thus $1\ll S=o(M)$
with $S\to\infty$.
The number of odd dates is $\gg_F N$,
so the polynomial length and mean error conditions there hold.

Fix w, writing $q_h$ for its first h ones count and
$T^h z=(3^{q_h}z+C_h)/2^h$ for its affine formula.
At position j a word u through times $0\le h<t$ requires
$$
        \lfloor 3^{q_h}2^{t-h}v+2^{-j-h}C_h\rfloor
                  \equiv u_h\pmod2,\qquad v=\{z/2^{j+t}\}.
$$
For uniform v the probability is exactly $2^{-t}$.
Condition on $\{2^tv\}$ and expose the t low-to-high bits
of $\lfloor2^tv\rfloor$. At step h the next unread bit enters
with odd multiplier, and no higher bit affects this test.
All floor changes are at finitely many boundaries for fixed t,
and $2^{-j-h}C_h\to0$. The unrestricted torus comparison
therefore gives probability $2^{-rt}+o(1)$ across the r
coordinates. The event with the specified d, level and w is
a subset. Sum over the choices of d and level, dividing by
the full number of shortcut dates. This proves (4).

## 3. Deducing the prediction bound

Equation (4) gives
$$
              H(W_{[0,t)},U^{[r]}_{[0,t)})\ge rt-\log C_F .
$$
The entropy rate of the joint process is at least r. For
clarity, for two stationary finite alphabets A and B,
$$
 \lim_{t\to\infty}t^{-1}H(A_{[0,t)}\mid B_{\mathbb Z})
 = H(A_0\mid A_{(-\infty,0)},B_{\mathbb Z})
 = h(A,B)-h(B).
$$
The first equality is the chain rule and Cesàro averaging.
For the second apply the chain rule instead with conditioning
on $B_{[0,t)}$. All but at most $2m$ terms are bounded above
by $H(A_0\mid A_{[-m,0)},B_{[-m,m]})$ and below by the
middle expression, then let m grow.

Thus the conditional entropy rate for r columns is at least
$r-h(\mathcal B)$. Zero entropy extensions may also be
handled by conditioning on arbitrary finite partitions of
that extra information and all their translates. Their
entropy rate is zero and the finite conditional entropies
decrease to those with the full information by finite
approximation. Subadditivity across groups gives (2), first
on any finite list. Each summand is nonnegative and cannot
increase with the indicated finite-window substitution.
By summing log increments along the original array the odd
fraction tends to $1/\gamma$, since the heights have bounded
ratio and the error per step is $O(1/M)$. Hence
$h(W)\le H(W_0)=\theta$. Concavity of $H_2$ and
$1-H_2(b)\ge2(1/2-b)^2/\ln 2$ give (3).

There is also a direct finite-information version. For
**any** random variable D with $H(D,W_{[0,t)})\le B$,
for fixed r and t the time words satisfy
$$
       \sum_{a=1}^r\left[t-H(U^a_{[0,t)}\mid D)\right]
                        \le B+\log C_F+o(1).                    \tag{5}
$$
Indeed apply conditional subadditivity with $(D,W_{[0,t)})$,
then use $H(U^{[r]}_{[0,t)},W_{[0,t)})\ge rt-\log C_F-o(1)$
from (4) by subsequence extraction.
The latter requires no uniform
bound on the alphabet size of D.


## 4. Ordinary spatial digits, even on very short windows

Take the **actual** states $x_i$. For any auxiliary observation
D of entropy at most B bits (it can change on each array),
and any fixed length b, consider the consecutive bits at
positions $[j,j+b)$ at a uniform date. Except for
$O_{F,b,B,\epsilon}(1)$ positions $0\le j\le \log M-b$ their
entropy conditional on D is at least $b-\epsilon$, for all
sufficiently large arrays under our hypotheses. The bound on
the number is ineffective.

To see this, the analogue of (4) for these spatial words
at r positions satisfying (1), without W, is $C_F2^{-rb}$.
This just uses the torus calculation with $t=b$ and the
partition into intervals of length $2^{-b}$. Thus the sum
of r conditional entropy deficits is at most
$B+\log C_F+o(1)$. An unbounded number of bad positions
would allow any fixed number with all separations and
margins in (1) tending to infinity. For instance with m
bad positions delete $\lfloor\sqrt m\rfloor$ sites at each
end and select greedily with separation $\lfloor\sqrt m\rfloor$.
Choose $r>(B+\log C_F)/\epsilon$.

Now take **any** interval of L bit positions in
$[0,\lfloor\log M\rfloor)$, with $L\to\infty$. Even a set
of L distinct starting positions for a fixed word will do,
provided it lies within the indicated bit range. In all but
$o(N)$ individual rows each fixed word of length b occurs
on a proportion $2^{-b}+o(1)$ of the tested starts. Indeed
if this fails one fixed word and one sign of the error occur
on a positive fraction of rows with error bounded away from
zero. Use membership of these rows as the one-bit D.
Near-maximal conditional entropy at an individual position
implies near-uniformity on these rows by strict maximality
of uniform entropy on a finite alphabet. Averaging over the
tested starts contradicts their selection, as only boundedly
many positions can fail for each fixed tolerance.


In fact the same proof with (5) gives the fraction $2^{-t}$
for each time word of length t read **down** a column,
scanning any L positions across a row. These conclusions
also hold on all but a vanishing fraction of the odd dates
since their density is positive. The sets of tested positions
can depend on the whole array but must be common to all
rows. The exceptional rows can depend on the choice.

## 5. Why this does not settle a single chosen position

Here is a local obstruction to strengthening the argument.
Take a uniform angle $\xi_i$ rotating by $\gamma$ on the
circle and put $p_i=\lfloor \xi_i+\gamma\rfloor$.
On a separate coordinate take a uniform character $Z_0$
of $\mathbb Z[1/6]$ into the circle. Equivalently choose
$Z_0(1)$ uniformly modulo one and successively lift it
uniformly to sixth roots for $1/6,1/36,\ldots$, extending
by addition. Set $Z_{i+1}(a)=Z_i(3a/2^{p_i})$.
This preserves the conditional uniform law, since it is an
automorphism of the character group. Define a dyadic level
$l_i=1$ when $p_i=2$ and $\cos(2\pi Z_i(1))>0$, and zero
otherwise. Then
$$
       g_i=p_i+l_{i+1}-l_i\ge1
$$
are locally legal odd gaps. Any fixed finite list of them
occurs on positive integers by the ordinary parity bijection.
Despite uniformity of the aligned coordinate,
$$
         \mathbb E\cos(2\pi Z_i(2^{-l_i}))
                            =-\Pr(p_i=2)/\pi<0 .
$$
Indeed conditional on $Z_i(1)$ the two half-argument lifts
cancel. This example can include additional independent
characters for all other separated columns. It models the
limiting high phases and level changes. It gives no long
integer orbit in the strip. It explains why uniformity of
the aligned phases alone would not justify conditioning on
the actual level.

[Finite checks](check_columns.py) exercise the word permutation,
signed sums and changing-level recurrence. They give no numerical
threshold in the asymptotic statements.

[e]: https://github.com/GettysburgResearch/collatz/blob/92fe31955018311039b0fb100171ec6da18235d9/research/dec12_integral_orbits/tensor/ENDPOINT.md
[r]: https://github.com/GettysburgResearch/collatz/blob/92fe31955018311039b0fb100171ec6da18235d9/research/dec12_integral_orbits/tensor/RAJCHMAN.md
[o]: ../cycle-count-dec29/Orbits.md
