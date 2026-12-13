# Two large terminal parity coefficients cannot be far apart by tripling

**PROPOSED written theorem.** Put $T(x)=(3^e x+e)/2$,
$e=x\bmod2$, $Q_m$ the grade through m steps,
$\sigma_m(x)=2(T^m x\bmod2)-1$. On $\mathbb Z/2^{m+1}$ put
$$
 a_m(h)=\sum_{q=0}^m
     \left|\mathbb E_x 1_{Q_m(x)=q}\sigma_m(x)
                \exp(-2\pi i h x/2^{m+1})\right|.
$$
For any $A>0$, fixed $0<\delta<C$, uniformly for odd h and
integers $\delta m\le D\le Cm$,
$$
 \boxed{\displaystyle
             \min\{a_m(h),a_m(3^D h)\}\ll_{A,C,\delta} m^{-A}.}          \tag{1}
$$
The onset is ineffective. This gives a useful mean-square
bound **over translations at each such slope**, without
averaging over slopes. For $X$ binary Haar let
$Y=3^D X+c$, $c$ uniform modulo $2^{m+1}$. Then
$$
 \boxed{\displaystyle
 \mathbb E_c\left(\sum_{q,r}
    \left|\mathbb E_X 1_{Q_m(X)=q,\ Q_m(Y)=r}
                 \sigma_m(X)\sigma_m(Y)\right|\right)^2
                     \ll_{A,C,\delta} m^{-A}.}                          \tag{2}
$$
This is different from the estimate with a supremum over
translations and a slope average in [DUAL](../probe/DUAL.md).

