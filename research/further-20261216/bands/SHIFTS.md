# Independence on the trit grid for fixed additive translations of one slope

**Proposed written theorem with research inputs.** This extends [Affine](AFFINE.md) to distinct fixed affine arguments that may have the same slope. We obtain the full independent integer law in **mean over depths**. The proof uses [Triangles](TRIANGLES.md), including its assumption on the rational Subspace Theorem, and the four inputs of Affine. Below we give the extra arguments needed in the reduction. A positive ordinary trajectory remains outside the probabilistic quantifiers of the theorem.

## 1. The theorem

For \(m\ge1\) and a trit residue z modulo \(3^m\), let \([z]_m\) be the unique odd representative in \((0,2\cdot3^m)\). As in [Scale](SCALE.md) use the odd-to-odd map S on positive odd rationals of trit-power denominator, and put
\[
                   U_m(z)=S^m([z]_m/3^m).
\]
Write \(\pi_*\) for the limiting distribution of \(U_m\) on trit units in [Law (2)][law] and [Affine §1](AFFINE.md).

Take any fixed list of **distinct pairs** \((a_i,b_i)\) of rationals, with \(v_2(a_i)=v_3(a_i)=0\) and \(b_i\) integral at three. For each m take integer exponents \(|d_i|\le C\sqrt m\). Draw u uniformly in a prescribed class modulo three where all \(a_i u+b_i\) are units. Set
\[
                       z_i=2^{d_i}(a_i u+b_i).
\]
The class may depend on m, and denominators are inverted on the trit grid. If such a class exists, then
\[
 \boxed{\quad
 \lim_{N\to\infty}\frac1N\sum_{N\le m<2N}
       \sup_{d_i,\ {\rm allowed\ class}}
    d_{\rm TV}\big(\mathcal L((U_m(z_i))_{i=1}^k),\pi_*^{\otimes k}\big)=0.
 \quad}                                                          \tag{1}
\]
In particular this treats \(U_m(u)\) and \(U_m(u+2)\) where both arguments are units. It leaves open an estimate at every sufficiently large m. There is no uniform claim over the fixed offsets. For instance, an offset divisible by a high power of two can preserve a long initial segment of the binary path.

The proof uses two ideas from [PR 244, Frequencies][freq] and [Diagonal frequencies][diag]. A long interval of matching paths at equal counts forces a small frequency at ratio \(3/4\). Also the number of departures of the signed count gap from zero can be read through its expected terminal absolute value. The new step is a lower bound of order \(\sqrt T\) for those departures from a tie on almost all blocks of length T. It uses the interval measures of [Triangles](TRIANGLES.md) twice, at lengths T and \(\sqrt T\).

## 2. The arithmetic test

Throughout the proof let \(N\le m<2N\), and write
\[
             M=3N,\qquad \gamma=\log_2 3,\qquad s=\gamma/2,\quad w=1-s.
\]
For each nonzero fixed integer p choose an integer D in \([2^{10N},2^{10N+1})\) satisfying
\[
                        3^M D\equiv-p\pmod{2^{10N}}.
\]
Use (1) of [Triangles](TRIANGLES.md) for this D. Include all distinct records
\[
 \xi=2^a3^{-J}\operatorname{nearest}(D3^J/2^a),
              \qquad 1\le a\le 5N,\quad 0\le J\le M
\]
with \(\xi\ne0,D\) and \(L_\xi>0\), and call the uncovered set at y again \(E_y\). All a used to test frequencies will be \(\gg N\), so zero and D are impossible for these records. Indeed \(D\ge2^{10N}\) and \(v_2(D)=v_2(p)\) for large N.

If \(x\in E_y\) with \(1\le a-x\le3\) and
\[
                         y=\gamma(J-a/2)+4,
\]
then
\[
                 \|D3^J/2^a\|\ge 2^{-12},                        \tag{2}
\]
where \(\|\cdot\|\) is distance to the nearest integer. Otherwise the associated record has
\(R\ge a,\ B\le\gamma J,\ C\le a-\gamma J-9\).
It follows that \(R>x,\ B<s x+y,\ C<w x-y\), so its triangle covers the point. The small positive shift of y in the test avoids an issue at the left faces.

