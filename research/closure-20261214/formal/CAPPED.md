# Exact total clocks and prescribed local statistics with bounded gaps

**PROPOSED written theorem with a finite arithmetic check.** Use
[BOUNDED](BOUNDED.md) and [PIECES](PIECES.md). All gaps are at
most a fixed $K\ge6$, including correcting gaps. Invert by
$y\mapsto(2^g y-1)/3$ requiring every result to be a ternary
unit. A path at an ordinary positive odd unit gives actual
positive odd predecessors.

## 1. A uniform finite statement

Let $\lambda$ be any stationary gap law on $\{1,\ldots,K\}$
with entropy rate $h\ge\log3$ in nats. Its mean $a$ must lie
in $[a_K,K+1-a_K]$ by the entropy bound of BOUNDED (2) and
reflection of the alphabet. Suppose $a$ is in the **interior**.
Fix a positive tolerance $\epsilon$ and a finite list of
pattern tests. There are constants $\delta>0,C,n_0$ such that
for all $n\ge n_0$, all integers $s$ with $|s/n-a|\le\delta$,
every starting unit and either desired last trit $c=1,2$,
there are at least
$$
                         e^{n(h-\log3-\epsilon)}                  \tag{1}
$$
legal words of $n$ gaps and total $s$, ending at a state
congruent to $c$ modulo three. On every subinterval of
$L$ consecutive gaps in each such word,
$$
 \begin{aligned}
   \big|\text{total on the interval}-Ls/n\big|&\le C,\\
   \big|\text{occurrences of }u\text{ in the interval}
                        -L\lambda([u])\big|&\le \epsilon L+C
 \end{aligned}                                                     \tag{2}
$$
for each tested pattern $u$, counting only complete occurrences.

Here is the finite input. From each unit one can take eight
gaps through six, at **any** total among $26,27,28,29$,
and finish with **either** unit trit. The input needs only
nine trits. For completeness the exact recurrence for possible
totals ending in trit $c$ is
$$
 \begin{split}
 A_0(y)&=\{0\}\quad\text{if } y\equiv c\bmod3,\quad
                     \varnothing\quad\text{otherwise},\\
 A_{i+1}(y)&=\bigcup_{\substack{1\le g\le6\\2^g y\equiv1\bmod3}}
                    \big(g+A_i((2^g y-1)/3)\big).
 \end{split}
$$
Nonunits have empty lists. The entry $A_i$ is indexed
modulo $3^{i+1}$, which suffices by induction. Running
[check_capped.py](check_capped.py) gives the stated four
common totals by intersection over all $13{,}122$ unit
classes for each $c$. This finite check uses exact integers.

## 2. Proof of the uniform statement

First obtain (1) with the whole-word frequency errors below
$\epsilon/4$, ignoring the local bounds temporarily. Reserve
$m=\lfloor\alpha n/8\rfloor$ correcting groups of length
eight, with $\alpha>0$ a small fixed constant. Their central
total is $(55/2)m$. Set
$$
               a'=\frac{a-(55/16)\alpha}{1-\alpha}.
$$
Choose a stationary law $\lambda'$ of mean $a'$ as close to
$\lambda$ on the tests as needed and with entropy
$h'\ge\log3$, $h'\ge h-\epsilon/8$. Indeed choose means just
below and above $a$ supporting iid laws of entropy strictly
greater than $\log3$, using the truncated exponential family
of BOUNDED (2). Mix with the appropriate one using a proportion
tending to zero as $\alpha$ decreases. Concavity of finite-word
entropy and passage to rates give the assertion.

