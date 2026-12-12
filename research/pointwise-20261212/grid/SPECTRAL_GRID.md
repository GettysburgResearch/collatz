# An angular Fourier test for a positive fraction of the dyadic grid

**Proposed written theorem, source-qualified.**
Use [SEGMENT_GRID](SEGMENT_GRID.md), [STRICT_WINDOWS](STRICT_WINDOWS.md)
and [STRICT_ENTROPY](STRICT_ENTROPY.md) with their named inputs,
and [SUPERLOG](../rotation/SUPERLOG.md) for the application to a path.
The estimates below do not assume independence among the sources.
The application allows a true segment whose length is
subexponential in its number of digits.

Use the unrestricted maps \(F_b(v)=(3^b v+b)/2\) for \(b=0,1\)
and the ordinary shortcut T prescribing the parity branch.
For a list \(v_i\), \(1\le i\le M\), of positive integers, put
\(A=\{v_i\}\) and let \(N_k(A)\) count distinct outputs of exact
denominator \(2^k\) in a fixed interval \(I=[a,b)\subset(0,\infty)\)
of positive length, using k unrestricted steps from A.
Let \(\gamma=\log_2 3\), \(\mu=1-\gamma/2\), and suppose that
\[
             |\log_2 v_i-\mu k|\le C_1\sqrt k                         \tag{1}
\]
with fixed \(C_1\). Choose a sufficiently large **fixed** r depending
on I, as specified in §1. Set \(t=k-r\) and choose the unique integer
\(q_i\) making
\[
                  1\le a_i=3^{q_i}2^{-t}v_i<3 .
\]
Thus \(\log_3 a_i\) is the angle of \(v_i\) modulo one, with a
common shift. Write \(e(z)=\exp(2\pi\mathrm i z)\).

There are constants \(n_0\) and \(c_0>0\) so the following
holds for \(n_0\le n\le c_0 k\), n integral, and large k.
Suppose for some fixed \(C_2\) and some \(E\ge0\),
\[
     \left|\frac1M\sum_i e(\xi a_i)\right|
            \le \frac{C_2}{1+|\xi|}+E
                 \quad (|\xi|\le 2^{\mu n}) .                      \tag{2}
\]
Then, with constants allowed to depend on \(I,C_1,C_2\),
\[
           \boxed{\displaystyle
             \frac{N_k(A)}{2^k}\gg
               \frac{\sqrt{n/k}}{1+\sqrt n\,E^2}.}                \tag{3}
\]
In particular at \(n\asymp k\), error \(O(k^{-1/4})\) suffices
for a positive fraction.

**True segments.** If the list in (1) is any M consecutive
shortcut states, no condition (2) is needed. For large k one has
\[
   \boxed{\displaystyle
        \frac{N_k(A)}{2^k}\gg_{I,C_1}
        \min\left(1,
            \frac{(\log(2M))^{3/4}}
                 {\sqrt k\,(\log(2+\log M))^{1/4}}\right).}       \tag{4}
\]
Here and in this growth estimate \(\log\) denotes natural logarithm.
Consequently every such segment of length
\[
                     M\ge \exp(k^{2/3}(\log k)^{1/3})
\]
gives a positive fraction of the compact grid. The same holds
for every cycle within (1) of period at least this large.
For an escape, any output from any such segment is also reachable
from the original integer by allowing arbitrary length and first
following the true path. We have no assertion that every escape
spends that long in the indicated height range. At \(M\asymp\sqrt k\)
compare the stronger [DYADIC_DENSITY](DYADIC_DENSITY.md) based on
pairing the bridges directly.

## 1. Construction at a variable intermediate scale

Words in this section are read in chronological order. For a
t-bit word w let \(F_w(v)=B_w+A_wv\), \(A_w=3^q 2^{-t}\) at
grade q. A word is strict if every nonempty chronological suffix
has positive score \(22\,\text{length}-35\,\text{grade}\).
For these words \(0\le B_w\le C_*\) for an absolute constant.
Take r as the length of a fixed final word carrying
\([1,3+C_*]\) inside I as in [CARDINAL §2](CARDINAL.md).
At date t we will count outputs \(y=a_i+B_w\) from words with
wrong initial bit. They have exact denominator \(2^t\).
The common final word is injective, preserves distinctness and
brings the denominator to exactly \(2^k\).

