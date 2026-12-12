# A dimension bound for simultaneous digit and parity constraints

**Proposed written theorem.** A deterministic counting estimate holds
without a stationarity assumption on the source, and without a fresh
random bit at every step. Its input is a limit of local word statistics.
The proof uses a projection on binary residues with a direction supplied
by the odd counts. One application gives a second proof of
[NORMAL](NORMAL.md). The method also applies to several trajectories,
subject to a dimension hypothesis on the joint directions.

## 1. The two-code estimate

Use the binary code D and the shortcut parity code T of
[NORMAL §1](NORMAL.md). For each n take a nonempty set
\(A_n\subset\mathbb Z/2^n\mathbb Z\). Equip it with any probability
law, of entropy \(E_n\) in bits. For each member x read the first n
digits of x and the first n parities of
\(v_n+u_n x\), where \(u_n\) is any fixed odd binary integer and
\(v_n\) any fixed binary integer. Neither coefficient needs to
converge. Take their joint word W over an alphabet of size four.
Suppose that, at a uniform date in this word, the local laws converge
to a stationary process \(\pi\). This means convergence for each
fixed finite window, with arbitrary treatment of the boundary
dates. Use the ergodic decomposition
\(\pi=\int\pi_\omega\,dP(\omega)\), and the joint entropy rates
\(h_\omega\) of those components, in bits. Then
\[
         \boxed{\quad\limsup_{n\to\infty}\frac{E_n}n
                 \le \int(h_\omega-1)_+\,dP(\omega).\quad}          \tag{1}
\]
In particular under uniform sampling and an ergodic joint limit
the count is at most \(2^{n(h_\pi-1)_++o(n)}\). If only the two
marginal limits are specified, both ergodic of rates \(h_1,h_2\),
the exponent \((h_1+h_2-1)_+\) is valid. Indeed each component
of any joint limit has these same marginals almost surely.

For two **parity** codes, on x and \(v_n+u_nx\), (1) holds
provided their frequencies of ones are different on almost
every ergodic component of the joint limit. In particular the
marginal estimate applies to two ergodic marginal limits with
different means. Without a separation condition two copies
of the same parity code give a counterexample.

As an example, fix any ergodic positive-entropy law of rate h on
one of the two codes in the digit-parity result. If its local law
converges to the specified one on a uniform family of size
\(2^{hn+o(n)}\), then **the joint local law converges to the product
with an independent fair sequence**. In fact the empirical process
itself, for a uniform member, converges to this product in probability.
Every joint limiting component has entropy at most \(h+1\), and equality
in (1) requires this rate almost surely since \(h>0\). Equality at
the entropy rate forces a fair independent partner at all word
lengths, as at the end of NORMAL §4. This also makes the joint limit
ergodic, by weak mixing of the fair Bernoulli shift. A subsequential
law of random empirical processes is supported on stationary
processes with this barycenter, so must be a point mass.

