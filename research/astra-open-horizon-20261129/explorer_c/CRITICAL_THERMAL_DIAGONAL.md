# Critical thermal averaging selects the continuous signed law at exact physical defect

Suppose \(C\) is one nonperiodic escaping **ordinary positive** component for the shortcut \(T\). Use its actual infinite height \(H\), loss \(L=\log(H/n)>0\) and additive defect \(d=H-n>1\). Fix \(p>1\). Define
\[
 Z(q)=\sum_{n\in C} n^{-p}e^{-qL(n)},\qquad
 s_* =\sup\{s:\ \sum_{n\in C} n^{-p}L(n)^{-s}<\infty\}.
\]

**Source-qualified written theorem.** There are genuine mixtures of the full-component ensembles at temperatures \(q\to\infty\), obtained from the Mellin abscissa \(s_*\). In every limit described below the observable \(r=qL(n)\) has the gamma distribution of shape \(s_*\) and rate one and is independent of the limiting pair \((d,z)\), where \(z\) is the full profinite residue and \(1\le d\le\infty\). The real scale is exactly \(v=q/n=r/d\), with \(v=0\) at \(d=\infty\).

If such a limit charges any periodic profinite component, the component is a negative ordinary integer cycle and its signed ancestors, \(s_*=p\), and the restriction is a constant times
\[
     \sum_{a\text{ in the signed component}}
       \delta_{(d,z)=(|a|,a)}\,v^{p-1}e^{-|a|v}\,dv.                 \tag{1}
\]
Here \(r=|a|v\) on that restriction. In particular the continuous gamma law is the only choice on that component. This statement is stronger than the arbitrary log-periodic choices allowed by fixed-temperature native identities. The approximating **true positive sources** must have \(H(n)-n\to |a|\) along a subsequence converging to each such \(a\) in the full profinite completion. Mass at \(-1\) requires true additive defects arbitrarily close to one. The total mass in (1) can be zero. We do not know that any periodic component, any individual profinite point, or even the finite-defect sector is charged.

The earlier proofs established all the native log-periodic solutions and realized them by relative samples, even using true infinite heights in each fixed precursor cone. The present normalization is over the entire escaping component at every temperature. [Native signed classification](GIBBS_REAL_STRESS_AND_SIGN.md) · [Selected true samples and the full fixed-cone penalty](TRUE_COMPONENT_SIGNED_SAMPLES.md) · [Ordinary polynomial lower bound for \(Z\)](ORDINARY_HARDY_AND_TERNARY_RIESZ.md) · [Prior exact defect formula, PR223](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/arithmetic/ADDITIVE_DEFECT_AND_ENDPOINT.md)

## 1. A critical average of the unrestricted measures

The first odd toll gives \(L(n)\ge 1/(4n)\), including an initial even ladder. Thus \(s_*\ge p-1>0\). The prior packing estimate gives \(Z(q)\gg_p q^{-p/\sigma}\) at large \(q\), for a fixed \(\sigma>0\). Since for \(s>0\)
\[
       \int_0^\infty q^{s-1}Z(q)\,dq
           =\Gamma(s)\sum_{n\in C}n^{-p}L(n)^{-s},
\]
we have \(s_*\le p/\sigma<\infty\).

Choose a nondecreasing slowly varying \(h:[0,\infty)\to[1,\infty)\), constant on \([0,1]\), such that inserting \(h(1/L)\) preserves the abscissa and makes the sum diverge at \(s_*\). If it already diverges there take \(h=1\). Otherwise let \(t=\log^+(1/L)\), and construct \(\log h(e^t)\) piecewise linearly with slope \(1/j\) on the \(j\)-th successive interval for \(j=1,2,\ldots\). After its left endpoint is fixed, choose the next endpoint at distance at least one so that the contribution of that interval to the weighted sum at \(s_*\) is at least one. Extending the current slope forever would give abscissa exponent \(s_*+1/j\), where the unweighted sum diverges. Hence the choice exists. The slopes tend to zero, so \(h(u)=u^{o(1)}\) and \(h(au)/h(u)\to1\) uniformly for \(a\) in each compact subset of \((0,\infty)\). Also \(h(au)/h(u)\le\max(1,a)\) for \(a>0,u\ge1\).

