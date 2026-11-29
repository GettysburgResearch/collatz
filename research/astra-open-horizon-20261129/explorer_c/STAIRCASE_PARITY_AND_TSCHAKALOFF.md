# Rational Collatz parity tapes with linearly growing blocks

**Written theorem using a published p-adic linear-independence measure.** Let \(P_i\) be nonempty finite binary shortcut parity words, \(D_i\) any fixed finite binary words (possibly empty), \(a_i\ge1\), and \(b_i\ge0\), for \(1\le i\le m\). Concatenate the stages
\[
          W_n=P_1^{a_1n+b_1}D_1\,P_2^{a_2n+b_2}D_2\cdots
                              P_m^{a_mn+b_m}D_m,\qquad n=0,1,\ldots .
\]
A finite initial word is allowed. For a word \(P\) let \(c(P)\) denote the rational fixed point of its formal affine shortcut map \(F_P\). Set \(c_i=c(P_i)\), \(c_{m+1}=c_1\), and let \(l\) count the indices for which \(F_{D_i}(c_i)\ne c_{i+1}\). Finally put
\[
 L=\sum_i a_i |P_i|,\quad U=\sum_i a_i|P_i|_1,\quad
 \gamma=1-\frac{L\log2}{\log\max(2^L,3^U)},\qquad
 \Gamma_l=\frac{2l+1-\sqrt{1+4l^2}}{2l}\quad(l\ge1).                  \tag{1}
\]

* If \(l=0\), the infinite stage tape is the periodic native tape of \(c_1\). With an arbitrary finite initial word the tape is eventually periodic and has a rational binary-adic address.
* If \(l\ge1\) and \(\gamma<\Gamma_l\), no rational binary-adic source has this tape. Thus the classification is complete for **every one-interface template**, with arbitrary binary \(P_i,D_i\), and for arbitrarily many interfaces in the indicated range of aggregate odd fractions. For \(U=0\) the conclusion follows directly by integer denominators.
* For \(U>0\), a rational source \(x=A/B\) in lowest terms, \(B>0\) odd, can agree with such a nonperiodic tape for at most
  \[
       (1+\theta_l(\gamma)+\varepsilon)\log_2\max(2,|A|,B)
                          +O_{\mathrm{template},\varepsilon}(1)        \tag{2}
  \]
  raw parity bits, for any \(\varepsilon>0\), with the explicit \(\theta_l\) in (5) below. For every one-interface template a common leading constant **49** suffices, including when \(U=0\) for ordinary integer starts. The additive constant depends on the template. No uniform bound over changing words or their onset is implied.

For a single pair \(P,D\), the exceptional compatible case is exactly the case where \(P,D\) are powers of the same primitive parity word (allowing the empty word as power zero). In particular no positive ordinary orbit, no signed integer orbit, and no odd-denominator rational orbit can have a nonperiodic tail \(P^bD\,P^{a+b}D\,P^{2a+b}D\cdots\).

## Exact finite stage reduction