Here is why a long interval always has a starting point for the measure construction. Fix any \(\Delta>0\) and any \(\epsilon>0\). At
\[
         y=\gamma(M-m)+O(1),\qquad 0\le x\le (2-\epsilon)m
\]
no one triangle covers an interval of length \(\Delta N\) for large N, uniformly in m. If x and \(x+\Delta N\) were covered, let \(u=3^M(D-\xi)\). This is a nonzero integer, since
\(B\le \gamma(M-m+x/2)+O(1)<\gamma M\). We have
\[
 \begin{split}
    \log_2|u| &\le\gamma m+w x+O(1),\\
     \gamma v_3(u)&\ge\gamma(m-x/2)-O(1),\\
                  v_2(u+p)&\ge x+\Delta N .
 \end{split}                                                      \tag{3}
\]
The last inequality uses \(R\ge x+\Delta N\) and the choice of D. Apply the rational Subspace Theorem in the form of [Triangles §2](TRIANGLES.md) to \((p,u)\), with coordinate forms at infinity and at three, and \(X,X+Y\) at two. After removing a common divisor the product is at most \(O_p(2^{-\Delta N})\), while the log-height is \(O(N)\). A relation of bounded height is impossible by fixed p and \(v_3(u)\gg_\epsilon N\). This proves the assertion. Since the sections are disjoint open intervals, every interval of the indicated length contains a point of \(E_y\).

For \(0\le J<M,\ 1\le a\le5N\) the real number \(D3^J/2^a\) differs by \(-p/(2^a3^{M-J})\) from
\[
                  \frac{2^{-a}p\bmod 3^{M-J}}{3^{M-J}}
                                \pmod1.                          \tag{4}
\]
This follows by dividing the defining congruence for D. It turns (2) into an obstruction for a small rational difference with specified trits.

## 3. The reduction and its two copies

We give the setting of a single use of [Affine (4)](AFFINE.md) after any fixed number of earlier independent-clock reductions. The current depth n is obtained from m by repeatedly replacing a depth r by \(r-\lfloor r/10\rfloor\), a fixed number of times. Thus \(n=\theta m+O(1)\) for a fixed \(0<\theta\le1\). After removing the common mean clock by changing the uniform variable, the arguments have the form
\[
          z_i=2^{e_i}\big(a_i u+2^{-2(m-n)}b_i\big),\qquad
                               |e_i|\le C_1\sqrt m .              \tag{5}
\]
The constant \(C_1\) can be taken arbitrarily large and fixed. In the iterations the discarded tails of the exponents tend to zero as it increases, by the variance of the independent gap sums.

Put \(h=\lfloor n/10\rfloor,\ j=n-h,\ \ell=\min_i e_i\). Replace u by \(2^{-\ell}u\), permuting its prescribed class. Thus
\[
            z_i=2^{e_i-\ell}\big(a_i u+2^{\ell-2(m-n)}b_i\big).
\]
Use \([z_i]_n/3^n\) as the initial real state of arm i. As in [Affine §§2–3](AFFINE.md), take a second copy over the same low j trits by adding \(2\cdot 3^j t'\) to u, where \(t'\) is uniform modulo \(3^h\) independent of u.

