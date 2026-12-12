# A parity bias in the terminal clock, and jumps on every octave

**Written theorem conditional on the cited inputs.** Choose x uniformly in the integer octave \([2^m,2^{m+1})\). Let \(T\) be the shortcut map, \(Q_t(x)\) its number of odd departures in t steps, and \(L(x,t)=t-2Q_t(x)\). For each fixed positive v use \(H_v(x)\) for the indicator of ever visiting v, \(h_v\) for its natural density, and
\[
 R_v(x)=L(x,\tau_v(x)),\qquad
        \tau_v(x)=\min\{s\ge0:T^sx=v\}
\]
on that event. Products with the indicator are defined to vanish off the event. Put \(\gamma=\log_2 3,\ \kappa=(1-\gamma/2)^{-1}\) and \(Z\sim{\cal N}(0,\kappa)\), with the second parameter denoting variance.

For every bounded measurable F continuous almost everywhere for the Gaussian law,
\[
 \lim_{m\to\infty}\sqrt m\,\mathbb E\left[
      (-1)^x H_v(x) F(R_v(x)/\sqrt m)\right]
       =\frac{h_v}{\kappa}\mathbb E[Z F(Z)].                       \tag{1}
\]
For example the difference between the even and odd fractions hitting v with \(R_v(x)>0\) is
\[
         \frac{2h_v}{\sqrt{2\pi\kappa m}}+o(m^{-1/2}).
\]
The difference in the total fractions hitting v is \(o(m^{-1/2})\).

For adjacent integers define
\[
 D(x)=\inf_{T^s x=T^u(x+1)}(L(x,s)-L(x+1,u))
\]
with empty infimum \(+\infty\). There is an absolute \(b>0\) such that for **every sufficiently large m**
\[
 \Pr(D(x)>b\sqrt m\mid x\ {\rm even})\asymp m^{-1/2}.            \tag{2}
\]
For odd x the same conclusion holds with the two arms reversed. Thus on each large octave an order \(1/\sqrt m\) fraction of neighboring starts allow no meeting, at any times, with both time and odd-count differences bounded by \(b\sqrt m/3\) in absolute value. The analogous upper bound follows from counted synchronization. This improves the window and single-octave bounds in [JUMPS](JUMPS.md). Large differences are compatible with convergence of both starts.

## The sign is visible in a single reverse clock

Take \(t=\lfloor\lambda m\rfloor\) with \(\lambda=1/4\), \(q=Q_t(x)\), \(y=T^t x\). Uniformly in **all** functions \(|G(q,y)|\le1\) we have
\[
 \mathbb E[(-1)^x G(q,y)]
      =\mathbb E\left[\frac{t-2q}{t} G(q,y)\right]+o(m^{-1/2}).
                                                                    \tag{3}
\]
The pair \((q,y)\) is exact. The function may depend on m and on the whole trajectory from y onward.

To prove this, sample a uniform t-bit parity word w. Each w specifies a unique \(x_0\in[0,2^t)\) by the parity bijection. Given w, x equals \(2^m+2^t j+x_0\) for j uniform in \([0,M)\) with \(M=2^{m-t}\). Thus
\[
       y=Y_q+3^q j+c_w,\qquad Y_q=3^q M,\quad 0\le c_w<2\cdot3^q .
\]
Indeed \(c_w=3^q(x_0+\sum_{i=1}^q 2^{a_i}/3^i)/2^t\), with zero-based odd dates \(a_i<t\) in increasing order. Replace this progression by the progression of the same residue in \([Y_q,2Y_q)\), at total variation cost at most \(1/M\).

