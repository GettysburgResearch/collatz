# Directed square defects on two progressions and a decidable sparse test

**Source-qualified written theorem.** Let \(R(n)\) mean that the positive shortcut orbit of \(n\) visits one. Put
\[
       \mathcal I=\{q>0:q\equiv67\bmod 2^{20}\}.
\]
There is a fixed finite \(B>0\) with the following property. If positive Collatz convergence fails, then the count \(E(X)\) of \(q\in\mathcal I,\ q\le X\) failing at least one of
\[
       R(q)\ \Longrightarrow\ R(q^2),\qquad
       R((3q)^2)\ \Longrightarrow\ R(3q)                               \tag{1}
\]
satisfies
\[
           \limsup_{X\to\infty}(\log X)^B E(X)/X=+\infty.                \tag{2}
\]
The same assertion holds if the directions of both implications are reversed. The two upper limits may use different subsequences. Consequently \(E(X)=O(X/(\log X)^B)\), or validity of (1) with only finitely many exceptions, suffices for full convergence.

There is also a decidable \(S\subset\mathcal I\) on which (1) alone suffices, even after deleting any finite subset. For some fixed integer \(p\), such a set can be selected with
\[
                        \#(S\cap[1,X])=o((\log X)^p).                  \tag{3}
\]
A second explicitly scheduled set, of size \(o(2^{h(X)^2})=X^{o(1)}\) with \(h(X)=\lfloor\log_2(1+\lfloor\log_2 X\rfloor)\rfloor\), can be required to approach the same negative integer \(q_- = 67-2^{20}\) at both the binary and ternary places. For any fixed \(K,L\), all but finitely many selected \(q\) belong to \(q_-\bmod 2^K3^L\). All tested roots and all ordinary paths in these sufficiency assertions are positive.

## Two directed square tests transmit a tripling comparison

By [the 67 square identity](../explorer_b/SQUARE_COMPATIBILITY_RIGIDITY.md), for every \(q\in\mathcal I\) the actual trajectories of \(q^2\) and \(9q^2\) meet at date 13 with effective grades equal. In particular they have the same value of any ordinary invariant binary mark \(f\). On the other hand, putting \(q=67+2^{20}v\),
\[
                  T^{20}q=2+3^9v,\qquad T^{20}(3q)=1+3^8v.             \tag{4}
\]
These follow from \(T^{19}67=T^{14}201=1\), with grades 8 and 4, and the subsequent one or six steps in the positive \(1,2\) cycle. Thus they are distinct affine functions of the unread integer.

