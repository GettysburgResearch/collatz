# Sharp endpoint counts at a final minimum

**PROPOSED.** Use base-two logarithms, $L=\log 3$, and binary
entropy h. As in [Record](RECORD.md), let $M(t,q)$ be the largest,
over positive integer endpoints z, of the number of shortcut
words of length t with q ones, reaching z with final multiplier
least on the word. Equivalently their deficit $D_j=j-Lq_j$
takes its maximum at $j=t$, where $q_j$ counts ones up to j.
Then uniformly for $0\le q\le t/2$ as $t\to\infty$,
$$
 \boxed{\quad
       \log M(t,q)=t h(q/t)-Lq+o(t).
       \quad}                                                    \tag{1}
$$
This improves [Record (1)](RECORD.md) by
$Lq(1-h(q/t))$ in its leading term. The exponent is the one
obtained by averaging over all $3^q$ possible trit rows.
Without the final minimum the maximum can have a larger
exponent, as in [Sharp excess](SHARP_EXCESS.md).

We prove (1) using complete excursions to records of the deficit.
For the unrestricted word law, a rare long run of ones can
carry too much of a high moment. Restricting the endpoint to
a record removes that obstruction. This requires an extension
of the fixed-depth argument of [Rényi](RENYI.md), since the
excursions can have arbitrarily large trit lengths. The proof
also works for laws on the excursions specified in §8.

## 1. A law observed only at records

Fix $0<p\le1/2$. Give each one weight p and each zero weight
$1-p$. Call a word a core if it starts with a one and ends
the first time its deficit is positive. Its trit length j is
its number of ones. Its number of zeros is
$\lceil (L-1)j\rceil$. A letter consists of a core followed by
any number of extra zeros. Use the product weight of its bits.
The sum of the core weights is p, by positive drift for Bernoulli
bits and the required first one. The sum of the letter weights
is one by the geometric sum over extra zeros.

The words starting with a one and ending at a strict record
of the deficit decompose **uniquely** into these letters.
Cut at every strict record, including the last. Each piece
is a core or a single zero, and the latter pieces are attached
to the preceding core. Conversely any concatenation ends at
a strict record. For fixed total trit length n write $w_n$
for the measure on such lists, with product weights, and
$\eta_n$ for its image on $\mathbb Z/3^n$ under the trit map
below. These are subprobabilities, since the successive trit
lengths in an independent letter sequence are positive and
can total n at most once. At zero use the empty word.

For a word W of t bits $u_i$ in forward order starting at
index zero and having n ones, put
$$
 B(W)=\sum_{i<t:\,u_i=1}2^i 3^{n-q_i-1},
 \qquad Z(W)=2^{-t}B(W)\pmod{3^n}.
$$
The affine endpoint from x is $(3^n x+B(W))/2^t$. A positive
integer z is a possible endpoint exactly when its trit row
is $Z(W)$, by [Inverse §1](../dual/INVERSE.md). We read the
**list of letters from the endpoint backwards**. Thus when
splitting W into a first list X of trit length r and the
remaining list Y of trit length m, the forward order is Y
then X. With $K$ the bit length of X,
$$
 Z(W)=2^{-K}(B(X)+3^r Z(Y))\pmod{3^{r+m}}.                        \tag{2}
$$
In particular the first r trits are determined by X, and given
X the next m trits are an affine permutation of $Z(Y)$.

Our main bound is
$$
        \max_z\eta_n(z)\le 3^{-n}2^{o_p(n)}.                     \tag{3}
$$
Here the subscript on the error permits dependence on fixed p.

## 2. Entropy cost of a list

Fix $1<v<\infty$, $b=v/(v-1)$, and define
$$
 s_n=(1-v)^{-1}\log\sum_z\eta_n(z)^v,\qquad
 G_n(Q)=H(Z(W))+bD(Q\Vert w_n),\quad W\sim Q .
$$
H denotes Shannon entropy, and $D(Q\Vert w)$ is the mean
of $\log(Q/w)$ under Q, also for a subprobability w.
We use three facts.

1. The minimum of $G_n$ is $s_n$. Give the output law
   proportional to $\eta_n^v$ and keep the reference
   conditionals on its fibers. This follows from [Rényi
   (2)](RENYI.md) and the relative entropy chain rule, both
   unchanged for a subprobability reference.
2. For a mixture indexed by J the mean of $G_n$ on the
   conditional laws minus $G_n$ on the mixture is
   $bI(W;J)-I(Z(W);J)\ge (b-1)I(W;J)$. All the information
   quantities here and below are Shannon mutual informations.
3. Every word weight is at most $3^{-n}$. Indeed $t\ge Ln$
   at a final record, and $p(1-p)^{L-1}\le1/3$ for
   $0<p\le1/2$, by monotonicity up to $p=1/L$.

