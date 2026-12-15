# When does a synchronous class have an exponent at every scale?

**PROPOSED written theorem, source-qualified.** We use the hypotheses and notation of [WIDTH](WIDTH.md), in particular [PR 237, PRESSURE (1)–(4)](https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md) including its frequency conclusion. The result concerns a **single** synchronization class of a hypothetical escaping positive integer. It gives a converse to the exponent formula, including irregular or arbitrarily slow growth. It also specifies the parities on almost all near-maximal families of starts. It does not give a parity law on the positive escaping trajectory used to define the class.

**Relationship to prior work.** Both the upper exponent and the lower bound $\sigma(b)$ follow from the sharper fixed-grade bounds of [PR 233, MINIMA (2)][minima], as explained in [WIDTH](WIDTH.md). We give the proof here to address attainment along each prescribed sequence of scales, necessity in the limit criterion, and the parity and location of the starts responsible for attainment.

[minima]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/MINIMA.md

## Statement

Take $T(2x)=x,\ T(2x+1)=3x+2$, $Q_t$ counting odd departures, and a positive $y$ whose orbit escapes. Write
$$
 C_j=\{x\ge1:\exists h\ge\max(0,-j),\ T^h x=T^{h+j}y\},
 \qquad m_j=\min C_j,\qquad \ell_j=\log_2 m_j .
$$
Put $a=\liminf_{j\to\infty}\ell_j/j,\ b=\limsup_{j\to\infty}\ell_j/j$.
For $0\le c\le\log_2(3/2)$ denote the solution of $r(s)=cs$ by $\sigma(c)$, where
$r(s)=\log_2(1+3^{s-1})-s$. Define
$$
 \begin{split}
 \gamma&=\log_2 3,\quad \sigma=\sigma(a),\quad
 p=3^{\sigma-1}/(1+3^{\sigma-1}),\\
 v&=a-r'(\sigma)=1+a-\gamma p>0,\qquad
 N(L)=|C_0\cap [1,2^L]| .
 \end{split}
$$
For **any** real sequence $L\to\infty$, with $J=\lfloor L/v\rfloor$,
$$
 \boxed{\qquad
    \frac{\log_2 N(L)}L\longrightarrow\sigma
           \quad\Longleftrightarrow\quad
    \frac{\ell_J}J\longrightarrow a .
       \qquad}                                                    \tag{1}
$$
In particular $\limsup(\log_2 N(L))/L=\sigma$, while
$$
    \liminf\frac{\log_2 N(L)}L\ \ge\ \sigma(b).
$$
The counting exponent exists as a limit precisely when $\ell_j/j$ converges. It is enough to check (1) for the one date zero of one chosen launch in the component. Changing the date origin changes neither the two rates nor the existence of these limits.

The witness for (1) has more structure. Use
$$
       \beta=1/\gamma\quad(a>0),\qquad
       \beta=22/35\quad(a=0).
$$
For $x\in C_0$ cut at the first maximum time $t$ of $\beta h-Q_h(x)$ over its entire future. Write $u=T^t x$. For any fixed $\delta>0$ and nonempty finite binary word $w$, there is $\eta>0$ such that, for all sufficiently large $L$, **at most** $2^{(\sigma-\eta)L}$ of the $N(L)$ starts fail any of the following conditions:
$$
 \begin{gathered}
       |t-L/v|\le\delta L,\qquad
       |\log_2 u-at|\le\delta L,\qquad
       \log_2 x\ge(1-\delta)L,                                  \tag{2}\\
 \text{on every interval of at least $\delta t$ departures before
       the cut, the frequency of $w$ is within $\delta$ of }
                    p^{|w|_1}(1-p)^{|w|_0}.                      \tag{3}
 \end{gathered}
$$
In (3) count overlapping occurrences contained in the interval, divided by the number of available positions. Thus at all scales realizing the upper exponent, typical starts in a fixed synchronous class have a common slope and block law right up to a well localized cut. This conclusion allows arbitrarily late actual merger with $y$ after that cut.

## 1. Supply at any date

There is a unit $z_j\in C_j$, $3\nmid z_j$, with $m_j\le z_j\le4m_j$ at **the same date**. Write $m_j=2^k w_0$ for odd $w_0$. Taking $k+1$ steps and then the same number of even predecessors gives $z_j=2^k(3w_0+1)$.

Set $G(q)=H_2(q)-\gamma q$. For $s=\sigma(c)$ write $p_s=3^{s-1}/(1+3^{s-1})$ and $v_c=1+c-\gamma p_s$. At this slope,
$$
                G(p_s)=r(s)+s(1-\gamma p_s)=s v_c.                \tag{4}
$$
Apply PRESSURE (3) at $z_j$ with record slope $22/35$, length $j$ and $q_j=\lfloor p_s j\rfloor$. This supplies $2^{jG(p_s)+o(j)}$ distinct starts in $C_0$, each at most $2^{j-\gamma q_j}z_j$ by the positive affine shift. The pressure tangent condition holds throughout $1/4<p_s\le1/2$ as in DATES.