Let \(s\uparrow s_*\) from positive values and normalize the actual joint measure
\[
       q^{s-1}h(q)\,dq\ n^{-p}e^{-qL(n)}\qquad(q>0,\ n\in C).         \tag{2}
\]
Conditioning on \(q\) gives exactly the full ordinary Gibbs law. Its normalization is asymptotic to \(\Gamma(s)\sum n^{-p}L^{-s}h(1/L)\), which tends to infinity. In fact (2), in the coordinates \((n,r=qL(n))\), has total variation distance tending to zero from the product of the discrete law
\[
            \nu_s(n)\ \propto\ n^{-p}L(n)^{-s}h(1/L(n))              \tag{3}
\]
and an independent \(\operatorname{Gamma}(s,1)\) variable. To verify this, change variables \(q=r/L(n)\). Relative to the product before normalization, the extra factor is \(h(r/L)/h(1/L)\). Under (3) one has \(L\to0\) in probability: each \(L\ge\epsilon>0\) contributes a bounded amount to the unnormalized sum uniformly near \(s_*\), using bounded \(L\), \(h\) on compact intervals and \(\sum n^{-p}<\infty\). Normalization diverges by the critical construction and monotone convergence on \(L<1\). When \(L\to0\), the gamma expectation of the absolute difference of this extra factor from one tends to zero uniformly as \(s\to s_*\), by the bound \(\max(1,r)\) and compact-uniform slow variation. The same bound holds globally by construction of \(\log h\) with slopes at most one. Normalizing yields the asserted total variation convergence. Thus \(n,q\to\infty\) in probability. Compactify the defect coordinate to \([1,\infty]\); \(nL(n)/d(n)=L/(e^L-1)\to1\). Every subsequential \((d,z)\) law from (3) now gives the stated independent gamma representation and \(v=r/d\). In particular there is no mass at \(r=\infty\). Thermal rescaling by any \(c>0\) gives \(\mu=c^{s_*}[(v,r)\mapsto(cv,cr)]_*[e^{-(c-1)r}\mu]\), with the discrete coordinate retained, directly from this representation.

## 2. The finite-defect native equation

For the native branch \(n\mapsto y=\lambda n+c\), with \((\lambda,c)=(1/2,0)\) on evens or \((3/2,1/2)\) on odds, the identities are
\[
        d(n)=(d(y)+c)/\lambda,\qquad
        L(n)=L(y)+\log[y/(y-c)].
\]
The even inverse is always available; the odd inverse requires \(y=2\bmod3\). The profinite domain and image restrictions are clopen. For \(y\to\infty\), \(L(y)\to0\), one has \(n/y\to1/\lambda\) and
\[
       L(n)/L(y)=\frac{d(y)+c}{d(y)}(1+o(1)).
\]
This follows from \(L\sim d/n\) at both endpoints, also when \(d\to\infty\); the ratio is uniformly bounded above and below here because \(d(y)\ge1\). Thus the slow factor ratio tends to one. In applying these estimates to (3), bounded \(y\) or \(L(y)\ge\epsilon\) have vanishing mass, on either side of the bijection. The ratios of the two weights stay bounded (with constants depending only on bounded \(s\)) outside finitely many ordinary \(y\): the first-toll bound gives a uniform bound on \(L(n)/L(y)\), while the slow factor has global log slope at most one. Passing bounded continuous tests gives the exact inverse transport, with \(t\) denoting the target defect:
\[
    \nu_{\rm source}
       =\lambda^p\,(\mathrm{inverse})_*
            \left[\left(\frac{t}{t+c}\right)^{s_*}
                    \nu_{\rm eligible\ target}\right].                 \tag{4}
\]
At \(t=\infty\) the bracket is one. On finite defects the locally finite measure \(\theta=d^{s_*}\nu\) consequently obeys
\[
       \theta_{\rm source}
          =\lambda^{p-s_*}(\mathrm{inverse})_*
                  \theta_{\rm eligible\ target}.                       \tag{5}
\]
Any positive mass at finite defects forces infinitely many distinct actual ordinary \(n\in C\) with bounded \(d(n)\), since (3) escapes every finite set. Then \(\sum n^{-p}L(n)^{-p}=\infty\), because \(nL(n)\le d(n)\). In particular \(s_*\le p\) whenever a finite-defect sector is charged.

