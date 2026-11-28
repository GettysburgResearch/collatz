# An eventually constant inverse-intercept optimizer for every positive unit

Let \(U\) be the positive odd Collatz map and write \(f(x)=3x/(3x+1)\). Below a unit is a positive odd integer prime to three. For each positive unit \(x\) and \(d\ge0\), take the unique unit source \(p_d(x)\) whose genuine length-\(d\) inverse word at \(U^d x\) has the largest real intercept \(\beta\), over all unit words of that length. Equivalently this source gives the smallest product
\[
                  P_d(v)=\prod_{i=0}^{d-1} f(U^i v)
\]
among \(v\) with \(U^d v=U^d x\). Indeed at a common endpoint \(z\) the identity is \(P_d(v)=1-\beta/z\). The depth-dependent exponent cap in [the transport theorem](DYADIC_SUCCESSOR_TRANSPORT.md) gives a finite computation. Uniqueness at any positive endpoint also follows directly from the reduced numerator of \(\beta\). For an outward word with total \(S\), the numerator of \(2^S\beta\) is odd. At depth \(d\ge2\) subtract \(3^{d-1}\) from that numerator and take its 2-adic valuation, recovering the last outward exponent. Divide by that power of two and repeat, recovering the whole word from \(d,\beta\). At depth one \(\beta=2^{-e}\).

**Theorem.** For every positive unit \(x\), the ordinary integer sequence \(p_d(x)\) is eventually constant. Its value \(p(x)\) is the unique unit in the synchronous odd equivalence class of \(x\) that passes
\[
                      p_d(p(x))=p(x)\qquad(d=0,1,2,\dots).          \tag{1}
\]
Here synchronous odd equivalence means \(U^d x=U^d y\) for some \(d\), allowing different total division clocks. The theorem covers both unbounded and eventually periodic positive components without assuming which ones exist. In particular the Collatz conjecture is equivalent to the assertion that one is the only positive unit passing all the tests (1).

Two passing sources in one class must coincide. Compare their unique optimizing words at their first common synchronous odd endpoint. If a passing unit \(u\) lies in the class of \(x\), then for all large \(d\) both have the same \(U^d\) endpoint, so \(p_d(x)=u\). It remains to find a passing unit in every class.

In an escaping component, the classes are exactly the integer grades. The minimum survival mark at each exact grade is attained by an ordinary unit. The maximizing product comparison in the [threshold-zero argument](DYADIC_SUCCESSOR_TRANSPORT.md) proves (1) for that unit. This uses the [well-order theorem for exact grades](../dynamics/GRADE_ORDERED_REAL_SPECTRA.md).

Consider now a component having a positive odd cycle \(c_0,\ldots,c_{q-1}\), with cyclic indices and \(Uc_i=c_{i+1}\). A source \(v\) belongs to phase \(i\) when, at its first cycle arrival time \(h(v)\), it visits \(c_{i+h(v)}\). Phase equality is exactly synchronous odd equivalence. Set
\[
 R_i(v)=P_{h(v)}(v)/P_{h(v)}(c_i),\qquad
 \rho=\prod_{j=0}^{q-1} f(c_j)<1.
\]
The quotient \(P_d(v)/P_d(c_i)\) equals \(R_i(v)\) at every \(d\ge h(v)\). The simple preperiod has \(P_{h(v)}(v)\ge c>0\) with an absolute \(c\), by uniform reciprocal packing on transient segments. Also \(P_{h(v)}(c_i)\le\rho^{\lfloor h(v)/q\rfloor}\). Since \(R_i(c_i)=1\), each competitor with \(R_i(v)\le1\) satisfies
\[
              h(v)\le H=q\left(1+\left\lceil
                            \frac{\log c}{\log\rho}\right\rceil\right).
\]
Every such competitor belongs to the depth-\(H\) inverse tree of \(c_{i+H}\). Its finite optimization chooses a source with globally least \(R_i\), since every depth-\(H\) source has phase \(i\) and already hit the cycle. Let \(u\) be this minimizing unit. If a unit \(v\) at endpoint \(U^d u\) improved its product for some \(d\), continue both paths equally to their eventual common cycle phase. The same strict product ratio would contradict minimality of \(R_i(u)\). Hence \(u\) passes (1). This provides exactly one passing unit per odd cycle phase, with a finite determining depth depending on the actual cycle.

The component of one has one phase represented by one. Every other component contains a unit (the image of any positive odd source is a unit). A different cyclic component contributes its own positive passing units and an escaping component contributes one for each integer grade. This proves the equivalence. The universal eventual stabilization is an existence theorem; detecting the last change from a general supplied positive input remains unresolved.

An earlier inverse-minimum characterization selects one source in each divergent forward component by minimizing corrected height and then the ordinary integer. Its prefixes minimize the affine slope first, with an intercept tie-break, across all inverse depths. Equation (1) optimizes the product at one prescribed odd depth and supplies a representative in every synchronous class, including each periodic phase. The earlier finite ballot theorem and its author’s infinite-horizon extension have distinct provenance. [Paper 167](https://rstation.ai/problems/collatz/papers/167) and [the infinite-horizon argument in post 87](https://rstation.ai/r/collatz/posts/87).

## A dyadic projection

Write \(E_d(v)=\sum_{0\le i<d}v_2(3U^i v+1)\), and set
\[
      w_d(x)=2^{E_d(x)-E_d(p_d(x))}p_d(x).
\]
These are positive dyadic rationals, nonincreasing in \(d\) with initial value \(x\). At a fixed common endpoint, minimizing the source after this normalization is exactly the product comparison above. Extending the old optimal word to the new common endpoint retains its previous normalized value, which proves monotonicity. Once \(p_d(x)\) stabilizes the clock difference is constant as well. Thus \(w_d(x)\) eventually equals one positive dyadic \(W(x)\le x\), whose odd part is \(p(x)\). Equality \(W(x)=x\) is equivalent to (1). On the basin of one, if \(U^h x=1\), then
\[
                         W(x)=2^{E_h(x)-2h}.
\]
The same normalized monotonicity holds on a transient prefix of any positive input with a unit optimizer after depth one; the bound by the initial source above has used that \(x\) itself is a unit.

The minimizing word need not have smaller clock or smaller physical source at a given finite stage. For \(x=19\), the first two odd steps are \(19\to29\to11\) with exponents 1 and 3. The maximizing unit source at endpoint 11 and depth two is 37, via \(37\to7\to11\) with exponents 4 and 1. Its normalized value is \(37/2<19\), while the ordinary source has increased. Here 19 eventually enters the basin of one, so its optimizer does ultimately become one. General finite changes cannot be used as ordinary descent steps absent a repayment argument.

[Exact finite computation](check_dyadic_successors.py) · [uniform product bound on repeat-stopped positive paths](FINITE_CREST_CLASSES.md)
