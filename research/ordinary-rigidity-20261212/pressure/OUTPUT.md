# Integrability after a nonzero carry

**Proposed written theorem.** In the obstruction of
[CAUSAL](../noether/CAUSAL.md), put \(P=2^t\), and write
\[
 3^{r_i}x_{i+1}=P x_i+e_i,\quad
 |x_i|\le1/2,\quad e_i\in\mathbb Z,\qquad
 \ell_i=\log_2(1/|x_i|).
\]
Normalize the invariant measure by \(\nu(e_0\ne0)=1\). Then
\[
               \int_{\{e_0\ne0\}}\log_2(2+\ell_1)\,d\nu<\infty.    \tag{1}
\]
This concerns the **output**, not the input. In particular we do
not assume a bound for the logarithm of the gap between carries.

The proof uses no positive drift. It suffices to have nonzero states,
nonzero carries recurrent in both directions, the finite nonzero
carry mass, and [CAUSAL (1)](../noether/CAUSAL.md). In that estimate
the prior at step i is the prescribed law on the two consecutive
counts \(D_i-1,D_i\), with both probabilities uniformly bounded
below. Let \(\mathcal F_i\) be the history consisting of the entire D,
counts before i and phases through i. Write \(K_i\) for the relative
entropy of the count at this history against its prior. We use bits.
Constants can depend on the fixed t and the priors.

The main idea is that an exceptionally small output gives advance
notice of the **sum of future counts**, given a short auxiliary
message. A known total costs a constant amount of relative entropy
on each of many scales. We have to account for overlapping intervals
and the infinite measure of potential starting sites.

## 1. Locations where a prediction is possible

For a large dyadic integer g call s eligible if
\[
         |P^g x_s-C|\le 2^{-g^9}
 \quad\text{for some integer } C\not\equiv0\pmod P .               \tag{2}
\]
Then \(\nu(s\text{ eligible})\ll1\), uniformly in g.

To prove this, divide the path into runs beginning just after a
nonzero carry and ending at the input of the next nonzero carry,
inclusive. On a run the state follows the zero-carry rule up to
this last input. Two eligible sites at distance \(1\le b\le g^7\)
in a run would have
\[
            P^b C=3^q C',\qquad q=\sum_{s\le i<s+b}r_i :
\]
the discrepancy has absolute value at most
\((P^b+3^{tb})2^{-g^9}<1\). This contradicts (2) at the later site.

Start from any nonzero state, with arbitrary D, and use the
independent prior counts and zero carries until
\(S_i=\log_2|x_i|\) first reaches or exceeds 0. Under this prior
the number J of eligible sites before crossing has a uniformly
bounded exponential moment, for a sufficiently small positive
exponent. Here is the argument. Eligibility requires
\(-h\le S_i<0\), \(h=tg+2\). Partition time into consecutive
chunks of length \(k=\lceil h^4\rceil\). At most one eligible
site occurs per chunk. The first chunk costs at most one.
For each later chunk condition on survival and the history at
the start of the preceding chunk. Use the binomial shift of
[OCCUPATION §1](../noether/OCCUPATION.md) in that preceding chunk.
Indeed, leave all other counts, including those in the current
chunk, unchanged. Among the most frequent D class of size
\(m\ge k/t\), decrease the total number of upper choices by
\(\lceil h/\log_2 3\rceil\). On totals within \(m/h\) of their
mean this is an injective change with bounded probability ratio.
The event of a visit to the band in the current chunk is tested
using just this total and the unchanged variables, dropping
intermediate survival constraints. The change forces a crossing
in the pair of chunks. This costs a bounded sum over chunks
since each first crossing is counted at most twice.
The exceptional totals have conditional probability
\(O(\exp(-c k/h^2))\). For the original visit to be possible the
starting state of the preceding chunk must be in
\([-C_t k,0)\). Summing the exceptional probability thus costs
\(O(\exp(-c k/h^2)(1+C_t k)^4)\) by OCCUPATION (1). This proves a
uniform first moment for J. Restart just after a visit, using the
same estimate for any remaining environment and starting state.
Equivalently, iterating this first moment on ordered tuples of
distinct visits bounds \(\mathbb E\binom Jl\le C^l\). This proves
the asserted exponential moment.

