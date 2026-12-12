# A monotone clock for the infinite-measure reduction

This is the assembly step of [GEOMETRIC](GEOMETRIC.md), using
the strengthened obstruction of [CAUSAL](CAUSAL.md) and the
local estimates of [LOCAL](LOCAL.md). The fixed-ratio counterpart is
[RIGIDITY](../pressure/RIGIDITY.md). Use base-two entropies.

Take the infinite-measure obstruction at the end of GEOMETRIC
with \(\nu(e_0\ne0)=1\). Its environment \(\mathcal E\)
means the **whole** two-sided sequence of D and r. In the sequel,
every information and entropy of a probability restriction is
conditional on \(\mathcal E\), even if not displayed.
Use \(P=2^t,\ Q_i=3^{r_i},\ R_i=P/Q_i\).

## 1. Removing negative real drifts

Write \(A_{i:j}=\sum_{i\le u<j}\log_2 R_u\).
By GEOMETRIC (6) some fixed \(d>0\) satisfies, almost surely,
\[
 A_{i:j}\ge 2d(j-i)
\]
whenever \(i,j\in[-L,L]\) with \(j-i\ge L^\beta\), for all
sufficiently large L at each fixed rational \(0<\beta<1\).
Define the future correction
\[
 W_i=\sup_{j\ge i}\{d(j-i)-A_{i:j}\},\qquad
 \widetilde x_i=2^{-W_i}x_i,\qquad
 \widetilde R_i=R_i\,2^{W_i-W_{i+1}}.
\]
It is finite by this growth. Since
\(W_i=\max(0,d-\log_2 R_i+W_{i+1})\), we have
\(2^d\le\widetilde R_i\le2^t\) (decrease d if necessary), and
\[
   \widetilde x_i=\widetilde R_i^{-1}\widetilde x_{i+1}
                                 -2^{-W_i}e_i/P.                   \tag{1}
\]
Only the time reparametrization and the sizes of the sparse
coefficients change. The original integer recurrence is retained
for separation.

For an interval \([i,j)\) put
\[
 T_{i:j}=A_{i:j}+W_i-W_j,\quad
 S_{i:j}=-\sum_{i\le l<j} 2^{-T_{i:l}-W_l}e_l/P,\qquad
 F_{i:j}=\lfloor 2^{T_{i:j}} S_{i:j}\rfloor.
\]
Then \(\widetilde x_i=S_{i:j}+2^{-T_{i:j}}\widetilde x_j\).
All S's are bounded by one. The floors have a useful consistency:
\(F_{i:j}\) determines \(F_{i:u}\) up to an absolute bounded
list, by the concatenation identity and \(T_{u:j}\ge0\).
Once the first word through u is known, \(F_{i:j}\) gives
\(F_{u:j}\) up to an absolute bounded list too.

## 2. Three information estimates

Write \(U_n=(e_0,\ldots,e_{n-1})\), \(A_n^*=\{U_n\ne0\}\),
\(v_n=\nu(A_n^*)\). By recurrence and zero frequency,
\(v_n=o(n)\): partition by the first visit in the block and
apply stationarity, as in [DELAY](../pressure/DELAY.md).
On the restriction to \(A_n^*\), normalized to probability,
define
\[
 E(n)=v_n H(U_n\mid\mathcal E),\qquad
 D(n)=v_n H(U_n\mid F_{0:n},\mathcal E).
\]
Fix a large integer k with \(dk>t\log_2 3+2\).
For \(N=(k+1)n\) work on \(A_N^*\), with mass \(v=v_N\) before
normalization, writing \(U=U_n,\ V=(e_n,\ldots,e_{N-1})\).
By stationarity any subword of length l has weighted entropy
\(E(l)+O(v)\), or \(D(l)+O(v)\) if its own F is given.
Indeed its activity flag costs at most one bit and a zero word
needs no description; the environment sigma-field is shift
invariant.

