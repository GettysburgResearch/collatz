# Every odd positive integer occurs at the first odd ordinary landing of a product of two zero-reaching rationals

Use the shortcut map on rationals of odd denominator, with parity read from the reduced numerator. Fix the negative factor \(-1/3\), which reaches zero in one odd step. For each odd positive integer \(n\) there is another negative rational \(w\) whose trajectory reaches zero and for which
\[
                     v=(-1/3)w
\]
has \(n\) as its **first odd ordinary integer**. Its first ordinary integer is either \(n\) or \(2n\). In particular the ordinary component after the two negative factors have been multiplied and the denominator cleared ranges over every positive component.

The construction gives more control. Put \(h=\lfloor\log_2 n\rfloor\). For \(n>1\), if the positive product first reaches its odd ordinary integer at date \(s\), the negative factor's last odd departure is at exactly \(s+m\) where \(m\in\{h-1,h\}\), \(m\ge1\). Its next state is zero. The number of odd departures of \(w\), the date \(s\), and the last signed departure date are all \(O((1+h)^2)\). The extra positive odd departures in the construction are separated by only one or two raw steps.

## The one-date insertion

For strictly increasing integers \(0=d_1<\dots<d_k\), write
\[
 w=-\sum_{j=1}^k\frac{2^{d_j}}{3^j},\qquad v=-w/3.
\]
The actual odd departures of \(w\) are precisely the indicated dates, after which the state is zero. Iterating through raw date \(t\), a consumed odd departure cancels the first term of the remaining sum, and a halving just decreases every remaining date by one. The denominator of \(w\) in lowest terms is \(3^k\), since its last numerator summand is a power of two and all earlier summands are divisible by three. The product has denominator \(3^{k+1}\).

A positive rational of denominator \(3^a\) has finite ordinary entrance time. At every odd step the positive exponent \(a\) drops by one, and every consecutive run of even steps before the next odd is finite. The ordinary first odd landing therefore exists. Write it as \(u\) at date \(s\), and put \(L=d_k-s\). There were exactly \(k+1\) odd departures before \(s\).

Set \(e=\nu_2(3u+1)\ge1\) and \(U(u)=(3u+1)/2^e\). Take an integer \(m\ge1\) such that \(m\ge L-(e-1)\). Append the new date \(d=s+e+m\), strictly larger than \(d_k\). The positive source increases by \(2^d/3^{k+2}\). Through its first \(s\) decisions it has the same parity as the old product, since a perturbation divisible by \(2^d\) stays divisible by \(2^{d-t}\) at raw date \(t\le s\). The old source made \(k+1\) odd departures, so the exact perturbed state at date \(s\) is
\[
                        u+\frac{2^{e+m}}{3}.
\]
The new path still has denominator three. Its next odd departure, at this very date, takes it to the ordinary integer
\[
                  2^{e-1}\big(U(u)+2^m\big).
\]
Since \(U(u)+2^m\) is odd, the first odd ordinary state is exactly \(U(u)+2^m\), at date \(s'=s+e\). At every previous date through \(s\) fewer than the required \(k+2\) odd departures had occurred. The new last signed date satisfies \(d-s'=m\). We have proved the exact insertion rule
\[
                  (u,L)\longmapsto (U(u)+2^m,m).                  \tag{1}
\]

## Reaching a prescribed integer

We construct the lift with \(L\le\lfloor\log_2 u\rfloor\) at every stage. Initially \(w=-1/3\) gives \(v=1/9\). Its trajectory is \(1/9,2/3,1/3,1\), hence the initial pair is \((1,-3)\).

For odd \(n\ge5\), choose \(m=h\) if \(3\nmid n-2^h\), and otherwise choose \(m=h-1\). The powers of two have opposite residues mod three, so \(q=n-2^m\) is an odd positive unit mod three, with \(m\ge1\). For \(n=3\) take \(m=1,q=1\). Choose \(e=1\) if \(q\equiv2\pmod3\), and \(e=2\) if \(q\equiv1\pmod3\). Then
\[
                   u=(2^e q-1)/3
\]
is positive and odd, \(U(u)=q\), and \(\nu_2(3u+1)=e\). Because \(2^m>n/4\) and \(e\le2\), we have \(u<n\).