## 3. Periodic components

Every periodic point \(z\in\widehat{\mathbb Z}\) is ordinary: a lap gives \((2^k-3^j)z=N\) with \(2^k-3^j\ne0\), so its rational value is integral at every prime. Its finite profinite ancestors are also ordinary by the same affine calculation. On the \(d=\infty\) part of such a cycle the weight in (4) gets multiplied by \(D^p\ne1\) around a lap, where \(D\) is its multiplier, so that part has zero mass throughout the component. On the finite-defect fiber at an ordinary cyclic point \(a\), work with \(w=d+a\). A full lap has intercept \((1-D)a\), hence the inverse lap sends \(w\) to \(w/D\). Equation (5) becomes
\[
          \theta_a(D E)=D^{s_*-p}\theta_a(E).                          \tag{6}
\]
A positive cycle has \(D<1\), while \(a>0\) requires \(w\ge1+a\); dilation toward zero is incompatible with this support. The fixed point zero has the same exclusion. On a negative cycle \(D>1\); \(w<0\) is excluded because repeated expansion would give \(d<1\). Thus \(w\ge0\). If \(s_*<p\), any mass in a positive annulus expands without bound under repetitions toward zero, contrary to the local finiteness of \(\theta_a\) at \(w=0\). An atom at \(w=0\) is ruled out in (6) too. The case \(s_*>p\) was already excluded by the bounded-defect count in §2. At \(s_*=p\), all repeated annuli have equal mass, again forcing zero mass on \(w>0\). The only remaining possibility is a mass \(\theta_a\) at \(d=-a\). Equation (5) now propagates the exact same mass to every preimage or successor in the signed component, at their own \(d=-z\). Hence the \(\nu\) masses on the signed integers are proportional to \(|z|^{-p}\). The independent gamma representation for \(r=|z|v\) gives exactly (1).

Two further necessary conditions describe how sparse those actual positive witnesses must be. If any periodic component is charged, for every \(B<\infty\) and every \(\epsilon>0\),
\[
     \#\{n\in C:n\le X,\ d(n)\le B\}=O_{p,B,\epsilon}(X^\epsilon).
                                                                        \tag{7}
\]
Indeed convergence for \(s=p-\delta\), \(0<\delta<p\), entails \(\sum_{d(n)\le B}n^{-\delta}<\infty\) using \(L\le B/n\). Take \(\delta<\epsilon\). In spite of (7), infinitely many distinct positive witnesses must approach each required \((d,z)=(|a|,a)\). Moreover the analogous full-component abscissa \(s_*(p')\) equals \(p'\) for **every** \(p'\ge p\). The bounded-defect witnesses give \(s_*(p')\le p'\), and the uniform \(nL\ge1/4\) gives \(s_*(p')\ge s_*(p)+(p'-p)=p'\) by multiplying convergent sums by powers of \((nL)^{-1}\).

These arguments concern a class of genuine temperature averages. They do not identify every individual subsequential temperature law. The signed component could have zero mass in every such average; a nonperiodic profinite support or mass at infinite physical defect both remain possible. The slow-weight and native limiting arguments are written proofs, with no local full Lean formalization.