Consequently for \(I_n=v I(U;V\mid\mathcal E)\),
\[
 \begin{split}
 E(N)+I_n &\le(k+1)E(n)+O_k(v),\\
 D(N)&\le D(n)+D(kn)+O(v)\le(k+1)D(n)+O_k(v).                     \tag{2}
 \end{split}
\]
The second line follows by revealing the subwords in chronological
order and using the consistency of their floors. Along a subsequence
of \(n=(k+1)^j\) we have
\[
          I_n=o(n),\qquad D(n)+D(kn)-D(N)=o(n).                    \tag{3}
\]
Indeed apply (2) to the nonnegative sequence
\((E(n)+D(n))/n\): the sum of the two losses divided by n
has lower limit zero since otherwise the sequence would eventually
decrease by a fixed amount at every step. Each loss is bounded
below by \(-O_k(v)\), so both vanish on the selected subsequence.
No uniform bound on \(E(n)/n\) or \(D(n)/n\) is required.

Let \(\xi\) be an independent uniform variable on \([0,1)\). Put
\[
 Y=2^{T_{0:n}}S_{0:n},\qquad X=S_{n:N}+2^{-T_{n:N}}\xi,\qquad
 Z=X+Y,\qquad B=(\lfloor Y\rfloor,{\bf1}_{V\ne0}).
\]
Then (3) implies
\[
 v I(B;V\mid\mathcal E)=o(n),\qquad
 v I(Y;X\mid B,\mathcal E)=o(n),\qquad
 v I(Y;Z\mid B,\mathcal E)=o(n).                                  \tag{4}
\]
The first two assertions follow from the chain rule, with an
additional cost at most v for the flag. For the last assertion
the differential entropy of \(G+2^{-T_{n:N}}\xi\) is, conditionally
on the environment,
\[
      H(\lfloor 2^{T_{n:N}}G\rfloor\mid\mathcal E)
                -\mathbb E T_{n:N}+O(1).
\]
Indeed after rescaling, the unit noise and a fixed integer part
give a mixture of unit intervals supported in an interval of
length two, and the sum determines that integer part up to two
possibilities. For X and Z these floors are \(F_{n:N},F_{0:N}\),
respectively. The integer part of Y is known up to a bounded
list from Z since X is bounded. Also
\(h(X\mid Y,B,\mathcal E)\ge h(X\mid\mathcal E)-I_n/v-1\),
by the chain rule and independence of the smoothing. Thus
\[
 v I(Y;Z\mid B,\mathcal E)
 \le E(N)-E(n)-E(kn)+I_n+D(n)+D(kn)-D(N)+O(v)=o(n),
\]
using the subword entropy identities. This proves (4).

## 3. The relevant precision

Let \(G_N\) be the environmental event that
\[
  A_{i:j}\ge 2d(j-i)\quad
   (0\le i<j\le N,\ j-i\ge N^{1/2}),\qquad
   \max_{0\le i\le N}W_i\le N^{1/2}.
\]
Also require for every \(0\le i<N\) and integer \(L>N^{1/3}\)
that all intervals in \([i,i+L]\) of length at least \(L^{1/3}\)
have A-increment at least \(2d\) times their length. Thus the
good event needed in [REVEAL](../iris/REVEAL.md) for the tail
of length \(kn\) holds here for all large n.
On almost every full path, **all** length N segments containing
the origin satisfy the corresponding event for large N. Indeed
use the growth statement of Section 1 on \([-4N,4N]\) with
\(\beta=1/12\), which bounds the contribution to \(W_i\) by
\(O(N^{1/12})\) for endpoints within that interval and gives
the extra requirement since \(L^{1/3}>N^{1/9}\). For longer
intervals use the same statement on \([-4L,4L]\) at the
corresponding length or distance L. In particular the event is appropriate
to stationarity when anchoring at an interior nonzero carry.

For \(m_n=\lceil nt\log_2 3+N^{1/2}\rceil+2\) we claim that
for some fixed \(\alpha>0\),
\[
   v\int_{\mathcal E\in G_N}
            H_{m_n}(Y\mid B,\mathcal E=\omega)\,dP_{\mathcal E}(\omega)
                              \ge \alpha n-o(n).                  \tag{5}
\]
Here \(P\) denotes the normalized block restriction in this
integral, \(H_l\) uses the dyadic quantization, and the bit cost
of conditioning B is averaged as usual.

