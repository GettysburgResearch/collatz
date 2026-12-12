# Reducing the surplus entropy to binary autocorrelations

**Proposed written theorem.** Use [PROJECTION](../surplus/PROJECTION.md) and [ENTROPY](../surplus/ENTROPY.md), including their hypotheses on a random N-bit word b. In particular its count profile is \(q_i=\theta i+o(N)\) uniformly on the support and \(H(b)=Nh_2(\theta)+o(N)\) in bits. Write
\[
     \gamma=\log_2 3,\quad 0<\delta<1-\gamma\theta,\quad
     r=q_N,\quad 1-\gamma h/N\longrightarrow\delta,\quad
     B=(r,C\bmod 3^h),\quad k=1/\delta .
\]
Here h is fixed for each N, or specified by r, with uniform convergence. For any \(s>0\), use the shortcut odd count \(Q_l\) and set
\[
   L_l(z)=\sum_{x\bmod 2^l}s^{Q_l(x)+Q_l(x+z)},\qquad
   P_k(s)=\limsup_{l\to\infty}\frac1l\log_2\|L_l\|_k,\qquad
   \|L_l\|_k^k=\sum_{z\bmod 2^l}L_l(z)^k .
\]
Then
\[
 \boxed{
 \limsup_{N\to\infty}N^{-1}H(b\mid B)
       \le P_k(s)-2\theta\log_2 s-h_2(\theta).
 }                                                               \tag{1}
\]
Neither k nor s has to be integral. One may use (1) at the geometric clock exactly as in ENTROPY §3. The full pressure need not be attained on typical words. One may alternatively set \(s=1\) and use in the definition of \(L_l\) only terms in which **both** counts are within \(\epsilon l\) of \(\theta l\), for any fixed \(\epsilon>0\).

## 1. Subinterval differences for two words

Choose a rational \(d>\delta\) arbitrarily close to \(\delta\), with \(d<1-\gamma\theta\), and use the mask partition in PROJECTION §1 with inclusion fraction d. Partition every mask at **all** the grid points, so its constituent blocks are among a fixed partition of the dates. If necessary increase the original subdivision parameter so the selected length completed before t still exceeds \(\delta-(1-\gamma\theta)(1-t)\) on the unit scale. This works by the same bound \(dt-2/m\) there, counting only complete original subdivisions.