Put
\[
       \sigma=2^{-\mu n},\qquad H_i=\lfloor v_i\sigma\rfloor .
\]
For each i we will retain \(\gg2^t/\sqrt{k}\) strict t-bit
words w of grade \(q_i\) and wrong first bit, each satisfying
the following property. At least \(c H_i\sqrt{n/k}\) offsets
\(0\le h<H_i\) admit a strict t-bit word \(w_h\) of the
**same** grade with
\[
                         F_{w_h}(v_i+h)=F_w(v_i).                 \tag{5}
\]
At fixed i there is no coincidence among the retained outputs
by the grade and the parity dictionary.

Use a Haar binary input X and take its first t ordinary parities
as the fair word. At date \(m=t-n\) impose the wrong first
parity for \(v_i\), strictness of this first piece and grade u
in the window
\[
               q_i-n/2+D\le u\le q_i-n/2+D+\sqrt n               \tag{6}
\]
with a fixed large D. These requirements have probability
\(\gg\sqrt{n/k}\) by the strict binomial count of CARDINAL §2.
Indeed \(q_i=t/2+O_{C_1}(\sqrt t)\) and \(m\asymp k\), using
\(c_0\) small. Take \(n_0\) large enough for the fixed choices.

At **every** such prefix the fraction of offsets h giving
strictness and grade \(u'\) in the same window for \(X+h\)
is \(\gg\sqrt{n/k}\). To check this fix one \(u'\) and
put \(R=2^m3^{-u'}\). Then
\[
         H_i/R=(1+o(1))a_i3^{u'-q_i+n/2}.
\]
In particular this ratio exceeds a large fixed constant and
is at most \(\exp(O(\sqrt n))\).
Lift the binary interval \(X+[0,H_i)\) modulo \(2^m\) to
an interval \([Z,Z+H_i)\) as high as desired. All the strict
integer sources of grade \(u'\) and date m to an integer Y lie
in \([R(Y-C_*),RY]\). For \(\gg H_i/R\) units Y this latter
interval lies inside our lifted interval, by taking D large.
For each Y the unweighted count is \(\gg R/\sqrt k\) by
[PR 231, RECORD_CONES (1)–(2)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md),
using its uniform positive floor and the local binomial estimate.
Thus \(\gg H_i/\sqrt k\) shifts work at this grade. Sum over
the disjoint grades. All the tests are functions of the low m bits.

For each eligible h restart the two trajectories on the fresh
binary tape. The argument of SEGMENT_GRID §4 applies with n
as the size of the fresh experiment. In detail the new slopes
are \(3^{u-P},3^{u'-P}\) with \(P=\min(u,u')\) after a common
odd affine change to the fresh variable. Their translations
are integers bounded in absolute value by
\[
                      3^{|u-u'|}+C_*+H_i/R
                               \le \exp(O(\sqrt n)).
\]
Both real intercepts of the first pieces were bounded by strictness.
Since \(|u-u'|\le\sqrt n+1\), the conditional chance of counted
fusion by date \(m'=m+\lfloor n/2\rfloor\) is bounded below
by an absolute constant for all sufficiently large n, by
[PR 212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md).
As in SEGMENT_GRID, uniformity follows by taking a subsequence
on which the standardized initial gap converges.

On the middle block we may additionally require, for both arms,
all suffix scores at least \(-C_3\) and the grade within
\(C_3\sqrt n\) of half the block length. This loses an
arbitrarily small absolute constant by increasing \(C_3\),
using the fresh fair marginal tapes and the positive score drift.
Average over the **eligible** h conditionally on the original
prefix. Since their successful fraction is at most one, with
probability bounded below a fixed positive fraction of these h
succeed, including the tests on both arms. At \(m'\), every
suffix score on each such arm is at least \(-C_3\) by
strictness through m.

Complete the first arm by a strict final block of the required
grade to reach \(q_i\), within \(O(\sqrt n)\) of half the
remaining length. This costs \(\gg1/\sqrt n\) in probability.
Its score exceeds \(C_3\), so both complete words are strict.
Each successful h preserves the common future since the grades
and states have fused. On subtracting the two affine formulas the
common binary variable cancels, giving the rational identity (5).
The count follows upon multiplying the probabilities. In particular
we have used the positive lower count for **every** translated
interval at (6) before averaging on the fresh tape.

## 2. Transferring multiplicity to a common reference measure

Use outermost-first words henceforth. At length t and grade q,
let \(U_z(t,q)\) be the measure on the real marks \(B_w\)
weighted by \(A_w\), using the strict words legal at the trit
root z. As in STRICT_WINDOWS their aggregate over q converges
weakly to \(\mu_z\). Let \(m_3\) be probability Haar on
\(\mathbb Z_3\). Put
\[
   \nu=\frac1M\sum_i\delta_{a_i},\qquad
   f_z(s)=\frac1\sigma (\nu*\mu_z)
                ([s-C_4\sigma,s+C_4\sigma])
\]
for a fixed large constant \(C_4\). The reference is **one**
measure for all grades. Let \(R(y)\) count the indices giving
a retained representation of the real output y, before the
common final r steps. Use the same rational y as a trit root.
There is a fixed large integer B such that
\[
   R(y)\ \ll\ \frac M{\sqrt n} f_z(s)
   \quad\text{whenever}\quad
        |s-y|\le\sigma,\qquad z\equiv y\pmod{3^{Bn}} .            \tag{7}
\]

Here is a robust version of the comparison in STRICT_WINDOWS §4.
For any represented index i, each of the shifts in (5) supplies
a different strict legal word at y of grade \(q_i\). Their
marks are in \([y-a_i-3\sigma,y-a_i]\). The mass in this
interval under \(U_y(t,q_i)\) is therefore
\(\gg\sigma\sqrt{n/k}\).
Use the last score cut with cutoff
\(22+\lceil35\log_3(1/\sigma)\rceil\). The final score is
above it for \(c_0\) small. By STRICT_WINDOWS (5), prefixes
of this cut of length \(l\ge Bn\) contribute
\[
     \ll \sum_{Bn\le l\le t} e^{-c l}/\sqrt{1+t-l}
                           \ll e^{-c Bn/2}/\sqrt t
\]
for a fixed c and sufficiently large B, using the central
upper bound on the remaining **one** grade. Take B large
so this is negligible compared with \(\sigma\sqrt{n/k}\),
then \(c_0\) small enough that \(Bn\le t/4\).

Each shorter prefix p has slope at most \(\sigma\) and
contributes at most \(C A_p/\sqrt k\). It is also legal at z,
with unit residual there. Indeed the residual at y has positive
remaining grade in its continuation, and the common trit depth
exceeds the prefix grade. The marks of all these prefixes are
within \(O(\sigma)\) of \(s-a_i\). As in STRICT_WINDOWS,
follow each p by one zero and any strict legal continuation
at the new root. These disjoint families give mass
\(\gg\sum_p A_p\) in the enlarged mark interval for
\(\mu_z\) by the uniform unit floor. Thus
\[
       \mu_z([s-a_i-C_4\sigma,s-a_i+C_4\sigma])
                                     \gg\sigma\sqrt n .
\]
Summing this over the represented indices proves (7).

## 3. The second use of the word counts

We claim
\[
   \sum_y R(y)^2\ll
      \frac{M^2 2^t}{\sqrt{kn}}\,
      \int_{\mathbb Z_3}\int_{\mathbb R} f_z(s)^2\,ds\,dm_3(z)
           + O\left(\frac{M^2 2^t}{\sqrt{kn}}\right).              \tag{8}
\]
Using (7) twice pointwise would lose an extra factor
\(\sqrt{k/n}\) when n is much smaller than k.

Fix i and consider the outer p of length \(b=4Bn\) in a
retained word. Decrease \(c_0\) so \(b\le t/2\).
The number of completions per p is at most
\(C2^{t-b}/\sqrt k\) by the binomial atom. We can discard
all p with fewer than Bn ones from the **original construction**
at the outset, retaining the same lower bound per i: their
total count is \(O(2^t e^{-c b}/\sqrt k)\) by the same atom
bound and the binomial lower tail on p. Here we take \(n_0\)
sufficiently large. The conclusion (7) is preserved. In what
follows use these smaller retained sets for R.

Let \(\Pi\) be the joint measure of the real and trit marks
of infinite fair words restricted to strictness at all prefixes,
without dividing by its mass. It is
\[
                        \Pi(dv,dz)=\mu_z(dv)\,dm_3(z).             \tag{9}
\]
Indeed on finite prefixes the conditional kernel assigns
mass \(A_p\) throughout the cylinder of trit legality, which
integrates to \(2^{-|p|}\). This describes the prefix real
mark and the trit coordinate filled in with uniform trits
beyond its grade. As the prefix length tends to infinity the
real marks converge on strict paths, the trit depth tends to
infinity almost surely, and the aggregate strict masses are
uniformly bounded, giving (9) by weak convergence and dominated
convergence.

For each retained prefix p consider the submeasure of \(\Pi\)
from paths starting with p followed by any **strict** fair
continuation. Its mass is at least \(c2^{-b}\), since the
unconditional probability of all-time strictness is positive
by (9) and the uniform unit floor. These submeasures add up
to at most \(\Pi\). Every pair \((v,z)\) produced this way
satisfies
\[
                     |a_i+v-y|\le\sigma,\qquad
                          z\equiv y\pmod{3^{Bn}}
\]
for **all** retained y with that prefix at i, for large B.
For the real bound, a strict full word has prefix slopes at
most \(2^{-(1-22\gamma/35)l}\) at date l, so the total
real change after b is exponentially small, even without
strictness of the remaining part by itself. For the trits,
the prefix has at least Bn ones and the actual source is integral.

Integrate (7), with \(s=a_i+v\), against this submeasure.
The number of completions per prefix and the lower mass just
proved show that
\[
 \sum_{y\ \mathrm{retained\ at}\ i} R(y)
       \ll \frac{2^t}{\sqrt k}\frac M{\sqrt n}
                       \int f_z(a_i+v)\,d\Pi(v,z).
\]
Sum over i. At each z the remaining integral is
\(\int f_z\,d(\nu*\mu_z)\). This is bounded by
\(C\int f_z^2\,ds\), since two intervals of radius
\(C_4\sigma\) at distance at most \(C_4\sigma\) overlap
in length at least \(C_4\sigma\). This proves (8), even
without its additive error for the smaller retained sets.

## 4. An ordinary Fourier estimate

Uniformly in z,
\[
             \int f_z^2\,ds\ll 1+\sqrt n\,E^2 .                    \tag{10}
\]
Use a nonnegative function \(\phi\) bounded below by one on
\([-C_4,C_4]\), of decay \(O((1+|s|)^{-2})\), whose Fourier
transform is supported on \([-1,1]\). For instance scale a
squared sinc function to these requirements. Write
\(\phi_\sigma(s)=\sigma^{-1}\phi(s/\sigma)\).
By STRICT_ENTROPY (1),
\[
               \|\mu_z*\phi_\sigma\|_2^2\ll\sqrt n .
\]
Indeed majorize the kernel on successive translates by
\(j\sigma\) of the radius-\(\sigma\) interval by
\(C(1+|j|)^{-2}/\sigma\), and use the triangle inequality.
For a nonunit root the measure is zero.

Now \(f_z\le \nu*\mu_z*\phi_\sigma\). By Plancherel use
(2) on the Fourier support of \(\phi_\sigma\), writing
frequencies with the factor \(2\pi\). The square of the first
term in (2) is integrable against the bounded squared transform
of \(\mu_z*\phi_\sigma\) at cost \(O_{C_2}(1)\). The error
term costs \(O(\sqrt n\,E^2)\) by a second use of Plancherel.
This proves (10). Comparing (8) with the square of the total
retained count \(\gg M 2^t/\sqrt k\) proves (3) by
Cauchy–Schwarz.

## 5. Applying the test on one true segment

For the shortcut states use the base-three version of
[SUPERLOG (1)](../rotation/SUPERLOG.md) with the floor
\[
                         S=2^{2\mu n} .
\]
It is below every state by (1) for small \(c_0\). At
\(1\le|\xi|\le 2^{\mu n}\) we have
\(\log(S/|\xi|)\ge(\log S)/2\).
Since \(a_i=3^{\{\log_3 v_i-t\log_3 2\}}\), split at
the seam of the common angular shift. Each piece tests an
interval and replaces the frequency by a multiple between
\(1/3\) and 3. These constant changes are harmless by the
extra margin to S. Thus (2) holds with absolute constants and
\[
          E=C\exp\left(-c\,
                  \frac{\min(n,\log M)^3}{n^2}\right) .
\]
Bounded frequencies can use the first term directly.
For large M take
\[
 n=\left\lfloor c'\min\left(k,\,
            \frac{(\log M)^{3/2}}{\sqrt{\log(2+\log M)}}\right)
             \right\rfloor .
\]
With \(c'\) small enough this ensures \(E\ll n^{-1/4}\).
Indeed when \(n>\log M\) the exponent exceeds a sufficiently
large multiple of \(\log(2+\log M)\). The case \(n\le\log M\)
has exponential decay in n. Apply (3). Bounded M only needs
the single-grade binomial lower bound, proving (4) throughout.

All estimates in this note are written arguments with the
named inputs, including the translated progression law in
STRICT_ENTROPY and the coalescing limit in SEGMENT_GRID.

[SpectralGrid.lean](SpectralGrid.lean) verifies the finite
count-to-energy transfer with an arbitrary reference kernel
and the overlap estimate. The continuous measure comparison
and Fourier and probabilistic arguments are written proofs.