For example the specified law may be Bernoulli of any fixed bias
strictly between zero and one. One may select **any** subfamily
of \(2^{nh+o(n)}\) members from the corresponding Hamming sphere
or parity-count sphere with this limiting bias. Its specified
code already has the required local limit: by subadditive blocking
any limit has entropy at least h, and only the Bernoulli law attains
this entropy at the given bias. Equivalently an empirical departure
from the stated product by any fixed tolerance in finitely many
tests costs an exponential factor in the sphere. On the digit side,
[Paper 301](https://rstation.ai/problems/collatz/papers/301/v1)
obtains the fair output estimates by a different method. Here the
count bound (1) also treats rarer sets and the reverse direction.

## 2. A stationary projection estimate

The following argument includes dimension \(k+1\), for any fixed
\(k\ge1\). For each index \(0\le i\le k\), choose D or T
once and for all. Let W be a stationary ergodic process of tuples of
the corresponding symbols, with entropy rate h. Write \(X_i\)
for the binary integer obtained by decoding the current forward
word on arm i. Length-L prefixes of W and the tuple
\(([X_i]_L)_{i=0}^k\) of residues modulo \(2^L\) determine one another.
Write \(\epsilon_i\) for the current symbol if the code is T,
and put \(\epsilon_i=0\) if it is D.

Adjoin stationary coordinates \(q=(q_1,\ldots,q_k)\in\mathbb Z_2^k\)
updating by
\[
                     q'_i=q_i+\epsilon_i-\epsilon_0 .              \tag{2}
\]
For fixed binary units \(u_i\), define
\[
        C_i=X_i-u_i3^{q_i}X_0,\qquad
        q_L=([q_i]_L)_{i=1}^k,\qquad C_L=([C_i]_L)_{i=1}^k .
\]
Use \(W_L\) for the current length-L word, with all arms.
Thus \(q_L,C_L\) in entropy expressions refer to whole vectors
truncated to precision L. If
\[
                            H(q_L)=kL-o(L),                       \tag{3}
\]
then
\[
 \boxed{\quad H(C_L\mid q_L)=L\min(h,k)+o(L),\qquad
          H(W_L\mid C_L,q_L)=L(h-k)_++o(L).\quad}                 \tag{4}
\]

The clock estimate from [NORMAL (7)](NORMAL.md) applies directly:
\(H(W_L\mid q_L)\ge Lh\), since q at every block start is known
to precision L from the initial value and all preceding blocks
by (2). Hence \(I(W_L;q_L)=o(L)\). For the true joint law J of
\((W_L,q_L)\), and the product law R of the W marginal and the
**uniform** k-tuple of residues, this gives
\[
                  D_{\rm KL}(J\|R)=kL-H(q_L)+I(W_L;q_L)=o(L).   \tag{5}
\]

For a fixed \(\eta>0\), retain only W words whose every prefix
of length \(j\le L\) has probability at most
\(2^{-hj+\eta L}\). The omitted probability tends to zero by the
Shannon–McMillan–Breiman theorem, using convergence on all sufficiently
long prefixes and then allowing the additive \(\eta L\) at shorter
ones. Write \(p_w\) for the original masses of the retained words.
For a fixed exponent vector q let
\[
                   M_q(c)=\sum_{w:C_L(w,q)=c}p_w .
\]
Here and below the sum includes only retained words. The map
\(C_L(w,q)\) is defined on residue data by (4) of NORMAL.

Take two different retained words w and z with common prefix of
length exactly j. For equal projections one needs, in every arm,
\[
       \Delta X_i\equiv u_i 3^{q_i}\Delta X_0\pmod{2^L}.
\]
If this holds, all differences have valuation j, as one of them
does by the prefix bijections. For each i the congruence therefore
determines the power of three through \(L-j\) bits. By the order
formula its probability under uniform exponents is at most
\(4\cdot2^{-(L-j)}\), allowing also the last two bits by the
trivial bound. The k tests are independent under those exponents.
The total weight of pairs with a common j-prefix is at most
\(2^{-hj+\eta L}\) since \(\sum_w p_w\le1\). Include the
identical pairs separately to get
\[
 \mathbb E_{q\ {\rm uniform}}\sum_c M_q(c)^2
  \le 2^{-hL+\eta L}
       +4^k\sum_{j<L}2^{-hj+\eta L-k(L-j)}
  \le (1+4^k L)2^{-L\min(h,k)+\eta L}.                           \tag{6}
\]

Call a cell \((q,c)\) heavy if
\(M_q(c)>2^{-L\min(h,k)+2\eta L}\). By (6) the R-probability
of a retained word in a heavy cell is exponentially small. Hence
the J-probability tends to zero by (5), using
\(D_{\rm KL}(J\|R)\ge J(E)\log_2(1/R(E))-1\).
Also the likelihood of J relative to R exceeds \(2^{\eta L}\)
with J-probability tending to zero, again by (5) and the elementary
bound on the mean negative part of log likelihood.
The W marginal is the same, so we may discard the nonretained
words as well. On what remains, of J-mass \(1-o(1)\), each
\((q,c)\) has mass at most
\[
                      2^{-kL-L\min(h,k)+3\eta L} .
\]
Conditioning on this good event proves the required lower bound
on \(H(C_L,q_L)\), first as \(L\to\infty\), then as
\(\eta\to0\). The upper bounds
\(H(C_L\mid q_L)\le\min(kL,H(W_L))\) are immediate.
Since \(C_L\) is determined by \((W_L,q_L)\), the other assertion
in (4) follows.

## 3. When the direction is full for a pair

Let \(k=1\) in (2). If
\(d=\mathbb E(\epsilon_1-\epsilon_0)\ne0\)
then (3) follows. For details suppose \(d>0\), negating the
exponent for the other sign. For any large m, stationarity gives
\[
     \Pr([q]_L=r)=
          \frac1m\mathbb E\#\{0\le j<m:[q(j)]_L=r\}.
\]
A walk with steps in \(\{-1,0,1\}\) can return to one residue
many times. To bound the entropy at **full rate**, use a
uniformity property on high-probability subsets. Fix a positive
\(\delta\) and choose R so large that with probability at least
\(1-\delta\), every displacement from the current position
after \(s\ge R\) steps is at least \(ds/2\), by ergodicity
of W. Call such starting times good. Along any interval of
\(2^L\) dates, good visits to a fixed residue number at most R:
two separated by \(s\in[R,2^L)\) would have a positive ordinary
displacement smaller than \(2^L\). Integrating over that interval
by stationarity bounds each residue's mass on the good event by
\(R2^{-L}\). Conditioning on this event gives
\(\liminf H(q_L)/L\ge1-\delta\), as required.

## 4. From finite families to (1)

More generally take any fixed k and use arms on
\(x, v_{1,n}+u_{1,n}x,\ldots,v_{k,n}+u_{k,n}x\), with
one of the two codes chosen separately on each arm. Reading the
first n symbols in all codes, let \(X_i(t)\) denote the actual
current point on arm i at date t, using any binary lift of x.
The initial exponent differences are zero and (2) defines all
later q. The current intercepts
\[
                C_i(t)=X_i(t)-u_{i,n}3^{q_i(t)}X_0(t)
\]
are determined exactly by the first t tuple symbols:
those symbols determine x modulo \(2^t\), and changing its lift
by \(2^t z\) cancels in the difference by (1) of NORMAL.
This is also true for negative exponent differences since 3
is a binary unit. At time zero the intercepts are the specified
offsets.

Pass to a subsequence with a convergent tuple of slopes and a
stationary limit of the empirical processes of
\((W(t),C(t),q(t))\), as in NORMAL. Here average over the random
start and a uniform initial date in \([0,n)\). The symbols at
later dates are read from the chosen lifts, and use fixed padding
at negative dates. Continuity gives the intercept formula in the
stationary limit with the limiting slopes u. Set
\[
     \mathcal G=\sigma(W(j):j<0;\ C(j),q(j):j\le0).
\]
In this law,
\[
                \limsup E_n/n\le H(W(0)\mid\mathcal G) .          \tag{7}
\]
Take the subsequence realizing the limsup when needed.
Indeed the first n tuple symbols encode the starting residue
bijectively on their image. Their entropy is the sum of the
conditional entropies given all earlier tuple symbols. Adding
the states through the present changes none of these terms.
For every fixed finite past and binary precision, discard all
other conditioning, then use concavity to average over dates.
The resulting bound passes to the limit by finite-alphabet
continuity. Send history and precision to infinity.

In the limit, the state at the next date is determined by the
present state and tuple. This follows also by substituting the
two affine branch formulas in the intercept: after canceling
the slopes the new intercept satisfies, with \(a_i=\epsilon_i\)
for T and \(a_i\) the negative of the observed digit for D,
\[
      2C'_i=3^{\epsilon_i}C_i+a_i-u_i3^{q'_i}a_0 .
\]
Consequently adjoining the next symbol to \(\mathcal G\)
gives exactly the shifted history field. Stationarity and the
chain rule give
\[
              LH(W(0)\mid\mathcal G)
                   =H(W_L\mid\mathcal G)
                   \le H(W_L\mid C_L,q_L).                        \tag{8}
\]
These identities apply also on each ergodic component. The
component itself is measurable in the history field by backward
empirical frequencies of a countable cylinder basis. Hence one
may compute the conditional entropy on the left by integrating
the component conditional entropies.

