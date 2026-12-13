# No zero-entropy part at the boundary of a leading prefix

**PROPOSED written theorem.** We prove a tail bound for the entropies of
the individual ergodic components, using the separated moment bound
[(9) of ENDPOINT](../tensor/ENDPOINT.md#3-a-separated-moment-bound-with-arbitrarily-fast-exponential-improvement).
It suffices to assume that bound for an angular rotation with
pointwise error at most \(1/S\), without the extension to average
errors. The superexponential tail depends on the strengthened estimate
there. With only [PR 232, RESTRICTION §§1–2](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md)
one obtains the same proof with a fixed positive constant in the
exponent. In particular the exclusion of a zero-entropy part does
not depend on the improved rate.

Consider P successive odd states with \(2^{a_i}x_{i+1}=3x_i+1\),
\(x_i\ge4S,\ S=2^L\to\infty,\ P\ge S^\eta\), \(\eta>0\)
fixed and L integral. Repetitions are allowed and there is no upper
height restriction. Form the observation U or V of [BANDS](BANDS.md).
These are the last three digits of the prefix of \(L+1\) leading
bits, or the cell of the fractional part immediately after this
prefix in a fixed partition of mesh at most \(1/16\).

Take any stationary limit of their local statistics at a uniform
date. One can also sample a field in any fixed dimension d at
\[
           i+t_1+l_2t_2+\dots+l_dt_d,\qquad t\in\mathbb Z^d,       \tag{1}
\]
where \(\max|l_j|=o(L)\) and the map is injective on every fixed
box eventually. These limits are stationary under all coordinate
shifts, since translating the sampling interval a fixed number of
lags costs \(o(P)\) dates. Write \(h_\xi\) for the entropy in bits
per site in component \(\xi\), defined by the limit on growing
cubes, and \(\omega\) for the component law. Then
\[
       \boxed{\qquad
       \omega\{h_\xi<t\}\le \exp(-A/t)
       \quad\text{for every fixed }A>0
       \text{ and all sufficiently small } t>0 .\qquad}           \tag{2}
\]
The threshold is uniform in the limiting law for fixed data.
This is stronger than positivity of the average. A component with a
given tiny entropy can occupy only a very small fraction of dates.

The same conclusion for U applies to components of the joint field including the
nonnegative **height excess**
\(m_i=\lfloor\log_2 x_i\rfloor-L\), the winding \(b_i\), and
the gaps \(a_i\), allowing infinity in the limits of m and a.
Moreover on components where the excess at the origin is finite
almost surely, (2) holds for the entropy of the **gaps alone**
with mass measured in the original component law. In particular,
on any fixed bounded height ratio segment with exponentially many
dates in L, every limiting gap law has zero mass on zero-entropy
components. We give the exact extension with finite height below.

## 1. The input on sums

Write \(y_i=2^{\{\log_2 x_i\}}\). For either observation let
\(Z_i\) denote the integer B in BANDS §1. It satisfies
\[
 |Z_i-Sy_i|\le2,\qquad 2^{b_i}Z_{i+1}=3Z_i+e_i,\qquad |e_i|\le16 .
\]
The error is determined by \(b_i\) and consecutive observations.
Their winding words of length \(n=\lceil\log_3(8S)\rceil\)
have \(O(n+1)\) possibilities. This uses finite Diophantine type
for the separation of winding cuts at this length.
On a window of length \(j\le n\), the total winding satisfies
\(B_j=\gamma j+O(1)\) and \(2^{B_j}\ge3^j/2\), where
\(\gamma=\log_2 3\).

Fix \(A>0\) and a sufficiently large fixed even integer r.
For any nonempty set of dates J of proportion \(\sigma=|J|/P\)
and r independent uniform samples \(i_1,\ldots,i_r\) in J,
\[
       \sup_z\Pr\left\{\sum_{\nu=1}^r Z_{i_\nu}=z\right\}
         \ll_r \sigma^{-r/2} S^{-1+\exp(-A r)} .                  \tag{3}
\]
Indeed the event puts the sum of y's within \(2r/S\) of \(z/S\).
Use the nonnegative Fejér kernel
\(M^{-1}|\sum_{j=0}^{M-1}e^{2\pi ijt}|^2\) at this difference,
where \(M=\lfloor S/(20r)\rfloor\). Its value there is at least
\(M/2\) by taking real parts of the summands. Its Fourier
coefficients have magnitude at most one at the integers
\(|j|<M\) and vanish elsewhere. Take expectations, bound each
Fourier term by the r-th absolute moment of the normalized sum
on J, and use ENDPOINT (9) with mask
\(\mathbf1_J/\sqrt{\sigma}\). This proves (3).

For clarity on the weaker input, the separation proof of
RESTRICTION (5)–(7) works with the number of integers in an interval
in place of its Lebesgue measure. The covering intervals have radii
at least one. On \([-S,S]\), (7) then gives a bound
\(O_\epsilon(S^{\epsilon/4})\) for the unnormalized sum of
moments of order \(r_0=O_\eta(\log(2/\epsilon))\). The normalized
transform has modulus at most one, so any larger r works as well.
Choosing \(\epsilon=\exp(-c_\eta r)\) with \(c_\eta\) sufficiently
small yields (3) for one positive A, as claimed.

## 2. Recording only selected blocks

Let m be a fixed large integer, sent to infinity after taking the
limit of paths. Prescribe any dictionary of at most
\(2^{h m^d}\) words on \([0,m)^d\). Let p be the fraction of
dates at which the observed word on (1) belongs to this dictionary.
The dictionary is allowed to depend on the path. We claim
\[
 \limsup_{m\to\infty}\limsup_{L\to\infty}p
          \le C_d \exp(-A r), \qquad h=\gamma/(4r).               \tag{4}
\]
It suffices to consider a subsequence with p bounded below by
a fixed positive number. In windows of n transitions, average the
number of dictionary occurrences fully inside the window. This
gives \((p-o(1))n\), since the span of the fixed shape is \(o(n)\).
A fraction bounded below of the windows contain at least \(pn/2\)
occurrences. Greedily select disjoint ones. A selected word rules
out at most \((2m-1)^d\) starting positions, by the difference
set of the box. Thus for each such window at least
\(pn/(2^{d+1}m^d)\) words can be selected.

Keep a set J of launches with the same winding word and the same
list of selected positions by pigeonholing. There are at most
\(n/m^d\) selected words. The binomial count of lists gives
\[
         \log_2(1/\sigma)\le n H_2(m^{-d})+o(n)                   \tag{5}
\]
for fixed m and p bounded below, including the winding cost.
Here \(H_2\) is binary entropy. Within each box take the first
\(m-1\) transitions along coordinate one on each of its
\(m^{d-1}\) lines. The selected transitions cover a fraction
\(\theta\ge p/2^{d+2}\) of the n dates for \(m\ge2\).
Their complement is a union of at most \(1+n/m\) intervals.

For r launches in J write \(W_t=\sum_\nu Z_{i_\nu+t}\).
The sum satisfies the same recurrence with the common winding
and with error \(E_t=\sum_\nu e_{i_\nu+t}\). Supply the dictionary
words on all selected boxes for all r launches. The selected
errors are then known, at a cost of at most
\[
                     rh\theta n\,m/(m-1)
\]
bits. For an unselected interval of length j record only its
**one integer carry**, in local coordinates,
\[
                  C_j=\sum_{t<j}3^{j-1-t}2^{B_t} E_t .
\]
Its magnitude is \(O(rj3^j)\). Concatenation uses
\(C_{uv}=3^{|v|}C_u+2^{B_u}C_v\). Thus all unselected parts
together can be supplied at cost
\[
      \gamma(1-\theta)n+O\big((1+n/m)\log_2(2rm)\big)
\]
by concavity of log and the bound on the number of intervals.
The full carry gives \(3^n W_0\) modulo \(2^{B_n}\).
Since \(2^{B_n}\ge4S\), at most \(O(r)\) possible initial sums
remain. Consequently
\[
  \log_2 | \{W_0\} | \le
       \gamma n-\tfrac12\gamma\theta n+
                O\big((1+n/m)\log_2(2rm)\big),                    \tag{6}
\]
where the set ranges over all r-tuples in J. We used
\(rh=\gamma/4\). The same list of positions for all launches is
essential. Choosing separate masks would give only a much smaller
overlap of the selected transitions.

On the other hand (3) gives a lower bound for the left side of
(6) of
\[
         (1-\exp(-A r))L-\tfrac r2\log_2(1/\sigma)-O_r(1).
\]
Use (5), then take the path limit and let m grow at fixed r.
Since \(\gamma n=L+O(1)\), this proves (4).

## 3. From dictionaries to components

Here are details that avoid any uniform mixing requirement. On the
components with \(h_\xi<h/2\), almost all of the mass is covered
by dictionaries of size at most \(2^{hm^d}\) as \(m\to\infty\).
For any prescribed loss choose a fixed k so that, outside that loss
within these components, the k-cube word entropy is below
\(0.6 h k^d\). This follows by subadditivity and cube tiling.
By the multiparameter ergodic theorem on each component, the
overlapping k-cube counts in an m-cube have empirical entropy
less than \(0.7 h k^d\) with probability tending to one there.
Integrate using bounded convergence. By concavity, one partition
into disjoint k-cubes at a fixed offset has empirical entropy
at most this amount. Specify the offset and histogram, then
enumerate arrangements by the multinomial bound. The uncovered
boundary has \(O_{k,d}(m^{d-1})\) symbols. This costs at most
\(hm^d\) bits in all for large m, with one dictionary for all
such components. This argument also applies to the marginal of an
ergodic joint field, since factors of ergodic laws are ergodic.

Fixed-m cylinder probabilities converge to the limiting ones.
Apply (4) and let the loss tend to zero. This yields
\(\omega\{h_\xi<\gamma/(8r)\}\le C_d\exp(-A r)\).
Taking r an even integer just below \(\gamma/(8t)\) and using
arbitrary fixed A gives (2). With just the weaker input in §1 this
gives (2) for some fixed positive A.

## 4. Recovering U from ordinary gaps at finite height

Pass to a joint limit using the one-point compactification of the
nonnegative integers for the height excess and positive integers for
the gaps. On a component with finite height at the origin almost
surely, all sites have finite height and finite gap almost surely
by stationarity and \(a_i\le m_i+2\). In dimension one the event
of being at finite height is invariant modulo null sets since
\(m_{i+1}\le m_i+1\) and the process is stationary. In higher
dimensions the assertion here concerns components with finite height
almost surely throughout, allowing other components without this
property.

On each line in the first direction,
\(m_{i+1}=m_i+b_i-a_i\). Also \(Z_i=\lfloor x_i/2^{m_i}\rfloor\)
for U. To determine U at a date with \(m_i\le R\), it suffices to
know \(m_i\) and the next \(R+3\) gap letters. They determine
\(x_i\bmod 2^{R+3}\) by the affine formula and oddness of three.
These facts persist in the limiting law by testing all fixed finite
values, a countable family of cylinder implications.

For precision on the gap entropy rate with a countable alphabet,
use a fixed truncation of the height. For each fixed R the field obtained
by replacing \(m_i>R\) with an overflow flag is an observation of zero relative
entropy over the full gap field. Indeed, given that full
field and the windings on a cube, heights on a line are determined
by one initial value. Even if that value is unbounded there are at
most \(m(R+1)+1\) possible truncated height strings, by locating
one value at most R, or declaring all overflow. Windings have
zero entropy per site. For an elementary finite-block justification,
on each fixed k-cube the conditional entropy given the full gap
field is at most \(O(k^{d-1}\log(k(R+2)))\). Approximate this
conditional entropy by conditioning on a fixed finite window of
a fixed finite truncation of the gaps, using martingale convergence
for the finite output alphabet. Tile much larger cubes into k-cubes,
record the truncated gaps once on the enlarged cube, and apply
the chain rule and subadditivity of conditional entropy. After
the large cube limit, the cost of the first record per site is
at most the gap entropy rate (the supremum over finite partitions).
Then let k tend to infinity. This also allows any fixed finite
truncation of the gap field in the output.

In particular one can output U with an overflow symbol whenever
\(m_i>R\), using the previous argument with the gap truncation
at \(2R+6\), since the next \(R+3\) gaps from a low site stay
below this cutoff. The remaining cost is at most
\(3\Pr_\xi(m_0>R)\) bits per site. Let R tend to infinity.
This proves \(h_\xi(U)\le h_\xi(a)\) and the stated transfer of
(2). A low-entropy part supported entirely at unbounded relative
height is not excluded by this transfer.

## 5. Short and long lags

In (1) the observations fit inside an ordinary logarithmic window.
For these lags there is also a direct lower bound on **average**
entropy per site. If a consecutive n-word has entropy
\(\ge cn-o(n)\) for \(n\asymp L\), use all translates of a
fixed box in (1) contained in the n-word. Every interior position
is covered exactly as many times as the volume of the box.
The boundary has \(o(n)\) sites, and adding singleton covers there
at bounded alphabet cost permits the entropy covering inequality.
Equivalently, expand the entropies of the translated boxes by their
chronological chain rules, conditioning each time on the whole
earlier part of the n-word for a lower bound. Thus every fixed
box in the limit has entropy per site at least c. For example on
a fourfold cycle of minimum s and odd period \(p=s^{\eta+o(1)}\),
a length \(\lceil\log_3(8s)\rceil\) gap word identifies the launch
by divisibility and the height bound. Height tags identify it with
the extra winding word of \(O(\log\log s)\) bits. The resulting
average lower bound is \(\eta\gamma\) for every growing lag
\(l=o(\log s)\), with no near-return assumption.

The geometric difference method of [RECOVERY](RECOVERY.md)
addresses a different range. Its columns may be separated by
much more than the length of an ordinary decoding window. Neither
of these entropy restrictions excludes all high trajectories.