In addition to B condition on the counts at all partition endpoints. Call the new observation \(B_*\). This costs only \(O_d(\log N)\) bits. Draw b and \(b'\) independently conditional on \(B_*\), with the same conditional law. The pair entropy is \(H(b)+H(b\mid B_*)\). For the moment fix a possible list of the endpoint counts, common to both words. Let
\[
              Z=(C-C')/3^h,\qquad |Z|\le2^{\delta N+o(N)}.
\]
The local words on a block \([i,j)\), of length \(l=j-i\), determine the entering binary residues \(x,x'\bmod2^l\) by the parity bijection. We have
\[
 x'-x\equiv
       \frac{3^{a_i} Z+C_i'-C_i}{2^i}\pmod{2^l},
             \qquad a_i=h-r+q_i.                                  \tag{2}
\]
Indeed on the full binary residues the shift is \(3^{h-r}Z\) and the slopes through date i coincide. In particular the numerator displayed in (2) is divisible by \(2^i\). As \(C_i,C_i'\le 2^{i+o(N)}\), the local shift is given modulo \(2^l\) by
\[
            D_{[i,j)}(Z)=\lfloor 3^{a_i}2^{-i}Z\rfloor+e_i
\]
with \(|e_i|\le2^{o(N)}\). Fix a list of all these errors for now.

**For each mask the map from Z to the list of its local shifts is injective on the possible Z.** For two different possible values take their difference w. It is a nonzero integer of size at most \(2^{\delta N+o(N)}\). On every block of that mask, (2) gives
\[
             3^{a_i}w=2^j n+O(2^{i+o(N)}),\qquad n\in\mathbb Z .
\]
Thus \(w-2^j3^{-a_i}n\) satisfies precisely [PROJECTION (5)](../surplus/PROJECTION.md), with \(i=\lfloor uN\rfloor\). Its rank argument, including the use of the Subspace Theorem, gives a contradiction for all sufficiently large N. This needs no knowledge of the common residue within either pair. In this use even the errors need not have been identical, but fixing them makes the local shifts functions of Z.

## 2. Hölder across the masks

For the pair law above, consider the sum of \(s^{q_N+q_N'}\) over its support. For each fixed list of counts and errors, drop all word constraints at fixed Z except the local shifts. By bijection on each block, this part of the sum is bounded by
\[
                  \sum_Z\prod_I L_{|I|}(D_I(Z)) ,
\]
with I ranging over the blocks. The Z range here is restricted to the values possible before dropping constraints. For the version with restricted counts keep that local restriction in each block. It holds there eventually by typicality and the fixed positive relative block length.

If there are J masks, every factor in the product occurs in exactly dJ of them. Hölder with exponent J for each mask gives the bound
\[
 \prod_{M}
 \left(\sum_Z \prod_{I\subset M} L_{|I|}(D_I(Z))^{1/d}\right)^{1/J}
 \le \prod_I\|L_{|I|}\|_{1/d}
 \le 2^{(d-\delta)N}\prod_I\|L_{|I|}\|_k .
\]
The first inequality uses the injectivity on each mask and sums independently over all its binary shifts. The second compares counting norms on \(2^{|I|}\) points. There are only \(2^{o(N)}\) choices of the two fixed lists. Every pair has weight \(2^{2\theta N\log_2 s+o(N)}\), and its entropy is at most log support size. Divide by N, pass to limsup with the partition fixed, then let d decrease to \(\delta\). This proves (1).

## 3. A finite upper test for the pressure

The coordinator proposed the following recursion. On a block of length l let \(D=\operatorname{ord}_{2^l}(3)\) and let U be a strictly positive function of the gap a modulo D. If
\[
 \left(\sum_{z\bmod 2^l}
     \left(\sum_{x\bmod 2^l} s^{p+q}U(a+q-p)\right)^k
                  \right)^{1/k}\le A U(a)
           \quad\text{for every }a\bmod D,                         \tag{3}
\]
where \(p=Q_l(x),\ q=Q_l(3^a x+z)\), then
\[
                           P_k(s)\le l^{-1}\log_2 A .
\]
Here use the unrestricted pressure. To check the test put
\[
      L_n(a,w)=\sum_{x\bmod 2^n}s^{Q_n(x)+Q_n(3^a x+w)}
\]
for integer a of either sign, using dyadic units. Split both x and w at l low bits, giving low residues x and z in the notation of (3). The first state after l steps is an affine bijection of the unread binary tail of x. The second state is \(3^{a+q-p}\) times that first state plus an offset which is an affine bijection of the unread tail of w, of slope \(3^q\), for each fixed x,z. This follows from the affine word formula after subtracting the two states with equalized slopes. Hence by the triangle inequality in \(\ell^k\) over the unread w,
\[
 \|L_{l+n}(a,\cdot)\|_k
  \le\left(\sum_z\left(\sum_x s^{p+q}
            \|L_n(a+q-p,\cdot)\|_k\right)^k\right)^{1/k}.
\]
Use (3) inductively, starting with one constant multiple of U covering all lengths below l and all a. The asserted pressure bound follows at \(a=0\). For \(l=1\), \(U=1\), this gives exactly the two-type bound in [PAIRS](../surplus/PAIRS.md).

## 4. Sharpness target

Put \(D_0=1-h_2(\theta)\). For the restricted \(s=1\) pressure as \(\epsilon\downarrow0\), the diagonal shift gives at least \(h_2(\theta)\). Averaging over all shifts gives at least \(2h_2(\theta)-1+\delta\), since the sum of the correlations is the square of the size of the restricted binary set. If the larger of these two lower bounds were exact, (1) would give the optimal
\[
         \limsup N^{-1} H(b\mid B)\le(\delta-D_0)_+ .
\]
The reverse inequality follows already from the size of the observation. The Hölder and recursion arguments do not prove this sharpness target.