We recall the common binary experiment. Conditional on \(t'\), one partitions the first u into intervals and arithmetic progressions fixing all wrapping constants and making the varying input an integer X of step one. The stride in u is six times a common odd denominator for the \(a_i\). The number of pieces is \(\exp(O(\sqrt m))\), since the translated terms may first be represented modulo \(3^n\). At date \(s_i=e_i-\ell+1\) the initial \(s_i\) parity bits are fixed on the piece. Each subsequent state on the common tape has a binary unit as coefficient of the unread X digits. Running synchronously from these dates, call the elapsed time t and the count on arm i through raw date \(s_i+t\) the total count \(q_i(t)\). At each step its parity is a predictable permutation of one common fresh fair bit. The ideal tape with X binary Haar is valid through \(3h+O(\sqrt m)\) synchronous steps at exponentially small total variation cost **averaged over pieces**, by counting complete periods as in Affine. For each arm its raw parity bits have the fair marginal after the first forced one up to the same type of error, averaged over the experiment. In particular the total counts are within \(O_{\Pr}(\sqrt N)\) of their half-date values throughout the comparison. Also the real states are bounded by \(N^7\) outside probability \(o(1)\), by [Affine §2](AFFINE.md). We only use this last bound at equal counts with equal base slope, when the difference of states is a finite-bit event.

For a pair of arms with \(a_i=a_l\) let \(g=q_i-q_l\). When the counts both equal q the difference z of their states is independent of the unread variable. For a pair in the **same copy** we have
\[
       3^{n-q}z\in\mathbb Z,\qquad
        2^{a(t)}3^{n-q}z\equiv b_i-b_l\pmod {3^{n-q}},\qquad
                           a(t)=t+1+2(m-n)-\ell .                \tag{6}
\]
We use times when \(q<n\), as throughout this experiment. Indeed, at equal counts the coefficients of X cancel. In the affine formula the numerator of the initial state, divided by \(2^{t+s_i}\), determines the new numerator modulo \(3^{n-q}\). The numerator is an integer since the denominator-cleared difference is integral at two. Substitution of the displayed arguments gives (6), using trit inverses for powers of two. This argument applies on the ideal tape as well. The affine pieces extend to all integer X, with signed states allowed. At a tie the difference is independent of the lift of the finite input bits. If \(b_i-b_l=p/d\) with \(d>0,\ (d,3)=1\), then p is nonzero for such a pair, and (4) applies to \(d z\).

For a pair in **opposite copies** the same numerator residue contains an additional \(2\cdot3^j a_i t'\) times a known trit unit. For fixed date t and q, it is uniform among lifts of a fixed residue modulo \(3^j\), provided \(q<h\). In the early range \(t\le 2h-\lceil h^{4/5}\rceil\) the counts are at most \(h-h^{4/5}/4\) with high probability. The counting argument of [Affine §4](AFFINE.md) thus applies unchanged. More explicitly, among integer numerators in the progression of step \(3^j\) and absolute value at most \(2N^7 3^{n-q}\), those divisible by \(2^R\) lie in one progression of step \(2^R3^j\). The fraction of \(t'\) allowing any of them is at most \(4N^7 2^{-R}+3^{-(h-q)}\). Sum over fixed dates and q with \(R=\lceil20\log_2 N\rceil\). Conditioning on the actual counts is unnecessary. This proves the negligible tie occupation there just as for identical indices in opposite copies.

It remains to treat equal base slopes within a single copy. We do this in §§4–7.

## 4. Departures from a tie

Work with the ideal common tape. At positive absolute gap k the higher-count state has the form \(3^k\) times the lower plus a binary-integral rational offset c. Each parity mismatch moves the signed count gap by a fresh symmetric sign. The event of mismatch is known before the bit is drawn. The positive-gap proof of [Pair (2)][pair] gives
\[
               \Pr(\text{no tie for }t\text{ steps})\ll k/\sqrt{1+t}.
                                                                     \tag{7}
\]
That part allows any binary-integral offset. Indeed the mean waiting time for a mismatch at k is at most \(2+v_2(3^k-1)\), using the parity bijection. The fair walk stopped at zero or a barrier B has at most \(2\min(k,l)\) expected visits to level l from k, so its expected elapsed time is \(O(kB)\). Use \(B=\lceil\sqrt{1+t}\rceil\) and the upper exit probability \(k/B\). We also use the same conditional drift calculation as [Pair (3)][pair],
\[
 \mathbb E(J_{\rm next}\mid\text{past})\le\chi J+1,\qquad
       J=(|c|/3^k)^{1/2},\qquad
       \chi=(1+\sqrt3)/(2\sqrt2)<1.                               \tag{8}
\]
It holds for real absolute values of these rational offsets, including after orientation changes. It follows from the two affine updates and the fair lower parity.

Start at a tie at time u in the experiment, possibly conditionally on an earlier history. For \(r\ge u\) let
\[
                a_r^*=\Pr(g(r)=0,\ g(r+1)\ne0).
\]
Then
\[
  \mathbb E|g(v)|=\sum_{u\le r<v}a_r^*,\qquad
  \Pr(g(v)\ne0)\ll\sum_{u\le r<v}\frac{a_r^*}{\sqrt{v-r}}.         \tag{9}
\]
For the first identity observe that the absolute gap is a martingale off zero and increases in conditional mean at zero by the departure probability. For the second, use (7) from gap one at the last departure. Starting at any gap, the sum of departure probabilities over T steps is at most \(\sqrt T\), since it equals the increase in expected absolute gap and the signed gap is a martingale with variance of its increments at most one.

## 5. The shorter interval estimate

Fix \(2/3<\alpha<1\). Let \(H\asymp\sqrt N\). Implicit constants in this section may depend on all the fixed comparison constants. Suppose at a date v we have a tie, total count \(q_v\), with its real offset bounded by a fixed power of N. Set
\[
        y_v=\gamma(M-n+q_v-a(v)/2)+4.
\]
Suppose there is a probability measure on \(E_{y_v}\), supported in
\[
                a(v)+[cH,C_2 H]\qquad(c>0)
\]
and bounded on each interval I by \(C_3((1+|I|)/H)^\alpha\). Use the corresponding p in §2, and suppose \(a(v)\gg N\), \(a(v)+C_2 H+5\le5N\), \(q_v+C_2H+5<n\). Starting at this tie, the sum of departure probabilities during the next \(\lceil C_2H\rceil+5\) dates is at least
\[
                             c_4 H^{\alpha/2}.                    \tag{10}
\]

Push the measure to dates \(v+2l\) by taking the first such date with \(a(v)+2l\ge x+1\) for each support point x. The same power bound holds up to an absolute factor. By (2), every such date satisfies
\[
       \left\|D3^{M-n+q_v+l}/2^{a(v)+2l}\right\|\ge 2^{-12}.       \tag{11}
\]
Call a step active when it starts at nonzero gap or departs from zero. We claim that for each of these dates there is probability bounded below of some active step in the preceding \(b=\lceil C_5\sqrt H\rceil\) dates, with \(C_5\) large and fixed.

Let r count the odd departures on the first arm since v, at date \(v+2l\). With probability bounded below, \(0\le l-r\le C_6\sqrt H\), by the fair binomial law and \(l\asymp H\). Outside an additional event of probability \(o(1)\), the preceding b steps have at most \(0.55 b\) odd departures on that arm, and the normalized offset of (8) at the start of these steps is at most a fixed power of N. This uses the binomial tail and (8) iterated from v. If all those b steps were inactive, the gap would stay zero and the parities would agree. The real difference z at the final date would be bounded by
\[
               |z|\le N^{C_7}(3^{0.55}/2)^b
\]
by multiplication along the equal bits. At this tie (6) gives
\[
 3^{n-q_v-l}\big(3^{l-r} d z\big)\equiv
                 2^{-a(v)-2l}p\pmod{3^{n-q_v-l}},
\]
with the left side integral. By (4), the distance in (11) would be at most \(3^{C_6\sqrt H}d |z|+O_p(2^{-a(v)})\), a contradiction for sufficiently large \(C_5\). This proves the claim.

Let \(a_r^*\) now denote conditional departures starting at v. For a tested terminal date t, the probability just bounded below is at most
\[
         C\sum_{v\le r<t-b}\frac{a_r^*}{\sqrt{t-b-r}}
                       +\sum_{t-b\le r<t} a_r^*.                  \tag{12}
\]
Use (9) at \(t-b\), then a union bound on departures. Average (12) over the date measure. For the second sum the coefficient of each \(a_r^*\) is \(O((b/H)^\alpha)=O(H^{-\alpha/2})\). For the first, on dyadic shells \(L\le t-b-r<2L\) the coefficient is at most \(O(L^{-1/2}(L/H)^\alpha)\), summing to \(O(H^{-1/2})\) because \(\alpha>1/2\). The positive lower bound proves (10).

## 6. From a typical long interval to square-root release

Take a small fixed \(\delta>0\) and \(T=\lfloor\delta N\rfloor\). We will use consecutive full blocks \([rT,(r+1)T)\) in the first \(2h\) synchronous dates. Only use \(r\ge1\) with \((r+3)T\le2h\). Write
\[
         t_*=(r+3/2)T,\qquad y_m=\gamma(M-m)+4 .
\]
For every fixed \(\eta>0\) and each r, except for \(O(\eta N)+o(N)\) values of m there is a measure \(\nu\) on \(E_{y_m}\) supported within \(T/8\) of \(2(m-n)+t_*\) and satisfying
\[
                 \nu(I)\ll_\eta ((1+|I|)/T)^\alpha .             \tag{13}
\]
Here and below \(\alpha\) is fixed. The implied constants in (13) and in \(O(\eta N)\) are independent of the block size parameter \(\delta\).

For this assertion, partition the m-range into groups of length \(\asymp c_0 T\) with a sufficiently small fixed absolute \(c_0>0\). For a given r use just the m with \((r+3)T\le2h\), an interval by monotonicity. One can use full groups with one final partial group padded to full size, taking its representative inside the allowed part. The covering y-intervals have lengths \(\asymp \gamma c_0 T\), and center \(y_{m_0}+O(1)\) for some integer \(m_0\) at distance \(O(c_0T)\) from the representative. One may instead center the interval at the representative itself and double its length. At that center, (3) of §2 supplies an uncovered x within \(c_0T\) of the desired center at the representative. Indeed that center is between T and \(2m-c_\theta N\) for a fixed \(c_\theta>0\), since \(n=\theta m+O(1)\) and \(2h\le n/5\). Apply [Triangles (3)](TRIANGLES.md) on each y-interval. A lattice point \(y_m\) within \(\gamma/2\) of a good y inherits the measure by the moving-point construction. The number of remaining lattice points is at most the exceptional length divided by \(\gamma\), with a bounded end correction per group. The total covering length is \(O(N)\) independently of \(\delta\). The support claim follows by taking \(c_0\) small in terms of the absolute P of Triangles, since \(2(m-n)\) changes by at most twice the change in m. This proves (13).

Suppose (13) holds. Start at **any** tie u in the r-th block for which
\[
        |q_i(u)-(s_i+u)/2|\le A\sqrt N,\qquad |z(u)|\le 2N^7     \tag{14}
\]
with fixed A. This may be the first such stopping time. We claim that the conditional expected number of departures by \((r+3)T\) is at least
\[
                               c_\eta\sqrt T,                     \tag{15}
\]
where the constant is independent of \(\delta,A,C_1\). The threshold on N can depend on them.

Let \(H=\lceil\sqrt T\rceil\). Draw x with law \(\nu\), independently of the future steps, and then choose an integer v uniformly among the dates with
\[
                       L H\le x-a(v)\le (L+1)H                     \tag{16}
\]
for a sufficiently large **fixed** L that may depend on \(\delta,A,C_1\). Thus v is in the next block and \(v-u\asymp T\), with absolute comparison constants for large N. For each such v the first-arm total \(q_i(v)\), conditional on the history at u, is \(q_i(u)+\mathrm{Bin}(v-u,1/2)\). Consequently
\[
       Y_v=\gamma(M-n+q_i(v)-a(v)/2)+4
\]
has conditional mean \(y'= \gamma(M-n+q_i(u)-a(u)/2)+4\), independent of v. This differs from \(y_m\) by \(O_{A,C_1}(\sqrt N)\) by (14). Its largest atom is \(O(1/H)\) and it lies within \(20\gamma H\) of \(y'\) with probability at least \(0.99\), by the variance bound.

Transport x to \(E_{y'}\), moving it by \(O_{\delta,A,C_1}(H)\). Apply [Triangles (3)](TRIANGLES.md) with that point on a y-interval centered at \(y'\) of length \(50\gamma H\). Choose its exceptional proportion sufficiently small. Using the lattice spacing \(\gamma\), the bounded-distance transport and the largest atom bound just as above, with probability at least \(0.9\) we obtain a measure on \(E_{Y_v}\) of interval bound \(C_3((1+|I|)/H)^\alpha\), supported within \(O_{\delta,A,C_1}(H)\) of x. This is an assertion on the **marginal** \(q_i(v)\). There is no conditioning on a tie at v in its proof. Taking L in (16) sufficiently large puts that support in \(a(v)+[H,C_2 H]\) for fixed \(C_2\). All dates used in §5 lie below \((r+3)T\). The conditions on the exponents there hold since \(n\asymp_\theta N,\ 2h\le n/5\), and the chosen dates are a positive fixed multiple of N away from the start. At v, on the event of a tie the real offset is also bounded by a fixed power of N outside probability \(o(1)\), by (8) from (14).

Use the preceding events as follows. If the gap is nonzero at v, use (9) from u. Otherwise, on the favorable histories use (10) conditionally from v. It follows that with \(a_r^*\) again denoting the departure probabilities from the history at u, for each x and v as above,
\[
  1\le C\sum_{u\le l<v}\frac{a_l^*}{\sqrt{v-l}}
       + C_{\delta,A,C_1} H^{-\alpha/2}
             \sum_{v\le l\le v+C_2H+5} a_l^* .                  \tag{17}
\]
The first C is absolute.

Average (17) over x and v. The v law gives any interval of length \(R\ge H\) mass \(O_\eta((R/T)^\alpha)\) by (13), and any single integer mass \(O_\eta((H/T)^\alpha/H)\). The shift \(L H\) in (16) changes no such bound. Thus the first coefficient of each \(a_l^*\) after averaging is \(O_\eta(T^{-1/2})\), by the atom bound through H and the same dyadic summation as in (12) thereafter. For the second the coefficient is at most
\[
          C_{\delta,A,C_1,\eta} H^{-\alpha/2}(H/T)^\alpha
                    \ll_{\delta,A,C_1,\eta} T^{-3\alpha/4}
                    =o(T^{-1/2}).
\]
This is where the two uses of the interval bound matter. The exponent choice \(\alpha>2/3\) makes the second term smaller even with all its parameter dependence. Summing proves (15).

## 7. Occupation, covariance and the final reduction

For each r with (13), stop at the first tie in the block obeying (14), if any. Apply (15) and average, using the strong Markov property of the unread tape. Each departure can be charged to at most three blocks. The total expected departures by \(2h\) are at most \(\sqrt{2h}\) by §4. Thus the expected number of such blocks containing a qualifying tie is \(O_\eta(\sqrt{N/T})\). Blocks failing (13) account for \(O(\eta N)+o(N)\) expected dates **on averaging over m** by §6, since there are \(O(N/T)\) possible r. The first and last omitted blocks cost \(O(T)\) dates. By the marginal estimates in §3 the exceptional counts or real differences in (14) cost at most \(O(A^{-2})+o(1)\) in expected fraction. We have proved an upper bound for the expected fraction of tie dates, averaged over m, of
\[
        O(\eta)+O(\delta)+O_\eta(\sqrt\delta)+O(A^{-2})+o(1).
\]
First take \(N\to\infty\), then choose the fixed parameters to make this arbitrarily small. All estimates hold for arbitrary choices of the \(e_i\) and the allowed class at each m within the stated bounds.

For completeness, the expected fraction with \(0<|g|\le h^{2/5}\) tends to zero as well, without averaging. At mismatch dates the gap walks by fair symmetric steps and has \(O(h^{9/10})\) expected visits to that band in \(2h\) jumps by the binomial atom bound. At nonzero gap each visit has conditional mean duration \(O(\log h)\) as in (7). This proves the small-occupation estimate of [Affine §4](AFFINE.md) for all equal-slope pairs in the required mean sense.

We spell out how this enters the limiting argument to keep track of the averaging. For a fixed number of reductions and a fixed bound \(C_1\), one may discard a proportion \(o(1)\) of the m so that the expected occupation fractions above are \(o(1)\) uniformly over the remaining m, all relevant pairs and all exponent and class choices. Indeed the estimates just proved apply to the maximizing choices at each m. Use Markov on the finite sum of the maxima with a slowly vanishing threshold. At depths in the retained set, [Affine §§5–6](AFFINE.md) applies as follows.

* For unequal \(a_i\), the block covariance estimate uses [Two starts (1)][two] exactly as there. For equal \(a_i\) use the just-proved small occupation and [Offsets (2)](OFFSETS.md) on randomly shifted blocks of length \(\lfloor h^{2/3}\rfloor\). Off the small-gap set, the starting gaps exceed \(\sqrt{\lfloor h^{2/3}\rfloor}\log h\). These bounds yield vanishing normalized cross variation on the common tape. The martingale argument and inversion of the individual count clocks then give the joint standard Gaussian limit for the \(2k\) normalized return times.
* The two copies are independent conditional on the low j trits of the common input. Thus probabilities of fixed boxes in the normalized k clocks converge in conditional mean square to the product normal probabilities. The bad-interval estimate using [Scale (4)](SCALE.md) allows substitution of independent sums of h positive geometric gaps, each gap of law \(2^{-a}\). It applies without change since every argument of (5) is uniform in one nonzero trit class and (5) has unit slope on the trits. This proves [Affine (4)](AFFINE.md) for (5) on the retained depths.
* Multiplication of the entire argument in (5) by \(2^{-D_i}\), where \(D_i\) is the independent h-gap sum, and replacement of u by \(2^{2h}u\) gives the same form at depth j, with \(e_i\) replaced by \(e_i+2h-D_i\). The common offset exponent is now \(-2(m-j)\), as needed in (6). For a fixed number L of reductions discard exponents outside \(C_1\sqrt m\) in absolute value with an error tending uniformly to zero as \(C_1\to\infty\). The discarded exceptional depths have zero limiting proportion for each fixed \(L,C_1\).
* Consequently the iterated identity [Affine (8)](AFFINE.md) holds with errors tending to zero in mean over m, with the original arguments of (1) at the reduced level. For any fixed bounded real marks, center each factor at its \(\pi_*\) mean. By [Law (2)][law] the limiting squared norm of the smoothed centered factor on all units is its variance under \(\pi_*\) times
\[
                \mathbb E\operatorname{erfc}
              \left(\sqrt{((10/9)^L-1)/2}\,|Z|\right)
\]
where Z is standard normal. The norm squared on a single unit class is bounded by twice that on all units. The displayed factor tends to zero as \(L\to\infty\), so telescoping and Cauchy–Schwarz give the claimed independent product limits in mean over m.

Apply this result to indicators of prescribed integer values. Uniform tightness follows from the full unit marginal limit by domination. Truncating to finitely many tuples, with maximizing choices permitted in each estimate, proves (1).

The reduction specifically preserves the fixed difference \(b_i-b_l\) on a common affine slope. Nothing here compares \(U_m(u)\) with \(U_m(3^j u)\) through nonunit arguments, nor establishes any positive lower bound on [Scale (2)](SCALE.md).

[freq]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/orbit/FREQUENCIES.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/acbe78c7c8753de832e02fcc4cdd663272e34bc8/research/adelic-synthesis-20261216/sustain/dual/DIAGONAL_FREQUENCIES.md
[law]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/angle/LAW.md
[two]: https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/TWO_STARTS.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
