# A stretched exponential record estimate suffices

**Proposed conditional theorem, with the inputs of [Flood](FLOOD.md)
and [Islands](ISLANDS.md).** Use the critical record counts
$F_t,L(g)$ and
$\Lambda(m)=\log(1+\max_{0\le g\le m}L(g))$ of Flood §1.
One fixed power saving in the logarithm suffices.
Specifically,
$$
 \boxed{\quad
     \exists\,0<\alpha<1,\ C<\infty,\qquad
         \Lambda(m)\le C(m+2)^\alpha\quad(m\ge0)
           \quad\Longrightarrow\quad \sup_g L(g)<\infty .
 \quad}                                                            \tag{1}
$$
This gives (2) of Flood as well, and hence the critical atom
conclusions there. We retain all the inputs and qualifications
of that argument. The displayed hypothesis remains open here.
In particular a bound of $o(m)$ on $\Lambda(m)$ does not imply
a bound by a single smaller power.

The proof changes three steps of Flood. We give the changes
in detail, keeping the notation and tag numbers of that note.
Logs are binary.

## 1. The jump count on a failure sequence

Assume Flood (3), using its clock law and **all-prefix**
sampling of §2. No growth bound on the records is needed
in this section. In place of Flood (11) we have
$$
                           B_n=n^{1-o(1)} .                       \tag{2}
$$
Otherwise some subsequence has $B_n\le n^{1-\epsilon}$
for a fixed $0<\epsilon<1$. As in that proof condition
on $J_n\le2B_n$ using the original expectation for this
event. Write $b_s$ for the expected prefix jump counts
in the conditioned law. The simultaneous bounds (8)
and (10) of Flood still apply.

Take $\rho=\epsilon/2$ and
$l=\lceil n^{1-\rho/16}\rceil$. There is
$n/3\le s\le2n/3$ with
$$
              b_s-b_{s-l}\le b_s/(\log(n+2))^2 .                 \tag{3}
$$
Indeed otherwise the increasing positive sequence grows
by at least the corresponding factor on each of
$\gg n/l$ successive l-steps there, impossible since
$1\le b_s\le n+1$. The entropy of all labels in these
last l dates is $o(b_s)$ by the indicator bound in Flood
§3. For example an expected count z costs at most
$z\log(e n/z)+O_b(z)$ with Euler's number e. Use
$z\le b_s/(\log(n+2))^2$ and $b_s\ge1$.

The prefix of length s has at most $s^{1-\rho}$ jumps
on every path for large n. Apply Islands §1 to that
prefix with normalization $b_s$ using (10) of Flood.
The allowed omission is covered by (3). Thus all prefix
labels can be predicted causally with data of entropy
$o(b_s)$. The terminal contradiction of Flood §3 with
[Raw (16)](../bands/RAW.md) applies without change.
This proves (2).

## 2. Mark to the first crossing in item order

Now take the hypothesis in (1) and fix
$$
                            \alpha<\theta<1 .
$$
In particular $\log U_N=o(B)$ by (2). Both physical
partition and progression bounds (12)–(13) of Flood
hold at this **single** exponent $\alpha$. Their
proofs use only bounds at that exponent on $\Lambda$
and on $\log U_N$ with the corresponding length. The
log side costs are absorbed because $\alpha>0$.

Use the original items, including the initial sign as one
extra date, and a fixed large threshold H. At each item
ending in $h\ge H$ zeros take a candidate interval
backwards through whole items, ending at that item.
Stop at the first time its number m of items reaches
or exceeds $L^\theta$, where L is its current physical
length in clock dates. If no crossing is reached stop
at the beginning. Mark the union. Every candidate and
each suffix of it in whole items satisfies
$$
                            m\le 1+L^\theta .                     \tag{4}
$$
Indeed this holds strictly without the one before
crossing. At crossing the count grew by one and
the length increased. A candidate starting after
the very beginning also satisfies $m\ge L^\theta$.

From the leftmost uncovered marked item u take the
largest **physical length** P of any candidate covering
u. Select the rightmost endpoint among candidates
covering u with length at least $P/2$, taking all the
items from u through that endpoint as the next piece.
Continue to the right. The pieces are suffixes of
their selected candidates and have (4) on every suffix.
Write $P_i$ for the successive maxima, $m_i,L_i$ for
piece counts and lengths. We have
$$
      \sum_i L_i^\theta\le\sum_i P_i^\theta
                    \ll_\theta J_n+(n+2)^\theta .                \tag{5}
$$
The candidate giving the next maximum ends no farther
right than the next chosen endpoint. If it covers the
previous u, the rightmost rule at u shows that
$P_{i+1}<P_i/2$. Otherwise it starts strictly after
u, so it crossed and its item count is at most
$m_i+m_{i+1}$, including when the pieces do not touch.
In the latter case no candidate can cross a gap of
unmarked items. Thus
$$
          P_{i+1}^\theta\le 2^{-\theta}P_i^\theta+m_i+m_{i+1}.
$$
Summing yields (5).

With expectations, (2) and $L_i\ge H$ give
$$
 \mathbb E\sum_i(2+L_i)^\alpha\ll_{\theta,\alpha}
                    H^{\alpha-\theta} B,\qquad
       \mathbb E\#\{\text{pieces}\}\ll_\theta H^{-\theta}B       \tag{6}