For the first $l=n-8m$ gaps use BOUNDED §5 with $\lambda'$,
including its mean among the tests. For every sufficiently
large $l$ this gives at least $e^{l(h'-\log3-\epsilon/8)}$
choices with frequencies arbitrarily close to that law and
total within $\alpha l/32$ of $a'l$. To handle all lengths,
use a fixed block size in that argument, take as many whole
blocks as fit and append fewer than one block of arbitrary
legal gaps through six. Use a smaller tolerance and entropy
error there to absorb this bounded padding. The lists are
nonempty even if the displayed lower bound is below one.

Take $\delta$ sufficiently small compared with $\alpha$.
The total still needed is within
$\delta n+\alpha n/32+O(1)$ of $(55/2)m$, hence belongs to
$[26m,29m]$ for large $n$. Every integer in this interval is
a sum of $m$ allowed totals. Use the finite fact, prescribing
the last trit on the final group. Different prefixes stay
distinct. Taking $\alpha$ sufficiently small initially and
choosing the finite-test tolerances sufficiently small gives
the claimed whole-word frequencies and the bound (1) with
room to spare.

To get (2) choose a large fixed $n_1$ above these thresholds,
reducing $\delta$ by a factor two. Partition $n$ into lengths
in $[n_1,2n_1]$, prescribing each boundary clock at position
$j$ as $\lfloor js/n\rfloor$. Each piece's mean differs
from $s/n$ by at most $1/n_1$. Use the preceding lists on each
piece at its actual entering unit. Counts multiply and the
last trit can be prescribed. The total on complete pieces
differs from its nominal value by at most one by telescoping.
Boundary occurrences for each pattern cost at most its length
per boundary, and at most two incomplete pieces cost $O(n_1)$
in any subinterval. Choose $n_1$ sufficiently large for the
finite tests. These estimates give (2).

## 3. The exact-clock exponents

For $1<a<K$ put $h_K(a)=\max_{\mathbb E g=a}H(\rho)$ on the
single-gap alphabet and $G_K(a)=h_K(a)-\log3$. Use continuity
at $1,K$. Write $N_n(y,s,c)$ for the count of capped legal
words of $n$ gaps, total $s$, and terminal unit trit $c$.
All limits below allow any sequence of integer totals with
$s/n\to a$ and $n\le s\le Kn$.

* In the same open interval $a_K<a<K+1-a_K$ we have
  $$
       \lim_n n^{-1}\log\inf_y N_n(y,s,c)=G_K(a).
                                                                    \tag{3}
  $$
  Indeed use (1) with the maximizing iid law. The mean count
  is at most $3^{-n}$ times the total number of words at that
  sum, giving the upper bound by types.
* On the whole interval $[1,K]$, the analogous limit for the
  **supremum** equals the least concave majorant of
  $\max(0,G_K(a))$. More explicitly let $a_0$ be the mean
  under weights proportional to $e^{-t(g-1)}$ where $t>0$
  solves $\sum_{g=1}^K e^{-t(g-1)}=3$. The exponent is
  $$
    \begin{cases}
        (a-1)t,& 1\le a\le a_0,\\
        G_K(a),& a_0\le a\le K+1-a_0,\\
        (K-a)t,& K+1-a_0\le a\le K .
    \end{cases}                                                     \tag{4}
  $$
  Thus (3) is uniform over individual roots in the central
  closed interval of (4).

To see the upper bound in (4), use PIECES (1) with $\beta=1$,
zero allowance and a linear score $\ell(g)=-v g$.
The upper pressure is at most
$$
          \max\big(\max_g(-v g),\ \log\sum_g e^{-v g}-\log3\big).
$$
For $|v|\le t$ the second term dominates. The exponential tilt
of mean $a$ has such a parameter for the central interval,
giving $G_K(a)$ on extracting the coefficient. At $v=t,-t$
one gets the two straight lines. Equivalently
$G_K'(a_0)=t$, $G_K(a_0)=(a_0-1)t>0$, and reflection gives
the right contact. Strict concavity gives the stated majorant.

For the matching lower bound on $1<a<a_0$, use
$m=\lfloor(s-n)/(a_0-1)\rfloor$ final gaps at total $s-(n-m)$,
whose mean tends to $a_0$. Apply (3) at any unit. Prepend
$n-m$ ones, recovering a suitable root by forwarding from
that unit. For $K+1-a_0<a<K$ use
$m=\lfloor(Kn-s)/(a_0-1)\rfloor$ and prepend gaps $K$ instead.
At $a=1,K$ any feasible word can be made legal with the given
final trit by choosing its final unit first. This handles
also totals approaching those endpoints sublinearly.

One can move the left contact by restricting the inputs to
ordinary units of subexponential height. For example take
$\beta=\log_2 3$ for positive units and
$\beta=\log_2(12/5)$ if negative units other than $-1$
are also admitted. As in PIECES §2 all prefixes meet the
budget with $B_n=o(n)$. For a mean $a$ in the open interval
of (3), write $v=G_K'(a)$. Wherever
$$
                  G_K(a)\ge\max\big(v(a-\beta),\,v(a-K)\big),
$$
the PIECES upper pressure gives (3) at each such ordinary
target. This follows by the same linear score with the
individual-path optimization restricted to means in
$[\beta,K]$. In particular, the mean in PIECES §2 satisfies
the strict form. None of these exponential estimates supplies
a lower bound uniform in a growing cap.

