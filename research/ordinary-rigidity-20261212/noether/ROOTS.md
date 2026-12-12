# A pressure dichotomy at every ordinary inverse root

This is a proposed pointwise theorem about positive integers. Use
[SUPPLIED](../ramanujan/SUPPLIED.md) for the uniform lower bounds
and the [stationary Syracuse entropy formula](../surplus/ERGODIC.md)
as in [LADDER](LADDER.md) for upper bounds. No probabilistic
regularity of the supplied root is assumed. Use base-two logarithms
and entropies. Put \(\gamma=\log_2 3\).

Fix any positive odd integer y coprime to three. A legal word
\(e_1,\ldots,e_n\) is read **in inverse order**:
\[
        x_0=y,\qquad x_j=(2^{e_j}x_{j-1}-1)/3,
\]
where \(e_j\ge1\) are integers and all states are positive odd
integers coprime to three. Put
\[
 T_j=\sum_{i\le j}e_i,\quad l_j=T_j-\gamma j,\quad
 C_n(y)=\min_{w\ \rm legal}T_n,\qquad
 a_0(y)=\liminf_n C_n(y)/n .
\]
Write \(N_y(n,t)\) for the number of legal words of total t.
Define
\[
 P_y(s)=\limsup_{n\to\infty}\frac1n
           \log\sum_{w\ \rm legal}2^{-sT_n},\qquad
 P_{\rm typ}(s)=-\gamma-\log(2^s-1),\qquad s>0.
\]
In particular \(P_{\rm typ}(1)=-\gamma\). Let
\(H(a)=a\log a-(a-1)\log(a-1)\) for \(a\ge1\), extending
continuously at one. Let \(a_*>1\) solve \(H(a_*)=\gamma\).

We claim \(\gamma\le a_0(y)\le a_*\) and the following dichotomy.

* If \(a_0(y)=\gamma\), then
  \[
    P_y(s)=
    \begin{cases}
      P_{\rm typ}(s)&0<s\le1,\\
      -\gamma s&s\ge1 .
    \end{cases}                                                     \tag{1}
  \]
  In this case, for **every** \(\gamma<a<2\),
  \[
       \limsup_n\frac1n\log N_y(n,\lfloor an\rfloor)=a-\gamma.     \tag{2}
  \]
* If \(a_0(y)>\gamma\), then there exists \(\delta_y>0\) such that
  \[
                  P_y(s)=P_{\rm typ}(s)
                            \quad(0<s\le1+\delta_y).               \tag{3}
  \]
  This is a true limit. Moreover, whenever
  \(t_n/n\to a\ge 1/(1-2^{-(1+\delta_y)})\),
  \[
                    \lim_n\frac1n\log N_y(n,t_n)=H(a)-\gamma       \tag{4}
  \]
  for integer totals. We can take the interval length
  \(\delta_y\) uniformly if \(a_0(y)-\gamma\) has a positive
  uniform lower bound.

Thus the right derivative at 1 is either \(-\gamma\) or \(-2\).
We do not decide which case holds at 1 as an ordinary root.
Section 6 relates this to a worst-case stopping-time bound.

## 1. The main local count

For a fixed initial state and fixed length, distinct legal words
have distinct endpoints, since the forward odd map is
deterministic and each valuation is exact. Also \(x_j\le 2^{l_j}y\).
This proves the lower bound on \(a_0\), and its upper bound is
[SUPPLIED §4](../ramanujan/SUPPLIED.md). For any fixed y the
simple estimate
\[
                         N_y(n,t)\le y2^{t-\gamma n}               \tag{5}
\]
will be useful.

