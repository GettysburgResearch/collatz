# The rate at 4 and the worst time on individual starting integers

**Proposed written theorem.** Combine [the scalar limit](FOUR.md),
[the delayed-start bound](LATE.md) and a quantitative descent
result of Shaik. The fixed-target question and worst stopping times
give two-way implications, including when the comparison is restricted
to the ordinary basin. No uniform polynomial time bound is asserted.

Let
\[
  c_n=\sum_{T^nx=4,\ x>0}\frac1x,\qquad
  c=\lim c_n,\qquad \nu=\tfrac12\log(4/3).
\]
Choose one row in this table.

| Comparison L | Population P |
| --- | --- |
| \(\nu\) | All positive integers |
| \(c\) | Positive integers which eventually visit 1 |

For x in P put \(s(x)=\min\{j\ge0:T^jx\le2\}\), with infinity
when there is no such j. Define the extended exponents
\[
 \beta=\inf\{b>0:s(x)\ll_b x^b\ \text{on P}\},\qquad
 \alpha=\sup\{a>0:(L-c_n)_+\ll_a n^{-a}\}.
\]
The empty infimum is infinity and the empty supremum here is zero.
With \(p_*=\log_3 2,\ \kappa_*=1-H_2(p_*)\), where \(H_2\)
is binary entropy in bits,
\[
          \boxed{\qquad
           \frac{\kappa_*}{\beta}\le\alpha\le\frac1\beta .
           \qquad}                                                \tag{1}
\]
Use \(1/0=+\infty,\ 1/\infty=0\). The two bounds have different
constants. We do not know whether either constant is optimal.

Consequently, for either row, each line here is an equivalence.

* A polynomial bound for the stopping times on P holds if and
  only if the positive part of the scalar deficit has some
  inverse-polynomial rate.
* The times on P are \(O_\epsilon(x^\epsilon)\) for every
  \(\epsilon>0\) if and only if the deficit is
  \(O_A(n^{-A})\) for every \(A>0\).

The same exponents result if the error is absolute. They also
result for the stronger tail quantity
\[
                (L-c)+\sum_{j\ge n}|c_{j+1}-c_j| .
\]
This follows from [LATE (2)](LATE.md), taking its parameter
\(\theta\) arbitrarily small. Indeed vanishing of the one-sided
error forces \(L=c\) since \(c\le L\). The opposite inequality
is just telescoping. A polynomial rate for one side of a single
positive reciprocal sum thus controls every start in the population,
including any isolated exceptional delays.

## From the deficit to the worst case

By [LATE (1)](LATE.md) an x in P with \(s(x)>2N\) forces
\[
      L-\bar c_N\ge a_0/x-O_A(N^{-A})
\]
for some \(a_0>0\), using, for instance, \(\theta=1/4\).
The bar denotes the probability average on \([N,2N]\) there.
If the positive part of the deficit is \(O(N^{-a})\), take
\(A>a\) and then N a sufficiently large multiple of \(x^{1/a}\).
The displayed inequality becomes impossible. Thus
\(s(x)\ll x^{1/a}\), proving the upper bound on \(\alpha\).

## From worst-case times to a scalar rate

We use [Idris Ali Shaik, *Polylogarithmic Descent for Almost All
Collatz Orbits in Natural Density*, Corollary 1.2](https://shaikidris.github.io/polylog/paper/).
In precisely the form needed here, given \(G>1/(2\kappa_*)\), apart
from \(O_G(Y/(\log Y)^{\kappa_*G-1/2})\) exceptions, the starts
in \((Y,2Y]\) visit a state of size \(O_G((\log Y)^G)\) by
\(O_G(\log Y)\) shortcut steps. Apply the corollary with upper
endpoint \(2Y\). The paper identifies Theorem 1.1 as externally
formalized. Here the **quantitative Corollary 1.2 is a written
input**. We did not replay an outside formalization of it.

By (4)–(5) of LATE, applied directly to the unsmoothed set
\(E_n=\{x\in P:s(x)>n\}\), one has for every \(A>0\)
\[
     L-c_n
       \le\frac12\sum_{Y<x\le2Y,\ x\in E_n}\frac1x
                        +O_A((\log Y)^{-A})                        \tag{2}
\]
for integer \(Y\ge2\), uniformly in n. In fact \(T^{-1}E_n
=E_{n+1}\subset E_n\), so the loss term has the favorable sign.
Crucially (2) needs only **one chosen octave**.

Now assume \(s(x)\ll x^b\) on P, for \(b>0\). Fix
\(0<a<\kappa_*/b\). Choose \(0<\theta<1\) small enough and
then G large enough that
\[
           a<\theta(\kappa_*G-1/2),\qquad \theta G b<1.
\]
This is possible by taking \(\theta G\) strictly between
\(a/\kappa_*\) and \(1/b\) and then decreasing \(\theta\)
with this product held fixed. Use (2) at
\(Y=\lfloor\exp(n^\theta)\rfloor\).
Every nonexceptional start in the chosen population then needs
at most
\[
                   O_G(n^\theta)+O_{G,b}(n^{\theta G b})=o(n)
\]
steps to the pair. The small state reached in the first term is
still in P in either version. All the remaining reciprocal mass
in (2) is at most \(O_G(n^{-\theta(\kappa_*G-1/2)})\) by the
exceptional count. Take the exponent A in the error larger than
\(a/\theta\). This gives the requested \(O(n^{-a})\) one-sided
rate. Vary b and a to obtain (1), including the endpoint conventions.


## A stronger numerical constant using the preceding project pass

Using also the proposed [PR229 barrier estimate (1)](https://github.com/GettysburgResearch/collatz/blob/735897e4fb16f4d3f71b384c94b79c97a8bb320c/research/pursuit-20261211/arithmetic/BARRIER.md),
the lower constant \(\kappa_*\) in (1) can be replaced by
\(0.06102\). This version uses the finite-time inequality there,
without the transfer to infinite minimum events.
Indeed fix \(a<0.06102/b\), choose \(u<1/b\) with
\(0.06102u>a\), then \(0<\theta<1\) with
\(2\theta<0.06102u-a\). Apply (2) at
\(Y=2^M,\ M=\lfloor n^\theta\rfloor\). Up to
\(O(M^2\,2^{-0.06102\lfloor u\log_2 n\rfloor})\) relative error,
the starts descend below \(n^u\) within \(200000 M\) steps.
The right endpoint change costs \(O(1/Y)\). The remaining time
for starts in P is at most \(O(n^{ub})\). Together the two times
are \(o(n)\), and the exceptional mass is \(O(n^{-a})\), as required.
This improvement is conditional on the written barrier proof.

[The normalized clock](CLOCK_MOMENTS.md) gives an exact
interpretation of \(\alpha\) as a positive moment threshold.

