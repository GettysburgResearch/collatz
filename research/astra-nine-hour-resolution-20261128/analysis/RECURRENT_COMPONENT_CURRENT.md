# A recurrent network on a putative escaping component

November 28, 2026. This gives a conditional exclusion of positive escaping orbits and an unconditional obstruction to one class of arithmetic certificates for its hypothesis. It leaves the existence of such an orbit and of additional positive cycles unresolved.

## Network and certificate

Write \(T(n)=(n+\mathbf1_{n\ {\rm odd}}(2n+1))/2=r_n n+b_n\), with \(r_n=1/2\) or \(3/2\) and \(b_n=0\) or \(1/2\). In an escaping component \(C\), every forward orbit is simple and tends to infinity. The corrected physical height
\[
 H(n)=n\prod_{\substack{x\in O(n)\\x\ {\rm odd}}}(1+1/(3x))
\]
obeys \(n<H(n)\ll n\), \(H(Tn)=r_nH(n)\), and \(T^j n/H(T^j n)\to1\). The uniform upper estimate follows from the simple-orbit packing input reviewed in [ESCAPE_ENDPOINT_MASS.md](ESCAPE_ENDPOINT_MASS.md). For recurrence below, only \(H(n)\ge n\) is needed.

Give the undirected edge from \(n\) to \(Tn\) conductance \(w(n)/H(n)\), where \(0<w(n)\le C_0\). This network is recurrent. For every \(R=4^j\), separate the vertices of the component at most \(R\) from those above \(R\). Every crossing source belongs to \([(2R-1)/3,2R]\), so the cut conductance is bounded by \(C_0\sum_{(2R-1)/3\le n\le2R}1/n=O(1)\). The crossing-source intervals of successive cuts are disjoint for large \(j\). The Nash–Williams bound gives infinite resistance to infinity. Equivalently, a unit flow to infinity spends energy at least the reciprocal cut conductance on each of these disjoint cutsets.

For an ordinary function \(c\), take \(u(n)=(n+c(n))/H(n)\). If \(c(n)=o(n)\), then \(u\) is bounded and nonconstant on \(C\). On any forward tail it tends to 1. Constancy would force \(c(2^j n)=2^j(H(n)-n)\) on every doubling ray in the component, contradicting sublinearity. The strict inequality \(H(n)>n\) follows because there is an odd term in every positive forward orbit. Any bounded subharmonic or superharmonic function on a connected recurrent network is constant, by hitting a specified vertex almost surely and stopping the bounded function there. Thus one global choice of \(c=o(n)\), \(w\) as above, and a weak drift inequality on all escaping components would rule them out. The argument also works for a bounded explicitly nonconstant \(u\) without the sublinearity assumption. A bounded subharmonic \(u\) off a nonempty set \(E\subset C\) obeys \(u\le\sup_Eu\), by stopping on first hitting \(E\). In particular, defects confined to finitely many vertices all with \(u<1\) are harmless if the tail limit is 1.

Define an arithmetic current independently of any hypothetical component:
\[
 J(n)=w(n)\left(\frac{c(Tn)+b_n}{r_n}-c(n)\right),\qquad
 (L_2J)(y)=\tfrac14 J(2y)+\tfrac94{\bf1}_{y\equiv2\pmod3}J((2y-1)/3).
\]
On \(C\), the outward voltage current on \(n\to Tn\) is \(J(n)/H(n)^2\). The sum of outward currents at \(y\), with incoming edges given the opposite orientation, is \((J-L_2J)(y)/H(y)^2\). In particular \(J\ge L_2 J\) gives subharmonicity, and reversing the inequality gives superharmonicity.

## An ordinary obstruction to small correctors

Suppose the weights are uniformly bounded above and away from zero. For any
\[
 0\le\beta<1-\log_3 2
\]
there is **no** \(c\) with \(|c(n)|\ll(1+n)^\beta\) whose induced current satisfies either global weak inequality. The same conclusion holds if the inequality may fail on a finite set with finite forward saturation. This rules out bounded arbitrary correctors, including bounded residue tables. The restriction to a global arithmetic inequality matters. The proof does not use or establish the existence of any escaping component.

For \(T^kx=y\) let \(A_k(x)=\prod_{j<k}r_{T^jx}\). Positivity of affine offsets gives \(A_k(x)\le y/x\). If \(y\) is nonperiodic, each \(x\) reaches \(y\) at most once. Since \(|J(x)|\ll(1+x)^\beta\), one has
\[
 \sum_{k\ge0}(L_2^k|J|)(y)
 \le C y^2\sum_{x\ge1}(1+x)^\beta/x^2<\infty\qquad(\beta<1).
\]
Iterating \(J\ge L_2J\) gives \(J(y)\ge0\). For a periodic \(y\), every off-cycle incoming current is now nonnegative. The product of the homogeneous slopes around the cycle is strictly less than one, since some offset is strictly positive. Going once around the cycle gives \(J(y)\ge A_{\rm cyc}^2 J(y)\), hence \(J(y)\ge0\) there as well. For \(J\le L_2J\) apply this sign argument to \(-J\). The argument localized to vertices outside the forward saturation of an exceptional finite set works identically, since none of their predecessors can belong to that saturation.

In either sign, for every \(x\to T^k x=y\) whose orbit and incoming branches avoid the exceptional saturation,
\[
 |J(y)|\ge A_k(x)^2|J(x)|.
\]
For integers \(t,k\ge0\) with \(k\ge1\), start at \(n=2^t(2^k-1)\). There are \(t\) even steps followed by \(k\) odd steps, ending at \(y=3^k-1\). All visited vertices tend uniformly to infinity as \(k\to\infty\), so any fixed finite saturation is avoided. Write \(A_j=A_j(n)\), \(A=A_{t+k}=2^{-t}(3/2)^k\), and \(d_j=J(T^j n)/w(T^j n)\). Propagation to \(y\) gives \(|d_j|\ll (1+y)^\beta(A_j/A)^2\). The definition of \(J\) telescopes exactly to
\[
 c(n)=2^t(1-(2/3)^k)+c(y)/A-\sum_{j<t+k}d_j/A_j .
\]
The even descent followed by an odd rise gives \(\sum_{j<t+k}A_j\ll1+A\). Choose \(t=\lfloor k\log_2(3/2)\rfloor\), so \(1\le A<2\), \(2^t\asymp(3/2)^k\), and \(y,n\asymp3^k\). Consequently
\[
 c(n)=2^t(1-(2/3)^k)+O(3^{\beta k}).
\]
The principal term grows faster than \(3^{\beta k}\) under the stated hypothesis, contradicting \(|c(n)|\ll n^\beta\).

The obstruction leaves open arithmetic corrections closer to linear, weights tending to zero, or inequalities confined to physically defined components or with controlled boundary defects. No such certificate is supplied here.