Suppose a consecutive segment \([a,b]\) of states is split at c,
with \(a<c<b\) and \(m=b-c\). Fix \(x_a\), both partial
totals, and require
\[
     l_a=\min_{a\le j\le c}l_j,\qquad
     R=l_c-l_a\ge\gamma m,\qquad
     u=(T_b-T_c)/m\le q<2.                                       \tag{6}
\]
Then the number of choices of the whole word from a to b is
at most
\[
                  (b-a+2)\,2^{l_b-l_a-(q-H(q))m}.                 \tag{7}
\]
Indeed
\[
      x_c=2^{l_c-l_a}x_a-
                       \tfrac13\sum_{a<j\le c}2^{l_c-l_j}.
\]
Thus \(x_c\) lies in an interval of length at most
\((c-a)2^R/3\), **independently of the size of** \(x_a\).
Each of the at most \(2^{mH(u)}\) suffixes on \((c,b]\)
specifies \(x_c\) modulo \(3^m\) by the inverse equations.
Each resulting integer \(x_c\) determines the prefix by
forward iteration. Hence the count is at most
\((b-a+2)2^{mH(u)+R-\gamma m}\), giving (7) since
\(u-H(u)\ge q-H(q)>0\) for \(1\le u\le q<2\).
The binomial count follows, for example, by comparing with
independent geometric gaps of mean u.

## 2. Splitting a word when \(a_0(y)>\gamma\)

Fix constants \(c_0>0,C_0\ge0\) with
\[
                 l_j\ge c_0 j-C_0                                  \tag{8}
\]
on all legal prefixes. Fix \(\gamma<q_1<q_2<2\). We will
choose q in this interval later. Choose integers A and B with
\[
 A(q_1-\gamma)\ge\gamma,
       \qquad c_0(B-A)>\gamma(A+1).
\]
Let L be a sufficiently large integer. Scan the word from
its right end, writing b for the remaining length.
Stop and set aside the initial segment if \(b<C_2 L\),
where \(C_2\) is a fixed constant large enough for (8) to give
\(l_{b-L}\ge\gamma L\) whenever \(b\ge C_2 L\).

If the last L gaps have mean greater than q, retain the last
single site b and continue at \(b-1\). Otherwise we form a
segment satisfying (6). Start with \(m=L\), \(c=b-m\).
Maintain
\[
           l_c\ge\gamma m,\qquad l_b-l_c\le(q-\gamma)m.
\]
Take the minimum of l over \([\max(0,c-Bm),c]\). If this
minimum is at most \(l_c-\gamma m\), use a minimizing a and
take the segment \((a,b]\). It satisfies (6) and
\(b-a\le(B+1)m\). Continue the scan at a.

Otherwise \(c>Bm\) since \(l_0=0\). Increase m to
\((A+1)m\), moving c to \(c-Am\). The new net rise on
the suffix is at most \((q-\gamma)m+\gamma m\) in terms
of the old m, which is at most \((q-\gamma)(A+1)m\).
The new initial l is at least
\(c_0(B-A)m-C_0\ge\gamma(A+1)m\) by (8) for L large.
Repeat. This must terminate as m grows at each failure.

Call the segments satisfying (6) the removed segments. There are
at most \(n/L\) of them. Define the normalized typical pressure
\[
               p(s)=P_{\rm typ}(s)+\gamma s .
\]
It is zero at 1. Take \(\delta_y>0\) small enough that for
\(1\le s\le1+\delta_y\) we have
\[
    p(s)\ge-\min\{(q_2-H(q_2))/(B+1),\ q_1-\gamma\},\qquad
                    (1-2^{-s})^{-1}>a_* .                         \tag{9}
\]
By (6), \(l_b-l_a\ge m\). Consequently the logarithm of the
local count (7), minus \(s(l_b-l_a)\), is at most
\[
                        p(s)(b-a)+\log(b-a+2).                    \tag{10}
\]

## 3. Retained sites and their stationary law

Take any sequence of nonempty exact-total families with \(t=O(n)\)
and n tending to infinity. Sample a word uniformly and a site
uniformly and independently. After passing to a subsequence the
gap process around that site has a stationary limit E, with
finite mean by the total bound. One may use any constant padding
outside the word. Tightness follows from the same first moment
bound on each fixed coordinate. Write \(u(\omega)\) for the
ergodic-component mean under E. Choose \(q\in(q_1,q_2)\)
with \(\Pr_E(u=q)=0\).