$$
for large n at fixed H. This replaces Flood (17).
Positions are supplied at cost $o_H(B)$ as in that note,
meaning the upper limit after division by B tends to
zero when H increases. In giving the physical lengths
use (6), and between pieces every unmarked item has
length at most $H+1$.

## 3. Prediction through the marked pieces

A piece now ends in h zeros with $h\ge H$, but h can
be much smaller than its length. We use (4) on suffixes
to handle this. Discard the initial sign if present
and let L count the ordinary dates of the piece. Any
suffix of s dates contains at most $1+s^\theta$
jumps, by applying (4) to the complete items there.
A partially included item can only contribute trailing
zeros. The last h dates are known zeros.

Set $s_j=\lceil L/2^j\rceil$. At each $s_j>h$ use the
interval in the suffix of length $s_j$ obtained by removing
its last $s_{j+2}$ dates. The interval length r is comparable
to $s_j$ and at least $H/2$ for large H. Use Islands with
$\rho=(1-\theta)/2$. The number of jumps is at most
$1+s_j^\theta\le r^{1-\rho}$ for large H, and the
omission of $\lceil r^{1-\rho/16}\rceil$ dates is
short enough to leave the whole region up to the
suffix of length $s_{j+1}$ predicted. These predicted
parts together with the known last h zeros cover
the entire piece. The interval lists for even and odd j
separately are disjoint. The values h can be given
at log cost if needed. The sum of the log lengths
over both lists is $O(\sum_i\log^2(2+L_i))=o_H(B)$
in expectation by (5)–(6). Each jump belongs to at most
two intervals, so the expected total coding weights
of Islands are $O(B)$ by Flood (10). Its failure
allowances use only the same marginal clock divergence
and the entropy of the supplied positions. Apply its
fixed-parameter bound to each list separately.

Thus as H tends sufficiently slowly to infinity we
have side data Z of entropy $o(B)$ making the marked
labels causally predictable. Giving both lists at the
outset preserves prediction in chronological order,
since each use requires only the earlier history and
current clock. This establishes Flood (18) for the
new pieces. Its application of Raw uses the whole
pieces, once each.

Flood §6 now proves (19) without change. Indeed the
input there is (6), the bound on every unmarked item
length, the position costs and the entropy estimates
just obtained. The extra prescribed blocks have power
cost $o(B)$ at any fixed $\alpha<1$. The choice
$\alpha<\beta/4$ in its final paragraph is unnecessary
here, being replaced by $\alpha<\theta$ in (6) and
by (2) for the last segment. In particular all choices
of constants for the index bound still precede the
large H used to make the power errors small.

## 4. A partition for the actual word

We modify Flood §7 to allow k much larger than H.
Take $k=\lceil H^a\rceil$ with fixed $a>\alpha/(1-\alpha)$.
For each offset modulo k form full blocks of k items
in the **entire** sequence with at most two incomplete
end blocks. Test only the full blocks **starting at**
a retained item, with the same $R_* k$ cutoff and
empirical clock test as in Flood. A tested block is
allowed to extend well into marked territory. Omit
one block at the initial boundary as needed. In the
physical partition for (12) take the tested blocks
and the whole intervening stretches, including the two
ends. One may also keep all full blocks starting at
retained items and flag only those that pass the length
cutoff and violate the tolerance.

The total power cost of these intervals, before the
final suffix, is at most a constant times
$$
             (J_n/k+2)(2+(H+1)k)^\alpha
                        +\sum_i(2+L_i)^\alpha .                  \tag{7}
$$
To see this split each partition element into its
unmarked and marked **length contributions**, using
subadditivity of the power. For the unmarked part
sum the contributions separately from the original
k-item grid blocks, each at most $(H+1)k$ dates.
For the marked part, no tested block can start inside
a marked piece. At most one such block can therefore
meet a given piece. Its intersection and any remaining
part of the piece give at most two contributions,
since the remaining part lies in a single intervening
stretch. Conversion to b bits per date and the initial
bit change only constants. This proves (7). Its
expectation divided by B tends to zero by (6) and
the choice of a. Logarithmic costs of the lengths
and flags are bounded by the same estimate up to
constants. The suffix costs $O((2+m)^\alpha)=o(B)$.

Apply (12) and (5) of Flood as there. Averaging over
the k offsets now tests **every** k-item window starting
at a retained item, apart from the sequence endpoints.
There is no error of order k times the number of mark
boundaries. The normalized endpoint error at fixed k
tends to zero with n. The diagonal and fixed-window
approximation of Flood §7 apply to precisely this
starting-item flag. It is invariant in the limit by
the mark count in (6), and the empirical tests use
the original unflagged windows before multiplication
by that flag. This proves the same one-clock law on
finite retained components. Flood §8 now gives the
contradiction, proving (1).

## 5. Scope

The change from a small power to an arbitrary fixed
power below one uses (2) in absorbing the possibly
truncated first marking and the large physical suffix.
At $\theta=1$ the crossing rule gives no uniform power
sparsity on suffixes. The entropy stopping in Islands
also loses its positive fraction of heavy steps there.
Thus a sublinear $\Lambda$ with no power saving is
not covered. Neither the critical growth hypothesis
nor the behavior of every positive Collatz orbit is
settled by this argument.
