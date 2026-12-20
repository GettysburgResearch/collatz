# Linear one-pass space for deciding a specified incoming meeting

**PROPOSED.** Consider the following total Boolean question on
a binary word w of length h starting with $10$. Read the bits
chronologically. Is there a word v of the same length beginning
with $10$, with **one more** one than w, such that
$F_v(-1)=F_w(-1)$?

**Theorem.** Every exact deterministic one-pass algorithm needs
$\Omega(h)$ bits of state, even if it knows h, is nonuniform
and has unlimited transition time. At some cut
the prefix/suffix communication matrix contains an identity
submatrix of size $2^{\Omega(h)}$. Thus even nondeterministic
two-way communication for acceptance needs $\Omega(h)$ bits,
and chronological repeated passes need
$\text{passes}\times\text{state bits}=\Omega(h)$. Storing w and
using [the decoder](SIGNED.md) gives the matching linear upper
bound (compute powers as needed).

**Ordinary binary input.** The same bounds hold for deciding
$$
                         T^h(B)=T^h(3B+2)
$$
on the ordinary $(h+1)$-bit integer B, even restricted to
$B\equiv1\bmod4$. This includes either bit order. No odd
counts are part of this question. Section 6 gives the transfer,
which requires additional work because the parity coding
does not preserve a cut in the input.

The tape question has a second positive-integer meaning. In the
long-run family of [SIGNED.md](SIGNED.md), write
$x=2^r u-1$, $z=2^{r-1}u-1$. The bit is one exactly when
$$
   T^{r+h}x=T^{r-1+h}z,\qquad p_{r+h}(x)=p_{r-1+h}(z).
$$
By [the lift](SIGNED.md) every input is realized with any
second anchor depth, both sides positive and the actual endpoint
odd. The bit is a sufficient test for losing protected status.
The unrestricted test $Q(w)>q$ allows *other* savings too, and
the bound below does not cover that disjunction.

These are lower bounds for exact streaming decisions. They
leave open random-access speedups, bounded error and the
eventual fate of any fixed positive orbit.

## 1. Pair representation

View w as the trajectory of a value A with a partner B
satisfying $A=3B+2$. Give A initial count 0 and B initial
count $-1$, incrementing on odd steps. Output one iff the
values and counts agree at h. This is the $d=1$ case of
[the tagged identity](SAVINGS.md). Agreement is absorbing.

Use a fresh A,B to denote the current states. When B is s
counts higher, $s\ge0$, the relation reads
$$
                           B=3^s A+D.                          \tag{1}
