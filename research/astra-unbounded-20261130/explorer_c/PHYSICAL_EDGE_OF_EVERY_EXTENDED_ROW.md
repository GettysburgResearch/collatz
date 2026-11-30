# A late counted meeting cannot fill the physical edge of an ordinary inverse row

PR224 previously classified the complete closure of rescaled counted partners of a dyadic anchor. Its proof uses the same compactness below the corrected edge, bounded hitting grades and an extracted fixed inverse suffix at a rational limit. At any fixed positive inverse row here one can choose one genuine inverse of the target as such an anchor and compensate its raw clock by initial halvings. The specific conclusion (1) distinguishes eventual partners near this edge from the sources in the actual unextended row. The standard-cycle ceiling used for (7) is separately attributed below. [Earlier full dyadic cone and its rank proof](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/EXTREMAL_DYADIC_FUSION_CONE.md).

Let \(T\) be the positive shortcut map and \(Q_t(x)\) the number of odd departures in its first \(t\) steps. Fix an ordinary target \(y\ge1\) and an integer \(q\ge0\). At raw offset \(N\ge0\) define
\[
 R_N(y,q)=\{x:T^N x=y,\ Q_N(x)=q\},\qquad
 E_N(y,q)=\{x:\exists k\ge0,\ T^{N+k}x=T^k y,\ Q_{N+k}(x)=q+Q_k(y)\}.
\]
For \(x\in E_N\), let \(J_N(x)\) be the first such \(k\). After the first plain meeting of the two time-shifted arms, their count difference stays fixed. Thus any eventual counted meeting makes their first plain meeting counted as well. All statements below concern ordinary positive integers, including their initial halvings. All real intervals use the normalized coordinate \(x/2^N\).

**Physical-edge theorem.** If \(y\) is odd and coprime to three, there is \(\epsilon(y,q)>0\) such that, simultaneously at every \(N\),
\[
 E_N(y,q)\cap\{|x/2^N-y/3^q|<\epsilon(y,q)\}
 =R_N(y,q)\cap\{|x/2^N-y/3^q|<\epsilon(y,q)\}.                 \tag{1}
\]
Every genuine row satisfies \(x/2^N\le y/3^q\). Thus a whole interval of length \(\epsilon(y,q)2^N\) above its physical edge has **no all-time counted partner**. For \(q=0\) the same interval on both sides contains only \(2^Ny\) itself. When \(2^Ny\equiv1\pmod3\) and \(q=1\), all eventual counted partners sufficiently near \(x_N=(2^Ny-1)/3\) are precisely the integers
\[
        (2^N y-2^j)/3,\qquad 0\le j<N,\quad j\text{ even},           \tag{2}
\]
that lie there. Every such partner to the left of \(x_N\) is even. In particular, on this completely explicit infinite family, **every** positive offset up to \(c_y2^N\) fails to count-fuse, even with unlimited further time. For other parities of \(N\), replace \(j\) even by \(2^j\equiv2^Ny\bmod3\). Equation (2) follows by removing the \(j\) initial halvings of a genuine one-odd row.

## The only real limit at which the first joining delay can diverge