Use the independent positive gaps with probabilities \(2^{-g}\), sums \(S_j\), and residues \(Z_j=\sum_{i=1}^j3^{i-1}2^{-S_i}\pmod{3^j}\) from [DECODE](DECODE.md). If \(q\ge1\), reading backwards to the earliest one gives q gaps, which include the ones themselves. The unused initial zeros have length \(t-S_q\). Hence \(c_w\equiv Z_q\bmod 3^q\), and the **initial sign** is
\[
                    (-1)^x=1-2{\bf1}_{S_q=t}.
\]
[Lean](Parity.lean) checks this last equivalence from the exact cleared affine formula and the gap representation. In the word experiment the weight of each triple \((q,s,z)\), \(q\ge1,\ s\le t\), is \(2^{s-t}\Pr(S_q=s,Z_q=z)\). This follows since each list has gap probability \(2^{-s}\) and specifies one word of probability \(2^{-t}\).

Set \(d=\lfloor m^{1/4}\rfloor\). The event \(q<d\) is exponentially unlikely by the fair binomial law. By [Weaver, Paper 5/v2, Theorem 1](https://rstation.ai/problems/collatz/papers/5/v2), replacing the joint gap probability above by
\[
                 3^{d-q}\Pr(S_q=s,Z_d=z\bmod 3^d)
\]
costs \(O_A(d^{-A})\) in summed absolute error per q for every fixed A. The weights \(2^{s-t}\le1\) cannot increase that bound. Summing in q and choosing A large gives \(o(m^{-1/2})\) error for either expectation in (3). Both the sign and the centered fraction are functions of \((q,s)\). This step needs no relative error at an individual residue.

The resulting experiment can be sampled by drawing the original fair word and, for \(q\ge d\), drawing y uniformly in \([Y_q,2Y_q)\) in the single residue class \(Z_d\bmod3^d\). The interval contains a whole number of periods modulo \(3^q\). Only the suffix up through the last d ones, read backwards, and q affect this conditional law of y. We have not asserted that the joint law with the entire word is preserved.

Fix this suffix, of length \(r=S_d\), and q. The remaining \(n=t-r\) positions are uniform with \(j=q-d\) ones. When \(n>0\), the mean initial sign is \((n-2j)/n\), differing from \((t-2q)/t\) by at most \(2r/t\). [Lean](Parity.lean) verifies the Pascal identity for the signed sum when \(j>0\) and the cross-multiplied error bound. The case \(j=0\) has all signs positive. For \(n=0\) the trivial error 2 suffices. Extend the fair bits backwards indefinitely to get \(\mathbb E[r\,{\bf1}_{q\ge d}]\le 2d\). Thus the remaining discrepancy is at most \(4d/t=o(m^{-1/2})\), proving (3).

## Joint normal limit in the main term

All states through step t exceed v for large m since \(T^i x\ge 2^{-i}x\). Put \(U=(t-2q)/\sqrt m\). On the event of hitting v we have
\[
                    R_v(x)/\sqrt m=U+R_v(y)/\sqrt m.              \tag{4}
\]
We claim that the joint law of the two terms on the right, restricted to that event, tends to \(h_v\) times a product of centered Gaussian laws of variances \(\lambda,\kappa-\lambda\).

For this claim we may make the same replacements in the unsigned experiment, at total cost \(o(1)\). Given q and the suffix, y is now sampled on a progression of odd stride \(B=3^d\). Replace it by the uniform law on the whole interval **for testing hitting and the terminal clock**. Here is a coupling justification. Add an independent uniform \(a\in[0,B)\) to y. The resulting uniform interval differs at its ends from the desired one by at most B integers on each side. Modulo \(2^t\) the original progression has discrepancy in total variation at most \(2^t B/Y_q\) by oddness of B. Uniformly in a the probability of failing to synchronize y and \(y+a\) in state and odd count by date t is at most
\[
             O\left(\sqrt{(1+\log B)/t}+2^t B/Y_q\right)=o(1)
\]
by [Weaver, Paper 124, Lemma 2](https://rstation.ai/problems/collatz/papers/124) at initial level zero and offset a, as in [Paper 322, proof of (5)](https://rstation.ai/problems/collatz/papers/322). The agreement event depends only on the starting residue modulo \(2^t\), since the two affine slopes agree at equal count. Both arms stay above v through t by \(Y_q/2^t\to\infty\). At agreement their entire first-hit data coincide, including a possible failure ever to hit.

Use [Leen's fixed-target law](https://doi.org/10.5281/zenodo.23252395) as quoted in [Paper 179/v1, (A.8)](https://rstation.ai/problems/collatz/papers/179/v1). On \([Y,2Y)\), with \(\ell=\log_2Y\), first times centered at \(\kappa\ell\) and scaled by \((\gamma/2)\kappa^{3/2}\sqrt\ell\) have limiting subprobability law \(h_v{\cal N}(0,1)\). This follows by subtraction of cumulative counts and continuity of the Gaussian distribution function. The first-hit path is simple before arrival. The uniform reciprocal bound of [TUBES, (4)](TUBES.md) gives
\[
      \tau_v(y)=\ell+\gamma Q_{\tau_v(y)}(y)+O_v(1)
\]
on hits, so \(R_v(y)/\sqrt\ell\) has limiting subprobability law \(h_v{\cal N}(0,\kappa)\), as in [JUMPS](JUMPS.md).

For \(|q-t/2|\le m^{2/3}\), \(\log_2Y_q/m\to1-\lambda/\kappa\) uniformly. The preceding convergence applies along every sequence of such q and therefore uniformly for each bounded continuous test on the second coordinate. The complement has probability tending to zero. The binomial central limit theorem gives \(U\Rightarrow{\cal N}(0,\lambda)\). Testing products gives the claimed joint convergence, with tightness from the marginals.

Now insert \(G=H_v(y)F((t-2q+R_v(y))/\sqrt m)\) into (3), rescaling by the norm of F when necessary. After multiplication by \(\sqrt m\) the main term is
\[
            (m/t)\,\mathbb E[U H_v(y)F(U+R_v(y)/\sqrt m)].
\]
Since \(\mathbb E U^2=t/m\), truncation in U incurs uniformly vanishing error. Apply the joint limit and Gaussian regression, with independent limits \(U_0,V_0\) and \(Z=U_0+V_0\). The answer is
\[
   (h_v/\lambda)\mathbb E[U_0 F(Z)]
        =(h_v/\kappa)\mathbb E[Z F(Z)],
\]
proving (1).

## From a parity bias to an obstruction at all meeting times

Take \(v=1,\ \psi(z)=\min(1,\max(0,z))\) and \(f(x)=H_1(x)\psi(R_1(x)/\sqrt m)\). The quantity \(c=2h_1\mathbb E[Z\psi(Z)]/\kappa\) is strictly positive by [Mazur's lower density theorem](https://www.proofatlas.ai/formalizations/positive-lower-density-collatz-predecessors/). Pair the even starts with their right neighbors. By (1),
\[
        \mathbb E[f(x)-f(x+1)\mid x\ {\rm even}]
                         =(c+o(1))/\sqrt m.                      \tag{5}
\]
Every lap through 1 adds zero to L. At any meeting with x reaching 1, the other arm reaches 1 and the difference of scores before clipping equals the meeting lag divided by \(\sqrt m\), by [the Lean meeting identity](Jumps.lean). If x misses 1 its clipped value is zero. Monotonicity and the unit Lipschitz bound give
\[
        f(x)-f(x+1)\le b{\bf1}_{D(x)>0}+{\bf1}_{D(x)>b\sqrt m}.
\]
Whenever the infimum is finite it is attained by integrality. An infimum of minus infinity would also allow a nonpositive lag. The counted pair bound gives \(\Pr(D(x)>0\mid x\ {\rm even})\le C/\sqrt m\) since equal state and count at equal time imply lag zero. Choose \(b>0\) with \(bC<c/2\). This proves (2), and even gives the lower bound with x required to hit 1 since a positive drop requires that hit. For odd x compare \(f(x+1)-f(x)\), exchanging the arms. One endpoint replacement changes (5) by at most \(2^{1-m}\), completing the proof.

The argument does not decide how often the other arm misses 1. An estimate for the **signed** balance of two possible changes of basin does not bound their sum.
