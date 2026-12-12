# An exponential cost for late merging under positive drift

**Proposed written theorem.** We consider the shortcut map \(T(x)=(3^e x+e)/2,\ e=x\bmod2\) on \(\mathbb Z_2\). Let \(\mu_p\) be the law on that space whose successive T parities are independent bits of probability p for one. It exists and is unique by triangular binary coding. Its restrictions to the first n bits can equivalently be sampled using ordinary representatives modulo \(2^n\). Only the first arm is sampled. The second arm is a deterministic function of the first.

Take
\[
 X_0=x,\qquad Y_0=3^r x+B,\qquad x\sim\mu_p,\qquad
 r\in\mathbb Z,\quad B\in\mathbb Z[1/3],\quad 3^{\max(0,-r)} B\in\mathbb Z .
\]
Write \(X_t=T^t X_0,\ Y_t=T^t Y_0\), e and f for their departure bits, and
\[
 s_t=r+\sum_{i<t}(f_i-e_i),\qquad
 Y_t=3^{s_t} X_t+B_t.
\]
We first treat nonnegative r and integral B. The extension to negative r is given in Section 4.

**Theorem.** Fix \(\log_3 2<p<1\) and \(0<\eta\le1\). There are constants \(\epsilon,c,C>0\) depending only on p and \(\eta\) such that, uniformly over integers \(0\le r\le\epsilon n\) and B,
\[
 \Pr\left[
      s_n=0,\ X_n=Y_n,\
      (s_t,B_t)\ne(0,0)\ \text{for every }0\le t<\eta n
    \right]\le C e^{-cn}.                                         \tag{1}
\]
Equality at the end refers to actual equality of the two affine functions on the input cylinder. Indeed when \(s_n=0\) it is equivalent to \(B_n=0\), a property of the n bits. Early equalities of charts are deliberately excluded. Initial slopes exactly equal to one are allowed.

## 1. The random real series

For a finite binary word u of length m put
\[
 q_u(l)=\sum_{i<l}u_i,\qquad
 V(u)=\sum_{0\le i<m}u_i 2^i 3^{-q_u(i+1)}.
\]
The T iterate over u is \(3^{q_u(m)}2^{-m}(x+V(u))\). For the driver, the real infinite sum exists almost surely by the strong law and \(p>\log_3 2\). Its law has no atoms. If a largest positive atom mass existed, the nonempty finite set attaining it would be sent into itself by both inverse maps of
\(z\mapsto 2z,\ z\mapsto(2z+1)/3\), by conditioning on the first bit. Both are increasing bijections on the line, so on that finite set they would have to fix every point. There is no common fixed point.

For every \(\delta>0\), choose \(L\) sufficiently large and a small fixed \(b>0\). Uniformly for \(z\in\mathbb R\),
\[
                  \Pr(|V(e_{[0,L)})-z|\le b)<\delta.             \tag{2}
\]
Indeed an atomless probability on the real line has uniformly vanishing interval masses as the width tends to zero, by tightness and compactness. Approximate the infinite sum in probability by the finite one. We can first choose b and then use every sufficiently large L.

## 2. What a future merge says about a quiet block

The bit \(e_t\) is independent of the driver past. The indicator \(I_t=1_{e_t\ne f_t}\) is determined by that past because \(3^{s_t}\) is an odd unit, and \(B_t\) depends only on the previous bits. More explicitly
\[
        2 B_{t+1}=3^{f_t}B_t+f_t-3^{s_{t+1}} e_t .
\]
When \(s_t=0\), \(B_t\) is an integer. To see this directly, write \(2^tX_t=3^{q_e(t)}x+C_e\), and likewise with the initial \(3^r x+B\) for Y. Then \(2^t B_t\) is an ordinary integer at grade zero. Since \(B_t\in\mathbb Z_2\), it is divisible after clearing the binary denominator.

Suppose the terminal conditions of (1) hold. For the two words from t to n, denoted by \(u,v\), inversion gives the **exact** rational identity
\[
                     B_t=3^{s_t}V(u)-V(v).                       \tag{3}
\]
This follows by canceling the final common multiplier, and is valid even for a driver with no ordinary positive representative at infinite depth.

