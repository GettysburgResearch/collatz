# Can a probability bound on backward paths rule out escape?

**Source-qualified written result.** Take the ordinary positive odd map \(S(x)=(3x+1)/2^{v_2(3x+1)}\). There is a natural probability of choosing each actual predecessor. If an odd positive orbit escapes, looking backward from each of its later terms gives a probability bounded away from zero of retracing the entire journey to the *same* starting integer. I tried to rule this out by proving that long backward paths must distribute their probability among many different predecessors. The uniform assertion fails as strongly as possible, even inside the known basin of 1 and even when the exponents alternate between one and two.

Precisely, fix a positive odd target \(a\) prime to three, **any finite list of positive backward exponents**, and \(\varepsilon>0\). There are arbitrarily large odd integers that reach \(a\) from which the canonical backward law assigns probability greater than \(1-\varepsilon\) to the single positive path with exactly that list. Both ends of the path can grow without bound. The proof permits arbitrary repeats, alternating large and small exponents, and words with net forward contraction as well as expansion. These are finite physical paths. They do not supply an infinite trajectory avoiding 1.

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

Apply the inverse-layer bound with \(f=g\) and test \(1_{\{n\ \text{odd},\ n\to b\}}m_k(n)\le g(n)\). In its first-hit sum the indicator of hitting \(b\) is redundant. The periodic marked first-hit mean therefore identifies the limit of this sum divided by the layer cutoff as \(g(b)\int m_k\,d\lambda\). The upper bound on the same limit is \(g(b)\). Hence \(\int m_k\le1\). The increasing limit \(M\) is lower semicontinuous and satisfies \(M\ge E\), by restriction of each infimum. As \(\int E=1\), \(M=E\) almost everywhere; the greatest-representative property then gives equality everywhere. In particular
\[
  m_k(v)\le \rho_k(v).
\]
No uniform estimate on how far out the sampled positive integer lies is required. This argument extends the source's cylinder infimum from all positive integers to actual odd predecessors of one chosen nonperiodic target.

## How much mass lies near a negative rational cycle?

Here the use of signed integers is confined to computing a ternary cylinder average. Work on the lattice of rationals with denominator dividing a fixed odd \(H\) prime to three. At a negative odd rational, odd means that its numerator in this lattice is odd. Fix a negative odd periodic point \(-d/H\), let \(p\) be a period, \(D\) the sum of its valuation exponents, and \(\Lambda=3^p/2^D\). Taking magnitudes around the cycle gives \(\Lambda=\prod_u(1-H/(3u))^{-1}>1\), over the positive numerator magnitudes. The signed cycle is used as a residue in \(\mathbb Z_3\). We claim there is a finite constant \(C\) depending on the cycle such that
\[
 \rho_{pK+1}(-d/H)\le C\Lambda^K\qquad(K\ge1).
\]
The exact geometric-gap recursion is \(\rho_{j+1}(v)=\sum_e3\,2^{-e}\rho_j((2^ev-1)/3)\), summing over positive exponents that give a ternary-integral parent. At these signed rationals this means its denominator still divides \(H\). The formula follows by conditioning on the outer geometric gap; it applies in \(\mathbb Z_3\) and \(\rho_j\le3^j\).