Extend the counts after the actual run by independent prior samples.
As in OCCUPATION §2, the divergence through any finite horizon
is at most the conditional expected sum of \(K_i\) over the run.
The actual number of eligible sites in the run up to that horizon
is bounded by the corresponding J of the extended counts.
The entropy inequality using the exponential moment, followed by
monotone convergence, bounds its integral over run starts by
\(C(1+\int K_0\,d\nu)\). Here the starts have mass one and the
runs partition the tower. Translating the counted sites to the
origin proves the desired uniform bound on (2).

## 2. What to predict

Call T a target of size g if
\[
    e_{T-1}\ne0,\qquad g^{10}\le\ell_T<(2g)^{10}.                  \tag{3}
\]
Use only dyadic \(g\ge g_0\), with \(g_0\) a sufficiently large
constant. Two different targets at distance b satisfy
\[
                       b\ge c_t\min(g,g')^{10}.                   \tag{4}
\]
Indeed \(3^q x_{T+b}-P^b x_T\) is an integer with valuation
at two strictly less than t, since the final carry is nonzero
of magnitude below P and its coefficient is odd. The magnitude
bound follows from \(P/2+3^t 2^{-g_0^{10}}<P\).
For b smaller than the indicated bound both endpoint terms have
magnitude below \(1/3\), which is impossible.

Set \(s=T-g\) and \(q_j=\sum_{s\le i<j}r_i\). Iteration gives
\[
        P^g x_s=-\sum_{s\le j<T}P^{T-1-j}3^{q_j} e_j
                         +3^{q_T}x_T.
\]
Hence s is eligible for g, and the integer sum with the minus
sign equals C. Let \(k=\lceil 4\log_2 g\rceil+4\), increasing
\(g_0\) so \(k<g\). Given the nonzero carries in the last k
positions, their locations and the corresponding values of
\(q_T-q_j\), we can recover \(q_T\) from C. Indeed
\[
           C\equiv-3^{q_T}\sum_{T-k\le j<T}
                  P^{T-1-j}3^{-(q_T-q_j)}e_j\pmod {P^k}.
\]
The factor after \(3^{q_T}\) has valuation strictly less than t.
Two different totals would require \(3^a-1\) divisible by
\(2^{t(k-1)}\) for some \(1\le a\le tg\), whereas
\(v_2(3^a-1)\le 2+\log_2 a\) by factoring successive differences
of squares. We may enlarge \(g_0\) throughout for the fixed t.

Let \(b_T=\#\{T-k\le j<T:e_j\ne0\}\).
For each \(\epsilon>0\) these suffix data have a prefix code
of length at most
\[
                    \epsilon\log_2 g+C_\epsilon(1+b_T).          \tag{5}
\]
For example mark the positions with a sparse binary indicator
word costed at a sufficiently small fixed Bernoulli parameter.
Record the nonzero values in a fixed alphabet. Record the
nondecreasing list of reverse partial counts, read from right
to left, as a subset of an interval of length \(tk+b_T+1\)
by adding successive indices. Use the same sparse code. This
proves (5), allowing a bounded overhead for integer code lengths.


## 3. Two packing estimates

Take any finite family of targets. Write
\(L_T=\log_2 g_T\) for their size parameter in bits and
\(S=\sum_T L_T\). The estimates below are deterministic.

First, for any fixed \(\delta>0\),
\[
        \sum_T b_T\le\delta S+C_\delta\,\#\{\text{nonzero carries
                               in the union of the suffixes}\}.     \tag{6}
\]
It suffices to consider the dense suffixes \(b_T>\delta L_T\).
Select disjoint ones greedily in decreasing length. Charge a
discarded suffix to the first selected one it meets. If the
latter has length B, all endpoints charged there lie in an
interval of length \(3B\), and each length is at most B.
For sizes \(g\le (4B/c_t)^{1/10}\), the sum of lengths there is
at most
\[
       C\sum_{g\text{ dyadic in range}}
                (1+B/g^{10})\log_2 g\ll B .
\]
All larger sizes together contain at most one endpoint by (4).
Thus the total dense suffix length is bounded by a constant
times the sum of the selected lengths. Disjointness and density
give (6).

