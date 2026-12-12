# Mixing a tilted finite word beyond its natural trit depth

**PROPOSED written theorem, conditional on the pressure argument
of PR 231.** We explain below which parts of that argument are
used and how the starting phase is handled. No lower bound on
an individual residue follows here.

Take \(n\) independent Bernoulli bits of odd probability p,
where
\[
    0<p<1,\qquad
    -p\log p-(1-p)\log(1-p)>p\log3 .                             \tag{1}
\]
For the word in order from the outside of a composition, write
\(1\le s_1<\cdots<s_d\le n\) for its ones. Put
\[
               Z=\sum_{i=1}^d3^{i-1}2^{-s_i}
                        \quad\text{in }\mathbb Z_3.
\]
For some \(\epsilon=\epsilon(p)>0\), in the joint law
\[
                        (d,Z\bmod3^{d+\lfloor n^\epsilon\rfloor})
\]
one can keep d and the first \(\lfloor d/2\rfloor\) trits and
replace **every** higher trit through the indicated depth by
independent fair trits with total variation error \(O_A(n^{-A})\)
for all A. Equivalently one can keep the first d trits if only
the additional trits are of interest. The first assertion is
stronger. In particular one may condition on
\(|d-pn|\le C\sqrt n\) or on **a single** d in this window.
The latter costs at most a constant times \(\sqrt n\).
All logarithms are natural.

The new point is the positive power of extra trits. At depths
through d the assertion follows by conditioning on the block
clocks in
[PR 231, AC](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md).
For fixed total t in a gap model with the last bit forced to
one, one applies the result here to the first \(t-1\) bits and
adds the known final term \(3^{d-1}2^{-t}\) on the grade d.
The result also applies to the total valuation of a geometric
word when it lies in its central window.

## 1. Model and fixed initial state

Use the same block clocks as AC §§1–2, with width L large
enough for its pressure hypothesis. Refer to the following
proofs at the same revision.

* [GAPS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md)
* [CUTS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md)
* [PRESSURE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md)

Use N blocks, \(M=2^L,\ Q_i=3^{r_i}\) with \(0\le r_i\le L\),
and clock law \(\pi\). We have
\(\gamma=\mathbb E_\pi\log(M/Q_i)>0\).
Write \(w_t(x)\) for the full squared mask of a block with
clock t. Then \(0\le w_t\le1\), and there is one clock \(t_*\)
of positive probability for which
\[
                w_{t_*}(x)=1\ \Longrightarrow\
                                 2^b x\in\mathbb Z                \tag{2}
\]
for a fixed integer \(b\ge0\). Use lift paths
\[
     Q_i x_{i+1}=M x_i+a_i,\qquad
              -1/2<x_i\le1/2,\qquad a_i\in\mathbb Z.
\]
A jump is a nonzero \(a_i\). With any joint law on clocks T
and paths, let B denote the expected number of jumps, D the
divergence of the clock marginal from the product law, and put
\[
                   P=\mathbb E\sum_i-\log w_{t_i}(x_{i+1}).
\]
We use only laws with P finite when proving upper estimates.
Entropy and divergence are in nats.

First suppose the initial phase is **fixed**, nonzero with
denominator a power of three dividing \(3^{C_0 N}\), and
the length h lies between \(N/2\) and N. For each fixed
\(C_0\) the argument of PRESSURE §§1–5 gives constants
\(q_0,C,c>0\), uniform in this initial phase, with
\[
              H(\mathbf a\mid T)-P
                  \le -c B+C\log(N+1)+q_0 D.                    \tag{3}
\]
For precision about this input, PRESSURE (4) states the strict
cost per jump for a path beginning at zero with a compulsory
first jump. Here are the needed changes for (3).

1. No phase can become zero. Indeed multiplication by M is
   invertible on the group of ternary torsion points, and the
   lift equation propagates zero backwards. The initial and
   all later depths \(1+\log(1/|x_i|)\) are \(O(N)\) by the
   denominator bound. In GAPS §§3–6 these are the properties
   of the start used for the logarithmic end costs. The deep
   jump calculation (7) there is local at any jump. Scanning
   in §6 can start at date zero with the given depth. A
   possible initial zero run costs \(O(\log(N+1))\) for the
   log-gap sum. In the depth integral of §3 no earlier jump
   is active on that run. The entropy calculation of §7 may
   charge one bounded cost for the first label as before.
2. In CUTS the past determines the initial phase of each
   piece because the whole path starts at a specified phase.
   The two-future test in §1 there uses arbitrary common
   initial data. The initial zero run before the first item
   can be included in the partition message for
   \(O(\log(N+1))\) bits. Its labels are then determined.
   The first jump and its following gap constitute the first
   item. The item and age limits in PRESSURE §§2–5 are
   unchanged: before that first item there is no positive
   label entropy once its date is sent, and costs there may
   be dropped. The remaining estimates are made on actual
   items or use the known initial phase for conditional
   entropy. Thus the same contradiction argument along a
   sequence \(B/\log(N+1)\to\infty\) gives the large-B
   estimate, also for a varying specified initial phase.
