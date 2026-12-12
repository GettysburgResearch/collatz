# Exactly which binary expansions use finitely many balanced classes?

**Proposed unconditional written theorem.** A positive real has finitely many balanced classes among its successive lower binary truncations **if and only if** the chosen binary expansion ends in zeros or eventually alternates. The expansion ending in ones at a dyadic rational does not qualify. There is an effective finite rigidity estimate for the parity counts below. [PrefixRigidity.lean](PrefixRigidity.lean) proves the numerator and residue estimates. [PrefixWindow.lean](PrefixWindow.lean) proves the full finite bound (1) of §2, including the power-of-two lifting, and the implication from uniformly bounded counts to the two eventual patterns. The equivalence with finitely many balanced classes is a written argument.

[The cubic bound](CUBIC.md) and [PolynomialCut.lean](PolynomialCut.lean) further improve the threshold of §2.

The labels here are finer than invariant component colors. The result allows hypothetical extra cycles and escapes.

## 1. Three equivalent conditions

Take the shortcut map \(T\) and write \(Q_j(u)\) for the number of odd departures in \(j\) shortcut steps. For a positive dyadic \(y=2^a u\), \(a\in\mathbb Z\), \(u\) odd, set
\[
                  P(y)=2^a(3u+1).
\]
Call two such numbers balanced if \(P^r(y)=P^r(z)\) for some common \(r\ge0\). This is an equivalence relation by extending both equalities to the larger date. On ordinary integers it is exactly meeting at a common shortcut time with equal odd counts. Indeed \(P\) commutes with doubling and
\[
             P^{Q_j(u)}(u)=2^j T^j(u).
\]
Conversely, after \(r\) odd steps on each path strip off all following factors of two. The resulting odd part and total number of halvings are read from the same \(P^r\) value.

Expand \(X\ge 1\) in binary, keep its chosen expansion and let \(u_i\) retain the integer part and the first \(i\) fractional bits, read as an integer. Thus \(u_{i+1}=2u_i+w_i\), \(0\le 2^iX-u_i\le1\). Write \(y_i=2^{-i}u_i\). Ignoring any initial zero terms also permits \(0<X<1\). Then the following are equivalent.

1. The numbers \(y_i\) use only finitely many balanced classes.
2. The numbers \(Q_i(u_i)\) are bounded.
3. The digits \(w_i\) eventually vanish or eventually alternate.

In particular the *odd parts* of the denominators of the real values in (3) divide three. This is a statement about expansions and distinguishes the two at a dyadic value.

Condition (3) implies (2). For zeros the extra ticks are halvings. For an alternating tail take a starting position \(a\) with \(2^a X=A/3\), \(A\) positive and prime to three. At depth \(a+j\), the integer is \((2^jA-r)/3\), \(r=1,2\). For \(j\ge2\) the first \(j\) ticks use exactly one odd departure and reach \(A\).

For (2) implying (1) use \(P^{Q_i(u_i)}(y_i)=T^i(u_i)\). Since \(P(t)\le4t\), the endpoint is a positive integer bounded by \(4^{Q_i(u_i)}X\). The pair of count and endpoint determines the balanced class.

## 2. A finite rigidity estimate proving (2) implies (3)

For \(R\ge1\) set
\[
                  B(R)=3^R+(R+2)R(R+1).
\]
If \(Q_i(u_i)\le R\) for every \(0\le i\le N\), then at each \(B(R)<i\le N\) with \(u_i\) odd, one has
\[
                            u_i\equiv5\pmod8.                         \tag{1}
\]
Thus a one at such a position requires a zero just before it and another one two positions earlier. In an infinite expansion this gives (3), by applying the implication back from arbitrarily late ones if there are infinitely many.