The approach uses the exchange phases, run labels and count
crossing of
[PR 231, RUN_COST](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/proportional/RUN_COST.md)
and [FREQUENCIES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/proportional/FREQUENCIES.md),
following the work cited there including
[Weaver and Wren, Paper 91](https://rstation.ai/problems/collatz/papers/91).
See also [rStation Paper 42](https://rstation.ai/problems/collatz/papers/42)
for sparse dyadic spectra by nonzero carries.
Here the parities are fair, with **nonzero drift** for the
size boundary of a run. We only need a bounded number of
long runs on one path with few large phases. At a side exit
with many factors of three to spare, the next distinct
small-phase label cannot persist much longer than the time
since that exit, until those factors run out. We use the
classical S-adic Subspace Theorem in the form of
[SEPARATED (4)](../slopes/SEPARATED.md).

## 1. A path of phases

Write $\lambda=\log_2 3$. Put $J=\lfloor m/2\rfloor$.
Use independent fair parities in pairs. Write $A_t$ for
the number of ones in the first $2t$ dates, $0\le t\le J$.
Put
$$
 d_t=m+1-2t,\qquad
 r_t=\operatorname{center}_{2^{d_t}}(h3^{-A_t-1}),\qquad
 K_t=3^{A_t+1}r_t,\qquad H_t=\lambda A_t-2t ,
$$
where center is in the right-closed interval of length
$2^{d_t}$ centered at zero. Fix $\epsilon=2^{-10}$.
Sites with $|r_t|\le\epsilon2^{d_t}$ are black, all others
white. Let W count white starts $t<J$. For the count U of mixed white starts and
$\rho=\cos(\pi\epsilon)$ we have
$$
                          a_m(h)\le \mathbb E\rho^U.               \tag{3}
$$
In fact for a word of length m, grade q and intercept B, use
$2^m T^m x=3^q x+B$. For odd h the phase times the terminal
sign equals $-\exp(2\pi i h3^{-q}B/2^{m+1})$ with modular
inversion. Swapping 01 and 10 in pair t changes the intercept
by $\pm2^{2t}3^{q-A_t-1}$, leaving q and the pair counts fixed.
After conditioning on the counts and any unpaired bit, each
white start with a mixed pair costs at least the contraction
factor $\rho=\cos(\pi\epsilon)<1$ in the upper bound.
Writing U for the count of such mixed white starts,
$a_m(h)\le\mathbb E\rho^U$ by the parity bijection and the
conditional independence of the orders. Since whiteness is
predictable, $\mathbb E[\rho^{2U}\beta^{-W}]=1$ with
$\beta=(1+\rho^2)/2$. Cauchy–Schwarz gives
$a_m(h)\le(\mathbb E\beta^W)^{1/2}$. Hence
$$
                         a_m(h)^2\le\mathbb E\beta^W .            \tag{4}
$$

Adjacent black sites have the same nonzero label $K_t$.
Indeed $3^{A_{t+1}-A_t}r_{t+1}-r_t$ is divisible by
$2^{d_{t+1}}$ and bounded in modulus by
$(9+4)\epsilon 2^{d_{t+1}}$. Start a black run at t with
label K. Write
$$
 v=v_3(K)-1,\qquad L=\log_2|K|+10-(m+1)-\lambda .
$$
The run continues up to the first subsequent date e with
$A_e>v$ or $H_e<L$, or to the horizon if none. Indeed
the conditions $A_i\le v,\ H_i\ge L$ make $K/3^{A_i+1}$
a small centered representative since the congruence
$K\equiv h\bmod 2^{d_i}$ persists. Failure of either
precludes continuing with K. The first exit is white.
We count it as a count exit if $A_e>v$, and otherwise
as a side exit.

## 2. Count exits have a logarithmic cost

All estimates are conditional on a history up to a black
start t. Suppose the run has at least $B=\lceil\sqrt m\rceil$
sites and its count exit e occurs with room for
$P=\lfloor(\log_3 m)/32\rfloor$ more sites, $e+P<J$.
For any fixed $0<\beta<1$,
$$
  \mathbb E\left[1_{\{\text{such an exit}\}}
          \beta^{\,\#\{\text{white sites in }[e,e+P]\}}
                   \mid\mathcal F_t\right]\ll_\beta m^{-c_\beta}
                                                                    \tag{5}
$$
if $s=v-A_t\ge B/2$. The case $s<B/2$ costs
$O(\exp(-cB))$ just to last B sites by the binomial tail.

Here are the details adapted from RUN_COST §2. We have
$s=O(m)$. The first time $\tau$ with $A_{t+\tau}-A_t>s$
has largest atom $O(s^{-1/2})$ by the fair binomial bound,
and is within $O(\sqrt{s\log m})$ of s except at probability
$O(m^{-3})$. Use the unrestricted hitting time, extending
the bits if necessary. Write $K=3^{v+1}u$ with $3\nmid u$.
The black vertex just before exit gives
$|u|\le4\epsilon 2^{d_e}$.
Discard exits with $|u|>\epsilon 2^{d_e-2P}$ at cost
$O((P+1)/\sqrt s)$, since these conditions specify
$O(P+1)$ possible times.

Put $Q=2P+2$ and $z=-u2^{-d_e}\bmod3^Q$. In the central
window the subprobability of this z is bounded by
$O(\sqrt{\log m})$ times uniform probability on the fixed
unit class modulo three, also if the overshoot is specified.
Indeed four has order $3^{Q-1}$ modulo $3^Q$, by cubing,
and $3^Q\ll m^{1/16}\ll\sqrt s$. Count the possible times
in one residue class and use the atom bound. The future
bits after the crossing are fresh. For $0\le i\le P$ put
$b_i=A_{e+i}-v\in[1,Q]$. Then
$$
    3^{b_i}r_{e+i}=u+z_i2^{d_{e+i}},\qquad
                          z_i\equiv4^i z\bmod3^{b_i}.
$$
If $4^i z/3^{b_i}$ is at distance at least $1/4$ from
the integers, this site is white, using the retained
bound on u. Except with exponentially small probability
in P, at least $P/2$ ones occur in the next P pairs.
Fix such a future and the overshoot. Test one i per
distinct $b_i\ge2$ in increasing order. There are
$\gg P$ tests as increments are at most two. For the
uniform seed, after all lower trits are revealed the next
trit is uniform, giving at least probability $1/3$ of
the specified distance. Successive conditioning gives
an exponential discount in P. This proves (5) by seed
domination and the discarded probabilities.

## 3. Side exits with nonzero drift

Put $R=\lceil m^{1/8}\rceil$. For long runs (at least B sites
as above) with a side exit e and $e+R<J$, we claim
$$
 \mathbb E\left[1_{\{\text{such an exit}\}}
       \beta^{\,\#\{\text{white sites in }[e,e+R]\}}
                         \mid\mathcal F_t\right]\ll_\beta m^{-c}.
                                                                    \tag{6}
$$
If $0\le v-A_e<4R$, then $L-2\le H_e<L$, so
$e=(\lambda v-L)/2+O(R)$ (the constant includes endpoint
rounding). At each such date with $e-t\ge B$ the admissible
values of $A_e$ are bounded in number by this strip for H.
Thus the probability is $O(R/\sqrt B)$ by the binomial
atom bound.

Suppose $v-A_e\ge4R$. All the sites considered after e
have $A_i\le v$. By fresh increments, except with probability
$O(m^{-3})$, we have
$$
 H_{e+i}< L\quad (C_1\log m\le i\le R),\qquad
 A_b-A_a\ge (b-a)/2
$$
for every subinterval $[a,b]\subset[e,e+R]$ of length
$\ge C_1\log m$. This uses Hoeffding, a union bound and
the negative mean $\lambda-2$ of the increments of H,
with $C_1$ sufficiently large. Thus any black site $e+i$
in the indicated range has a label $K'\ne K$. Put
$v'=v_3(K')-1$. Their difference is divisible by
$2^{d_{e+i}}3^{1+\min(v,v')}$. On the other hand,
$$
 |K-K'|\le 5\, 2^{d_e}3^{A_{e+i}+1}
$$
by blackness before exit and at the site. It follows that
$\min(v,v')\le A_{e+i}+(2i+\log_2 5)/\lambda$.
Since $v-A_{e+i}\ge 4R-2i$, the minimum is $v'$ for large m.
The count lower bound on subintervals now shows that a
consecutive black stretch beginning here, or the rest of
a stretch already in progress, lasts at most $C_2 i$ sites
within this observation window, for an absolute $C_2$.
Indeed throughout that stretch $A\le v'$.

It follows that there are $\gg\log m$ white sites before
the end of the window. For example, partition the indices
from $\lceil C_1\log m\rceil$ through R into successive
complete intervals $[i,Ki)$ with integer ratio $K>C_2+2$,
ignoring the final incomplete interval. Each must contain
a white site. This proves (6).

## 4. A short description for a large coefficient

Assume $a_m(h)\ge m^{-A}$ for fixed A and m sufficiently
large. By (4) there is a set of paths of probability
$\ge m^{-2A}/2$ with $W\le C_A\log m$. We show that
some such path has only $O_A(1)$ maximal black runs of
length at least B.

Scan the black sites starting each run when it is first
reached. If the run exits after at least B sites and
$e+R<J$, observe through $e+R$ and resume at the next
site, otherwise resume just after the exit or finish at
the horizon. Start afresh even if the resumption site
is inside a black run. Charge the observed white count
from e through $e+R$ to that successful long exit.
These charged intervals are disjoint. For each trial
at a black start, (5) and (6) bound the conditional
expectation of the success indicator times the discount
$\beta$ raised to its charge by $O(m^{-c})$ for a fixed
$c>0$. Here $P\le R$.

On the indicated paths there are at most $W+1$ trials
since every completed trial has a distinct white exit.
If at least d trials succeed, the expectation of $\beta^W$
on these paths is at most
$$
                (1+C_A\log m)^d (C m^{-c})^d .
$$
Indeed specify d trial numbers, retain only their charges
and success indicators, and condition at each selected
start from last to first, dropping subsequent existence
requirements. Choose d fixed and large. For precision,
(4) gives $\mathbb E[\beta^W 1_{\{W\le C_A\log m\}}]
\ge m^{-2A}/2$ by increasing $C_A$. So there is a path
with fewer than d successes as well as the bound on W. We can also require
$\max_{t\le J}|A_t-t|\le m^{2/3}$ by Hoeffding and
a union bound, since the discarded probability is smaller
than any polynomial.
Each observation of $R+1<B$ dates can cut at most one
later maximal long run at its start, and the final R dates
can account for only boundedly many long exits. Thus the
actual number of maximal long runs is bounded too.

Along this path telescope
$$
     h\equiv K_0= K_J+\sum_{t<J}(K_t-K_{t+1})
                            \pmod {2^{m+1}} .
$$
Every jump $K_t-K_{t+1}$ is $2^{d_{t+1}}3^{A_t+1}$
times a bounded integer by the congruences and centered
bounds. Also $K_J=3^{A_J+1}r_J$ with bounded $r_J$.
The jumps inside each long black run vanish. The remaining
dates form $O_A(1)$ intervals of **total** length
$O_A(\sqrt m\log m)$, since all short runs have length below
B and there are at most $W+1$ runs among the starts.
In each such interval factor out the minimum powers of
two and of three, absorbing the variations into one integer
coefficient. We have proved a representation
$$
   h\equiv\sum_{i=1}^l 2^{b_i}3^{p_i}c_i\pmod{2^{m+1}},
   \quad l=O_A(1),\quad 0\le b_i,p_i\le m+1,\quad
            |c_i|\le 2^{O_A(\sqrt m\log m)} .                    \tag{7}
$$
This includes the last term even if it is kept separately.
The extra condition on counts gives, for every term,
$$
                 p_i=(m+1-b_i)/2+O_A(m^{2/3}).                   \tag{8}
$$
Indeed it gives this first for each jump, then after grouping
since an interval used there has length $O_A(\sqrt m\log m)$.
The final single term uses $b_i=0$, $p_i=A_J+1$.

## 5. Separating two descriptions

If (1) fails, on a sequence tending to infinity we can
use (7) both for h and for $3^D h$. Multiply the former
list by $3^D$ and subtract the latter. We have a sum of
boundedly many rational S-integers, $S=\{\infty,2,3\}$,
of log height $O_C(m)$, of outside parts $2^{o(m)}$ in
the notation of SEPARATED. The sum vanishes modulo
$2^{m+1}$.

No zero subsum minimal by inclusion can meet both lists.
Indeed within a minimal vanishing subsum all the $b_i$
are equal up to $o(m)$. A linear gap in the ordered list
would give a nonempty proper subsum on the lower side
with 2-order at least the first b on the upper side.
By [SEPARATED (4)](../slopes/SEPARATED.md) at two it has
2-order at most the smallest b on the lower side plus
$o(m)$, impossible. There are only boundedly many terms.
Therefore by (8) the original $p_i$ in this minimal
subsum also agree up to $o(m)$, say with p. If it met
both lists, the nonempty sum of its terms from the
second list would have no vanishing subsum and would be
divisible by three to order at least $p+D-o(m)$ because
of the first list. By SEPARATED (4) at three it has
3-order at most $p+o(m)$, a contradiction.
Delete zero subsums until none remain. Each list still
sums to an odd integer, so there is at least one 2-adic
unit. Applying the same bound at two shows that the total
has 2-order at most $o(m)$, again impossible. This proves (1).

Finally for fixed q and r, orthogonality in c gives the
sum over h of the products of squared Fourier coefficients
at h and $-3^D h$ for the two masked signs. Only odd h
occur by antiperiodicity under $x\mapsto x+2^m$.
Use (1) on the smaller and Parseval on the other, splitting
according to which is smaller. The resulting bound saves
an arbitrary power. Summing and applying Cauchy–Schwarz
over the polynomially many grades proves (2).