3. For smaller B use GAPS (11) with parameter \(1/2\) and
   the chain rule. Writing K for the cumulative clock
   divergence given the two pasts, the label entropy given
   all clocks is bounded by
   \(C B+\tfrac12K+C\log(N+1)+D-K\). This gives (3) after
   increasing constants.

Thus (3) uses the finite and infinite component arguments
of PRESSURE with their own arithmetic and ergodic inputs.
We do not require a rate for its compactness argument.

## 2. Describing the initial phase on a short part of the path

Now the initial phase is **unknown** and has exact order
\(3^k\) for \(1\le k\le N^\eta\). We will choose a sufficiently
small positive constant \(\eta\). Let the path length be N.
Its full description includes \(x_0\). We prove
\[
 H(x_0,\mathbf a\mid T)-P
       \le -c'B+C'\log(N+1)+q'D                                \tag{4}
\]
with constants independent of k and N.

Fix an integer R so large that
\((R-1)\gamma/2>(L+1)\log3\). Consider disjoint intervals
\([s,Rs)\) with \(s=R^i\) and
\(N^{2\eta}\le s,\ Rs\le\sqrt N\).
Writing \(B_i\) for the expected number of jumps on each
interval, one of them has
\[
                   i B_i\ll B/\log(1/\eta).                     \tag{5}
\]
Indeed the sum of \(1/i\) over the indicated indices is
at least a constant times \(\log(1/\eta)\) for small fixed
\(\eta\) and sufficiently large N. The constant is independent
of \(\eta\). Choose one such **deterministic** interval and
write \(l=Rs\).

Send a message V giving the labels from s through \(l-1\).
This costs \(O(1+iB_i)\) in entropy by a list of jump dates
and labels with a termination flag. If
\[
               \sum_{j=s}^{l-1}\log(M/Q_j)<(l-s)\gamma/2
\]
send \(x_s\) as well, using at most \(O(s)\) bits, and include
a failure flag in either case. The failure costs \(O(1+D)\)
in expected bits. In fact its product probability is at most
\(e^{-c_1 s}\) by bounded-increment concentration, so its
actual probability is at most \((D+\log2)/(c_1 s)\) by
binary data processing. Therefore
\[
                 H(V)\ll 1+D+B/\log(1/\eta).                    \tag{6}
\]

From V and **only** the clocks on \([s,l)\) one can recover
\(x_s\) and hence \(x_l\). On success the possible values
of \(x_s\) with the recorded labels lie in a real interval
of length at most \(e^{-(l-s)\gamma/2}\), by solving the
expanding recurrence from \(x_l\) backwards. This is strictly
smaller than \(3^{-k-Ls}\), the mesh containing \(x_s\).
On failure the message gives the value. Earlier phases are
then recovered backwards, using earlier clocks as encountered.
Given \(x_{j+1},t_j\), the equation for \(M x_j\) modulo one
has exactly one solution in the group of ternary torsion points.
This recovers \(x_j\) in the half-open interval and then its
label. In particular the entire prefix through l can be read
from V and its own clocks, with no later clocks.

## 3. The cost of jumps before the description interval

Put \(P_0=\mathbb E\sum_{0\le j<l}-\log w_{t_j}(x_{j+1})\).
We claim that the expected number of jumps before s is
\[
                            O(1+P_0+D+H(V)).                    \tag{7}
\]
Use the filtration reading the clocks **in reverse**, with
V supplied initially. Its total conditional clock divergence
is at most \(D+H(V)\) by the chain rule and mutual information.

Choose a small fixed \(\delta>0\). At a jump at least one
of the two phases has absolute value at least \(\delta\),
by the bounded integer multipliers. For \(b\le i<s\)
the event \(|x_{i+1}|\ge\delta\) is known from V and the
clocks strictly after i, as shown in §2. If the next
\(b+1\) clocks in reverse order all equal \(t_*\), the
sum of their mask costs is at least a fixed \(c_\delta>0\)
on this event. Indeed if all costs vanished, \(x_{i+1}\)
would be a nonzero dyadic point by (2). The powers of
two in the reduced denominators would then increase by L
at every reverse step, since Q is odd. The \(b+1\) phases
tested cannot all have denominator dividing \(2^b\).
The argument holds in the closed representative interval
as well, so compactness and continuity of the masks give
the positive lower cost.

For a fixed i, condition on the reverse past just described.
The conditional probability of the stated block of clocks
is at least \(\pi(t_*)^{b+1}/2\) minus a constant times the
conditional divergence of this block from its product law,
by Pinsker's inequality. The sum in i of these expected
divergences is at most \((b+1)(D+H(V))\) by the chain
rule. Each mask cost is counted at most \(b+1\) times.
This bounds the expected number of large phases by
\(O_\delta(1+P_0+D+H(V))\), including the bounded end
loss, and proves (7).