For the restriction to a **single letter** of trit length j,
write $s^{\rm one}_j$ for the same minimum with the restricted
reference. Then
$$
                      s^{\rm one}_j\ge Lj-O_p(\log(j+1)).         \tag{4}
$$
For a core there are $O(j+1)$ choices at any fixed trit row.
Indeed at a fixed positive endpoint the launch interval has
length at most $(j/3)2^{D_t}$ by [Record (2)](RECORD.md), and
$0<D_t<1$. Each launch determines its word. Appending a fixed
number of zeros permutes the trit rows. Thus the largest trit
mass of a single letter is at most $O_p((j+1)3^{-j})$ by
summing the geometric tail. Its total mass is at most one,
which proves (4).

Put $\tau=\liminf_n s_n/n$. These numbers are finite and
nonnegative, using repetitions of the core 10 for an upper
bound. We prove $\tau\ge L$. Suppose otherwise. Along a sequence
$N\to\infty$ with $s_N=\tau N+o(N)$ use the minimizing law
of W from fact 1. All relevant entropies and cross entropies
are finite. Indeed for each N the change from the reference
is by a bounded factor, and the bit length T has a finite
exponential moment under the reference, by the sum over all
words starting in one,
$$
        \sum_W w_N(W)2^{cT}
             \le\left(\frac{p 2^c}{1-(1-p)2^c}\right)^N          \tag{5}
$$
for small $c>0$. For every fixed $\epsilon>0$ there is
$C_\epsilon<\infty$ such that for all j,
$$
                    s_j\ge(\tau-\epsilon)j-C_\epsilon.           \tag{6}
$$

## 3. Cutting at letter boundaries

Here is the accounting rule used throughout. Label a deterministic
partition of the random list into consecutive pieces by J, which
specifies their trit lengths $r_i$ and any pieces required to be
single letters. Write $W_i$ for the pieces and $Z_i$ for the
corresponding successive blocks of output trits. For a given J
use the ordinary reference $w_{r_i}$ for each piece or its
single-letter restriction when marked. For any input law Q
on the original list we have
$$
 G_N(Q)\ \ge\
  \mathbb E\sum_i
       \left(G_{r_i}(W_i\mid J,W_{<i})
                   + I(W_{<i};Z_i\mid J,Z_{<i})\right)-bH(J).   \tag{7}
$$
Here the costs use the indicated references, and the expectation
includes the choice of J. The information for a given J is
evaluated within that conditional law. Extra conditioning
outside the partition is allowed by applying the rule to each
conditional law. Indeed the word weight factors exactly. Thus D
splits into the sum of the conditional divergences minus $H(J)$.
For the entropy, first condition on J and then use the block
chain rule. Conditioning each output block further on the
earlier pieces costs the indicated information and leaves
exactly the entropy of $Z(W_i)$ by (2). This proves (7).
There is no requirement that arbitrary combinations of the
pieces reproduce the given partition.

Let $B_l$ be the total trit length in letters of length at
least l. We claim
$$
           \lim_{l\to\infty}\limsup_{N\to\infty}
                       \mathbb E B_l/N=0.                       \tag{8}
$$
Mark these letters singly and use the intervening lists as
pieces. There are at most $2N/l+1$ pieces, so specifying the
cuts among N trits and the marks costs
$H(J)=O((N/l)\log(el)+\log(N+1))$ by the binomial bound.
For any $\epsilon>0$ and large l the marked pieces have
cost at least $(L-\epsilon)$ times their length by (4).
Use (6) for the others and drop the nonnegative information
in (7). This gives
$$
 (\!L-\tau)\mathbb E B_l\le \epsilon N+
       C_\epsilon(2N/l+1)+bH(J)+o(N).
$$
Take N, then l large and then $\epsilon$ small. In particular
the largest letter length has expectation $o(N)$, being at
most $l+B_l$.

## 4. The surplus encoded by ordinary binary orders

Take an integer $A\ge2$, fixed and sufficiently large, and put
$a=\lfloor N/(A+1)\rfloor$. Split W at the last boundary on
or before trit a. In (2) use X for the first list and Y for the
second, R for the random trit length of X, $m=N-R$ for the
other length, C for $Z(X)$, D' for $Z(Y)$, and Z for $Z(W)$.
By (8), $\mathbb E R=a-o(N)$.

Apply (7) with $J=R$. Both pieces have expected minimum costs
at least $\tau$ times their expected lengths up to $o(N)$,
by (6). Since $H(R)=O(\log N)$, the slack is $o(N)$, giving
$$
 \begin{gathered}
 \mathbb E G_R(X\mid R)=\tau\mathbb E R+o(N),\qquad
 \mathbb E G_m(Y\mid R,X)=\tau\mathbb E m+o(N),\\
              I(X;Z\mid R,C)+I(X;Y\mid R)=o(N).
 \end{gathered}                                                  \tag{9}