**Forbidden residues.** Suppose \(k\ge2\), \(D=3^{k-1}\) and \(3^k v+1\equiv0\pmod{2^{L+1}}\). Then \(v\) is odd, and
\[
                 D T(v)=(D-1)/2+2^L z
\]
for some positive integer \(z\). The numerator \(b=(D-1)/2\) is strictly positive. Evolve it by \(b\mapsto b/2\) when even and \(b\mapsto(3b+D)/2\) when odd. During \(L\) ticks its parities agree with those of \(T(v)\), by induction on the remaining precision since \(D\) is odd. At an odd tick the numerator grows by at most \((D+3)/2\), and an even tick halves it. Positivity at the end gives
\[
         2^L\le (D+3)^R(D-1)/2
            \quad\Longrightarrow\quad L\le 2k(R+1)                  \tag{2}
\]
whenever \(Q_{L+1}(v)\le R\). Here \(D+3\le 2^{2k}\). For \(k=1\) the numerator vanishes, explaining the exceptional period two.

**Locating the forbidden residue in a prefix.** Fix \(i\) as above, \(u=u_i\) odd, \(q=Q_i(u)\in[1,R]\). Let \(0=p_1<\cdots<p_q<i\) be the departure dates of the ones and put \(p_{q+1}=i\). For \(1\le k\le q\),
\[
  2^{p_{k+1}}\mid 3^k u+A_k,\qquad
  A_k=\sum_{s=1}^k 3^{k-s}2^{p_s}< 3^k2^{p_k}.
\]
This follows by unrolling the affine maps, and \(3\nmid A_k\). If \(p_2\ge3\) then (1) follows at once. Suppose \(p_2\le2\).

For every \(k\ge2\) choose
\[
 p_k+2k\le j<p_k+2k+2\cdot3^{k-1},\qquad 2^j\equiv A_k\pmod{3^k}.
\]
Indeed two generates the units modulo \(3^k\), since \(v_3(4^{3^a}-1)=a+1\) by induction using the difference of cubes. If \(j<p_{k+1}\), put \(v=u_{i-j}=\lfloor u/2^j\rfloor\) and \(t=u\bmod 2^j\). The integer
\[
                     b=(3^k t+A_k)/2^j
\]
is positive, less than \(3^k+1\) by \(A_k<2^j\), and congruent to one modulo \(3^k\). Thus \(b=1\). Dividing the unrolled divisibility by \(2^j\) gives
\[
                3^k v+1\equiv0\pmod{2^{p_{k+1}-j}}.
\]
The available prefix count bounds the count at this shorter time. Applying (2) with \(L=p_{k+1}-j-1\) gives
\[
                p_{k+1}-p_k\le 2k+2\cdot3^{k-1}+2k(R+1).
\]
The bound is immediate as well if \(j\ge p_{k+1}\). Summing from \(k=2\) to \(q\), and adding \(p_2\le2\), gives \(i\le B(R)\), a contradiction.

## 3. Finite labels really do bound the counts

This direction uses a small amount of uniformity on ordinary paths. We give details so that there is no need to assume a conjecture on an individual orbit.

For odd \(u\) let \(Uu\) be the odd part of \(3u+1\). Write \(b_j(y)\) for the odd part of \(P^j(y)\). These are the successive \(U\)-states beginning with the odd part of \(y\). Put
\[
        C_r(y)=3^{-r}P^r(y)
            =y\prod_{j<r}\left(1+\frac1{3b_j(y)}\right).
\]