To control a negative odd off-cycle node \(-b'/H\) feeding the cycle, consider inverse paths of length \(j\) into it. Their numerator magnitudes are positive and odd since each inverse step sends \(u\) to \((2^e u+H)/3\). The signs stay negative. All magnitudes on one path are distinct: any repetition would put the target on that cycle. The forward exponent at each source is uniquely determined because the next numerator is odd. Thus a source occurs at most once at fixed depth. With \(-u/H\) the source and \(F\) the total exponent, the weight satisfies
\[
 A=3^j2^{-F}=\frac{b'}{u}\prod_{i=1}^j(1-H/(3u_i))^{-1}\le C_H(j+1)^H\frac{b'}u.
\]
Every departing numerator satisfies \(3u_i>H\). The finitely many possible magnitudes below \(2H\) contribute at most a constant depending on \(H\). For the others the negative logarithm of the factor in parentheses is at most \(H/u_i\). The sum of reciprocals of \(j\) distinct positive integers is at most \(1+\log(j+1)\).

For \(u\le(b'+H)e^{8j}\), summing \(1/u\) bounds the total by \(C_H b'(j+1)^H(1+j+\log(b'+H))\). At each inverse step \(u'+H\le2^e(u+H)\). The remaining sources therefore need \(2^F>e^{8j}\). Their weight is at most \(3^j\Pr(2^F>e^{8j})\) for a sum of \(j\) independent geometric gaps of law \(2^{-e}\). Since \(\mathbb E[(4/3)^e]=2\), this is at most \((6e^{-8\log_2(4/3)})^j\le1\).

At a node of the signed cycle, every parent other than its cycle parent is such an off-cycle node. Its numerator is at most \((2^e d'+H)/3\) for one of the finitely many cycle numerators \(d'\). Sum these contributions with factors \(3/2^e\). For \(e\le4(j+1)\), cancellation of the factor \(2^e\) in the numerator bound gives a total \(O_{H,d'}((j+1)^{H+2})\). For larger \(e\), use \(\rho_j\le3^j\) and the geometric remainder. Unrolling the \(p\) distinguished cycle-parent terms gives \(\rho_{j+p}(-d/H)\le\Lambda\rho_j(-d/H)+O_{H,d,p}((j+1)^{H+2})\). Iteration at \(j=1\bmod p\) proves the claim by summing a polynomial against \(\Lambda^{-K}\). All constants here may depend on the chosen rational cycle.

## Transfer back to positive ordinary paths

In the cylinder \(-d/H\bmod 3^{pK+1}\), the restricted infimum supplies an odd positive predecessor \(y\) of \(b\) with \(g(y)\le (C+1)\Lambda^K\). Follow exactly \(K\) inverse periods of the negative pilot, this time **starting at \(y\)**. Each inverse step divides the difference from the signed pilot by three and multiplies it by \(2^e\); the spare ternary digit guarantees all positive parents are units, including the last. The maps preserve positivity and the resulting odd paths are literal. If the last parent is \(z\), their product probability is \(\Lambda^Kg(z)/g(y)\ge c_0/(C+1)=:\eta>0\), uniformly in \(K\).

Take \(K=mL\) and partition into \(m\) consecutive blocks of \(L\) periods. Each block probability is at most one and their product is at least \(\eta\), so one block has probability at least \(\eta^{1/m}\). This tends to one. At every period boundary the difference from the negative pilot is \((y+d/H)\Lambda^{-i}\), \(0\le i\le K\); since \(Hy+d\ge3^{pK+1}\), all period-boundary numerators grow at least as fast as \(3\cdot2^{DK}-d\). Intermediate phases are related to these endpoints by finitely many fixed affine maps of positive slope, so also tend to infinity. All the positive points continue forward to the chosen target.

To realize an **arbitrary** requested backward word, reverse its order to form a forward word. Append enough exponent-one steps that the period multiplier \(3^p/2^D\) exceeds one. The formal forward composition is \((3^p x+C)/2^D\), where \(C\) is positive, odd and prime to three. Its negative rational fixed point is \(-C/(3^p-2^D)\). The denominator is odd and prime to three. The cyclic rotations supply negative fixed points with odd numerators for all phases, proving the prescribed exponents are exact there. Equivalently the fixed point lifts its unique odd valuation word around the cycle. The probability for the subpath containing the requested word is at least that for a full period, since every edge probability is at most one. One may rotate the period to put the requested subword at the start of the chosen backward block. The examples \(-1\) and \(-5\to-7\to-5\) need no denominator at all. [Exact pilot and cylinder checks](check_reverse_path_concentration.py)

There is also a quantitative distinction between the controls and an escape. On the constructed period boundaries, the telescoping formula bounds the trace by \((C+1)\Lambda^{K-i}\), while the ordinary height is at least \(3^{pK+1}\Lambda^{-i}/H-d/H\). Thus the trace divided by the height tends uniformly to zero there, and on intermediate phases by the same calculation through a bounded prefix. Conversely, on a fixed escaping orbit the positive harmonic identity gives \(g(y)\ge (y/x)g(x)\prod_{i<j}3x_i/(3x_i+1)\), so that ratio stays bounded away from zero. The constructed controls rule out a word-only estimate; they leave estimates using this fixed-source information live.

A uniform loss of probability on long paths would have ruled out escape. The proved obstruction covers uniformly chosen block lengths and arbitrarily high actual paths inside any chosen predecessor tree, including paths with both exponents. Escape would require the **same earliest positive source** to survive as the later root runs out along its orbit. The positive paths constructed here move at both ends. I found no estimate separating these two cases. No assertion here excludes a positive cycle or an escaping orbit.