Choose \(\log_3 2<a<a'<p\). Call a block start t regular if every length \(l\in[L,n-t]\) has both odd counts at least \(a l\) on \([t,t+l)\). At a regular start, the parts of the two sums in (3) after the first L letters have size at most
\[
                 D_L=\sum_{i\ge L}(2/3^a)^i.
\]
If the two L-letter words coincide, this implies
\[
           |B_t-(3^{s_t}-1)V(e_{[t,t+L)})|\le (3^{s_t}+1)D_L .
\]
Fix L large enough that \(2D_L<\min(1,b)\). For \(s_t=0\), this would force \(B_t=0\). For all other s the ratio \((3^s+1)/|3^s-1|\) is at most two. Hence, before coalescence, a regular quiet block forces the event in (2) with the past-measurable target \(B_t/(3^{s_t}-1)\). At zero grade take the target to be 0, since the block in question is then impossible. We have never conditioned the driver on a regular future.

## 3. Counting the bad starts without conditioning on the second arm

Take disjoint L-blocks starting at \(0,L,\ldots,(m-1)L\), where \(m=\lfloor\eta n/L\rfloor\). Statements below are for sufficiently large n. All smaller n can be included by increasing C. Take \(\delta<2^{-8}\) in (2). The conditional bound at each successive block and a union over subcollections give
\[
   \Pr(\text{at least }m/2\text{ blocks hit their targets})
                     \le 2^m\delta^{m/2}.
\]

Put \(M=\sum_{t<n} I_t\). Since \(s_n=r+\sum I_t(1-2e_t)\), for small \(\lambda>0\) and \(d=\mathbb E\exp(\lambda(1-2e_0))<1\),
\[
              \mathbb E \exp(\lambda(s_n-r))d^{-M}=1 .
\]
Thus \(s_n=0,\ M\ge \xi n\) has probability at most \(e^{\lambda r}d^{\xi n}\), exponentially small on taking \(\epsilon\) small enough after \(\xi\) is fixed. We may take \(\xi<\eta/(16L)\). On the remaining event fewer than \(m/4\) of the tested blocks contain a mismatch.

If at least \(m/4\) starts are irregular, choose at each such start a witnessing interval of length at least L. Together they cover at least \(mL/4\), by including each respective first block. There is a disjoint subfamily of total length at least \(mL/12\ge\eta n/24\), by choosing the longest remaining interval first and deleting those meeting it, which are contained in its triple enlargement. On each selected interval either the driver count is below \(a' l\), or at least \((a'-a)l\) mismatches occur. With \(\xi< (a'-a)\eta/48\), the driver-low intervals therefore have total length at least \(\eta n/48\).

For any given disjoint family of driver-low intervals of total length H, independence and a Chernoff bound give probability at most \(\exp(-c_0 H)\) with \(c_0=c_0(a',p)>0\). The number of families of disjoint intervals of length at least L is \(\exp(O(n\log L/L))\) for fixed large L. Indeed there are at most \(n/L\) intervals, and one may specify the starts and ends by two subsets of \(\{0,\ldots,n\}\) of that size or smaller. Choose L sufficiently large before \(\xi,\epsilon\). The union bound is exponentially small.

Outside these exceptions at least half the tested blocks are quiet and regular. On the event in (1) all their targets must therefore be hit. This proves (1).

## 4. Scope

The integral condition in the zero-grade argument is automatic for \(r\ge0\) and integral B. For \(r<0\) with \(3^{-r}B\in\mathbb Z\), at grade zero the second word has at least \(-r\) ones already, so the same proof works. The bound from the exponential martingale only improves when r is negative. A bounded additional power of three in the denominator of B is also harmless after shrinking the fixed tolerance at zero grade.

For a uniform estimate when the terminal divergence of grades is small but nonzero one would need to control an extra term in (3). We do not assert such an extension. Nor can (1) be applied to the fair law or to \(p=\log_3 2\) by taking a limit of constants. This is a quantitative estimate for a specified biased word law. It does not forbid a particular ordinary word from having the event in (1).

[Late.lean](Late.lean) proves the exact finite affine formula, the intercept identity from equal endpoints and equal total slopes, and the uniform target bound with explicit tail bounds and the zero-grade integrality hypothesis. Its rational calculation uses the common initial word of the two arms. The probabilistic argument, the deduction of the tail bounds and the application to binary inputs are written proofs.
