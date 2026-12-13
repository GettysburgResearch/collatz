# Sharp small classes with a fixed number of gaps

**PROPOSED written theorem.** In [SMALL](SMALL.md) replace
n by $2k$ and use the accelerated physical walk with exactly
k gaps, each gap g giving $(3x+1)/2^g$ on both coordinates.
Sample gaps independently with probabilities $2^{-g}$ and
sample the initial point **uniformly** in
$D=[0,1)\times\mathbb Z_3$. Write
$$
     \mathcal M_k=\sum_{w\text{ of k gaps}}1_{F_w(D)},\qquad
     \mathcal S_k=\{\mathcal M_k>0\}.
$$
At the sampled endpoint let $\mathcal M$ denote its multiplicity.
Then SMALL (1)–(5) hold with these substitutions, averaging
over the initial point and with new constants
$\lambda_j^{\rm gap}$ independent of any seed. In particular
$$
   \Pr(\mathcal M\le s)
        \sim\frac4{3\sqrt\pi}\left(\frac s{\sqrt{2k}}\right)^3
          \quad(s\to\infty,\ s=o(\sqrt k)),\qquad
   (2k)^{3/2}\int_{\mathcal S_k}\mathcal M_k^{-2}\,dm
                  \sim \frac2{\sqrt\pi}\log(2k).
$$
The corresponding cubic **upper** bound holds down to $s=1$.
The proof uses the physical shifts and weak limit of
[PR 230, MAXWELL §6][M] with its stated inputs, and
the nearest-grade estimates of [CAPACITY](CAPACITY.md)
as in SMALL. We record the changes needed since the eligible
labels in this case depend on the source bits.

## 1. The physical shifts

Take a uniform seed $(x,z)$ independent of odd binary Haar U.
Generate the k gaps by the first k returns to an odd
state, writing $D_k$ for their total physical time.
For each integer i set
$$
       \tau_i(y)=2^{-i}(y+h_i),\qquad
       h_i=\begin{cases}
          [-U]_{2^i} & i\ge0,\\
          -2^i\lfloor 2^{-i}x\rfloor & i<0 ,
       \end{cases}
$$
where brackets use the least nonnegative residue.
Arm i starts at absolute date i at $U_i=\tau_i(U)$
with grade zero. At dates $j\ge i$ write $G_i(j)$ for
its odd count through the $j-i$ shortcut steps.
Use arm zero as center. Arm i is eligible if $U_i$
is odd. By MAXWELL §6, $\mathcal M$ counts precisely
the eligible arms fused with zero by date $D_k$,
where fusion means equality of grade and state.
Indeed the arm at that date must have count k and
end odd, so it gives exactly k gaps. Conversely a
covering word with gap total $D_k-i$ forces that
shift by ternary integrality, the real seed condition
and binary divisibility as proved there.

Independently retain each label with probability p,
$0<p<1$. At any deterministic date j call an arm
active if retained, eligible and $i<j$. By date j
consider only active arms, allowing zero as a candidate
as well as following the center. Let $E_j$ be the event
that no active arm has fused with the center by j.
These events are decreasing in j. At $D_k$ the extra
strict inequality $i<D_k$ is automatic for a fused
arm since $k>0$. Thus
$$
                  \Pr(E_{D_k})=\mathbb E(1-p)^{\mathcal M}.       \tag{1}
$$
By integration of the product Jacobians, the sampled
endpoint law has density $\mathcal M_k$ with respect
to the product measure m.

At deterministic t reveal the seed, all thinning masks
and the low t binary digits of U. All active labels are
known then. In fact for positive i the eligibility test
is a fair bit at position i of U, complemented since
$U_i$ is one plus the binary tail above i low digits.
For negative i it is the $(-i)$-th real binary digit
of x. Hence these tests over all nonzero labels are
independent fair bits, though they need not be independent
of the observed grades. Each arm separately before testing
eligibility has its bit probabilities dominated by twice
the fair-word law. For positive i the high tail giving
$U_i$ is Haar, for negative i the low $-i$ bits are
uniform from x, and the conditioning on odd U costs
at most two.

For each active arm i the dependence of the state at t
on the unread tail is affine with multiplier $3^{G_i(t)}$.
In particular its future bits are marginally fresh under
the indicated conditioning. For two arms of ordered
grade difference D the intercept after subtracting
$3^D$ times the lower state is an ordinary integer.
Indeed the affine compositions on the formal variable y
through the maps $\tau_i(y)$ have slopes
$2^{-t}3^{G_i(t)}$. The scaled difference is a constant
dyadic rational integral at two by evaluation at U,
and can also be evaluated at x. Since
$\tau_i(x)\in[0,1)$, its absolute value divided by
$3^D$ is bounded by the sum of the absolute real prefix
outputs on the two arms. Their square-root moments are
bounded uniformly by the fair slope and intercept
estimates with the factor two just explained.
These calculations apply also to the center.

## 2. Distances and active classes at the cut

Put $B=\max(4,p^{-2})$ and $t\ge B$.
At t take the distances $u_t,v_t$ from the center grade
to the nearest active grades at or below, and at or
above it, as in SMALL. Set both distances to zero if
one side is absent or either distance exceeds $2t$.
These conventions change the ordinary two-neighbor
calculation only on an exceptional event estimated below.