$$
For the second information use also fact 2 in §2, dropping X
from the conditioning of the second piece. By the word weight
bound in §2 and $b>1$,
$$
 H(X\mid R,C)
    \ge L\mathbb E R-\mathbb E G_R(X\mid R)
                \ge(L-\tau)a-o(N).                              \tag{10}
$$

The bit length K of X satisfies $\mathbb E K\le C_0 a$ with
$C_0$ independent of A for all sufficiently large N. To see
this use (5) conditionally at each R, bounding $c\mathbb E K$
by the mean divergence in (9) plus $O_p(\mathbb E R)$.
Thus $H(K)=O(\log N)$. Given $J_0=(R,C,K)$, form trit variables
of length m,
$$
 U=(B(X)-2^K C)/3^R\bmod3^m,\qquad
 V=2^K(Z-C)/3^R\bmod3^m=U+D'.
$$
For $K\le Aa$, the value U determines X given $J_0$ by the
integer numerator argument of [Rényi §3](RENYI.md). Indeed
$m\ge Aa$ and $B(X)<2^K3^R$. Once the bit word is recovered
the letter decomposition is unique. For $K>Aa$ there are at
most $\binom{K}{R}\le(eK/a)^a$ possible words since $R\le a$.
Thus $H(X\mid J_0,U)\le C_0 a\log(eA)/A$. Fixing A sufficiently
large, (9)–(10) imply for some fixed $\delta>0$
$$
 H(U\mid J_0)\ge\delta N,\qquad
              I(U;V\mid J_0)+I(U;D'\mid J_0)=o(N).             \tag{11}
$$
Both information bounds follow by projection from (9), since
C and K are functions of X.

## 5. A bound on the entropy of moving blocks

At a fixed block size d use subscripts i for the d trits
starting at i, and $<i$ for all earlier digits, with indices
starting at zero. Put $L_i=(J_0,U_{<i},D'_{<i})$.
In all sums over $0\le i\le m-d$, first condition on R to fix m,
then average over R. Define
$$
 g_s(B\mid F)=\mathbb E[(H(B\mid F=f)-s)_+] .
$$
For finer conditioning $(F,G)$ we have
$$
 g_s(B\mid F)\le g_s(B\mid F,G)+I(B;G\mid F),                   \tag{12}
$$
by decomposing each conditional entropy into the mean of the
finer entropies plus information and using convexity of the
positive part. We show
$$
 \lim_{d\to\infty}\limsup_{N\to\infty}
       \frac1{dN}\sum_{i=0}^{m-d}g_{\tau d}(D'_i\mid L_i)=0 .    \tag{13}
$$

Group the starts by residue modulo d. The following estimates
are uniform in this choice of offset. The full d-blocks are
disjoint, leaving at most two shorter end blocks. By (12) we
can refine each conditioning to $(R,X,D'_{<i})$ at total cost
at most $I(D';X\mid R)=o(N)$ on this partition. Indeed the
additional information for a block is bounded by
$I(D'_i;X\mid R,D'_{<i})$, since $J_0,U_{<i}$ are functions of
R and X.

Partition the **letters** of Y into the list lying wholly in
each grid block and the individual letters crossing any grid
boundary. A crossing letter is used only once, however many
boundaries it crosses. Call the list in a full block its
interior, allowing length zero. Use J to specify the trit cuts
and the types of pieces. Thus the location of every interior
is fixed given R and J. There are $O(N/d+1)$ pieces and
$$
 H(J\mid R,X)=O((N/d)\log(ed)+\log(N+1)).
$$
Let E be the total number of trits outside the full interiors,
including the end blocks. For $l=\lfloor\sqrt d\rfloor$ we have
$$
               E\le 2d+l(N/d+2)+B_l .                          \tag{14}
$$
Indeed every crossing letter shorter than l can be charged
to a distinct boundary. By (8), $\mathbb E E/N$ tends to zero
in the successive limits in (13). Refining the grid-block
conditionings to include J costs at most $H(J\mid R,X)$ in
total by (12) and the chain rule.

Apply (7) to the list Y conditional on R and X, using these
pieces with ordinary references. Let $\mathcal I$ be the sum
of the information terms of (7), averaged over the labels.
For each piece of length r let $G$ denote its conditional
cost given the earlier pieces and all labels $(R,X,J)$.
For every $\epsilon>0$, (6), (7) and (9) give
$$
 \mathcal I+\mathbb E\sum_{\rm pieces}(G-\tau r)_+
  \le o(N)+bH(J\mid R,X)+\epsilon N+
                                      O(C_\epsilon(N/d+1)).      \tag{15}
$$
Indeed the untruncated differences summed together with the
information cost at most the first two terms on the right.
Their negative parts are bounded using (6).

For clarity, consider one full grid block of d trits, given
$(R,X,J)$ and its earlier output digits. Its interior has
length r. The conditional entropy is at most $(d-r)L$ plus
the conditional entropy of the interior averaged after revealing
the digits in this block preceding the interior. Subtract
$\tau d$ and take positive parts. By convexity this costs at
most $(d-r)L$ plus the average positive excess over $\tau r$
for the interior under its own past-digit conditioning.
Now condition on all earlier pieces as well, using (12). This
costs at most the corresponding term of $\mathcal I$. The
remaining entropy under that finer conditioning equals the
entropy of the interior's own trit row by (2), hence is at
most G. The same bound for an empty interior costs only $dL$.

Thus on the chosen offset the sum on the left in (13) is
at most $o(N)+H(J\mid R,X)+L\mathbb E E$ plus the right side
of (15). Sum over d offsets, divide by $dN$ and take N, then d
large, then $\epsilon$ small. This proves (13).

## 6. Contradiction by translations in one finite group

Use the conditional law given $L_i$. Then $V_i=U_i+D'_i$
modulo $3^d$ up to a fixed carry. As in [Rényi §4](RENYI.md),
(11) implies
$$
 \begin{aligned}
 \sum_i H(U_i\bmod3\mid L_i)&\ge\delta N-o(N),\\
 \sum_i\left(I(U_i;V_i\mid L_i)+I(U_i;D'_i\mid L_i)\right)&=o(N)
 \end{aligned}                                                   \tag{16}
$$
for fixed d. For the first inequality condition further on
all of $D'$ and discard fewer than d final digits. For the
second use the chain rule on each offset, noting that the
two earlier words $U_{<i},D'_{<i}$ are equivalent to
$U_{<i},V_{<i}$. All these arguments can first condition on R.

The first line of (16) forces a positive proportion in total
weight, bounded below independently of d, of conditional laws
in which $H(U_i\bmod3)\ge\delta/2$. In the second line the
weight of laws with either information above any fixed positive
threshold is $o(N)$. At fixed d if both informations vanish
and the entropy condition holds, the law of $D'_i$ is invariant
by translation by a unit, hence uniform. Indeed translating by
each possible $U_i$ gives the same law, and two such values
differ by a unit. By compactness and continuity there is a
positive information threshold, allowed to depend on d, below
which the same entropy condition forces
$H(D'_i)\ge d(L+\tau)/2$. Thus (16) gives a lower bound by a
fixed positive multiple of $dN$ for the numerator in (13),
for every fixed d and all large N. This contradiction proves
$\tau\ge L$.

In particular $\max_z\eta_n(z)\le 2^{-(1-1/v)Ln+o(n)}$ for
every fixed finite $v>1$. Taking v arbitrarily large gives (3).

## 7. Return to the two exact counts

For fixed t and q with $q\ge1$, strip the initial zeros from
a record word. The remainder still ends at a strict record,
since the deficit at every earlier date was strictly smaller
by irrationality of L. The trit row is unchanged, and the
stripped word determines the original at fixed t. Each stripped
word has weight at least $p^q(1-p)^{t-q}$. Hence (3) gives
$$
          M(t,q)p^q(1-p)^{t-q}\le3^{-q}2^{o_p(q)}.
$$
On any sequence with $q/t$ tending to a positive value at
most $1/2$, use that limit for p. If $q/t\to0$, the total
number of words suffices. This proves the uniform upper bound.

For the lower bound some cyclic rotation of each word ends at
a strict record since $t-Lq>0$. Indeed reverse the word and
rotate after a minimum of the partial deficits. Then all
nonempty partial deficits are positive, since a nonempty
segment cannot have zero deficit. Reverse again. Thus at
least $\binom tq/t$ words qualify. Every word fixes a single
trit row where any positive representative realizes it, and
distinct words give distinct launches there. Divide by $3^q$
and use the binomial entropy estimate. This proves (1),
including the immediate case $q=0$.

## 8. Scope of the proof

More generally let the letters have any probability law with
a finite exponential moment of their bit length, positive
weight on some letter of trit length one, and each single
letter of trit length j having weight at most $3^{-j}$.
Then (3) holds with that law. Indeed (5) is replaced by the
product moment bound summed over at most N possible list
lengths. In (4), sum first over at most $Cj$ extra zeros,
using $O(j+1)$ core choices for each. The remaining total
mass is $O(3^{-j})$ by the exponential moment if C is large.
The remaining proof is unchanged.

Formula (1) concerns the least multiplier at the end, and its
use for a positive escaping trajectory is through the inverse
histories of the trajectory. It does not exclude an individual
forward orbit on which the multiplier never drops below one.