The parity convention is \(F_0(x)=x/2\), \(F_1(x)=(3x+1)/2\). A word \(P\) of length \(d>0\) and odd count \(h\) has \(F_P(x)=(3^h x+N_P)/2^d\), hence \(c(P)=N_P/(2^d-3^h)\in\mathbb Q\cap\mathbb Z_2\). The denominator is odd and nonzero. A word with terminal output in \(\mathbb Z_2\) is native on its initial \(\mathbb Z_2\) source: the affine divisibility modulo \(2^d\) specifies a unique class, the ordinary parity cylinder. Equivalently one recovers the parity steps by reversing from the prescribed terminal output. Therefore \(c(P)\) has periodic native tape \(P^\infty\). Every infinite binary word has one address in \(\mathbb Z_2\), and matching \(t\) raw bits is exactly agreement of addresses modulo \(2^t\). These are the usual binary conjugacy identities. [Bernstein and Lagarias, *The \(3x+1\) Conjugacy Map*](https://doi.org/10.4153/CJM-1996-060-x)

Write \(\lambda_i=3^{|P_i|_1}/2^{|P_i|}\), \(d_i\) for the slope of \(F_{D_i}\), \(A_i=d_i\lambda_i^{b_i}\), \(R_i=\lambda_i^{a_i}\), and \(\Delta_i=F_{D_i}(c_i)-c_{i+1}\). The centered coordinate \(\xi=x-c_i\) through one phase changes exactly to \(A_iR_i^n\xi+\Delta_i\) relative to \(c_{i+1}\). Thus at stage starts \(u_n=x_n-c_1\),
\[
 u_{n+1}=A Q^n u_n+\sum_{i=1}^m B_i S_i^n,\quad
 A=\prod_i A_i,\quad Q=\prod_iR_i=3^U/2^L,\quad
 B_i=\Delta_i\prod_{h>i}A_h,\quad S_i=\prod_{h>i}R_h.                  \tag{3}
\]
All computations use the unchanged order of the physical bits. The \(S_i\) have distinct binary valuations in \((v_2(Q),0]\). In particular \(S_i/S_j\) is never an integral power of \(Q\) for \(i\ne j\).

When all \(\Delta_i=0\), every bridging word is native from \(c_i\) to \(c_{i+1}\). All stages return to \(c_1\), including the nonempty \(W_1\). This proves the first assertion. For a single interface with \(F_D(c(P))=c(P)\), both words are genuine period words of the same state from the same phase, so they are repetitions of its primitive period. The converse follows by direct iteration. More generally periodicity of the infinite tape would already force all \(\Delta_i=0\): on a finite periodic orbit arbitrarily long powers of \(P_i\) fix the phase's starting state at \(c_i\), by the parity isometry and finiteness. Then the bridges agree.

For the actual address of the given infinite tape, \(u_n\in\mathbb Z_2\) for all \(n\). Divide (3) by \(A^{n+1}Q^{n(n+1)/2}\) and sum over \(n\). Because \(|Q|_2=2^L>1\), the final normalized \(u_{n+1}\) tends to zero even if \(|A|_2=1\). This gives the exact expression
\[
 x_0=c_1-A^{-1}\sum_{B_i\ne0}B_i f_Q(S_i/A),\qquad
                   f_Q(z)=\sum_{n=0}^\infty Q^{-n(n+1)/2}z^n.         \tag{4}
\]
The real value of the same series is not substituted for this binary-adic value.

## Primary arithmetic input and height bound

Väänänen and Wallisser's published Satz on printed pp. 200–201, with \(p=2,\ \sigma=0\), applies to \(Q=r/s\) reduced, \(|r|>1,\ s\ge1\), \(h=\max(|r|,s)\), and \(l\) nonzero rational arguments having pairwise ratios outside \(Q^{\mathbb Z}\). They require \(\gamma=1+\log|s|_2/\log h<\Gamma_l\) and prove the effective bound
\[
 \left|c_0+\sum_{i=1}^l c_i f_Q(z_i)\right|_2
   \gg_{Q,\boldsymbol z,l,\varepsilon}
            H^{-1-\theta_l(\gamma)-\varepsilon},\qquad
 \theta_l(\gamma)=\frac{2l-1+\sqrt{1+4l^2}}
                         {2-\gamma(2l+1+\sqrt{1+4l^2})},               \tag{5}
\]
for nonzero integral coefficient vectors of maximum absolute value \(H\). The paper defines \(f\) on p. 199, and keeps the extra \(1\) in the exponent at a finite prime. We independently rendered the Göttingen scan and checked those pages. Its locally computed SHA-256 is \(\mathtt{33d6870dba004ac09023ab8356466a5e3ef36bfd9db9e94d08cd6cded8b60ab2}\). The 1989 proof is an external published input, not a local Lean theorem. [Publisher and DOI](https://link.springer.com/article/10.1007/BF01168299) · [Original digitized volume, PDF pages 202–204](https://gdz.sub.uni-goettingen.de/download/pdf/PPN365956996_0065/PPN365956996_0065.pdf)

When \(U>0\), the hypotheses on \(r=3^U,\ s=2^L\) hold; (1) gives the exact \(\gamma\). The suffix valuation argument after (3) verifies the condition on all point ratios. Thus the \(l\) nonzero coefficients in (4) preclude rationality. Clearing the fixed template denominators and the odd denominator \(B\) of the test source gives the linear form for \(x_0-A/B\) with integral coefficients of size \(O_{\mathrm{template}}(\max(2,|A|,B))\). Its binary absolute value changes by only a fixed factor. Applying (5) and the isometry gives (2). A fixed initial word changes the address by a rational affine map of fixed slope, so it preserves the exclusion and changes only the additive constant in (2).

For \(l=1\) the worst case in (1) is \(U=L\). The elementary exact inequalities
\[
 2^{317}>3^{200},\qquad 161^2>5\cdot72^2
\]
give \(\gamma<117/317\) and \(\sqrt5<161/72\). Inserting these in the increasing positive ratio for \(\theta_1\) bounds it by \(73861/1539<48-1/200\). In particular the denominator is positive, equivalently \(\gamma<\Gamma_1\). Formula (2) with \(\varepsilon=1/200\) gives the common leading constant 49. For two nonzero interfaces, one genuinely expanding example is \(W_n=(10)^n(11)^n\). The fixed points are \(1,-1\), so both interface coefficients are nonzero. Here \(U/L=3/4\) gives \(\gamma<1/6<\Gamma_2\), from \(2^8>3^5\) and \(\sqrt{17}<13/3\). Neither the real positive growth \(Q=27/16\) nor long legal finite prefixes produce a rational infinite source.

If \(U=0\), all of the repeated words consist of zeros. For any fixed rational input the denominators of its native states divide its fixed odd denominator. In (3) the slopes \(AQ^n\) tend to zero in the real metric and the forcing stays bounded since \(S_i\le1\). The real sizes at increasing stage boundaries are therefore bounded. An initial all-zero run of unbounded length then forces the stage start to equal zero by binary divisibility of its bounded numerator. The native future of zero has no odd symbol, whereas \(l\ge1\) forces at least one odd symbol per stage. This separately excludes every rational source.

For an ordinary integer \(N\) one can also bound the agreement length in this last case. After a template-dependent onset the real stage slopes are at most \(1/2\). Their cumulative product through stage \(n-1\) equals \(2^{-t_n}3^{O(n)}\), where \(t_n=L n(n-1)/2+O(n)\) is the raw starting date of stage \(n\). Summing the bounded forcing geometrically shows that the absolute integer at this stage is at most \(C+C|N|2^{-t_n}3^{O(n)}\). At the first \(t_n\ge2\log_2(2+|N|)\) this is bounded uniformly in \(N\), after increasing \(C\) to cover a finite initial range. The next all-zero run has length tending to infinity and must therefore exit unless the integer is zero. Zero exits the proposed word on the next odd symbol, within the same stage. The total agreement is at most \(2\log_2(2+|N|)+O(\sqrt{\log(2+|N|)}+1)\), compatible with the leading constant 49.

## Prior special case and remaining arithmetic

The earlier muaijaz project already excluded its explicit \(J_m/K_m\) growing ladder by the very same 1989 theorem, at \(Q=9/4,\ z=9/2\) in its \(f_Q\) normalization. We use its source identification and give it priority for that Collatz application. The present formula admits arbitrary finite raw words, ramps and bridges, isolates the exact compatibility exception, treats independently phased blocks via several arguments, and supplies the finite ordinary exit bound. Dubickas's word-complexity bound and periodic-shadow arguments for Sturmian conjugacy addresses are distinct earlier ways to exclude particular tapes. [muaijaz, §19.6, pinned 535044bef308f65ab38ad3576a3e452a88de4721](https://github.com/muaijaz/not-an-ai-collatz-proof/blob/535044bef308f65ab38ad3576a3e452a88de4721/docs/PROJECT_JOURNEY.md) · [López and Stoll, *The \(3x+1\) conjugacy map over a Sturmian word*](https://doi.org/10.1515/INTEG.2009.014)

For example, the signed-like mixed spines with alternating a valuation-two step and exactly \(Ki+b\) valuation-one steps at stage \(i\) have one effective interface, so their binary coordinate cannot be a rational native source. Permitting a freely chosen binary perturbation in the length at every stage destroys (3)'s fixed exponential forcing. The mixed-model construction explicitly allows those choices. No theorem here makes an arbitrary counterexample enter a staircase, limits its number of interfaces, or controls its irregular changes of timing. General positive convergence remains open. [Mixed nonperiodic component and its freely chosen spacings](../explorer_a/NONPERIODIC_DENSITY_AND_SIBLINGS.md)

The [local Std kernel](StaircaseAffine.lean) proves six finite roots covering centered affine powers, a bridge, valuation separation, finite telescoping, the integer certificates for 49, and the cleared first-hit defect from the companion calibration. The [exact checker](check_staircase_affine.py) compares the truncated series with full native inverses in 3,063 finite rows from 1,021 templates. [Local Lean 4.36.0 and Python receipt](../../../reports/astra-open-horizon-20261129/explorer_c/StaircaseAffine.lean.log)