$$
It is enough to store the gap and the integer D. If the
lower-count and higher-count bits are a,b, then
$$
  b\equiv a+D\pmod2,\quad
  s'=s+b-a,\quad D'=(3^bD+b-3^{s'}a)/2                        \tag{2}
$$
when $s'\ge0$. One can always exchange roles at a tie before
an update if necessary. In particular the signed offset is
permitted to be negative. The target is $s=D=0$.

Any finite continuation of A's observed bits can be used
after any prefix. To see this, begin with a positive B with
unread binary digits and let $A=3B+2$. At each step both
updated values have odd slope in the fresh integer after its
low bit is fixed. Thus a continuation of k observed bits
specifies exactly one residue for the current A modulo $2^k$.
When comparing two histories at a cut we can couple them by
the **same** current A as a formal variable and use (1) with
their different offsets. The two histories may require different
actual lifts. Only the common low bits are used. If the counts
agree at any stage then the coefficients of the unread integer
agree as well, so equality of values is independent of the lift.

We prove the width bound by constructing exponentially many
histories and distinguishing any two by one common continuation. Section 5
then separates one from exponentially many simultaneously.

## 2. Many offsets with distinct low bits

Let m be a large integer. Reading $101000$ first gives equal
counts and $B=A+1$ (B's bits are $100011$). Next read $2j$
zeros. Every pair of zeros sends the offset 1 through 2 back
to 1 and increases B's count lead by one. Hence $B=3^j A+1$.

Append an arbitrary m-bit block u on A. Write $v$ for B's
block, $(a,b)$ for their weights and
$C_u=2^m F_u(0), C_v=2^m F_v(0)$. Then
$$
   s=j+b-a,\qquad
   2^m D=3^b+C_v-3^s C_u,\qquad
              0\le C_u,C_v<3^m.                              \tag{3}
$$
The numerator bound follows by maximizing at the all-ones word.

For **one** of $j=16m,20m$, the following holds for every
fixed pair of weights $(a,b)$. All different u with those
weights have different $D\bmod 2^s$.

Indeed, a collision for a choice of j would give
$$
   3^s d\equiv e\pmod{2^{m+s}},\qquad
        0<|d|,|e|<3^m,
$$
by taking differences of $C_u,C_v$. The d is nonzero by
fixed-weight uniqueness, and then e cannot vanish. If both
choices gave collisions, even at different weights, index them
in increasing order by 1,2. Then $2m\le s_2-s_1\le6m$.
Cross multiplication gives
$$
     3^{s_2-s_1}e_1d_2\equiv e_2d_1\pmod {2^{m+s_1}}.
$$
The absolute difference is below
$3^{8m}+3^{2m}<2^{16m}$ and $s_1\ge15m$, so this is equality
over the integers. The left absolute value is at least $3^{2m}$
and the right strictly smaller, a contradiction.

Fix that j and a weight pair with at least $2^m/(m+1)^2$
histories. They share one $s\in[15m,21m]$ and
$\log(2+|D|)=O(m)$. Thin them to a set of size at least
$2^{m/2}$ so that for any distinct ordered pair of offsets
$$
               p_s(D_2-D_1)\ge\delta s,\qquad
                         \delta=1/1024 .                     \tag{4}
$$
Here T is allowed on negative integers too. Its s-bit parity
map on residues modulo $2^s$ is bijective. Thus for each chosen
offset at most $2\sum_{i\le\delta s}\binom si\le
2^{1+sH_2(\delta)}$ offsets violate (4) in either direction,
including itself. Use greedy deletion and
$H_2(\delta)<1/64$, where $H_2$ is binary entropy in bits.

## 3. Steering a common continuation

Take offsets $D_1,D_2$ from this set and couple
$B_i=3^s A+D_i$. Let $g_i$ be the current **signed** count
of $B_i$ minus that of A. We seek agreement of $B_1$ with A
while $B_2$ still has a large lead.

**First s steps.** Force $B_1$ even at each step. This is a
valid choice of the next A bit since slopes in the unread
integer are odd. The other value has $B_2\equiv
D_2-D_1\bmod2^s$ at the start of the block. Thus at its end,
$$
              0\le g_1\le s,\qquad g_2-g_1\ge\delta s.
$$

**Approach the first tie.** While $g_1>0$, whether A and
$B_1$ have equal parities is known before the next bit
(the parity of their difference is fixed). When opposite,
force A odd and $B_1$ even. When equal, choose a fair bit.
This decreases $g_1$ by one on each move and holds it fixed
otherwise. The difference $g_2-g_1$ has bounded increments
in $[-1,1]$ with nonnegative conditional mean. At forced
steps $B_1$ is even, and at fair steps both partners have
fair marginal bits.

At gap k the expected waiting time through the next move
is at most $v_2(3^k-1)+2$. Indeed a run of l holds occurs
with the same probability as under fair bits, since all those
choices are fair until the first move. Equal l-bit tapes
require $(3^k-1)A+D\equiv0\bmod2^l$, whose probability is
at most $2^{-\max(0,l-v_2(3^k-1))}$. Summing over k gives
$O(s)$ expected time to the tie. Use $v_2(3^k-1)=1$ for
odd k and $2+v_2(k)$ for even k, by successive factorization.

Consequently at least one continuation reaches the tie in
at most $K s$ steps with $g_2\ge\delta s/2$, for an absolute
K and all large m. Indeed Markov bounds the overrun by $1/4$
for K large, and the bounded-increment submartingale inequality
bounds the danger of losing $\delta s/2$ by $\exp(-c s)$
with a fixed positive c. One may stop the increments at the
tie and pad with zeros through $K s$. Fix such a continuation.

## 4. From a tie to a separating acceptance bit

At this tie the offset for $B_1$ has absolute value at most
$\exp(O(s))$. For example, start (1) with $A=0$ as a
formal affine input, $B_1=D_1$, and apply the $O(s)$ chosen
affine branches to both. Their difference at the tie is
independent of that input, and each step grows absolute
values plus one by at most $3/2$.

We need this consequence of the [PAIR bound in PR #242](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md)
based on [Leen](https://doi.org/10.5281/zenodo.23268751).
From a count tie with $|D|\le\exp(C s)$, fair continuation
for $K' s$ steps gives agreement with probability at least
$3/4$, for $K'$ depending only on C.

To verify the dependence on the offset, orient each step by
lower count. Write $k\ge0$ for the absolute gap and $z=D/3^k$.
Under fair bits, (2) gives
$$
        \mathbb E(\sqrt{|z'|}\mid\text{past})
             \le\chi\sqrt{|z|}+1,\qquad
        \chi=(\sqrt{1/2}+\sqrt{3/2})/2<1 .
$$
Indeed the normalized update before any exchange is
$3^a z/2+b/(2\cdot3^{k'})-a/2$, where a is the lower
bit and b the higher one. If $k'=-1$ then $a=1,b=0$ and
exchanging roles divides the absolute normalized offset by
three. Either orientation at a count tie gives the bound.
After $L s$ fair steps for L sufficiently large in terms of C,
$\mathbb E\sqrt{|z|}=O(1)$. Also $\mathbb E k\le\sqrt{Ls}$
by the signed gap martingale and its bounded second moments of
increments. Apply PAIR conditionally at that time. Failure in a
further M steps has probability at most
$$
          C_0\mathbb E(1+k+\sqrt{|z|})/\sqrt M .
$$
Taking M a large constant times s proves the consequence.

Meanwhile $g_2$ starts at least $\delta s/2$ and under fair
bits is a martingale with increments of magnitude at most one.
The probability that it hits zero within $K' s$ steps is
$O(1/s)$ by the stopped second-moment bound (or exponentially
small by the maximal Hoeffding inequality). Hence some common
continuation accepts the first history and rejects the second.

The constructed separation takes at most $C_1m$ bits after
the cut, for an absolute $C_1$. Pad to any greater prescribed
length by keeping the second gap positive. Choose equal bits
if forced equal, otherwise make $B_2$ odd and A even.
The first agreement persists. Thus for each sufficiently large
input length h choose $m=\lfloor h/(C_1+50)\rfloor$ after
enlarging $C_1$ to an integer. The cut at $6+2j+m$ leaves
enough bits. The $2^{m/2}$ prefixes are pairwise distinguishable
there, proving the one-pass deterministic bound.


## 5. An exponential identity submatrix

Keep the same h, m, cut and the family from §2. Restrict to
$N=\lfloor2^{\eta m}\rfloor$ histories for a sufficiently
small absolute $\eta>0$. For each chosen history i we can
construct **one** suffix of the prescribed length accepting
just i among the N histories.

Use §3 with $B_i$ distinguished. After the first s forced
steps **every** other $B_j$ has $g_j-g_i\ge\delta s$ by
(4). During the approach to the tie, every such difference
is a submartingale under the very same rule. Each $B_j$ has
odd slope in the common unread integer, so its bit at each
fair choice is conditionally fair. At forced choices $B_i$
is even. Union bound the failures by $N\exp(-c s)$ and add
$1/4$ for the overrun. Thus some path reaches the tie with
all other gaps at least $\delta s/2$.

Use fair bits for **all** remaining positions. Their number
is between $K's$ and $K''s$ for an absolute $K''$ since
$h=O(m)$ and the earlier construction allowed $K's$ extra
bits after the tie. The distinguished agreement still occurs
with probability at least $3/4$. The probability of any
other gap dropping below $\delta s/4$ is at most
$N\exp(-\delta^2s/(32K''))$ by the bounded-increment
martingale inequality stopped at zero. Fix $\eta$ so small
that both exponential union bounds tend to zero. No
independence between partners is required. This proves the
claim for each i.

The N chosen suffixes give an identity matrix on the N rows.
Its rank over every field is N, and each rectangle consisting
entirely of accepting pairs covers at most one diagonal entry.
Hence even a nondeterministic communication protocol for
acceptance needs $\log_2 N-O(1)$ bits (each accepting
transcript gives such a rectangle). The parties can simulate
a streaming algorithm by passing its full internal state each
time the read head changes sides of the cut. With p complete
chronological passes that is at most $2p-1$ messages,
including the return to the start on each further pass.
The asserted tradeoff follows, also for nondeterministic
algorithms accepting exactly the yes instances. The model
counts all information retained across the cut. It has no
separately readable output or external work tape.

## 6. Transfer to ordinary binary integers

Consider $B\in[2^h,2^{h+1})$ with $B\equiv1\bmod4$.
Take the other launch $A=3B+2$. Both tapes start with $10$.
**Value equality itself forces the required count equality.**
Indeed for either launch X with q odd steps,
$$
                 2^h T^h X=3^q(X+R),\qquad 0\le R<2^h,
$$
by the intercept bound $F(0)\le(3/2)^q-1$.
The ratio $(A+R_A)/(B+R_B)$ lies strictly between one and
nine, so the only possible power of three is three.

Use the choice of j from §2 and the same cut length
$l=6+2j+m$. Restrict u to weight $a=\lfloor m/4\rfloor$.
For each such u there is a unique $B_0\in[0,2^l)$ yielding
the specified l-bit **A tape**, since $B_0\mapsto3B_0+2$
has odd slope and the parity coding is bijective on residues.
It is 1 modulo four. Define
$$
                  c=T^l(3B_0+2).
$$
There are at most $4\cdot3^{a+2}$ choices of c since the
input is below $3\cdot2^l$ and the tape weight is $a+2$.
Keep a largest group with both c and the partner block weight b
fixed. There are at least
$$
        \frac{\binom m a}{4\cdot3^{a+2}(m+1)}
          =2^{m\log_2(4/3)-O(\log m)}
$$
members, by the binomial estimate and
$H_2(1/4)-(\log_2 3)/4=\log_2(4/3)$.
For those low prefixes, writing $B=B_0+2^l U$,
we have **identically the same actual value**
$$
             T^l(3B+2)=c+3^{a+3}U .
$$
Their distinct partner offsets from (3) are unchanged. Thus
the common continuation in the proof is now literally the
same choice of upper input bits U for all selected histories.
Indeed $3^{a+3}$ is odd, and each desired actual tape suffix
fixes the low $h-l$ bits of U. Take the next bit to be one,
so the initial integer has exactly $h+1$ bits. Agreement at
matched counts is independent of this final lift.

Use (4) with $\delta=1/4096$ instead. Since
$H_2(\delta)<1/256$ and $s\le21m$, greedy deletion still
leaves at least $2^{m/10}$ histories for large m. All
constants in §§3–5 can be chosen for this smaller fixed
$\delta$. The exponential identity submatrix therefore
holds across the cut between low l bits and the rest. The
transpose is again an identity submatrix, giving either
reading direction. An algorithm may store B and simulate
both trajectories using $O(h)$ bits, giving the matching
one-pass order. Nothing here bounds parallel time or general
random-access computation.

## 7. A linear output gap for a single ordinary trajectory

The same submatrix works for questions about B alone. In
§5 all off-diagonal signed partner gaps finish at least
$\delta s/4$. In §6 the actual path of $A=3B+2$ has
**identical final value and odd count across each column**,
since the prefix weight, the value at the cut and all
subsequent values are identical. The adjusted partner count
is $p_h(B)-1$. If $B_{ji}$ denotes row j and column i, this
proves for every $j\ne i$
$$
             p_h(B_{ji})\ge p_h(B_{ii})+\delta s/4.
$$

The same separation holds for the output bit lengths up to
absolute constants. Indeed the formula in §6 implies
$$
               3^{p_h(B)}\le T^h B<3^{p_h(B)+1}.
$$
Thus all off-diagonal output lengths in column i exceed the
diagonal length there by at least
$(\delta s/4-1)\log_2 3-1$. Keep a largest set of indices
sharing **both** diagonal odd count and diagonal output length.
This costs only a factor $O(h^2)$. We still have exponentially
many indices with some common diagonal count k and length l,
and the off-diagonal counts and lengths are at least
$k+\rho h$ and $l+\rho h$, respectively, for a fixed
$\rho>0$ and all sufficiently large h. These k and l may
vary with h.

In particular the passes-times-state bound holds for estimating
either quantity even to additive error $\rho h/4$ when the
answer is returned from the final state. A threshold separates
all diagonal from all off-diagonal estimates. The communication
lower bound at fixed h may use this threshold as advice. See
[the one-tape corollary](TAPE.md) for the corresponding
quadratic time result.

## 8. Independent finite checks

Run `python -B -O check_stream.py`. It checks the pair
recognizer against the signed decoder at all words through
length 13, then minimizes the exact finite-horizon states by
backward recursion. At each layer identify states with the
same pair of zero and one successor classes. This yields
precisely the distinct suffix functions.

| h | Maximum number of suffix functions at one cut | A maximizing cut |
|---:|---:|---:|
| 8 | 2 | 7 |
| 12 | 6 | 8 |
| 16 | 15 | 8 |
| 20 | 37 | 10 |
| 24 | 112 | 13 |

A separate replay constructs the prefixes of §2 for
$3\le m\le9$. At $m=9,j=144$ its chosen group of 40 offsets
has 1,560 ordered pairs. All were separated even by the
particular deterministic choices tested, followed by direct
decoder checks of each acceptance and rejection. The proof
uses the probabilistic existence argument of §§3–4 and makes
no general claim for those deterministic choices.


Run `python -B -O check_binary.py` for the raw input transfer.
It enumerates the indicated fixed-weight blocks, chooses a
common endpoint and count group, and constructs a column for
each selected row. The code uses particular deterministic
choices at these small examples and five times the gap for the
suffix length. It directly runs the **ordinary integer** pair
for every entry of the resulting matrix and requires that it
be exactly the identity.

The last two columns give minimum off-diagonal excess over
the diagonal of the same column, using only the B trajectory.

| m | h | Low bits l | Identity size | Odd count gap | Output length gap |
|---:|---:|---:|---:|---:|---:|
| 12 | 1377 | 402 | 2 | 485 | 768 |
| 16 | 1839 | 534 | 3 | 625 | 990 |
| 20 | 2286 | 666 | 5 | 775 | 1228 |
| 24 | 2753 | 798 | 9 | 930 | 1474 |

These are witnesses, with no optimality claim on dimensions.