**Uniform tail on a simple path.** For any finite or infinite segment of distinct odd states, the sum of \(1/u\) over states \(u>B\) tends uniformly to zero with \(B\). Here is an elementary proof in the style of [Weaver, §7](https://rstation.ai/problems/collatz/papers/177/v1) and the [orbit-union estimate](https://github.com/GettysburgResearch/collatz/blob/79051a1af320d1a81721fac334bc94061f13a171/research/astra-global-pursuit-20261128/arithmetic/ALL_CLOCK_ADJACENT_TARGETS.md). Fill in the intervening shortcut steps. There are no repeated shortcut states in the segment since all the halvings leading to different odd endpoints are disjoint. For \(J=\lfloor(\log_2 V)/2\rfloor\), count the forward images of the odd states below \(V\). Except for the last \(J\) shortcut positions they are all distinct at time \(J\). The number is therefore at most
\[
     J+\#T^J([1,V]\cap\mathbb Z).
\]
The words having over \(3J/5\) ones occupy at most \(2^J e^{-cJ}\) residue classes modulo \(2^J\), by the fair-binomial tail and the parity bijection. The remaining images are at most \(V(3^{3/5}/2)^J+(3/2)^J\) by unrolling. This gives \(O(V^{1-\delta})\) states for some absolute \(\delta>0\), enough by dyadic summation. In particular the product on a simple segment is bounded absolutely by some \(K\), and is uniformly close to one if all states exceed a large cutoff.

Fix one of the finitely many classes, occurring infinitely often, and a reference \(y_b\) in it. We prove that its members along the expansion meet the reference after a bounded number of \(P\)-steps. This suffices, since if \(P^r(y_i)=P^r(y_b)\), the exponent of two in \(P^r(u_i)\) is at least \(i-b\). At that exponent of shortcut time the path from \(u_i\) has had exactly \(r\) odd departures, hence \(Q_i(u_i)\le r+b\).

**Eventually periodic case.** All members reach the same odd cycle. Let \(d_i,d_b\) be first entrance times in odd steps. Once both are on the cycle, equality at any later date implies equality already at \(r=\max(d_i,d_b)\). Indeed \(P\) is injective on dyadics with odd part on that cycle, as the odd predecessor within the cycle is unique and the power of two can then be cancelled. If \(d_i>d_b\) then
\[
                   C_{d_i}(y_b)=C_{d_i}(y_i)\le K X.
\]
But \(C_r(y_b)\to\infty\) by the repeated cycle. Thus \(d_i\) is bounded.

**Nonrepeating case.** All the states of each path are distinct, so \(C_r(y_i)\) converges to a finite value \(C(y_i)\), common to the class, say \(A\). For every positive integer \(u\),
\[
                             C(u)>u+1                                \tag{3}
\]
when this limit is finite. Indeed writing \(P^j(u)=2^{a_j}b_j(u)\) gives \(a_j\ge j\) and
\[
      C(u)-u=\sum_{j\ge0}2^{a_j}/3^{j+1}\ge1.
\]
Equality would force \(a_j=j\) for all \(j\), so \(b_j+1=(3/2)^j(u+1)\) would be integral for every \(j\), impossible.

Since \(C(u_i)=2^i A\), (3) implies \(A>X\), even for the expansion ending in ones. Consequently \(A/y_i\ge A/X>1\). The uniform tail forces every such path to pass through an odd integer at most some fixed \(M\). For each of these finitely many integers \(v\), the date \(d\) with \(b_d(y_i)=v\) is the same across all the paths of this class visiting it. Otherwise compare two at their common later date to see a repeat in the forward orbit of \(v\). At that date \(d\) even their powers of two must agree since they meet later and \(P\) commutes with dyadic scaling. Thus one representative for each visited \(v\le M\) suffices. Taking the maximum of the finitely many dates of meeting with \(y_b\) and the visit dates proves the boundedness assertion.

This proves (1) implies (2) in the list in §1. No numerical record or unproved delay estimate was used.

## 4. A consequence for common-label trees

Start with a positive odd integer \(n\). Append bits, requiring every successive normalized truncation to stay in the balanced class of \(n\). The only two possible types of infinite branch are now known. More strongly, there is a cutoff depending on \(n\) beyond which every one in **every finite branch** has to be preceded by 10.

Indeed there exists a fixed \(R(n)\) bounding all the prefix counts here. In the cycle case use §3 with \(X\) replaced by \(n+1\), and in the nonrepeating case use \(C(n)>n+1\). Apply (1) of §2 to each finite branch. After the cutoff, each branch therefore appends zeros or follows the alternating pattern until it appends only zeros. If one records only the successive nonzero bits, the possible edges are \(u\mapsto 2^h u+1\) for \(h\ge1\) subject to the balance condition with \(2^h u\). Only finitely many edges in the entire rooted tree have \(h\ne2\). The remaining infinite rays use the genuine sibling relation \(P(4u+1)=4P(u)\) for odd \(u\).

For an invariant component coloring different balanced classes can still have the same color. This classification gives no bound on how many such classes a component can use along a boundary. A proof of convergence cannot assume that number is finite.