## 4. Completing the entropy estimate

Let \(U=(V,T_{[0,l)})\), which determines \(x_l\).
By conditioning on U, the expected divergence of the suffix
clock law is at most \(D+H(V)\). Apply (3) to that suffix,
with \(C_0=L+1\). Its constant is independent of V, U and
\(\eta\). Since the prefix labels and \(x_0\) are recovered
from U, the chain rule gives
\[
 \begin{split}
 H(x_0,\mathbf a\mid T)-P
   &\le H(V)-P_0-c B_{\rm suffix}
                 +C\log(N+1)+q_0(D+H(V)).
 \end{split}
\]
By (7) and (5), \(B-B_{\rm suffix}\ll
1+P_0+D+H(V)+B/\log(1/\eta)\). Substitute (6) and take
\(\eta\) small enough that all terms proportional to
\(B/\log(1/\eta)\) are absorbed. This proves (4).

## 5. Primitive paths and the moment bound

For product clocks outside probability \(O(e^{-cN^{1/8}})\),
every primitive path here has more than \(C_1\log N\)
jumps, for any fixed \(C_1\) and all sufficiently large N.
This is the one-path argument of [SPARSE §2](SPARSE.md)
with a changed initial term. Require regularity at N there.
Put \(P_i^*=\prod_{j<i}Q_j\) and
\[
            Y_i=3^k P_i^* x_i,\qquad
            Y_{i+1}=M Y_i+3^k P_i^* a_i .
\]
The initial integer is nonzero modulo three, so all the
integers remain nonzero modulo three. On
\(\sqrt N\le i\le N\), the log bound for \(Y_i\) and the
log size of the extra factor \(3^k\) in every increment
differ from the estimates in SPARSE by \(o(i)\), uniformly
because \(\eta<1/4\). Thus on any of its bounded-jump
annuli the same grouping by limiting date and the same
Subspace Theorem contradiction apply.

For a fixed clock string let Z now denote the sum of
\(\prod_i w_{t_i}(x_{i+1})\) over all these primitive
paths with initial order \(3^k\). By entropy maximization
over the clock law and then the paths given the clocks,
\[
 q\log \mathbb E_{\pi^N} Z^{1/q}
      =\sup\big\{H(x_0,\mathbf a\mid T)-P-qD\big\}.              \tag{8}
\]
Take \(q\ge\max(2,q'+1)\) in (4). If \(D\gg_A\log N\)
with sufficiently large implied constant, the bound from (4)
is at most \(-Aq\log N\). Otherwise regular clocks have
probability \(1-o(1)\) under the competing law by the same
binary divergence estimate as §2. Choosing \(C_1\) large
enough makes (4) give the same upper bound using B.
Consequently
\[
                       \mathbb E_{\pi^N} Z^{1/q}\ll_A N^{-A}
                              \quad\text{for every } A>0.        \tag{9}
\]

## 6. From lifts to the assertion

For the N blocks let \(d=\sum_i r_i\) be known from the
clocks. Conditional on the clocks the block digits are
independent. By the elementary Fourier lift calculation in
[PR 231, FINITE §3](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/FINITE.md),
the sum of their joint squared Fourier moduli at exact order
\(3^{d+k}\) equals the Z in (8) with clocks reversed.
Indeed passing a character of that order through all blocks
leaves a character of order \(3^k\). Reversing the passage
gives exactly the lifts of §1, starting at that remaining
order. Each end character has a unique history.

By Plancherel this sum is the squared \(L^2\)-norm of
the change of conditional trit density from depth \(d+k-1\)
to depth \(d+k\). The \(L^1\)-norm of that change is at
most two and at most its \(L^2\)-norm. Thus (9) bounds
its expectation by \(O_A(N^{-A})\), using \(q\ge2\).
Sum over k, absorbing the polynomial number of levels.
The change from \(\lfloor d/2\rfloor\) to d has the same
bound by AC §2: take an earlier block prefix of length
\(\lfloor N/3\rfloor\), whose trit depth is at most
\(\lfloor d/2\rfloor\) except with exponentially small
probability. Conditional expectation onto any intervening
level contracts the error in \(L^1\).

For an incomplete block place it at the outermost end,
condition on it, and apply its affine map after mixing the
full blocks. The translation is fixed and its multiplier
is a power of three times a unit, so this shifts the trit
depths by at most L. One may use \(\lfloor N/4\rfloor\)
instead of \(\lfloor N/3\rfloor\) above to keep room at the
lower cutoff. Take any fixed \(0<\epsilon<\eta\) to absorb
the conversion from blocks to bits at the upper cutoff.
Finally discard the extra clock information, retaining d.
This proves the assertion.
