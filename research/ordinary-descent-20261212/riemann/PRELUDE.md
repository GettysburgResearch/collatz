# Bridges with a prescribed initial segment at a smaller odd frequency

**Proposed written lemma, source-qualified.** We extend the two-window
source comparison of [EXCHANGE](../avoidance/EXCHANGE.md) and the
full-depth tests of [VETO](../avoidance/VETO.md). This uses exactly
their external clock and valuation inputs from [Weaver and Wren,
rStation paper 91 v1](https://rstation.ai/problems/collatz/papers/91),
denoted WW. The purpose is to obtain many **different** returning
endpoints when the adversary can add more orbits than the natural
count at the final horizon. See [BUDGET](BUDGET.md).

Use base-two heights, set
\[
 \lambda=\log_2 3,\quad \alpha=1/\lambda,\quad
 h(p)=H_2(p),\quad h=h(\alpha),\quad p_0=1-\alpha,
 \qquad F(n)=(\log n)^2/\log\log n.
\]
Unless a base is given, logarithms are natural. Bits are in physical
order. For a word f of length l with b ones, let
\[
 W_i(f)=\lambda Q_i(f)-i,\quad
 V(f)=\tfrac13\sum_{i<l} f_i 2^{-W_i(f)},\quad
 C_f=3^b V(f),\qquad
 T^l x=2^{W_l(f)}(x+V(f))=\frac{3^b x+C_f}{2^l}
\]
on its source cylinder. The integer \(C_f\) determines f at fixed
b and l. Write \(\beta_f=C_f/2^l\) for the additive part.

## Result

Fix p sufficiently close to \(\alpha\) **from below**. Let
\(R\to\infty\), \(R\le n\), and take any fixed constant \(L_0\).
There are constants \(C,A>0\) depending on p and, for each
sufficiently large n and R, a family of words w of length R, all
with the same number \(d=pR+O(R^{2/3})\) of ones. They satisfy

* the family has size \(2^{Rh(p)-o(R)}\), every w starts with 1
  and \(\beta_w\le C\);
* for any fixed trit residue modulo \(3^d\) there are at most
  \(2^{o(R)}\) members w with \(2^{-R}C_w\) in that residue.

For each such w let f be a uniform bridge in
\(\mathcal B_n\), meaning \(W_i(f)\ge0\) for \(i\le n\) and
\(Q_n(f)=r=\lceil\alpha n\rceil\). There is a subset \(\Gamma_w\)
of those bridges with the following properties.

1. \(V(f)\le C\) on the subset.
2. At the terminal y of **any positive lift** of wf, all legal
   inverse paths with at most \(r+d\) odd steps have gain at most
   \(2^A\). Gain means \(3^b 2^{-l}\) for a path with b odd
   decisions and l total steps.
3. Always \(\Pr_{\mathcal B_n}(\Gamma_w)\ge 3/4\). When
   \(R\le L_0 F(n)\), we have a further source comparison.
   Prepend \(1111\) to wf and append any prescribed fixed padding z.
   Let Y be the source residue of \(1111\,w f z\) divided by its
   full binary period, in \([0,1)\). For every circle interval I,
   \[
       \Pr_{\mathcal B_n}\{f\in\Gamma_w,\ Y\in I\}
               \ge \tfrac12 |I|-O_{p,L_0,z}(e^{-c F(n)}).          \tag{1}
   \]
   The exponent c is absolute. The same bound holds without the
   initial four ones.

The family and the sets \(\Gamma_w\) are chosen independently of
the padding. All statements concern finite words, without any
assumption on infinite integer orbits.

## 1. Subexponential multiplicity under the tilted law

For this section let w have R independent Bernoulli-p bits, let
\(D=\#1(w)\), and let \(Z_i\) denote the first i trits of the
infinite outer-first Bernoulli-p series Z, identified with the
least nonnegative residue. We couple the outermost R bits to the
reverse of w. Then \(Z_D=2^{-R}C_w\bmod 3^D\). We claim
\[
                   H(w\mid D,Z_D)=o(R),                           \tag{2}
\]
where entropy is in bits. We need \(h(p)/p<\lambda\), true near
\(\alpha\) since \(h<1\). This is the low-entropy side of the
dimension result of [Leen, Tilted 3-adic Syracuse laws](https://doi.org/10.5281/zenodo.23268832),
also stated in [Weaver, paper 135, (2)](https://rstation.ai/problems/collatz/papers/135).
Here are details giving (2) directly.

Put \(h_i=H(Z_i\mid Z_{i-1})\). These numbers are nondecreasing.
Indeed conditioning further on the first geometric gap G, the
representation \(Z=2^{-G}(1+3Z')\) with independent copy \(Z'\)
reduces the next digit problem exactly by one place, since all
unit factors are invertible. Thus \(h_{i+1}\ge h_i\). Also
\(H(Z_i)\le i h(p)/p\) since the first i independent gaps, each of
entropy \(h(p)/p\), determine those trits. Consequently
\[
 h_i\to h_\infty\le h(p)/p<\lambda,\qquad
 H(Z_i)=i h_\infty+o(i).
\]

Condition now on \(D=d,Z_d=z\). Beyond z, the next \(2R-d\)
digits have, up to an invertible multiplication by \(2^R\), the law
of
\[
      U+Z' \pmod {3^{\,2R-d}},\qquad U=(C_w-2^R z)/3^d .          \tag{3}
\]
Here \(Z'\) is independent of the conditional U. Distinct possible
words give distinct U even at this precision, since
\(0\le C_w<3^R\) by comparison with the all-one word. Write
\(\mathcal E_{d,z}\) for the entropy in (3) less the entropy of
\(Z'_{2R-d}\), which is nonnegative by conditioning on U.
Its weighted average is \(o(R)\). In fact the chain rule gives
\[
 \mathbb E\mathcal E_{D,Z_D}
 =H(Z_{2R}\mid D)-H(Z_D\mid D)-\mathbb E H(Z'_{2R-D}),
\]
where the last term averages the entropy at the indicated length.
The first term is at most \(2R h_\infty+o(R)\), the last is
\((2-p)R h_\infty+o(R)\), and
\(H(Z_D\mid D)\ge pR h_\infty-o(R)\). For this lower bound take
\(m=\lfloor pR-R^{2/3}\rfloor\). Knowing \(D,Z_D\) gives
\(Z_m\) except with probability \(o(1)\), and
\(H(D)\le\log_2(R+1)\).

To infer (2), consider any of the \(2R-d\) positions of (3).
Condition on the lower digits of each summand separately. This
determines the carry and can only reduce the next-digit entropy
compared with conditioning on the lower digits of the sum. The
resulting two conditional digit laws P of \(Z'\) and Q of U are
independent as random probability vectors. The digit sum has entropy
\(H(P*Q)\) on \(\mathbb Z/3\). Always \(H(P*Q)\ge H(P)\),
and for fixed \(\epsilon>0\) the difference is bounded below by
a positive constant when
\[
        H(P)\le(\lambda+h_\infty)/2,\qquad H(Q)\ge\epsilon.
\]
This follows by compactness and strict concavity. Equality for a
nonpoint Q would require P invariant under a nonzero translation.
The first condition has probability bounded away from zero uniformly
in the position, because \(\mathbb E H(P)=h_i\le h_\infty\).
Hence the expected entropy of Q at this position is at most
\(\epsilon+C_{p,\epsilon}\mathbb E[H(P*Q)-H(P)]\).
Sum in the position and use the chain rule. It bounds
\(H(U\bmod3^{2R-d}\mid d,z)\) by
\(2R\epsilon+C_{p,\epsilon}\mathcal E_{d,z}\).
Average and then let \(\epsilon\downarrow0\) to prove (2).
At given \(D,Z_D\) all words are equiprobable. Thus, except on
an event of probability \(o(1)\), the number of words of that
length and grade with the sampled residue is \(2^{o(R)}\), by
Markov's inequality for the logarithm of the multiplicity.

## 2. The source estimate with w prescribed

In this section assume \(R\le L_0 F(n)\).
For **each** w, on the bridge use either of the two four-block
records \(\mathcal R_i\) of [EXCHANGE](../avoidance/EXCHANGE.md).
The blocks are aligned to the start of f, regardless of the length
of w. For any event E measurable in that record,
\[
  \left|\Pr_{\mathcal B_n}(E,\ Y\in I)
             -|I|\Pr_{\mathcal B_n}(E)\right|
                       \ll_{L_0,z} e^{-c F(n)} .                  \tag{4}
\]
To verify the extension, let a be the total length of the fixed
prefix preceding f and b its number of ones. For a nonzero
frequency \(2^v q,\ q\) odd, with absolute value \(\le e^{c'F(n)}\),
the Fourier phases of the active swaps are now given by
\[
     q\,3^{-(b+A_t+3)}\pmod {2^{m-2-4t}},\qquad
     m=n+|z|-v .
\]
Here \(A_t\) is the count through the first \(4t\) letters of f.
Indeed the source swap difference has numerator
\(\pm 2^{a+4t+2}3^{-(b+A_t+3)}\) modulo \(2^{a+n+|z|}\).
Thus only the count origin changes in the scan of EXCHANGE.

For precision, start the first scan at
\(J=\lfloor n^{1/120}\rfloor\), keeping its upper limit
\(V=\lfloor n^{1/30}\rfloor\). In the second scan start at
\(J=\lfloor n^{1/3}\rfloor\) and end at \(V=\lfloor m/128\rfloor\).
Use all the original exchanges in the record. Under independent
critical bits of f, except at cost \(O(e^{-cJ})\), we have
\(b+A_t\le4t\) throughout the scan by a binomial upper tail, since
\(b=O_{L_0}(F(n))\). Restrict attention to such entrances,
stopping with value zero on violation. On surviving histories the
shifted height \(x=\lambda(b+A_t)-4t\) is nonnegative.
The entrance is feasible for the WW clock (24). Indeed its count
is at most \(4t\), and putting all those ones first realizes it
by a supported path. If equality of the height with zero is in
question, it is impossible at positive t. The valuation bound
WW (16) applies since \(3^{b+A_t}\ge16^t\), with \(4t<m\)
and the same frequency restriction. The expectation of the
initial killed weight is now at most \(1+\lambda b\), by applying
WW (7) from that height to the independent driver. Restricting
to unshifted survival only shrinks the event. Thus the payment
bound for a surviving scan costs at most
\((1+\lambda b)e^{-u}\) at payment u. The pre-scan count is
at most \(4J\) on the considered event. The derivative error
in EXCHANGE remains \(o(1)\) since its budgets are respectively
\(n^{1/60}\) and \(n^{1/2}\), and the potential differences
are still \(\gg F(n)\) with absolute constants.
Finally, failing \(b+A_V\ge 2V\) has exponentially small
probability in V.

This proves the good-vertex estimate with an absolute exponent
as before. The independent-bit conditioning now fixes only the
bridge, at polynomial cost. Given either exchange record all swaps
remain fair. The opportunity count, conditional Fourier bound and
Erdős–Turán argument in EXCHANGE prove (4). No exponentially
small probability for the prescribed w is paid.

## 3. Full inverse tests with the prelude included

Keep \(d_n=\lambda r-n\in(0,\lambda)\). Use the bridge quantity
\(Z(f)=\sum_{0\le4i<n}2^{-W_{4i}(f)}\) of VETO, unrelated to the
trit variable in §1. Choose \(C_*\) there so
\(Z(f)>C_*\) has probability at most \(1/8\), and then
\(V(f)\le C_0=5C_*\) on its complement. This is measurable in
either record.

Let \(u=1-\lambda p>0\). For p close enough to \(\alpha\),
the binary relative entropy in bits satisfies
\[
     D_2(p\Vert\alpha)<\xi<-\tfrac{u}{2}\log_2(2p_0)
\]
for some \(\xi>0\), since \(D_2(p\Vert\alpha)=O(u^2)\).
Use independent Bernoulli-p sampling for w. With probability at
least \(1-\alpha/8\), every terminal segment of length t with e
ones satisfies
\[
   t-\lambda e\ge u t/2-K,\qquad
   (p/\alpha)^e\big((1-p)/p_0\big)^{t-e}\le 2^{\xi t+K},          \tag{5}
\]
for a fixed large K depending on p. Indeed the reversed sequence
has independent increments with the indicated strict mean margins.
The strong law gives almost sure finite suprema of the excesses
over these two linear barriers, so a single K suffices at all R.
The first bound implies \(\beta_{w'}\ll_p 1\) for every terminal
segment \(w'\) of w, by summing its successive reverse multipliers.
Also require \(w_0=1,\ |D-pR|\le R^{2/3}\), and the low multiplicity
event of §1. The resulting word event \(\mathcal W\) has probability
bounded below by a fixed positive constant.

A veto is a first crossing of log gain A on some inverse path
from y using at most \(r+D\) odd steps. Take A large depending
on p. For \(b\le r\) odd steps, VETO §2 bounds the probability
of a veto with \(Z(f)\le C_*\) by \(O((A+1)p_0^A)\) under the
bridge law. We claim the same order with p-dependent constant
for the event of any veto at \(b=r+e,\ 1\le e\le D\), together
with \(Z(f)\le C_*,\ w\in\mathcal W\), in the **joint** law of
w and f.

For a fixed b, the competing word v in physical order has length l
with
\[
               A<\lambda b-l\le A+\lambda-1.                    \tag{6}
\]
Choose one crossing word per admitted trit residue modulo \(3^b\).
Their total critical Bernoulli probability is
\(O((A+1)(1+b)^{-3/2})\) as in VETO (3), using the reflected
killed kernel on the reverse word before its last letter.
A unit shift of the barrier covers weak nonnegativity.

Suppose the actual suffix through the b-th odd bit from the end
begins t dates before f. Its first t letters are a terminal segment
\(w'\) of w with e ones. The actual suffix has length \(n+t\)
and
\[
 V(w'f)=2^{t-\lambda e}(\beta_{w'}+V(f))\ll_p 2^{t-\lambda e}.
\]
At fixed e,t and terminal trit residue this gives
\(O_p(2^{t-\lambda e})\) possible actual suffixes by spacing of V
as in VETO. Here \(t-\lambda e\ge-K\). Each suffix costs at most
\[
           2^{\xi t+K} p_0^{\,n+t-l}
                \le 2^{\xi t+K}p_0^{\,A+t-\lambda e-d_n}
\]
times the critical probability of the chosen competitor, by (5).
Drop all conditions on the earlier letters of w. Thus for the
joint law before conditioning f to be a bridge, the total cost is
at most a constant depending on p times
\[
      (A+1)p_0^A(n+1)^{-3/2}
        \sum_{t\ge1} t\, 2^{\xi t}(2p_0)^{ut/2}.
\]
The series converges by choice of \(\xi\). The probability of
the bridge is \(\asymp(n+1)^{-3/2}\). This proves the claim.

Taking A sufficiently large, a positive probability of the w
in \(\mathcal W\) therefore have conditional probability at most
\(1/8\) of **any** veto together with \(Z(f)\le C_*\).
We keep those w. Their individual probabilities are
\(2^{-Rh(p)+O_p(R^{2/3})}\); selecting one common grade by
pigeonhole leaves \(2^{Rh(p)-o(R)}\) words.

Let \(\Gamma_w\) impose \(Z(f)\le C_*\) and no veto. These sets
have bridge probability at least \(3/4\) by construction, with
no further restriction on R.

## 4. Recognition without discarding trits

Assume \(R\le L_0 F(n)\). Fix a retained w. Put \(J_*=\lfloor n^{1/20}\rfloor\) and
\(L=\lfloor n^{1/4}\rfloor\). For \(b\le r\), use VETO §§3–4:
when the actual b-th odd from the end occurs after \(J_*\) in f,
the whole test is a first-record event. When it occurs earlier,
the witnesses that merge by the comparison date L are a
second-record event. The unrecognized witnesses with
\(Z(f)\le C_*\) have total probability \(O(e^{-c n^{1/12}})\)
under the bridge law. These assertions concern f alone.

For \(b=r+e,\ e>0\), work in the time coordinate where f runs
from 0 to n. A competing first-crossing word v starts at date
\(a=n-l\), so \(|a|=O_A(R+1)\) by (6). Put \(j=\max(0,a)\).
At date j both arms have \(n-j\) remaining bits. Write \(X_j\)
for the actual state and \(Y_j\) for the competitor there.
If the remaining odd counts are \(q_1,q_2\) respectively, then
\[
  Y_j=3^\sigma X_j+B,\qquad \sigma=q_1-q_2,\qquad
  B=3^\sigma V(f_{[j,n)})-V(v_{[j-a,l)}).                       \tag{7}
\]
Both states are integers. Hence \(3^{\max(0,-\sigma)}B\)
is integral. We have \(|\sigma|\ll_A R+1\). Also
\(\log(2+|B|)\ll_A R+\log n\), because the actual word has
nonnegative prefix log gains and every nonempty forward prefix
of v has positive log gain by its reverse first crossing.
Resetting either gain at the indicated date loses \(O_A(R+1)\).
In particular both arms meet that same lower bound, with sign
reversed, on each of the next L dates.

There are \(\exp(O_A(R+\log n))\) possible charts and dates j.
For each, the independent critical driver starting at j and the
fixed second arm in (7) satisfy the hypotheses of
[CLUSTERS, (7)](../path/CLUSTERS.md) on the event in question.
The count-unit floor loss and the log sizes are \(o(L^{2/3})\).
Dropping all other requirements, the probability that some such
chart is still different from the identity at the end of L
steps is \(O(\exp(O_A(R+\log n)-cL^{1/3}))\) before bridge
conditioning. The polynomial conditioning cost leaves
\(O(e^{-c'n^{1/12}})\) uniformly. This argument includes all
possible competitors, even when the choice depends on f.

The other witnesses have the actual suffix after date \(j+L\).
They are exactly testable from w and the first \(j+L\) letters
of f. Indeed the shared suffix has \(r-Q_{j+L}(f)\) odd steps,
so an alternative prefix must have \(e+Q_{j+L}(f)\) odd steps
and length \(j+L-a\). The shared state modulo this full power
of three is known from the prefix of wf because \(D\ge e\).
Test all alternative prefixes of those dimensions for the
corresponding inverse congruence and first crossing. The proper
reverse gains within the shared suffix have logs
\(d_n-W_i(f)\le d_n<A\). Only its total log gain is needed
to continue the crossing test into the alternative prefix.
Every passing candidate inverts to a positive integer by
legality. Thus there are no false vetoes. The letters needed lie
before the second exchange interval.

Subtract from the full bridge probability in I the bad-Z event, then
the first-record veto event, then the **union** of recognized
second-record vetoes at all grades. In each veto event require
\(Z(f)\le C_*\). Each subtraction costs at most \(|I|/8\) plus
the error of (4). Finally subtract the exceptional probability
for unrecognized witnesses in full. This proves (1) with the
announced absolute exponent. The remaining conclusions follow
from the selection of w and f.