For k arms beyond the base, if (3) holds on almost every
ergodic component, (4), (7) and (8) give
\[
            \limsup E_n/n\le\int (h_\omega-k)_+\,dP(\omega) .
\]
Here the rates are those of the tuple symbol process on the
components. The projection of an ergodic component to the tuple
symbols is ergodic, so their distribution is the ergodic
decomposition of the symbol marginal. For a pair, §3 applies
whenever the mean difference is nonzero. In the digit-parity
case the only missed components have an all-zero parity word.
On such a component the digit word is determined by the present
intercept and slope, by (5) of NORMAL with Y zero, and the
conditional entropy in (8) is zero. This proves (1).

The reasoning is related to the stationary line problem of
[PR231, KAKEYA](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/KAKEYA.md).
That argument obtains full direction entropy for specific
multiple-arm processes with an independent fair input.
The arbitrary multiarm case here retains (3) as an assumption.
No such assumption is needed for (1).

## 5. Limits of the application

If the input itself is sampled from an ergodic law as in NORMAL,
its entropy conditional on the stationary history is h per date,
by §2 of that note. Use this in place of (7). The same equality
argument from §1 gives the joint almost sure conclusion there.

For an ordinary fixed integer the tail of b consists entirely
of zeros. Its paired word has local entropy at most one,
consistent with (1) for a singleton. This bound does not assert
a positive pressure or exclude such a start with a bad future.
