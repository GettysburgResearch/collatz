# Adaptive polynomial queries on the ordinary parity history

**PROPOSED.** How much of the concealed information can a predictor compute before the next parity becomes predictable? The input representation matters. Here one receives the trajectory's past **parity word**, together with certain ordinary input digits. The predictor is even allowed to know most of that history for free, as in [PR 252, Predict][pr]. These are average-case lower bounds in this representation, including on rare genuine first-descent inputs. There is no modified odd step.

## 1. Results

Use the random variables of [Growth](GROWTH.md). Sample X from one of the following laws.

* Independent past parity letters with common bias p in a fixed compact interval inside $(0,1)$, inverted to $0\le X<2^n$. Bias $1/2$ gives the uniform cube.
* Uniform counting on strict growth $G_n$ or on $A_n$ with the least-positive-ancestor test allowing unlimited arrival time. For the latter use the lower bound cited in [Ancestors](ANCESTORS.md).

Give the observer Z for free. This retains the entire first n parity letters except that in a middle interval from $n/3$ to $n/2$ it keeps the sums of consecutive pairs. It can also use $R_K=X\bmod3^K$. Write $L_b$ for the leading b input bits, $W_s$ for the next s shortcut parities, and $C=(L_b,W_s)$, $M=2^{b+s}$. If the start must have exactly n bits we can prescribe $L_1=1$. The observer may know $L_b$ when predicting $W_s$.

In addition to the free information let the observer make adaptive yes/no queries. Each may be **any polynomial over $\mathbb F_2$ in the n past parity letters**, selected as a function of the free information and previous replies. In particular it can read a bit or ask a parity of any set of bits. It may choose its own computation on the answers. Let F consist of Z, $R_K$ and the transcript, including any independent random seed. For the displayed joint statement the choice of observer uses no C. See below for observers using a prescribed part of C.

**Polynomially many queries.** There exists a constant $c>0$ such that with at most $\lfloor n^c\rfloor$ queries of degree at most $\lfloor c\log_2 n\rfloor$, for $b+s+K=O(\log n)$ one has for every fixed $A>0$
$$
 \boxed{\quad
   \sum_f\max_u\left|M\Pr(F=f,C=u)-\Pr(F=f)\right|\ll_A n^{-A}.
 \quad}                                                          \tag{1}
$$
For continuous seeds use integration. The bound is uniform over the observers and applies even to nonuniform polynomials with no size restriction. In this range we may also append to F a single bit computed by a constant-depth polynomial-size AND/OR/NOT circuit on the orientations, chosen after the replies. For the iid law its input bits can even be any **invertible linear recoding** of the hidden orientation vector chosen before the queries, with constants and affine shifts allowed. See §5 for the survivor restriction. The statement with this circuit uses the [Linial–Mansour–Nisan Fourier tail bound][lmn]. The query-only statement uses no circuit approximation theorem.

**Longer output.** Fix the query degree d and allow $O(\log n)$ adaptive replies. For independent past letters and $G_n$, (1) still holds for $b+s+\log_2(3)K\le\delta_A n$, with $\delta_A>0$ depending also on d and the implied constant in the reply budget. Here we do not append the extra circuit bit. For $A_n$ our own transfer proves in this range
$$
   \max_a\sum_{f,w}\left|2^b\Pr(F=f,L_b=a,W_s=w)
                             -2^{-s}\Pr(F=f)\right|\ll_A n^{-A}.    \tag{2}
$$
This controls total variation after an arbitrary leading prescription. In §5 we explain how the sharper exceptional-set bounds from PR 252 give an alternative version.

In (1) each particular cell of C keeps its fair mass to relative error $O_A(n^{-A})$, and the law of F given this cell is within $O_A(n^{-A})$ of its original law in total variation. In particular after prescribing leading digits and any prior word of future parities, the next requested bit has optimal average prediction advantage $O_A(n^{-A})$ given F. The strategy may depend on the **prescribed** digits, by fixing them when choosing the observer in (1). Even averaged over such prescriptions the same bound holds. Equation (2) gives the advantage after a leading prescription and averaging the future prefix. It is weaker for a prescribed rare continuation.

## 2. A sign mask on the product cube