Second, at each target T take the dyadic suffix lengths
\(1\le M\le g_T\), corresponding to \([T-M,T)\).
There are masks deleting some of these lengths, with total
deletions
\[
                     D\ll\sum_T (1+\log_2(1+L_T)),                \tag{7}
\]
so that for every date u
\[
         \sum_{T,M\ {\rm retained}:\ T-M\le u<T}
                        ((T-u)/M)^{1/2}\ll 1 .                   \tag{8}
\]
To construct the masks, for each earlier endpoint \(T'<T\)
at distance \(a=T-T'\le g_T\), delete all M at T with
\[
                   a\le M\le 4a(1+L_{T'})^6 .
\]
Necessarily \(g_{T'}<g_T\) and \(a\ge c_t g_{T'}^{10}\)
by (4). For fixed T group distances into dyadic shells
\([b,2b)\). In each shell the deletion count is bounded by C
times the maximum of \(w_{T'}=1+\log_2(1+L_{T'})\) in the shell.

For clarity, fix a weight threshold z. A shell with maximum
at least z has both T and a witness in the set
\(E_z=\{V:w_V\ge z\}\). Also \(g_T\ge b\).
The number of these endpoint-shell pairs is \(O(|E_z|)\).
One can use the branching cell argument of
[CARRIES §3](../iris/CARRIES.md). Translate a common nested
dyadic grid uniformly modulo a largest width at least 16 times
all tested b. With probability at least \(7/8\) the witness
and T are in one cell of side \(16b\); their smallest common
cell then has width between b and \(16b\) and both children
contain points of \(E_z\). There are at most \(|E_z|-1\) such
branching cells for a nonempty set. Each accounts for a bounded
number of b, and a bounded number of T per b by (4) and
\(g_T\ge b\). Take expectations and integrate in z to obtain (7).

At a fixed u list in increasing order all T whose original
interval \([T-g_T,T)\) contains u. The sizes strictly increase
by (4). The first endpoint costs a bounded geometric sum in (8).
For each later T take \(T'\) immediately preceding it on this list.
Then \(a=T-T'\le T-u\le a+g_{T'}\le 2a\). By the deletion rule,
the geometric sum for T is \(O((1+L_{T'})^{-3})\). The integers
\(L_{T'}\) are distinct, proving (8).

## 4. A predictable total has a cost at each suffix scale

Restrict for now to times \(0\le i<n\) and targets with
\(0\le T-g_T<T\le n\). With the initial history given, supply
auxiliary messages as follows, **before** sampling the count at
each s. At each eligible pair \((s,g)\) with \(s+g\le n\)
announce whether it starts one of these targets. If yes, also
supply the suffix data of §2 and the deletion mask of §3 for
that target. The messages are allowed to depend on the future.
Their total conditional entropy, each given the true history and
all earlier messages, integrated against \(\nu\), is at most
\[
                       \epsilon\int S\,d\nu+C_\epsilon n          \tag{9}
\]
for every fixed \(\epsilon>0\). Here S is the sum over just the
indicated targets.

Indeed score a yes/no decision by a Bernoulli law with yes
probability \(g^{-\lambda}\), for any small \(\lambda>0\).
The yes cost is \(\lambda L_T\), while all no costs together
integrate to \(O_\lambda(n)\) by (2) and its mass bound summed
against \(g^{-\lambda}\) over dyadic g. The suffix data use
(5) and then (6), with the coefficient in (5) chosen small
first and \(\delta\) in (6) sufficiently small afterwards.
There are at most as many targets as nonzero carries in the
block, of integral n. Score the deletion mask by another small
fixed Bernoulli parameter, giving an arbitrarily small multiple
of S plus \(O(1)\) per target and a fixed multiple of D. Use
(7) and \(1+\log(1+L)\le\lambda' L+C_{\lambda'}\) for any
\(\lambda'>0\). This proves (9). The silence at ineligible
pairs is history-measurable and costs nothing.

Let \(\mathcal H_i\) be \(\mathcal F_i\) enlarged by all messages
through i. Write \(\mu_i\) for the prior count mean and
\[
      a_i=\mathbb E(r_i\mid\mathcal H_i)-\mu_i,\qquad
      b_i'=r_i-\mathbb E(r_i\mid\mathcal H_i).
\]
The \(b_i'\) are martingale differences. The entropy chain rule
and the binary relative entropy bound give
\[
 \int\sum_{i<n}a_i^2\,d\nu
    \ll n\int K_0\,d\nu+\epsilon\int S\,d\nu+C_\epsilon n.           \tag{10}
\]
In detail, the increase of the integrated count divergences due
to messages is the sum of the conditional informations about
\(r_i\) in the messages so far given \(\mathcal F_i\). This sum
is bounded by the message entropy in (9): charge the conditional
entropy of each new message when given, and subtract the decrease
of the outstanding entropy when \(r_i\), then \(x_{i+1}\), are
observed. The outstanding entropy is nonnegative. All identities
can first be used on the normalized restriction to
\(|x_0|\ge1/H\) of finite mass, which belongs to the initial
history. Alternatively one can use an increasing finite-mass
exhaustion from the past nonzero carries. Multiply back by that
mass and use monotone convergence. In particular no bound on the
total mass of the histories with a zero block enters (10).

For each retained suffix \([T-M,T)\), the retention event and
the total \(\sum_{T-M\le i<T}r_i\) are known at its start, by
§2 and the messages. Denote that event by E for this fixed
choice of T, g and M. Conditional on the enlarged history at
\(T-M\), on E we have
\[
 \begin{split}
  \mathbb E\sum_{T-M\le i<T}\operatorname{Var}(r_i\mid\mathcal H_i)
   &=\mathbb E\left(\sum_{T-M\le i<T} b_i'\right)^2\\
   &=\operatorname{Var}\left(\sum_{T-M\le i<T}a_i\right)\\
   &\le C M\,\mathbb E\sum_{T-M\le i<T}
                     ((T-i)/M)^{1/2}a_i^2 .                      \tag{11}
 \end{split}
\]
In this display outer expectations and the variance of the sum
use that same starting history. For the last line use weighted
Cauchy–Schwarz and \(\sum_{d=1}^M(M/d)^{1/2}\le2M\).
Since the prior probabilities are uniformly interior, pointwise
\(\operatorname{Var}(r_i\mid\mathcal H_i)\ge c-C a_i^2\).
The unweighted sum of the errors \(a_i^2\) is also at most
M times the weighted sum. Inserting this in (11) shows that
the expected weighted sum on the right is bounded below by a
positive constant on E.

Multiply by the event indicator, integrate and sum. Estimate
(8) gives
\[
                \int(S-D)\,d\nu\le C\int\sum_{i<n}a_i^2\,d\nu .
\]
With (7) we have \(\int D\le\tfrac14\int S+C n\).
Now choose the coefficient in (9) sufficiently small compared
with the fixed constants of (10)–(11). Absorb this term to
obtain \(\int S\,d\nu\ll n\).

By invariance this says
\[
   \sum_{g\le n,\ g\ {\rm tested}}(n-g+1)\log_2 g\,
              \nu(e_{-1}\ne0,\ g^{10}\le\ell_0<(2g)^{10})\ll n .
\]
Divide by n and let n grow. The untested bounded range costs
a constant since the carry mass is one. This proves (1).