For any finite ordinary path set
\[
 P_t(v)=\frac{3^{Q_t(v)}v}{2^t T^t v}
       =\prod_{0\le i<t,\ T^iv\ {\rm odd}}\frac{3T^iv}{3T^iv+1}.
\]
On simple paths one has \(P_t\ge c>0\) uniformly. On simple paths whose odd departures all exceed \(M\), the uniform lower bound tends to one as \(M\to\infty\). Here is a short derivation. For starts in \([1,X]\), prescribe \(n=\lceil\log_2X\rceil\) forward bits. Each length-\(n\) parity word has one residue modulo \(2^n\), by successive lifting. The number with more than \(3n/5\) odd bits is \(O(2^{H_2(3/5)n})\), using binary entropy. The remaining starts obey \(T^n v\le3^{3n/5}+(3/2)^n\) by the affine recurrence. Among positions of any simple segment having at least \(n\) steps left, all these images are distinct. There are at most \(n\) other positions. Hence such a segment visits \([1,X]\) at most \(O(X^\eta)\) times for an absolute \(\eta<1\). Summing over dyadic intervals gives a uniform reciprocal cost \(O(M^{\eta-1})\) above \(M\), and the product bounds follow. This is the elementary argument of the earlier tilted-trace packet, with the final \(n\) positions explicitly reserved for finite segments. [Prior reciprocal argument](https://github.com/GettysburgResearch/collatz/blob/aa6868996f6f30b12d91c367f7c6edcfd93784b2/research/astra-unconventional-20261126/boundary/TILTED_TRACE.md) · [Stronger interval-compression manuscript](https://rstation.ai/problems/collatz/papers/28).

When \(y\) escapes, let \(F(y)=\lim_kP_k(y)\in[c,1)\) and \(H(y)=y/F(y)\). When \(y\) eventually cycles put \(H(y)=+\infty\). The strict inequality for \(F\) uses at least one odd step on the future orbit. At any counted meeting of delay \(k\) one has the exact ratio
\[
            \frac{3^q x}{2^N y}=\frac{P_{N+k}(x)}{P_k(y)}.           \tag{3}
\]
Along **every** sequence of first delays \(k=J_N(x)\to\infty\),
\[
                     x/2^N\longrightarrow H(y)/3^q.                  \tag{4}
\]
For an escaping \(y\), the full path from \(x\) is simple. No bounded vertex \(v\) can occur in the prefix through the first meeting on a subsequence of delays tending to infinity. To see this, if \(v\) occurs at time \(t\le N+k\), fix once and for all \(a,b\ge0\) with \(T^a v=T^b y\), possible since the two futures meet. Uniqueness of alignment on the nonperiodic orbit of \(y\) gives \(t+a=N+b\) by comparing a sufficiently late state on their shared futures. Consequently they have a counted meeting by delay \(b\), including the case when this date follows the visit at \(v\). Thus all odd departures on the increasingly delayed prefixes tend uniformly to infinity. Their correction tends to one, and (3) gives (4). Moreover, using (3) at later and later dates on any fixed merged pair gives \(3^q x/2^N=H(y)F(x)<H(y)\).

For a cyclic \(y\), let \(s_0\) be its first circuit entry and let \(\ell,d\) be the raw and odd lengths of one lap. Once \(k>s_0\), the path from \(x\) before the first aligned meeting is simple. If this path entered the cycle before date \(N+k\), then both arms would have reached the same cycle by date \(N+k-1\). The cycle permutation and equality at the next date would force equality one date earlier. Thus \(P_{N+k}(x)\in[c,1]\). The lap multiplier \(\lambda=3^d/2^\ell\) lies strictly below one by the positive affine term at every lap. Since \(P_k(y)\asymp_y\lambda^{k/\ell}\), equation (3) gives \(x/2^N\asymp_{y,q}\lambda^{-k/\ell}\).

Both alternatives in (4) really occur. Take arbitrarily late \(k\) for which \(T^{k-1}y\) is odd, and put \(w=T^k y\equiv2\bmod3\). Choose a true odd inverse \((2^e w-1)/3\) with \(e\ge2\), positive and coprime to three. This gives an \(e\)-step prefix ending at \(w\) whose last raw predecessor is \(2w\), distinct from \(T^{k-1}y\). Before it append backwards another \(q+Q_k(y)-1\) positive odd unit inverses. Each step can use arbitrarily large admissible exponents because 2 has order six modulo nine. Choose the total raw length at least \(k\) and write it as \(N+k\). The resulting odd unit integer \(x\) is in \(E_N(y,q)\) and its first delay is exactly \(k\), since an earlier meeting would identify the distinct last parents. In particular \(\sup\{x/2^N:x\in E_N(y,q),\ N\ge0\}=H(y)/3^q\) with either value convention. Below this supremum every compact interval has a uniform bound on the first delay.

## The actual finite row recovered at a rational limit

The following more general local classification proves (1). Fix \(0<\theta<H(y)/3^q\). For all sources with \(x/2^N\) sufficiently close to \(\theta\), membership in \(E_N(y,q)\) has one of the following descriptions.

* If \(\theta\) is dyadic, only \(x/2^N=\theta\) itself can occur. The possible point is isolated.
* If \(\theta=2^a u/3^r\) with \(a\in\mathbb Z\), \(r\ge1\), and \(u\) a positive odd integer coprime to three, the only possible sources are **actual** arrivals at \(u\) after \(N+a\) raw steps with exactly \(r\) odd departures. All of these arrivals belong to \(E_N\) precisely when the fixed ordinary future of \(u\) has the corresponding offset to the future of \(y\): there exist \(h,j\ge0\) with \(j=a+h\ge0\), \(T^h u=T^j y\) and \(r+Q_h(u)=q+Q_j(y)\). If this fixed phase agreement fails, the neighborhood is empty. A negative arrival date gives an empty row.
* For every other \(\theta\), a whole neighborhood is empty. In particular every positive irrational below the delay limit has a uniform open gap.

Here and in (1) the neighborhoods refer to all \(N\), not merely to one chosen lift of a rational. To prove the classification, suppose counterexamples approach \(\theta\). By (4), their \(J_N\) are uniformly bounded. Advance all of them to a single fixed delay \(s\) with \(Y=T^s y\) odd. Then each is an actual integer source to \(Y\) with \(N+s\) raw steps and \(D=q+Q_s(y)\) odd departures. Strip the initial \(v_2(x)\) halvings and read the \(D\) inverse exponents from \(Y\) back. After taking a subsequence, each exponent is fixed or tends to infinity. If all are fixed, the odd core \(v\) and its raw distance \(L\) to \(Y\) are fixed, and \(x/2^N=2^{s-L}v\) identically. This also covers \(D=0\).

Otherwise let \(u\) be the last fixed vertex before the first unbounded inverse exponent, reading from \(Y\). It is an odd unit since it has an odd predecessor. Let \(L\) be its fixed raw distance to \(Y\) and \(r\) the number of remaining inverse exponents, including the first unbounded one. At that step the next odd vertex tends to infinity. All subsequent vertices in at most \(r-1\) more inverse steps do too, since each inverse at \(v\) is at least \((2v-1)/3\). The entire \(r\)-odd prefix of \(x\) reaching \(u\) therefore has correction tending to one. It reaches \(u\) at exactly date \(N+s-L\), and
\[
                 x/2^N\longrightarrow 2^{s-L}u/3^r .                 \tag{5}
\]
Unique factorization recovers \(r=-v_3(\theta)\), \(a=s-L=v_2(\theta)\), and the actual unit \(u\) from this limit. The fixed suffix from \(u\) to \(Y\) gives the claimed phase agreement. Conversely such a suffix, or any later fixed offset meeting, puts every genuine row member back in \(E_N\) by concatenation. All sources in (5) lie strictly below their displayed limit, since \(r\ge1\) actual odd departures have a strictly positive affine term. An alleged sequence of exceptions now contradicts either the constant case or (5), which proves the stated uniform neighborhoods. For \(\theta=y/3^q\) the phase agreement is automatic. When \(q=0\) the surviving isolated value is itself the genuine all-even row, proving (1) in that case too.

In fact every non-dyadic point in the second case with phase agreement really is an accumulation point from below. Construct the \(r\) inverse unit steps from \(u\) with their first exponent tending to infinity and set \(N\) equal to the total length minus \(a\). Formula (5) then realizes it. The local theorem exhibits explicit ordinary exceptional families for the binary-Haar counted-fusion estimates. It does not force any orbit entering the delay boundary to close or reach 1. The elementary finite packing bound above is the only source-level estimate needed in the proof.

[Exact finite standard-basin check](../../../reports/astra-unbounded-20261130/explorer_c/physical-row-edges.json) · [Replay](check_physical_row_edges.py).

## For the standard root the edge is a global separator at every odd depth

This section alone uses the quantitative residue estimate of Nikzad, Frinkle and Bagherzadeh. Their Theorems 2.22–2.23 give \(P_\tau(x)>3/4\) up to the first visit to 1. Their Theorem 4.2 already gives the charge-to-odd-count ceiling formula, and the proof of Theorem 3.15 states the stronger \(P_\tau(x)^{-1}<1.331964<333/250\). We use these as external written inputs, including their computational ingredients. We have not rerun their certificates. The shifted-row interpretation below applies their ceiling formula at the specified charge. [Primary manuscript, Theorems 2.23 and 4.2 and proof of Theorem 3.15](https://hexagonmath.org/pdf/2611.00033v1).

For \(x\in E_N(1,q)\), let \((\tau,D)\) be its first visit to 1 and the odd count to that visit. Matching later visits on the \((2,1)\) standard lap gives exactly \(\tau-2D=N-2q\). The product formula for \(P_\tau\) gives
\[
       b=3^q x/2^N=(4/3)^{D-q}P_\tau(x),\qquad
       d:=D-q=\lceil\log_{4/3} b\rceil.                              \tag{6}
\]
Therefore for **all** \(q,N\) at once
\[
                   R_N(1,q)= E_N(1,q)\cap\{x\le 2^N/3^q\}.           \tag{7}
\]
Indeed \(d\le0\) is exactly the condition \(\tau=N+2d\le N\), after which complete laps bring \(x\) to 1 with count \(q\) at \(N\). When \(d\ge1\), (6) and the paper's stronger bound imply \(b>1000/999\). Thus the interval \((1,1000/999]\) in the **relative physical coordinate** \(3^qx/2^N\) is empty simultaneously for all odd depths, even when \(q\to\infty\). For these later arrivals the first shifted joining delay equals \(2d-1\), at the state 2 one step before the first visit to 1. Earlier equality would give an earlier visit to 1. All-time membership for any proposed \(x,N,q\) can itself be decided by one finite test: compute \(d\) by (6), reject negative \(N+2d\) or \(q+d\), and test at raw date \(N+2d\) for state 1 and odd count \(q+d\). Sufficiency follows by advancing to a common later visit to 1, and necessity by (6). The ceiling can be evaluated by comparing integer powers. Testing these extended rows for all charges still leaves an unbounded search for full convergence.

At the two lowest odd depths the exact nearest delayed sources are elementary, without the residue estimate. For any terminating source write
\[
       G(x)=(4/3)^D P_\tau(x)=\prod_{v\ {\rm odd~before~first~1}}\frac{4v}{3v+1}.
\]
The factors increase with \(v\). Each is at least \(6/5\) since \(v\ge3\). The last one, if present, is at least \(5/4\), since the least nontrivial odd predecessor of 1 is 5. Therefore at \(q=0\) the smallest delayed normalized source is \(5/4\), realized by \(2^{N-2}5\) for \(N\ge2\). At \(q=1\), a delayed source has \(D\ge2\) and \(x/2^N=G(x)/4\ge3/8\), realized by the true segment \(3\to5\to1\) in odd time and its dyadic lifts (\(N\ge3\)). The sharp respective upper gaps from \(1\) and \(1/3\) are \(1/4\) and \(1/24\). The actual all-time complement in either upper interval follows from a positive path to the standard cycle being necessary for any membership.