Apply strong induction to \(u\). If \(m=h\), then \(L\le h\) suffices for (1). If \(m=h-1\) and \(e=2\), then \(L\le h\) again suffices. If \(m=h-1\) and \(e=1\), the formula gives
\[
               u<\frac{2}{3}(2^{h+1}-2^{h-1})=2^h,
\]
so \(L\le h-1\). Thus (1) applies in every case and its output is exactly \(n\) with new \(L=m\le h\). The first ordinary integer displayed in the insertion proof is \(2^{e-1}n\), which gives the stated two possibilities.

## Length of the construction

In the descending recursion \(n\mapsto u\), a step with \(m=h\) has \(u<2n/3\). A step with \(m=h-1,e=1\) has \(u<n/2\). In the remaining case \(m=h-1,e=2\) put \(g=2^{h+1}+1-n\). Then
\[
                  2^{h+1}+1-u=4g/3.
\]
While the bit height \(h\) remains fixed, every such step increases this positive gap by a factor \(4/3\). The gap increases at every other step of the same height as well, and is bounded by \(2^{h+1}+1\). Hence there are \(O(1+h)\) steps of this last kind at fixed height. There are only \(O(1)\) of the other steps per height by their multiplicative decrease. Summing through heights gives \(O((1+h)^2)\) steps. In forward construction each increases \(s\) by at most two, and the last signed date is \(s+m\).

## Scope and preceding results

Consequently ordinary positive Collatz convergence is equivalent to convergence to one for \((-1/3)w\) for every odd zero-reaching rational \(w<0\), even if the latter test is restricted to the explicitly constructed subclass. The forward implication follows from finite denominator clearing; the reverse implication follows by the exact, surjective landing construction. The construction controls everything through first odd integral entrance. It does not determine the subsequent ordinary orbit.

The finite signed sums and elementary denominator descent are prior. PR224 studies individual zero-reaching rational shadows in its dyadic anchor and extremal fusion cone results. PR221 uses denominator clearance of signed rational charts. The present question fixes the multiplier \(-1/3\) and specifies the other factor's true zero orbit and the positive product's **actual first odd integral state simultaneously**. Our [finite product count inequality](POLYNOMIAL_ODD_COUNT_IN_A_PRODUCT_AND_ITS_FACTORS.md) applies to these same two factors but does not identify which ordinary state follows clearance. [PR224](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_a/EXTREMAL_DYADIC_FUSION_CONE.md) · [PR221](https://github.com/GettysburgResearch/collatz/blob/eaa4ecb79f44e35d3258530e13f746b5cce1d2f6/research/astra-nine-hour-resolution-20261128/wild/SIGNED_RATIONAL_CHART_CONTROL.md)

[Exact rational replay](check_signed_zero_landing.py) independently follows both constructed rationals and locates the first odd ordinary state without a prescribed stop rule beyond the claimed time. [Finite output](../../../reports/astra-unbounded-20261130/explorer_c/SIGNED_ZERO_LANDING_REPLAY.md).

## Full local Lean check of coverage and the convergence equivalence

[SignedLanding.lean](SignedLanding.lean) proves the all-target statement with independent deterministic raw evaluators on numerator/denominator-exponent pairs. `SignedLanding.everyOddRaw` produces an odd positive numerator prime to three, a signed zero date, the first odd ordinary date at the specified target, and the upper deadline \(d\le s+\lfloor\log_2 n\rfloor+1\), where \(d\) is the signed zero date. The stopping predicate requires every earlier odd state to have positive denominator exponent and numerator prime to three. `SignedLanding.clearPositive` proves finite denominator clearance for all positive numerators. `SignedLanding.collatzIffSignedProducts` then proves the equivalence with convergence of every odd reduced signed-zero product tested above. Lean 4.36.0 compiled the module, and a separate fresh import reported only `propext`, `Classical.choice`, and `Quot.sound` for both universal roots. The sharp exact deadline and construction-length estimate remain written proofs.
