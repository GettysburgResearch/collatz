# Can a probability bound on backward paths rule out escape?

**Source-qualified written result.** Take the ordinary positive odd map \(S(x)=(3x+1)/2^{v_2(3x+1)}\). There is a natural probability of choosing each actual predecessor. If an odd positive orbit escapes, looking backward from each of its later terms gives a probability bounded away from zero of retracing the entire journey to the *same* starting integer. I tried to rule this out by proving that long backward paths must distribute their probability among many different predecessors. The uniform assertion fails as strongly as possible, even inside the known basin of 1 and even when the exponents alternate between one and two.

Precisely, fix a positive odd target \(a\) prime to three, a length \(L\), and \(\varepsilon>0\). There are arbitrarily large odd integers that reach \(a\) from which the canonical backward law assigns probability greater than \(1-\varepsilon\) to **one specified positive path of \(L\) complete two-step periods**. Its consecutive backward exponents are \(2,1,2,1,\ldots\). The conclusion also holds for the all-ones word, and for the inverse exponent word of any negative odd cycle. Both ends of the displayed positive path can grow without bound. These are finite physical paths. They do not supply an infinite trajectory avoiding 1.

## The attempted inference

Write \(g\) for the positive integer trace of the ternary Syracuse law, with full additive Haar normalization. At an odd unit \(y\), the canonical probability of choosing the positive unit parent \(x=(2^e y-1)/3\) is
\[
 P(y,x)=\frac{3}{2^e}\frac{g(x)}{g(y)}.
\]
Products telescope. At a nonperiodic positive target \(y\) the source gives \(g(y)=\delta y D_y\), with \(\delta=\tfrac12\log(4/3)\) and weighted first-hit density \(0\le D_y\le1\). Along a simple odd forward trajectory \(x=x_0,\ldots,x_j=y\), the probability of reversing that entire path is consequently at least
\[
 \frac{g(x)}{\delta x}\prod_{i<j}\frac{3x_i}{3x_i+1}.
\]
Here the target is nonperiodic and the starting point is a unit. The uniform reciprocal-sum bound for distinct states on a positive trajectory bounds the product below by a positive absolute constant. Thus an escaping trajectory gives a fixed \(x\) and arbitrarily long paths with probability bounded below. Actual ancestor probabilities and the reciprocal-sum input are given in [first-landing bounds, §8](https://rstation.ai/problems/collatz/papers/12) and [the joint affine law, §9](https://rstation.ai/problems/collatz/papers/19). At a fixed backward root, the canonical law is already known to have no atoms. Moving the backward root changes that conclusion.

## The lowest trace values can be sampled within one predecessor tree

The following step keeps the positive paths inside an independently prescribed basin. Use Valbuena's arithmetic lower envelope for the probability law \(\mu\) with Haar probability \(\lambda\). Write \(\rho_k(v)=3^k\mu(v+3^k\mathbb Z_3)\) and \(\rho_0=1\). The greatest lower semicontinuous density \(E\) has integral one, vanishes on nonunits, agrees with \(g\) at positive integers, and is the increasing limit of cylinder infima of \(g\) over positive integers. On positive units \(g\ge c_0>0\). We use also the stated periodic marked first-hit mean and inverse-layer bound in the same source. These are external analytical dependencies. [Valbuena, pinned envelope source, equations and proofs](https://github.com/x1xhlol/collatz-two-coordinate-obstruction/blob/a7275d5a73814d3d9a400c6fe6577de9542b03a3/paper/positive-stationary-envelope.tex)

Choose a nonperiodic positive odd unit \(b\) that reaches \(a\). If \(a\) is nonperiodic, use \(b=a\). Otherwise two of three consecutive odd-parent choices with exponents \(e,e+2,e+4\) are units (their residues cycle over all three options), and at most one lies on its cycle. For each unit cylinder of depth \(k\ge1\), take the infimum \(m_k\) of \(g(n)\) over **odd unit predecessors of \(b\)** in that cylinder. Such predecessors exist by the positive periodic marked first-hit mean; membership in the cylinder and oddness form an admissible positive-mean mask. Set \(m_k=0\) on nonunits.

Apply the inverse-layer bound with \(f=g\) and test \(1_{\{n\ {m odd},\ n\to b\}}m_k(n)\le g(n)\). In its first-hit sum the indicator of hitting \(b\) is redundant. The periodic marked first-hit mean therefore identifies the limit of this sum divided by the layer cutoff as \(g(b)\int m_k\,d\lambda\). The upper bound on the same limit is \(g(b)\). Hence \(\int m_k\le1\). The increasing limit \(M\) is lower semicontinuous and satisfies \(M\ge E\), by restriction of each infimum. As \(\int E=1\), \(M=E\) almost everywhere; the greatest-representative property then gives equality everywhere. In particular
\[
  m_k(v)\le \rho_k(v).
\]
No uniform estimate on how far out the sampled positive integer lies is required. This argument extends the source's cylinder infimum from all positive integers to actual odd predecessors of one chosen nonperiodic target.

## How much mass lies near a negative cycle?

Here the use of signed integers is confined to computing a ternary cylinder average. For any negative odd cycle fix an entry \(-d\), let \(p\) be its odd period, \(D\) the sum of its exponents, and \(\Lambda=3^p/2^D\). Taking magnitudes around the cycle gives \(\Lambda=\prod_u(1-1/(3u))^{-1}>1\), over its positive magnitudes. We claim there is a finite constant \(C\) depending on the cycle such that
\[
 \rho_{pK+1}(-d)\le C\Lambda^K\qquad(K\ge1).
\]
The exact geometric-gap recursion is \(\rho_{j+1}(v)=\sum_e3\,2^{-e}\rho_j((2^ev-1)/3)\), summing over positive exponents that give an integral parent. It follows by conditioning on the outer geometric gap; it is valid at signed integers and \(\rho_j\le3^j\).

To control a negative odd off-cycle node \(-b'\) that eventually reaches the indicated cycle, consider inverse paths of length \(j\) into it. All magnitudes along a path are distinct. Its weight \(A=3^j2^{-F}\), for total exponent \(F\), satisfies
\[
 A=\frac{b'}{u}\prod_{i=1}^j(1-1/(3u_i))^{-1}\le C_1(j+1)\frac{b'}u,
\]
where \(-u\) is its source. Indeed \(-\log(1-1/(3u_i))\le1/u_i\), and the distinct positive magnitudes have reciprocal sum at most \(1+\log(j+1)\). A source occurs only once at fixed depth. For \(u\le b'e^{8j}\), summing \(1/u\) bounds this part by \(C_2 b'(j+1)(1+j+\log b')\). Each inverse magnitude grows by at most \(2^e\) at one step. The remaining sources need \(2^F>e^{8j}\). Their total weight is bounded by \(3^j\Pr(2^F>e^{8j})\) for a sum of \(j\) independent geometric gaps of law \(2^{-e}\). Since \(\mathbb E[(4/3)^e]=2\), this is at most \((6 e^{-8\log_2(4/3)})^j\le 1\). This proves a polynomial-in-depth bound with the displayed dependence on \(b'\).

At a node of the signed cycle, each parent except its distinguished cycle parent is such an off-cycle node, of magnitude at most \((2^e d'+1)/3\) for one of the finitely many cycle magnitudes \(d'\). Sum their contributions with factors \(3/2^e\). For \(e\le 4(j+1)\) the preceding bound gives \(O_{d'}((j+1)^3)\) in total. For larger \(e\) use \(\rho_j\le3^j\) and the geometric remainder. Unrolling the \(p\) cycle-parent terms consequently gives \(\rho_{j+p}(-d)\le\Lambda\rho_j(-d)+O_{d,p}((j+1)^3)\). Iterating at \(j=1\bmod p\) proves the claimed bound by summing a polynomial against \(\Lambda^{-K}\).

## Transfer back to positive ordinary paths

In the cylinder \(-d\bmod 3^{pK+1}\), the restricted infimum supplies an odd positive predecessor \(y\) of \(b\) with \(g(y)\le (C+1)\Lambda^K\). Follow exactly \(K\) inverse periods of the negative pilot, this time **starting at \(y\)**. Each inverse step divides the difference from the signed pilot by three and multiplies it by \(2^e\); the spare ternary digit guarantees all positive parents are units, including the last. The maps preserve positivity and the resulting odd paths are literal. If the last parent is \(z\), their product probability is \(\Lambda^Kg(z)/g(y)\ge c_0/(C+1)=:\eta>0\), uniformly in \(K\).

Take \(K=mL\) and partition into \(m\) consecutive blocks of \(L\) periods. Each block probability is at most one and their product is at least \(\eta\), so one block has probability at least \(\eta^{1/m}\). This tends to one. At every period boundary the difference from the negative pilot is \((y+d)\Lambda^{-i}\), \(0\le i\le K\); since \(y+d\ge3^{pK+1}\), all these positive sites grow at least as fast as \(3\cdot2^{DK}-d\). They continue forward to the chosen target. The signed examples are \(-1\) with exponent one and \(-5\to-7\to-5\) with forward exponents \(1,2\), so starting at \(-5\) gives inverse exponents \(2,1\).

A uniform loss of probability on long paths would have ruled out escape. The proved obstruction covers uniformly chosen block lengths and arbitrarily high actual paths inside any chosen predecessor tree, including paths with both exponents. Escape would require the **same earliest positive source** to survive as the later root runs out along its orbit. The positive paths constructed here move at both ends. I found no estimate separating these two cases. No assertion here excludes a positive cycle or an escaping orbit.
