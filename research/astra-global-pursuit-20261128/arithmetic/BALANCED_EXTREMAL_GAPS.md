# Absolute gaps below balanced-class maxima on an escaping component

Suppose one positive shortcut Collatz component escapes. Fix an odd source \(x\) in it, put \(y_g=U^g x\), and let \(E_g\) be the total number of shortcut steps up to \(y_g\). Write \(\xi\) for the finite corrected height on the component. Thus \(\xi(y_g)=3^g2^{-E_g}\xi(x)\), \(\xi(2n)=2\xi(n)\), and \(\xi(n)>n\). At a represented height \(A\) define
\[
 M(A)=\max\{n\text{ in this component}:\xi(n)=A\},\qquad D(A)=A-M(A).
\]
Two sources are balanced if they meet at the same shortcut date with the same odd count. Within one escaping component a height fibre is exactly one finite balanced class. The component restriction matters if different components have a common real height.

**Finite multiplicative patterns of large gaps.** Let \(F\) be any finite nonempty set of positive integers of the form \(2^u3^v\), \(u,v\ge0\). Give arbitrary \(B>0\), \(G,J\ge0\). There are \(g\ge G\), \(j\ge J\) such that for \(A=2^j\xi(y_g)\),
\[
                         \min_{m\in F}D(mA)>B.                       \tag{1}
\]
Even if \(h(g)\) is any nondecreasing unbounded positive integer function, one can require \(j\ge E_g-h(g)\). All the heights in (1) occur on dyadic lifts of the same actual future orbit. Thus the extremal loss has arbitrarily large values throughout finite rectangles of the exponent lattice, far along both the ordinary orbit and its dyadic lifts.

## Periodic intervals with no class maximum

Let \(\mathcal M\) consist of ordinary \(n\ge1\) having no larger balanced mate. The labelled interval-compression theorem gives \(|\mathcal M\cap[1,X]|\ll X^\eta\) for some \(\eta<1\). Indeed different members remain distinct as labelled images at any common time. This consequence and the finite-fibre identity above are established at the cited project pin. [PR 221, balanced-class extrema, a89babbf](https://github.com/GettysburgResearch/collatz/blob/a89babbfec0e219d8b97880371f3d641108ef6c1/research/astra-nine-hour-resolution-20261128/wild/BALANCED_CLASS_EXTREMA.md) · [Paper 28, labelled compression](https://rstation.ai/problems/collatz/papers/28)

For any finite set \(F\) of positive integers and integer \(L>B+1\), one can choose a positive integer \(z\) such that none of
\[
                   mz-d,\qquad m\in F,\quad 0\le d\le L,
\]
belongs to \(\mathcal M\), and all are positive. Each fixed affine test rules out \(O_F(X^\eta)\) candidates \(z\le X\). For each surviving \(mz-d\) fix a larger balanced mate, with merger date \(t\). If one shifts both sources by a common multiple of \(2^t\), their first \(t\) parities persist and the two endpoints receive the same translation by a power of three times the free shift. Every positive translated starting value therefore still has a larger positive mate. Choosing a common \(Q=2^{\max t}\) excludes all the listed residues from \(\mathcal M\) modulo \(Q\).

For any real \(A\) in the open arc \(z+(0,1/(2\max F))\) modulo \(Q\), each interval \([mA-B,mA]\) contains only integers among the excluded translates, as long as they are positive. A maximum of a nonempty finite balanced class must belong to \(\mathcal M\). Thus any represented \(mA\) has \(D(mA)>B\) on this arc. This produces a full finite set of exclusions from genuine positive witnesses.

## Corrected heights visit the arc

Choose an integer \(G'\ge G\) large enough that \(E_g\ge J\) for \(g\ge G'\). Replacing \(h(g)\) for this proof by \(\min(h(g),\lfloor E_g/2\rfloor)\) preserves its monotonicity and divergence. Increase \(G'\) so \(E_g-h(g)\ge J\) for all \(g\ge G'\). The set
\[
 \mathcal S=\left\{\xi(x)3^g2^k:\ g\ge G',\ k\in\mathbb Z,\ k\ge-h(g)\right\}
\]
consists of heights \(A=2^{k+E_g}\xi(y_g)\) meeting both lower bounds on \(j\). It is closed under multiplication by two and by three. Every element is positive and the same closure gives all required \(mA\).

If \(\xi(x)/Q\) is irrational, the image of any one point of \(\mathcal S\) modulo \(Q\) is irrational in unit-circle coordinates. Its forward \(\times2,\times3\) orbit is dense by Furstenberg's Theorem IV.1. Thus \(\mathcal S\) meets the preceding open arc. [Furstenberg, *Disjointness in ergodic theory, minimal sets, and a problem in Diophantine approximation*, Part IV](https://doi.org/10.1007/BF01692494)

The rational case has an elementary argument that uses the permitted dyadic denominators. Write \(\xi(x)/Q=a/(2^b3^c d)\) in lowest terms with \((d,6)=1\). Fix an even positive \(s\) with \(3^s=1\bmod d\) (any even \(s\) if \(d=1\)). Then \(3^s\equiv1\bmod 8\), and for \(r=v_2(3^s-1)\) the order of \(3^s\) modulo \(2^N\) is \(2^{N-r}\) for \(N>r\), by repeated squaring. Take \(k=-m\) fixed, \(g\ge c\) arbitrarily large in one class modulo \(s\), and \(h(g)\ge m\). Modulo \(d\) the numerator \(a3^{g-c}\) is fixed. Modulo a growing power of two the odd part of that numerator traverses one entire class modulo \(2^r\). The Chinese remainder theorem gives meshes \(O_{a,b,d,s}(2^{-m})\) on the circle as \(m\to\infty\).

This proves (1) in both cases. The argument does not bound the first exponents giving a prescribed gap.

## Scope of the obstruction

For every fixed \(x\) the prior extremal formula makes \(2^{-j}D(2^j\xi(x))\to0\). It controls relative loss. Equation (1) constrains the absolute loss across a moving forward grade. In particular an all-component bounded-loss estimate, or even a bounded-loss representative somewhere in every copy of one fixed finite multiplicative pattern beyond fixed cutoffs, would exclude escape. A single ray of ordinary states with small individual correction does not supply this moving-pattern estimate. No additional positive cycle is addressed by the argument.


[Finite replay](check_extremal_gaps.py) verifies 231 translated larger-mate comparisons on explicit simultaneous hole patterns and 40 rational residue meshes. It uses ordinary terminating trajectories and proves no case of escape.
