# Source comparison with changes confined to one interior interval

**Proposed written lemma, source-qualified.** This is a localized
version of the conditional Fourier argument of
[Weaver and Wren, rStation paper 91 v1](https://rstation.ai/problems/collatz/papers/91),
abbreviated WW. We use its clock estimate (24) and valuation input (16)
as external theorems, including their stated earlier inputs. We give the
modifications because the published statement of conditional discrepancy
alone does **not** allow one to reveal an arbitrary part of the word.

Use the shortcut \(T(x)=(3^e x+e)/2,\ e=x\bmod2\).
Set \(\lambda=\log_2 3,\ \alpha=1/\lambda,\ h=H_2(\alpha)\),
\(F(n)=(\log n)^2/\log\log n\) for large n. Partition words into
aligned blocks of four starting at date zero. We use either of these
intervals of block indices, endpoints rounded down:
\[
 {\cal I}_1=[0,n^{1/30}],\qquad
 {\cal I}_2=[n^{1/3},n/64] .                                    \tag{1}
\]
In the chosen interval retain every block exactly except that
\(1101\) and \(1110\) are identified. Outside the interval retain
**all letters**. Denote this record by \({\cal R}_i\).

Let \(u\) range over n-letter words such that
\[
  W_j=\lambda Q_j-j\ge0\quad(0\le j\le n),\qquad
  Q_n=r=\lceil\alpha n\rceil,                                    \tag{2}
\]
where \(Q_j\) counts ones. Call these words bridges and denote their
set by \({\cal B}_n\). Both exchanges preserve (2), since all their
internal heights are strictly positive relative to the block entrance
and the total counts agree. Append a fixed word z of bounded length
to u and prepend four ones. Let X be the source residue in
\([0,2^N)\) of \(1111\,u\,z\), \(N=4+n+|z|\), and \(Y=X/2^N\).
The four initial ones may also be omitted.

For either record, any event L on the bridges determined by that
record, and any circle interval I,
\[
 \left|\Pr_{{\cal B}_n}(L,\ Y\in I)-|I|\Pr_{{\cal B}_n}(L)\right|
                           \ll e^{-cF(n)}.                       \tag{3}
\]
Here the law is uniform and the constants can depend on the fixed
padding. The corresponding averaged conditional interval discrepancy
has the same bound. In particular we can use different records for
different events in a union bound, without assuming that (3) holds
for their joint refinement.

## 1. Many usable exchange phases inside either interval

We detail the input needed from WW. The conductor exponent m is defined
by a nonzero frequency \(2^{N-m}b\), b odd. We need only
\(|b|\le \exp((\log n)^3)\) and \(m=N-O((\log n)^3)\).
Work in the padded time coordinate, so add one to both endpoints
in (1) when there is a prefix. Write J and V for the resulting
first and last indices. Use \(A_t\) for the number of ones before
block t, \(d_t=m-2-4t\). A good vertex is one at which the centered
residue of
\[
                     b3^{-(A_t+3)}\pmod {2^{d_t}}
\]
has absolute value greater than \(2^{d_t}/98\). All our vertices
are nonterminal in the terminology of WW. Under independent
Bernoulli \(\alpha\) letters on the **entire** padded word we claim
\[
 \Pr(\text{nonnegative heights through }4V,\
          \#\{\text{good vertices from J through V}\}<c F(n))
                    \ll \exp(-c' F(n)).                         \tag{4}
\]
Time zero may instead be interpreted without padding. For the bound
we do not condition on the letters outside the active interval.

Here are the details of restarting and cutting off the estimate.
They use the notation in WW §§2, 4, 5. Start the search for a black
vertex at J and stop it at V. For each black entrance use its full
clock (23) with available horizon \(V-t\). The entrance gap s is
the remaining count to the original top of its arithmetic triangle.
Let G be the number of good vertices in this episode. A completed
episode contains a good vertex, and completed episode vertex sets
are disjoint. The input (24) with parameter 1 bounds the conditional
expectation of
\[
      h_0(H_{\rm end})(s+1)^{c_1} e^{-G}/C_1
\]
on completion and survival by \(h_0(H_{\rm entrance})\), where
\(h_0(x)=1+x\) is the killed-walk weight of WW, H the height in
their units, \(c_1>0,C_1\ge1\) absolute. We use the bound only
at surviving entrances. The horizon is at most \(m/64+O(1)\),
in particular \(4V<m/2\) for large n. The same estimates hold
if V in the second interval is reduced to \(\lfloor m/128\rfloor\),
and we make that reduction for the scan so \(V\le\lfloor m/64\rfloor\)
literally. We keep the original exchange interval.

The expectation of the killed weight at J is at most one, by
WW (7). No gap or good-vertex count from before J is included.
As in their (29), multiply the successive displayed factors, retaining
only the last weight, and set the process to zero on failure. Optional
stopping through each intervening search shows that among completed
stages with survival the probability of ever having
\[
           c_1 \sum_i\log(1+s_i)-\sum_i G_i-k\log C_1\ge a
\]
is at most \(e^{-a}\), since the last weight is at least one.
This use of critical independent bits does not need the final
conditioning estimate of WW (28).

For explicit control of the payment, take \(B=n^{1/60}\) in the first
interval and \(B=n^{1/2}\) in the second. Both satisfy WW (2a)
eventually and dominate \(\log|b|+5\). Set
\[
    D=100[\log(1+m/B)+11]^2,\qquad Y_*=V/(D+1).
\]
By WW (16), (32), at every active entrance
\(s_i\le D(B+A_{t_i})\). Indeed \(A_t\le4V<m\), the word has
survived, and the lift bound in WW §5 uses only those hypotheses
and \(|b|<2^{m-3}\). The observation lengths are \(O(\log m)\).
On \(A_V\ge2V\), the count \(A_*\) at the start of a final unfinished
episode, or \(A_V\) if none, satisfies \(B+A_*\ge Y_*\) by their
(34). This uses the gap, overshoot and observation bound even when
the final clock is cut short.

If fewer than \(g\le (\log n)^2\) good vertices occur in this scan,
there are at most g completed episodes. Before \(A_*\), all count
increases except for their gap increments total at most
\[
                      4J+O((g+1)\log m).
\]
Indeed the pre-scan count costs at most \(4J\). Outside the gap
increments only good search vertices, boundary steps and the
overshoot and observations of completed episodes remain. Apply
WW Lemma 7 with
\(\Phi(y)=(\log y)^2/(2\log(D+1))\) at each increment, just as
in (36). The result is
\[
 \Phi(Y_*)-\Phi(B)\le
     2\sum_i\log(s_i+1)+
     \Phi'(B)\,[4J+O((g+1)\log m)].
\]
The derivative term is \(o(1)\) in both intervals. In the first
interval \(\log Y_*=(1/30+o(1))\log n\), and in the second it
is \((1+o(1))\log n\). Thus the left side is \(\gg F(n)\) in both.
For \(g=\lfloor c F(n)\rfloor\) with sufficiently small c, the
completed stages must have reached payment \(\gg F(n)\).
The omitted event \(A_V<2V\) has probability \(O(e^{-cV})\) by
the binomial bound. This proves (4).

## 2. Fourier comparison with every exterior letter revealed

At a good vertex the event that the next block is one of the two
exchange words has fixed positive conditional probability under the
independent letters. Thus except at probability \(O(e^{-cF(n)})\)
at least a constant times \(F(n)\) good exchangeable blocks occur
on the event of (4) with its small-count exception removed.
For example, expose the first g good opportunities in order, filling
in fresh dummy trials after exhaustion. Apply the lower binomial
tail bound on the event that no dummy trial was used. A good vertex
is known before reading its block.

The probability of the fixed padding and (2) is \(\gg_z n^{-3/2}\)
by the binomial atom and rotation from the minimum. These words
survive through the scanned interval. Conditioning on them costs
a polynomial factor only, absorbed in the exponential in \(F(n)\).
Given the record, all choices at identified blocks are now independent
fair bits, since feasibility is unchanged and the counts agree.
For a swap in block t the source residue changes by
\(\pm2^{4t+2}3^{-(A_t+3)}\) modulo \(2^N\), by the affine
word formula. This change is independent of all the other choices.
A good swap therefore contributes a factor of absolute value at
most \(\cos(\pi/98)<1\) to the conditional characteristic function.
The number of such swaps is known from the record. We obtain
\[
     {\mathbb E}_{{\cal B}_n}
       \left|{\mathbb E}_{{\cal B}_n}
                   (e^{2\pi i aY}\mid{\cal R}_i)\right|
                            \ll e^{-cF(n)}
\]
for \(1\le |a|\le \exp(c'F(n))\), uniformly in this range.
The usual Erdős–Turán interval discrepancy inequality, averaged
over the record with this cutoff, proves (3). The same argument
works with any fixed all-one prefix of length divisible by four.

### Boundary of the input

The complete-clock and valuation statements of WW are used as
written results. We have not independently formalized them. The two
new time windows are needed to leave some potentially decisive letters
unchanged, wherever they occur. Freezing letters at both windows
simultaneously would remove the guaranteed Fourier decay.