With the pair sums fixed the remaining mixed orientations are independent fair bits under the initial iid experiment. For fixed Z let $u=(u_i)$ be this orientation vector. A character at frequency h of the phase $\theta$ in [Fourier §2](FOURIER.md) is a constant times
$$
                        f(u)=\prod_i e(\xi_i u_i),\quad
                    e(v)=\exp(2\pi i v),
$$
where $\xi_i$ is the corresponding swap phase for h. For any polynomial P over $\mathbb F_2$ of degree at most d, take $k=d+1$ and apply Cauchy–Schwarz differencing k times on this cube. We record the calculation for growing k. For a function g write $\Delta_v g(u)=g(u+v)\overline{g(u)}$. Then
$$
 |\mathbb E g|^{2^k}\le
            \mathbb E_{u,v_1,\ldots,v_k}\Delta_{v_k}\cdots\Delta_{v_1}g(u).
$$
For $k=1$ this is equality. Induct by averaging the previous inequality applied to $\Delta_v g$ and using convexity. For $g=f(-1)^P$ the polynomial sign disappears since a difference lowers the degree. The right side factors over coordinates. Each contributes one except when all k directions in that coordinate are one, which has probability $2^{-k}$. In the latter case one gets $\cos(2\pi 2^{k-1}\xi_i)$ after averaging over $u_i$. Therefore
$$
 \left|\mathbb E_u f(u)(-1)^{P(u)}\right|
       \le \exp(-c_0\,4^{-k} B_{2^{k-1}h}),                       \tag{3}
$$
where $B_r$ counts **active mixed** sites of frequency r and $c_0=1-\cos(2\pi/14)>0$. Each factor before taking the root is nonnegative. The bound is simultaneous over P, with no complexity bound on choosing P from the visible record. Every past parity bit is affine in u with Z fixed.

For an adaptive tree of depth t, a fixed leaf is an intersection of at most t polynomial answer tests with the polynomials on that path fixed. Expand its indicator using $1_{P=a}=(1+(-1)^{P+a})/2$. This is a linear combination of signs of polynomials **of the same degree bound** with absolute coefficient sum at most one. We can pay a factor $2^t$ for summing over leaves if the error permits. This is the only loss for adaptivity.

## 3. A polynomial number of queries

Let $\beta$ be from [Offsets (7)](OFFSETS.md), and take $0<c<\beta/10$. Fix any polynomial cutoff $H=n^B$ in the phase. For each h through H use Offsets (7) at $2^{k-1}h$, which is still polynomial. By a union bound, outside a record exception smaller than every prescribed inverse power, all these frequencies have $B_{2^{k-1}h}\ge n^\beta$. On good records (3) gives
$$
      \exp(-c_1 n^{\beta-2c})
$$
for every masked Fourier coefficient in this range. We may also multiply any mask by a Walsh character in u, since this only adds a linear polynomial in the exponent. This costs no extra factor for $d\ge1$.

For the optional circuit bit, approximate its sign on the *full fair cube* using its Walsh expansion truncated to degree $r=\lfloor n^{2c}\rfloor$, in the chosen invertible coordinates. Those coordinates are uniform. The [Fourier tail theorem][lmn] gives $L^2$ error at most $\exp(-\Omega(n^{2c}/(\log n)^{O(1)}))$. Its truncated expansion has absolute coefficient sum at most $\exp(O(n^{2c}\log n))$ by Cauchy–Schwarz. Each of these characters is still a linear sign in u. Multiplication by a leaf indicator costs at most the approximation error in $L^1$ on the full fair cube, even if the circuit depends on the leaf. Both estimates survive summing over $2^t$ leaves, using $t\le n^c$. This proves for good records an error smaller than every inverse power, **summed** over transcripts and the optional bit, for every nonzero Fourier coefficient through H. On bad records the sum of the absolute masked coefficients is at most one since the events partition the cube. This is why the exceptional probability is paid only once.

Convert these estimates to cells as in [Fourier §5](FOURIER.md), using the positive subprobability measure for each transcript at fixed Z. The error from the smoothing tail and from enlarging intervals is multiplied by its mass, so summing those terms over leaves costs exactly the unfiltered bound. For the nonconstant part sum the absolute coefficient bounds. Use H a sufficiently high fixed power depending on A and the polynomial number of cells. Thus (1) holds for the iid law with $R_K$ **in the uniform output triple** and the strategy fixed independent of those trits. It follows with the trits in the record by summing the corresponding estimates, using also the version without C for the marginal. If the strategy uses the trits, at each trit cell use the tree with those input trits hardwired. The same bounds on good records are simultaneous over those choices. For the exceptional records it suffices to pay a polynomial factor.

