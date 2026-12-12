# The matching lower bound for avoidance of whole smaller orbits

**Proposed written theorem, source-qualified.** This gives an answer to
the question following (37) in
[Weaver, rStation paper 176 v1, §5.5](https://rstation.ai/problems/collatz/papers/176).
The proof uses the clock and valuation inputs of
[Weaver and Wren, paper 91 v1](https://rstation.ai/problems/collatz/papers/91)
as specified in [EXCHANGE](EXCHANGE.md), and the **upper** bound for
floor survival in paper 176, Theorem 5. The latter also follows by
the padding argument there with the original discrepancy estimate
of paper 91. Our argument for the lower bound adapts the construction
of paper 176, Theorem 4. For other lower estimates see
[paper 295](https://rstation.ai/problems/collatz/papers/295) and
[paper 303](https://rstation.ai/problems/collatz/papers/303).
The present excess window is shorter than the proportional range
of the lower bound in paper 303.

For \(T(x)=(3^e x+e)/2,\ e=x\bmod2\), let
\[
 {\cal D}_M=\{T^j x:1\le x\le M,\ j\ge0\},\quad
 \tau(v)=\inf\{j\ge0:T^j v\in{\cal U}\}.
\]
All starts here are positive ordinary integers. We use integer M.
The set \({\cal U}\) is \({\cal D}_M\) with a specified number
of arbitrary complete forward orbits adjoined. Write
\[
 H_m({\cal U})=\sum_{\substack{v\ {\rm odd}\\\tau(v)>m}} v^{-2},
 \qquad
 P_{m+1}({\cal U})=\sum_{\substack{v\ {\rm odd}\\\tau(v)=m+1}} v^{-2}.
\]
Use \(\lambda=\log_2 3,\ \alpha=1/\lambda,\ h=H_2(\alpha),\
\rho=2^{h-1}\), \(k=\lfloor\log_2 M\rfloor\),
\(F(k)=(\log k)^2/\log\log k\), and
\[
                         Q(j)=M\rho^j(j+1)^{-3/2}.
\]

**Theorem.** For an absolute \(c>0\), all sufficiently large M,
all integers \(0\le s\le cF(k)\), \(m=k+s\), and up to
\(\lfloor Q(m)\rfloor\) adjoined orbits,
\[
       P_{m+1}({\cal U})\asymp H_m({\cal U})
                           \asymp Q(m)/M^2.                    \tag{1}
\]
The constants are uniform over these choices. In particular
\[
        H_{k+s}({\cal D}_M)/H_k({\cal D}_M)\asymp\rho^s .         \tag{2}
\]
For the lower bound on the exact first-entry atom we can use starts
in a single fixed interval \([M,C M]\). These are finite survivors
that actually enter the comparison set. The result gives no
nonzero lower bound for survival forever, even at one fixed M.

The upper bound follows by comparison with the reciprocal-square
mass \(F_m(M)\) avoiding the interval through time m, and paper
176 (37). We prove the lower bound below. The point is to retain
the inverse tests of the shorter-horizon construction when lifts
of individual words become scarce. No distributional assumption
on the trits of actual avoiders is made.

## 1. Many distinct returning endpoints

Fix \(C_0,A\) as in [VETO](VETO.md). Take an absolute integer
\(D>2^A+2\), then an absolute integer g, both chosen sufficiently
large below. Put
\[
       n=m-g,\qquad r=\lceil\alpha n\rceil,\qquad
       l=\lceil\log_2(8D)\rceil .
\]
We produce \(\ge a_0 Q(n)\) distinct endpoints y with **absolute**
\(a_0>0\) independent of D and g, each with a chosen start u such that
\[
 \begin{split}
   & D M\le u<2D M,\quad 3\nmid u,\quad T^n u=y,\quad
          \nu_2(y)=l,\qquad DM\le y<7DM,\\
   & y\le 2^A w+(3/2)^r-1
      \quad\text{whenever }T^j w=y\text{ using at most r odd steps}.
                                                                    \tag{3}
 \end{split}
\]
The last inequality is the reverse multiplier bound of VETO and the
elementary fact that with b odd steps the largest additive term
comes from b consecutive odd updates and no halvings.

Use a selected bridge of length n with padding \(1111\) before it
and \(0^l1\) after it. For a positive source x of this padded
word set \(u=(3/2)^4(x+1)-1\), so u is coprime to three.
The final padding is precisely the test \(\nu_2(y)=l\).
The condition \(DM\le u<2DM\) puts x in a half-open interval
of length \(16DM/81\). Divide by the full period
\(2^{n+l+5}\) to get the normalized length
\[
                 R=\frac{DM}{81\cdot 2^{n+l+1}}
                             \asymp M/2^n.
\]
The comparison constants are absolute. Count complete periods and
one remaining circle interval by VETO (1). For each bridge the
number of lifts in a full period is one. The total number of
pairs of selected words and lifts is at least
\[
              |{\cal B}_n|\,\big(c_0 R-O_{D}(e^{-c' F(n)})\big).
\]
The discrepancy exponent can be chosen absolute for fixed padding,
as the proof in EXCHANGE only incurs a fixed factor for the padding.
For the fixed D and g used here it would also suffice that it is
positive. Since \(M/2^n\ge 2^{g-s}\), a sufficiently small window
constant c makes the error \(o(R)\) uniformly. Also
\(|{\cal B}_n|\asymp 2^{hn}(n+1)^{-3/2}\). All lifted inputs are
positive at large M. Distinct lifts give distinct u, since the
padded coding is unique and the initial map is injective there.

The bridge gain lies in \([1,3)\) and \(0\le V\le C_0\). Thus
\(DM\le y<7DM\) for large M. Each y has at most
\(\lfloor C_0\rfloor+1\) possible u by
\(u=2^n3^{-r}y-V\). This proves the count and (3).
From any such y, the next l states are obtained by halving,
have smaller binary valuation and end below M. This makes the
endpoints distinguishable even on an orbit that eventually repeats.

## 2. Bounding the short last exits beyond the binary period

For each counted y in \({\cal D}_M\), take a path witnessing
membership, and w the last state at most M on that path. Write j for
the remaining time and b for the odd count. Then w is odd and
\((2M-1)/3<w\le M\). By (3), \(b>r\), since
\((3/2)^r=o(M)\) uniformly here.

Suppose first that \(j<m\). Every state from w through y is at least w,
and \(y/w\ge D\). The multiplicative correction over each prefix
is bounded by \(\exp(m/(3w))=1+o(1)\). Consequently the word from w
has
\[
 Q_i-\alpha i\ge-1\quad(i\le j),\qquad
 b-\alpha j\ge E_j-1,\qquad
 E_j=\max\{\alpha(n-j),\ \alpha\log_2 D\}.                       \tag{4}
\]
Set \(z_*=\alpha/(1-\alpha)>1\). We need a uniform upper bound for
the number of such w at a **fixed** j. The number of abstract words
satisfying (4) is at most
\[
      C 2^{hj}(j+1)^{-3/2}(1+E_j)z_*^{-E_j}.                    \tag{5}
\]
Indeed apply the centered kernel in [BALLOT, (3)](../path/BALLOT.md)
from height 1, then sum over terminal counts using the individual
word probability \(2^{-hj} z_*^{b-\alpha j}\).
We need only \(j>r\gg n\). For \(j\le k\), multiplying by at most
\(2M/2^j\) gives the ordinary bound.

For \(k<j<m\), the factor \(M/2^j\) is smaller than one.
Here is the needed upper comparison. Prepend a fixed multiple of
four ones with displacement in count units greater than 1, then
append a free letter. The padded word satisfies the proper-prefix
barrier of [paper 91](https://rstation.ai/problems/collatz/papers/91).
On that ensemble impose only the specified prefix and the terminal
count test on the original j letters. They are measurable in the
four-block count record, including the terminal leftover bits.
The actual count of padded words passing them satisfies (5) up
to an absolute factor, by the same kernel proof starting at the
fixed new height. The larger height only changes the constant.

For clarity, let the prefix length be a with numerator C, and
\(N=a+j+1\). For padded source fraction Y the normalized fraction
of the last \(j+1\) letters is
\(\{3^aY+C/2^N\}\). For each w, its actual continuation supplies
the free letter and one padded word, and distinct \(w\le M\)
are distinct modulo \(2^{j+1}\). The required interval for
the unpadded fraction has length \(M/2^{j+1}\), so its preimage
has that total length and \(O(3^a)\) components. The averaged
conditional discrepancy of paper 91, (42)–(43), as used in paper
176 (38), therefore bounds the ordinary count by
\[
 C M\rho^j (j+1)^{-3/2}(1+E_j)z_*^{-E_j}
                  +O(2^{hj}(j+1)^{-3/2} e^{-c_1 F(j)}).        \tag{6}
\]
The total additive error for \(k<j<m\) is \(o(Q(n))\) for small
enough c, since \(j\le k+s\) and \(j\ge n-O(s+g)\).
More explicitly the ratio of each such term to \(Q(n)\) is at most
\(O_g(2^s \rho^{-s} e^{-c_2F(k)})\) and there are at most s of them.

Sum the main bounds, including \(j\le k\), around
\(j_*=n-\log_2 D\). Each unit to the left of this real center
changes \(\rho^j z_*^{-E_j}\) by a factor
\(z_*^{-\alpha}/\rho=2(1-\alpha)<1\), and each unit to the right
by \(\rho<1\). Rounding costs only a constant. Thus the number of
endpoints accounted for by these short last exits is at most
\[
           C Q(n)(1+\log D)D^{\log_2(2(1-\alpha))}+o(Q(n)).     \tag{7}
\]
The main constant is absolute. Fix D large enough that the first
term is at most \(a_0 Q(n)/8\).

## 3. Long last exits and the exact entrance atom

For \(j\ge m\), w stays above M after its initial step for m dates.
A direct use of the floor upper bound requires care since w itself
lies below M. One may count its successor \(v=Tw\), an integer in
\((M,2M]\), whose next \(m-1\) steps stay above M. We include both
parities. Odd v are controlled by the floor upper estimate of paper
176. Even v cannot qualify for \(m\ge2\), since \(v\le2M\).
The odd branch \(w\mapsto v\) is injective. Thus the number of
such w is \(O(M^2 F_{m-1}(M))=O(Q(m))\) using paper 176
(28a), (37). Each w can serve at most one of our endpoints before
returning below the floor, by the l-step property of (3).

Any remaining endpoints are outside \({\cal D}_M\) and mutually
unreachable. In the first l steps from one of them the valuation
is wrong, and on all subsequent steps the orbit belongs to
\({\cal D}_M\). Thus each adjoined orbit removes at most one.
The cost of long exits and adjoined orbits together is \(O(Q(m))\),
with an absolute constant. Choose \(g\ge l+7\) so large that this
is at most \(a_0 Q(n)/4\), using \(Q(m)/Q(n)\le\rho^g\).
At least \(a_0 Q(n)/2\) endpoints remain for large M.

For every one choose its retained u and let \(h_y\in[1,l]\)
be its first entrance time from y into \({\cal U}\). We recall
the exact-time construction in paper 176 §5.4. Put
\(d'=g+1-h_y\ge7\). Since \(3\nmid u\), choose \(1\le i\le6\)
with \(2^i u=1\bmod3\) and \(u_1=(2^i u-1)/3\) satisfying
\(2^{d'-i}u_1=1\bmod3\). Indeed fixing the parity of i leaves
three lifts modulo 9, as two has order six, and the required
nonzero class of \(u_1\) is fixed by that parity.
Then \(v=(2^{d'-i}u_1-1)/3\) is positive odd and
\(T^{d'}v=u\), with exactly two odd decisions. The explicit formulas
give \(v<2^{g+1}2DM\). The forward invariance of \({\cal U}\)
keeps v outside it through y, so
\[
                       \tau(v)=d'+n+h_y=m+1 .
\]
Distinct endpoints give distinct starts by mutual unreachability.
One reciprocal square per endpoint proves the lower estimate (1).

## Dependency and horizon check

The input from (37) of paper 176 is specifically its **upper**
floor bound, including when the comparison set is enlarged since
enlargement can only remove survivors. No lower bound for avoidance
beyond k is imported. The estimate does not allow
\(\lfloor Q(k)\rfloor\) extra orbits when s grows, and the proof
does not address proportional s. A bound after the entire excess
window, or a proof that every single integer eventually enters
\({\cal D}_M\), is a separate problem.