We have
$$
           \Pr(u_t+v_t>L\sqrt t)\ll e^{-c L}\quad(L\ge1).        \tag{2}
$$
For $1\le L\le\sqrt t$ take the two ranges of positive
and negative shifts of absolute size between
$L\sqrt t/4$ and $L\sqrt t/2$. In either range, of
length m comparable to $L\sqrt t$ up to rounding,
the number of active labels is binomial of mean $pm/2$.
Except on probability $O(e^{-cL})$ there are at least
$pm/4$ such labels. The **expected number** of active
labels there with
$$
                |G_i(t)-(t-i)/2|> L\sqrt t/32
$$
is at most $Cpm e^{-c L^2}$ by dropping eligibility,
using independence of the thinning alone and the
single-arm domination. Thus by Markov, except at the
same quality of error, each range has a good active
label. Require the corresponding central count bound
as well. The two good labels straddle the center and
each is within $L\sqrt t/2$. This proves (2), with
small rounding cases absorbed by the constant. For
$\sqrt t<L\le4\sqrt t$ use the estimate at $\sqrt t$,
and larger L are trivial by truncation.

Use now $3t/2\le n\le t^{1+\xi}$ with $\xi$ as in
CAPACITY §3. At both dates t and n, the nearest active
grades exist on both sides within distance $2t$ and
all their representatives, including any ties with the
center, lie among the labels
$$
                        |i|\le 40\sqrt n\log^2 t                  \tag{3}
$$
except on probability smaller than every inverse power
of t. Indeed in each direction require a retained
eligible label with magnitude in
$[6\sqrt n\log^2 t,8\sqrt n\log^2 t]$. This costs a
failure $O(e^{-c\log^2 t})$. All labels in (3) can
be required to have counts within $\sqrt n\log^2 t$
of their respective means $(j-i)/2$ at both dates
$j=t,n$ by marginal domination. The center obeys the
same bound. Beyond (3) a competing grade would require
deviation at least $|i|/4$. Sum the marginal bounds
$O(\exp(-c\min(i^2/n,|i|)))$ over those labels active
at the corresponding date. This also controls new arms
starting after t. In particular the truncation conventions
above cannot affect a retained configuration on this event.

At all of the J intermediate dates in CAPACITY §3,
every label in (3) has already started and has known
eligibility for large t, since $40\sqrt n\log^2 t$
is smaller than $t/2^{J+1}$. Discard inactive labels
at the earliest of these dates. Use the same class
count argument there with grade interval of width
$100\sqrt n\log^2 t$. Unconditional discard bounds
for atypical grades or large intercepts use the
single-arm estimates above on the **full** list
before testing eligibility. The one-block comparison
of consecutive surviving classes uses the conditional
affine relation on fresh tails proved in §1 here.
The conditional expectation of the new class count
from count $M_i$ is thus at most
$$
           C_J(1+\sqrt{n/t}\log^2 t+t^{-2\alpha} M_i)
$$
with the constant also depending on the polynomial
intercept cutoff. As in CAPACITY §3 this gives at most
$t^{\delta_0}$ classes at t on the list, except with
probability $O_A(t^{-A})$ for each fixed A. No
conditioning on the eligibility of future labels
outside this list is used.

## 3. The coefficient and the return clock

These checks give CAPACITY (8), (9) at deterministic
dates with $P_j=\Pr(E_j)$ and the potential
$h_j=\mathbb E V(u_j,v_j)$ of the active labels.
Indeed only the already active list (3) is needed
between the cut and the final comparison. The error
of omitting the other labels at the two endpoints is
unconditionally superpolynomial, as is any truncation
error with the above conventions. On this list use the
same conditional pair tests and cubic identity as
in CAPACITY §4. The larger logarithmic width can be
absorbed when truncating the binomial tails to transfer
the third moments, as in SMALL §3. On arrival through t
the potential vanishes at both dates by persistence.
Bound (2) supplies all needed moments.

Hence the summation in CAPACITY §5 gives a coefficient
$\Lambda_p^{\rm gap}\ll B^{3/2}$ with
$$
           n^{3/2}\Pr(E_n)=
              \frac{2}{\sqrt\pi}\Lambda_p^{\rm gap}
                           +O(B^{3/2}(B/n)^c)\quad(n\ge B).
$$
The return clock $D_k$ is a sum of k independent
geometric gaps with mean two. Outside probability
$O(e^{-c'k^{1/3}})$ it differs from $2k$ by at
most $k^{2/3}$. Squeeze the decreasing events between
the two deterministic dates, with integer rounding.
By (1) this gives
$$
      (2k)^{3/2}\mathbb E(1-p)^{\mathcal M}
          =\frac2{\sqrt\pi}\Lambda_p^{\rm gap}
                         +O(B^{3/2}(B/(2k))^{c''})
                                            \qquad(2k\ge B)
$$
with a possibly smaller absolute power. When $2k$ is
comparable to B the trivial bound suffices.
Finally MAXWELL §6 gives the weak Maxwell limit at
scale $\sqrt{2k}$. The Laplace calculation, coefficient
extraction and reciprocal integration in SMALL §§4–5
now apply unchanged. This proves the asserted estimates.

[M]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md