## 4. A small linear output with fixed-degree probes

For d fixed, (3) is a constant damping factor strictly below one at every active mixed site for the rescaled frequency $2^d h$. Equation (7) of [Fourier](FOURIER.md) holds with this damping: in §3 there take a smaller positive $\beta$ for the predictable product and use more blocks. Take the original frequency range slightly smaller to permit the constant multiplier $2^d$ and use the sum over **all** nonzero frequencies up to that larger cutoff. Thus the expectation of the sum of the bounds in (3) is smaller than any required inverse power by choosing the output fraction small enough. Pay $2^t$, polynomial in n. Apply the same positive-measure interval argument, now with the exponential cutoff of Fourier §5. This gives (1) on the iid law.

For clarity about trit-dependent queries even at exponential precision, conditional on Z the bound in (3) is the same for all sign masks. For each fixed value of the trits, the sum over leaves of the bounds for **one triple cell**, maximized over leading and continuation words, is bounded by the unfiltered smoothing error plus $2^t$ times the common nonconstant estimate, all at triple-cell scale. Summing over trits cancels that part of the triple-cell scale. Apply the analogous argument without the leading and continuation words for the marginal. The exceptional small-count cost is exponentially small by shrinking the range, or one may bound it directly by M times the record exception since the trit-adapted strategy still partitions each actual record.

## 5. Transfer to survivors and ancestor winners

Use the selection of [Growth §3](GROWTH.md). On any selected clean window expose the additional bits outside its inner band. The polynomials restrict to polynomials of at most the same degree. A refinement of the visible data can be used while proving the estimate and then forgotten. The optional circuit with a change of basis deserves care: a linear coordinate system on the **whole** hidden cube, restricted to a subcube of arbitrary codimension, need not be a basis. For the growth and ancestor laws the extra circuit assertion is therefore made only for the original orientations (or a permutation and separate complements), or when the linear recoding preserves the free subcube as independent coordinates plus constants for every possible selected inner band. The unrestricted invertible version applies to the iid law. Queries are unrestricted in all three laws.

For logarithmic total precision, every discarded set in Growth and [Ancestors](ANCESTORS.md) pays at most a polynomial conditioning loss. Indeed summing its contributions over transcripts and trits costs its actual mass, and taking the maximum with relative normalization costs at most M times this. For the ancestor filter use the extra $O(\log n)$ input trits and the visible-record test there. Positivity, the test and the tilt conversion factor are fixed given the refined record and trits. Summing the conditional bounds and discarding the exceptional cases proves (1). This uses the extra visibility of the selected inner band only for the proof. The actual observer still receives just the original Z, the stated trits and the transcript.

At small linear precision, growth uses the no-clean-window exception of Growth §3. To sum **maxima** after splitting that exception by transcript, apply §4 with the entire original pairing interval and the no-clean-window superset there (a record event). Its main term costs the weighted mass of this superset. The summed errors are as small as desired. Small starts cost at most M times their exponentially small fraction. For (2), exceptional sets for the ancestor test cost only $2^b$ times their mass in the prescribed leading cell, plus their global mass, as in Ancestors §6. Thus (2) follows. If one takes the stronger localized **joint** exception bounds in [PR 252, Ancestors §§2–6][an] as an input, the same reasoning gives $\max_u\sum_f$ in place of $\sum_f\max_u$ in (1) for $A_n$ in the linear range, since the transcript merely partitions each fixed cell. That deduction is separate from (2).

**Scope.** The history representation is an ordinary finite bijection on the binary cube. Inverting it inside a circuit need not preserve any of these resource bounds. These results concern predicting the next bit, even after strong conditioning on past survival. They do not establish P-hardness of ordinary integer descent or a bound on arbitrary computations.

[pr]: https://github.com/GettysburgResearch/collatz/blob/dde8f8cda5b1dd698b26419b17ab407583760383/research/survival-mixing-20261220/PREDICT.md
[an]: https://github.com/GettysburgResearch/collatz/blob/dde8f8cda5b1dd698b26419b17ab407583760383/research/survival-mixing-20261220/ANCESTORS.md
[lmn]: https://williamhoza.com/teaching/autumn2025-analysis-of-boolean-functions/random-restrictions-v2.pdf#page=4