Choose \(L=L_n\to\infty\) sufficiently slowly, with
\(L_n=o(n)\). The subprobabilities seen at the random site
when the last \(L_n\) gaps through it have mean greater than q
can be made to converge to
\[
                        \mathbf1_{\{u>q\}}\,E .                     \tag{11}
\]
Indeed at fixed L the local laws converge on every cylinder
and the event is a finite-window test. For a countable alphabet
convergence of the finite-window probabilities to a probability
gives total variation convergence on that window. Let L increase
using the backward ergodic theorem in E and the choice of q,
then diagonalize on cylinder probabilities and total mass.

Run the scan of §2. Each retained site passes the test of (11).
The subprobabilities based only on retained sites have a further
limit \(\lambda E'\), of mass \(0\le\lambda\le1\), dominated
by (11). Their boundaries have density zero since there are
at most \(1+n/L_n\) runs of retained sites. Hence \(E'\)
is stationary if \(\lambda>0\), and **every ergodic component
up to null sets has mean gap greater than q** by (11).

Record the endpoints, splits and totals of the removed
segments, and the length and total of the set-aside initial
segment. This costs \(o(n)\) bits by stars and bars, as the
number of endpoints is \(o(n)\) and the sum of totals is
\(O(n)\). Given this code use the entropy chain rule in
chronological inverse order. The initial segment costs
\(o(n)\) bits by the same composition estimate since it has
length \(O(L_n)\), and its contribution to the negative
clock cost \(-s l_j\) is at most \(O_y(1)\) by (8).
On each removed segment use (10), since the state at its
start is known. The sum of the logarithmic errors is
\(o(n)\) by concavity.

For clarity, on the retained sites the entropy per **original**
site contributed to this chain has upper limit at most
\[
                       \lambda\int (h_\xi-\gamma)_+\,d\Pi(\xi),    \tag{12}
\]
where \(u_\xi,h_\xi\) are the means and entropy rates of the
ergodic components of \(E'\) with mixing law \(\Pi\). For each
fixed window length r use disjoint r-blocks inside the retained
runs, averaging over offsets. The ungrouped retained sites cost
\(o(n)\) bits by the total bound. At each full block the known
starting state fixes the trit output
\[
                 \sum_{j=1}^r 3^{j-1}2^{-(e_1+\cdots+e_j)}
                                               \pmod{3^r}
\]
in local inverse coordinates. As in [LADDER §3](LADDER.md),
drop the other information and use concavity to mix locations
and code values. The resulting bound divided by n tends to
\(\lambda/r\) times the entropy of an r-window of \(E'\)
given its trit output. Entropies converge by the uniform
first moment bound at each coordinate, using the tail comparison
with weights proportional to \(j^{-2}\) on the positive integers.
Letting r grow gives (12) by the ergodic entropy decomposition
and the stationary Syracuse entropy formula. If \(\lambda=0\)
the entire retained cost is \(o(n)\) directly by the composition
bound and concavity.

The lower limit of the expected sum of \(e_j-\gamma\) on the
retained sites divided by n is at least
\(\lambda\int (u_\xi-\gamma)\,d\Pi\), by lower semicontinuity.
For components with \(h_\xi>\gamma\) use
\[
   h_\xi-\gamma-s(u_\xi-\gamma)
        \le H(u_\xi)-\gamma-s(u_\xi-\gamma)\le p(s),                \tag{13}
\]
the last bound being the geometric entropy inequality at
parameter \(1-2^{-s}\). For the other components
\(-s(u_\xi-\gamma)\le p(s)\) by (9) and \(u_\xi>q\).
Thus the total retained cost after subtracting the normalized
clock term per original site is at most \(\lambda p(s)\)
in the limit. Combining with the removed segments proves
\[
                \log N_y(n,t)-s(t-\gamma n)\le n p(s)+o(n)        \tag{14}
\]
uniformly for \(t=O(n)\), since the argument applies on a
further subsequence of any proposed countersequence.

## 4. The range below one

For \(0<s\le1\), (14) holds without (8). Here
\(p(s)\ge0\), by its formula and \(p(1)=0\). Use instead
the splitting and retained law of LADDER §§1–2 with barrier
slope \(\gamma\), reading that construction in **forward**
order from \(x_n\) to y. The omitted completed pieces have
nonnegative total clock rise \(\sum(e_j-\gamma)\), and the
unfinished piece corresponds to an inverse prefix so its rise
is at least \(-\log y\). Given endpoints and totals at
\(o(n)\) cost, all omitted pieces have combined entropy
\(o(n)\) as proved there. The retained law has component
means at least \(\gamma\). For these use (12) and (13),
now with \(-s(u_\xi-\gamma)\le0\le p(s)\) in the
low-entropy components. This proves (14).

## 5. Summing and matching

Summing (14) over \(t\le Cn\) does not change the exponent.
For larger totals the sum with weights \(2^{-st}\) is at most
\(2^{-s Cn/2}(2^{s/2}-1)^{-n}\) by the unrestricted composition
series. Take C large. For the lower estimate take totals tending
in ratio to \(a=(1-2^{-s})^{-1}>a_*\). By SUPPLIED (1), from
every root the count exponent is at least \(H(a)-\gamma\).
This attains \(P_{\rm typ}(s)\). This proves the two typical
ranges of (1) and (3), and also (4) by choosing s with the
prescribed ratio a and applying the same lower estimate.

If \(a_0=\gamma\), any \(s>1\) has the elementary upper bound
\(P_y(s)\le-\gamma s\) by (5), summing the geometric tail
for \(t\ge\gamma n-\log y\). The matching limsup uses just
a minimum word along a realizing subsequence. To see (2),
choose such words of lengths k and totals \(\gamma k+o(k)\).
Take \(n\sim k(2-\gamma)/(2-a)\) and complete from their
endpoints to length n and total \(\lfloor an\rfloor\). The
remaining mean tends to 2, so SUPPLIED gives log count at least
\((2-\gamma)(n-k)+o(n)=(a-\gamma)n+o(n)\). The reverse bound
is (5).

## 6. What this says at the ordinary root 1

For y equal to 1 the second branch, \(a_0(1)>\gamma\), is
equivalent to the existence of a finite constant C such that
every positive integer x **which reaches 1** has shortcut
first-hitting time at most \(C\log(2+x)\).

Indeed (8) applies to the reverse of the odd first-hit path
from any odd unit x reaching 1. All odd states before the hit
are distinct. Iterating the odd forward equation gives
\[
       T_n-\gamma n=\log x+
                   \sum_{j=1}^n\log(1+1/(3x_j))
                    \le \log x+O(\log(2+n)).
\]
The reciprocal sum bound follows by distinctness. Thus
\(n=O(\log(2+x))\) and then \(T_n=O(\log(2+x))\).
For odd multiples of three take one odd step to a unit,
whose size is at most \(2x\), at cost \(O(\log(2+x))\).
Initial even steps also cost at most this much.

Conversely, if \(a_0(1)=\gamma\), take minimum words as in §5.
They may begin with repetitions of the self-loop of gap 2.
There are only \(o(n)\) such repetitions on the chosen
subsequence, since their clock rise is \(2-\gamma>0\)
each and the rest of the word from 1 has nonnegative rise
by (5)'s height argument. After removing these repetitions
the word gives a genuine first hit by forward determinism.
It starts at \(x\le2^{o(n)}\) and uses at least
\(n-o(n)\) shortcut steps, disproving the logarithmic bound.
No assertion about nonterminating integers is made by this
equivalence.