For $c=b$ take $j=\lfloor(1-\epsilon)L/v_b\rfloor$. The bound $\ell_j\le(b+o(1))j$ puts all supplied starts below $2^L$. Send $\epsilon\downarrow0$ and use (4) to get the lower exponent. For $c=a$ along a sequence with $\ell_J=aJ+o(J)$ take instead $j=J$ and increase $q_J$ by a nonnegative $o(J)$ chosen so that $J-\gamma q_J+\ell_J+2\le L$. PRESSURE (3) is uniform near the selected slope, so the resulting count has exponent $\sigma$. The matching upper bound follows from WIDTH.

## 2. The weighted estimates at both sides

Write $E_\beta$ for the roots whose every forward prefix of length $l$ has $Q_l\ge\beta l$, restricted to the component. The cut partitions $C_0$ into cones of length $t$ ending at $u\in E_\beta\cap C_t$. The cone consists of all paths for which every nonempty suffix has odd fraction **strictly below** $\beta$. Denote it by $A_u^\beta(t)$.

For $s$ in a two-sided neighborhood of $\sigma$,
$$
          \sum_{x\in A_u^\beta(t)}x^{-s}
                     \le u^{-s}2^{t r(s)+o(t)}                   \tag{5}
$$
uniformly in all targets of the component. For $a>0$ shrink the neighborhood to $0<s<1$ and use WIDTH (7). For $a=0$, the tangent condition $J_{p_s}(\beta)>(1-\gamma\beta)H_2(\beta)$ is **strict** at $s=1$ and persists just above it. PRESSURE (1) then gives (5) by multiplying by $u^{-s}2^{-s(t-\gamma k)}$ up to bounded factors and summing grades, exactly as in DATES. This use of $s>1$ is why the cut changes at zero rate.

At $s=\sigma$, imposing a violation of (3) gives an extra factor $2^{-\eta_0 t}$ in (5) for some $\eta_0>0$. For the subcritical cut this follows from PRESSURE (4) and the concentration in its §6. The estimates are stated for units. A nonunit target has only its even chain, contributing $2^{-st}$ before the factor $u^{-s}$, strictly smaller in exponent.

For clarity at the critical cut, choose $\beta'<1/\gamma$ sufficiently close to $1/\gamma$ that $1-\gamma\beta'<r(\sigma)/2$, possible when $a>0$. Split as in WIDTH §2 at the first maximum for $\beta'$ and let $h$ be the residual length. For each fixed $h$ the factor relative to (5) is at most
$$
                2^{-(r(\sigma)-1+\gamma\beta')h+o(t)}
$$
including all residual grades and integer origins. Thus $h\ge c t$ costs an exponential factor for any fixed $c>0$. For $h<c t$, choose $c$ sufficiently small depending on $\delta,w$. Any violation of (3) implies an interval of length at least $\delta t/2$ in the first piece with frequency error at least $\delta/2$ for all sufficiently large $t$, by deletion of the last $h$ letters. Apply the subcritical bound on that piece. Polynomial factors and uniform $o(t)$ terms can be absorbed by reducing $\eta_0$.

## 3. Locating the cut

Summing (5) over roots at date $t$ and using $x\le 2^L$ gives the following bound for the count at that time:
$$
                  2^{sL+t(r(s)-as)+o(t)}.                        \tag{6}
$$
For $a>0$ use WIDTH (6) and $\ell_t\ge at-o(t)$. For $a=0$ use DATES (6) with $s>H_2(22/35)$, shrinking the neighborhood if necessary. At bounded $t$ use a bounded factor for the error term. Normalize the logarithm in (6) by $L$ and put $z=t/L$. The bound at $s=\sigma$ has constant principal part $\sigma$ with derivative $1-vz$ in $s$. Taking $s$ slightly smaller for $z\le1/v-\delta$ and slightly larger for $z\ge1/v+\delta$ gives a uniform gap. For large $z$ the latter estimate decays geometrically in $t$ since $r(s)-as<0$. Summing proves the first restriction in (2) with an exponential saving on its exceptions.

Restrict now to a fixed compact interval $0<c_1\le t/L\le c_2$. The lower height restriction follows from $\ell_t\ge at-o(t)$. For $u>2^{at+\delta L}$ insert $u^{-\sigma}\le2^{-\epsilon(at+\delta L)}u^{-(\sigma-\epsilon)}$ into the root sum at $s=\sigma$ in (5). Bound the root sum at exponent $\sigma-\epsilon$ as for (6). This gives a strict saving. The lower size bound on $x$ follows from the upper exponent at $(1-\delta)L$ for $0<\delta<1$, and is automatic for $\delta\ge1$. The frequency restriction follows by the strengthened version of (5) on the same compact interval. This proves (2)–(3).

Finally $m_{i+1}\le 2m_i$ and $m_i\le2m_{i+1}$ by forward images and even preimages. Hence $\ell$ changes by at most one per step. If $\ell_J\ge(a+\epsilon)J$ infinitely often then at those scales every $t$ within sufficiently small $\delta L$ of $J$ has $\ell_t>at+\delta L$ for large $L$. No start can obey both of the first two conditions in (2). Thus the upper exponent cannot be attained along those scales. This proves the converse in (1). Sequences $L=vj$ transfer both the good and bad subsequences of the minima back to the counts, completing the limit criterion.