First the weighted integral of \(H(U\mid F_{0:n},\mathcal E)\)
over this event is at least \(\alpha n-o(n)\). Indeed knowledge
of \(x_0,\mathcal E\) leaves a bounded list for \(F_{0:n}\).
Give additionally the whole x history successively through the
departure site, and retain the conditional entropies at histories
with a nonzero carry strictly earlier in U. The larger activity
restriction then has no effect. As in DELAY (2), after translating
to each such site, the lower bound is the integral of the original
conditional entropy on this past event with the corresponding
translated \(G_N\). By the simultaneous observation about all
segments containing the origin, recurrence and Fatou (or bounded
truncation on a finite positive-entropy region), its average has
strictly positive lower limit.

Second, \(Y=2^{-W_n} 2^{A_{0:n}}S^{\rm raw}_{0:n}\), where
\(S^{\rm raw}_{0:n}=2^{W_0}S_{0:n}=x_0-2^{-A_{0:n}}x_n\).
Thus Y lies on the lattice of step
\(2^{-W_n}3^{-\sum_{i<n}r_i}\). On \(G_N\) the dyadic precision
\(m_n\) determines Y. Its remaining word multiplicity costs only
\(o(n)\) in weighted entropy. To see this, two realizations
of the same Y with \(x_n\) differing by z satisfy
\[
                       \Delta x_i-2^{-A_{i:n}}z\in\mathbb Z.
\]
Multiply by the preceding product of Q's and the following power
of P, respectively, and use coprimality. For \(i<n-\lceil
N^{1/2}\rceil\) the centered lift as a function of z has at most
one jump, requiring \(|x_i|\ge1/4\) on the reference path for
large N. Giving the final \(\lceil N^{1/2}\rceil+1\) carries
separately, the other carries are constant on the common
continuity intervals. Counting breakpoints separately gives
at most \(C(1+\sum_{i<n}{\bf1}_{|x_i|\ge1/4})\) choices, using
**any** reference realization. Its mean weighted log cost is
\(O(v+v\log(1+Cn/v))=o(n)\) by the squared phase integral.
The final carries cost \(O_t(N^{1/2}\log(2+n))\) in weighted
entropy: at each site the weighted nonzero probability is at
most one and the alphabet bounded. The flag in B costs at most
v. Together these facts prove (5).

## 4. Using the local estimates

On \(G_N\), \(m_n\le \lfloor T_{n:N}\rfloor\) for large n.
Apply [LOCAL](LOCAL.md) to the tail of length \(kn\). Our
restriction agrees with the full measure on nonempty tails,
and the required observation cost is (4). The disclosure inputs
there are supplied by [REVEAL](../iris/REVEAL.md), using the
finite causal relative entropy from CAUSAL and the output
estimate of [OUTPUT](../pressure/OUTPUT.md). For the laws of
X given \(\mathcal E,B\) we thus have both of the following
with weight v on \(G_N\):

* The sum over dyadic scales through \(m_n\) of the mean conditional
  spread of X within a randomly shifted coarse cell is \(O_{A,\eta}(n)\),
  with the spread defined as in [SPARSE (4)](SPARSE.md).
* The sum of the probabilities of conditional X cells with m-bit
  refinement entropy at least \(m-1\), again through \(m_n\),
  is \(o_m(1)n+o_{m}(n)\), where n tends to infinity first.

Now [DEPENDENT](../iris/DEPENDENT.md) uses the representation
of X only through that spread estimate. Its proof first fixes
the relative error and then the spread cutoff parameters. The
second bullet controls its U term with a constant independent
of m. Its other terms vanish after division by n along (3) for
each fixed parameter choice by (4) and \(v=o(n)\). Taking m
large and the relative error small contradicts (5).
Thus the infinite-measure obstruction is impossible. Together
with GEOMETRIC and CAUSAL this yields the proposed absolute
continuity of the geometric law for every fixed
\(0<\theta<1\) with \(h_2(\theta)>\theta\log_2 3\), including
square-integrable densities after conditioning on the indicated
paired-count environment almost surely.