Apply [Lean Assurance Lab, Paper 225/v1, “Which branch has color one?”, general prescribed-class comparison](https://rstation.ai/problems/collatz/papers/225/v1) at \(F(q)=3q\), \(\ell=20\), \(r_0=67\). Its hypotheses are positivity of both source arms, invariance of \(f\), and the different affine endpoints at the common prescribed depth. For every nonconstant invariant \(f\), each order of the unequal colors occurs more than any fixed multiple of \(X/(\log X)^B\) along a subsequence, with \(B\) depending only on the fixed comparison. In particular, take \(f=1_R\) under the hypothesis that some positive start misses one. If \(f(q)=1,\ f(3q)=0\), the common square color forces failure of the first test in (1) when it is zero, and of the second when it is one. This proves (2). Apply the opposite cut for the reversed pair. The same \(q\) is counted only once in (2); relative to a count on individual square roots through \(3X\), the two source families are disjoint because their residues modulo four are 3 and 1.

In particular this uses two directed tests on the displayed paired roots. It does not require a square comparison on every odd multiple of 243. The separate [elementary bridge](../explorer_b/SQUARE_COMPATIBILITY_RIGIDITY.md) obtains that three-family criterion from explicit arithmetic and PR146's finite stabilized descent, without the analytic directed-mass theorem used here.

## Sparse computable selection

Use the fixed-class construction of [Lean Assurance Lab, Paper 227/v1, “From a directed cut to a cheap finite path” and “The algorithm and its finite certificates”](https://rstation.ai/problems/collatz/papers/227/v1). Its input is the directed lower count through \(X\) for **every** nonconstant invariant binary coloring, with exponent \(B\) independent of that coloring, on a specified decidable allowed class. Deleting any finite initial segment is permitted. For any computable nonincreasing positive dyadic-shell price \(w\) with \(\sum_{k\ge1} k^B2^{-k}\sum_{q\le2^k}w(q)<\infty\), its construction gives a decidable subset \(S\) of the allowed sources. Arbitrarily late selected charges supply routes in both directions between 1 and each positive target, and \(\sum_{q\in S}w(q)<\infty\). Different allowed classes can be specified at different stages if the same price meets their individual summability tests.

Here (4) and Paper 225 furnish that input on our fixed class \(\mathcal I\). Take \(w(q)=(1+\lfloor\log_2q\rfloor)^{-p}\) for any fixed integer \(p>B+2\). Splitting the inner sum at \(2^{k/2}\) verifies the price condition. Since \(w\) is nonincreasing, splitting the finite selected total price at any fixed earlier cutoff gives \(w(X)\#(S\cap[1,X])\to0\), which is (3). The fixed exponent \(p\) in this version is existential; we do not claim an explicit value for \(B\).

Each charge \(q\to3q\) on a selected route can be transmitted using the two implications (1) and the actual square fusion. Ordinary edges are valid in either direction for \(R\). For any requested target, a sufficiently late route avoids a given finite set, hence transmits \(R(1)\) to the target. For the simultaneous reverse orientation one can instead use the routes back to 1 backwards. Under universal convergence all tested implications hold.

## Approaching one explicit signed integer

Here is a way to choose provably distinct branches on successively finer classes even though their two square arms coincide. Under the signed shortcut map the negative center \(q_-=-1048509\) reaches \(-5\) in 81 steps with 40 odd departures; its triple reaches the fixed point \(-1\) in 39 steps with 11 odd departures. The first negative cycle is \(-5,-7,-10\). Their signed orbits never meet: meeting at any date would give the same future cycle.

Fix \(K\ge20,L\ge0\). Let \(r\) be the least nonnegative residue of \(q_-\bmod M,\ M=2^K3^L\); \(r\) is odd so \(r>0\). For \(q=r+Mv\), the two \(K\)-step endpoints have the form
\[
        a+3^g3^L v,\qquad b+3^{g'+1}3^L v,\qquad
        a=T^K(r),\quad b=T^K(3r),\quad (g,g')=(Q_K(r),Q_K(3r)).
\]
They are distinct as functions: at the integral, possibly negative, \(v=(q_--r)/M\) their values lie on the disjoint signed orbits just identified. Each of \(a,b\) is a positive ternary unit, since its arm has had an odd departure and every later shortcut output is still a ternary unit. Moreover \(a<3^{g+L},\ b<3^{g'+1+L}\), by evaluating the same affine identities at \(v=-1\), when both initial signed points and both endpoints are strictly negative.

The relifting argument in [Paper 227, paragraph following its near-one identity](https://rstation.ai/problems/collatz/papers/227/v1) now applies literally. Every \(a+s v\) with \(s=3^j,\ 0<a<s,\ 3\nmid a\) is an actual common-depth binary branch. Pull the unit \(a\) backwards \(j\) times choosing unit predecessors \((2^e a-1)/3\) with \(1\le e\le4\), as in its table. The resulting base \(p\) satisfies \(3^j p\le2^{\sum e}a\), hence \(0<p<2^{\sum e}\); lifting by \(2^{\sum e}v\) gives the specified branch. Prepending halvings pads both arms to the same depth. Applying Paper 225 to these two distinct affine branches yields (2), counting \(q\equiv q_-\bmod M\), with a possibly class-dependent exponent. The positive substitution \(q=r+Mv\) changes the counting scale by only a fixed factor. This proof imposes the ternary restriction before counting; an unrestricted estimate on the binary class could not simply be divided by \(3^L\).

Apply the Paper 227 scheduler again at stage \(j\) with \(K=20+j,L=j\) and the completely specified price \(w(q)=2^{-h(q)^2}\). It satisfies the weighted summability condition for every finite exponent, so each stage terminates despite the varying exponents. As before, the selected roots are decidable, finite deletion preserves sufficiency, and the total price gives the announced \(o(2^{h(X)^2})\) count. The nested arithmetic classes give the two simultaneous limits. The signed center is used to certify distinct finite affine functions on these classes; this argument does not transport a signed orbit label to positive parameters.

**Finite check and boundary.** The four positive seed paths and all-variable square merger are checked in [SquareCompatibility.lean](../explorer_b/SquareCompatibility.lean). The signed seed and its triple above can be replayed by summing the departure parities while applying the integer formula \(x\mapsto (3x+1)/2\) on odds and halving on evens. None of these finite computations verifies the source's analytic cut estimate or the universal implications (1). Establishing the required paucity of actual positive square defects remains open.
