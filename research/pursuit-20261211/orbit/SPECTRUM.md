# Critical bias for the shortest clock

**SOURCE-QUALIFIED.** Use the parity words and maximum saving
\(D_n\) of [CLOCKS](CLOCKS.md). Let \(\gamma=\log_2 3\), let
\(\theta_*\in(1/2,1)\) solve
\(H_2(\theta_*)=\gamma\theta_*\), and set
\(a_*=1/\theta_*\). Thus \(\theta_*=0.609089\ldots\).
There are two thresholds here. The shortest clock starts saving
a positive fraction of the elapsed time below bias \(\theta_*\).
The uncompensated multiplier changes its drift at
\(1/\gamma=0.630929\ldots\).

For independent bits of one-probability \(u\in(0,1)\),

\[
           \frac{D_n}{n}\longrightarrow (1-a_*u)_+
            \quad\text{almost surely}.
 \tag{1}
\]

At every fixed positive tolerance the deviation probability is
exponentially small in n. Put

\[
 \Phi(\kappa)=
 \begin{cases}
 H_2((1-\kappa)\theta_*),&0\le\kappa\le1-a_*/2,\\
 1,&\kappa\ge1-a_*/2.
 \end{cases}
\]

Then for **every** interval of \(2^n\) consecutive positive integers,

\[
 \#\{x\text{ in the interval}:D_n(x)\le\kappa n\}
                       =2^{(\Phi(\kappa)+o(1))n}.
 \tag{2}
\]

Here the observed prefix is that of the ordinary trajectory of x.
The count is identical on all the intervals. In the binary prefix metric,

\[
 \dim_H\{w:\limsup_n D_n(w)/n\le\kappa\}=\Phi(\kappa).
 \tag{3}
\]

The case \(\kappa=0\) in (2) tests **exact** shortestness up to n.
The case \(\kappa=0\) in (3) permits unbounded savings of sublinear
size. It does not compute the dimension of shortestness for all time
without a multiplier barrier.

## 1. Two inputs and the reduction

This note uses the proposed results below as external mathematical
inputs. It does not review their proofs.

* The worst-case unit clock in PR 231,
  [UNIVERSAL §1 and theorem (2)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/UNIVERSAL.md),
  using [INVERSE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/INVERSE.md).
* The p-adic Rényi dimension formula in PR 230,
  [PADIC (1)](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/noether/PADIC.md).
  We use only finite orders greater than one. Entropies here are
  converted to bits.

For a word w of length n with q ones let
\(r=2^{-n}B(w)\bmod3^q\). If \(q>0\), this is a unit class, since
the final one contributes the sole term nonzero modulo 3.
For any such class r, let \(m_q(r)\) be the least length of a
word with q ones giving r. For \(q=0\) use zero as the minimum.
The first input implies, uniformly for all unit classes,

\[
                    m_q(r)\le a_*q+o(q).
 \tag{4}
\]

Indeed choose any trit-unit lift of r. A legal inverse word through
q odd arrivals gives, on reversal, a forward word for that residue.
Our minimum allows a multiple of 3 at the initial positive vertex,
so the unit restriction on the inverse arrivals can only increase
the cost. Integrality of a chosen inverse word at a positive
ordinary terminal in the class suffices for positivity, by CLOCKS §1.
The formula for a maximum saving is exactly

\[
                         D_n=n-m_{Q_n}(r).
 \tag{5}
\]

With \(h(a)=aH_2(1/a)\) for \(a\ge1\), there are at most
\(2^{q h(b)+o(q)}\) classes with \(m_q(r)\le bq\), for every fixed
\(b\ge1\). This is the bound from counting all words, since
\(\sum_{l=q}^{\lfloor bq\rfloor}\binom lq
=\binom{\lfloor bq\rfloor+1}{q+1}\).
The function h is strictly increasing and \(h(a_*)=\gamma\).

## 2. The random input to the inverse clock

First start with a one at position zero and use independent bits
of bias u thereafter. The gaps \(g_i\) between successive ones are
independent with law \(\pi(g)=u(1-u)^{g-1}\), \(g\ge1\).
The prefix ending just before one number \(q+1\) has length
\(S_q=\sum_{i=1}^q g_i\) and contains q ones. Reversing these q
gaps does not change their joint law, so the residue at this
prefix has distribution equal to the reduction modulo \(3^q\) of

\[
            Z=\sum_{j\ge1} 3^{j-1}2^{-S_j}\in\mathbb Z_3 .
\]

For clarity, the contribution before reversal is
\(\sum_{i=0}^{q-1}3^{q-1-i}2^{-(S_q-S_i)}\) where \(S_0=0\).

The second input applies to
\(Z=2^{-g}(1+3Z')\), with \(Z'\) an independent copy.
For its separation hypothesis, restrict the first q symbols to
\(S_q\le Cq\) with C large enough that the complement has
probability \(O(3^{-2q})\), by the exponential tail of the geometric
law and an exponential moment. There are \(O(q)\) unit slopes
\(2^{-S_q}\) there. At equal slope the numerators over denominator
\(2^{S_q}\) are distinct by the decoding of B in CLOCKS §3.
They are nonnegative and bounded by \(q3^q2^{Cq}\), so distinct
modulo \(3^{B_0q}\) for a sufficiently large fixed integer
\(B_0\). Thus for every fixed \(t>1\),

\[
 H_t(Z\bmod 3^q)=q\min(\gamma,H_t(\pi))+o_t(q),\qquad
 H_t(\pi)=\frac{\log_2\sum_g\pi(g)^t}{1-t}.
 \tag{6}
\]

Take \(a=1/u\). As \(t\downarrow1\),
\(H_t(\pi)\to h(a)\) by the geometric sum. Fix
\(1\le b<\min(a,a_*)\). Choose t close enough to one that
\(h(b)<\min(\gamma,H_t(\pi))\). Hölder's inequality bounds the
mass of a set of \(L\) residues under the law in (6) by
\(2^{(1-1/t)(\log_2 L-H_t(Z\bmod3^q))}\).
Using the count in §1 gives an exponentially small probability of
\(m_q(r)\le bq\) for the original q-gap prefix.

On the other hand \(m_q(r)\le S_q\) and (4) holds. Exponential
concentration of \(S_q/q\) about a now gives

\[
              D_{S_q}/q \longrightarrow (a-a_*)_+
\]

with exponentially small probabilities outside every fixed
neighborhood. This argument compares marginal laws at each q.
It does not require the reversed finite words to form one nested
infinite word.

For a deterministic length n, sandwich \(D_n\) by the savings at
\(S_{\lfloor (u-\delta)n\rfloor}\) and
\(S_{\lceil (u+\delta)n\rceil}\), with arbitrarily small fixed
\(0<\delta<\min(u,1-u)\). The two clocks straddle n except with
exponentially small probability. Monotonicity under extension proves
the claimed concentration in (1). Removing the conditioning on the
first bit costs only the initial string of zeros. Its length has a
geometric tail, and removing j initial zeros of a prefix decreases
the saving by j by (5). Summability of the deviation probabilities
proves the almost-sure assertion.

## 3. Sharp finite counts and dimension

By (4) and (5), \(D_n\le\kappa n\) forces
\(Q_n\ge(1-\kappa)\theta_*n-o(n)\). Thus the binary entropy bound
gives the upper exponent in (2). For \(\kappa>0\), choose
\(u>\max(1/2,(1-\kappa)\theta_*)\) arbitrarily close to that
maximum. Equation (1) gives probability tending to one of
\(D_n\le\kappa n\). The typical length-n cylinders have probability
\(2^{-nH_2(u)+o(n)}\), giving the lower exponent. The parity
bijection gives precisely the same count on each translated interval.

At \(\kappa=0\), take
\(q=\lceil(1+\epsilon)\theta_* n\rceil\) for a small fixed
\(\epsilon>0\). All but an exponentially small fraction of the
\(2\cdot3^{q-1}\) unit classes have \(m_q(r)\ge n\), by the
count in §1 with \(b<a_*\). Choose one shortest word per such
class. Their lengths lie in \([n,(1+\epsilon)n+o(n)]\) by (4).
The prefixes of length n are shortest, and truncating the words
loses a factor at most \(2^{\epsilon n+o(n)}\) in cardinality.
Letting \(\epsilon\downarrow0\) gives the endpoint of (2).

For (3), use (2) with \(\kappa+\epsilon\) at all sufficiently
large n and take a countable union over the starting threshold.
Then let \(\epsilon\downarrow0\). For the reverse inequality use
(1) at \(u=\max(1/2,(1-\kappa)\theta_*)\) and the cylinder
mass argument of CLOCKS §4.

## 4. One consequence for all escaping components simultaneously

In each escaping component assign integer grades g increasing by
one at odd departures and unchanged at even moves. One can fix an
origin arbitrarily, since the paths of any two vertices meet and
forward paths do not repeat. Use the corrected height H from
CLOCKS §2 and put \(Y_g=\min_{g(z)=g}H(z)\) within the component,
for each represented grade. Then

\[
                     D_\infty(x)=\log_2(H(x)/Y_{g(x)}).
 \tag{7}
\]

A shorter rival stays in the same component and grade and divides H
by the corresponding power of 2. Conversely the minimizer's trajectory
meets the trajectory of x after equal odd counts, and the difference
of shortcut lengths is the displayed logarithm. This also proves its
integrality. The choice of grade origin does not affect (7).

It follows that, in any interval of L consecutive positive integers,
the number of escaping x with \(H(x)\le L^\kappa Y_{g(x)}\) is at
most \(L^{\Phi(\kappa)+o(1)}\). Apply (2) with
\(n=\lceil\log_2 L\rceil\) and use \(D_n\le D_\infty\).
This counts all representatives, including ties for the minimum,
even when different components are considered in the same interval.
In particular for \(0\le\kappa<1-a_*/2\),

\[
 \sum_{\substack{x\text{ escaping}\\H(x)\le x^\kappa Y_{g(x)}}}
                   x^{-s}<\infty\qquad(s>\Phi(\kappa)).
\]

Use the bound on \([1,2^j]\) and sum by dyadic shells.
For comparison, the grade minima in
[the earlier study of rankwise minima](https://github.com/GettysburgResearch/collatz/blob/665e998be60f4992765bdfd0094eab3230dbe46e/research/astra-nine-hour-resolution-20261128/wild/RANKWISE_MINIMA.md)
give the underlying minimization and a central clock bound.
Here (1)–(3) concern finite savings and their asymptotic rate.
Sharpness of (2) for the genuinely escaping subset is neither
claimed nor needed.

**OPEN.** The sharp probability law at a specified bias does not
give the law of any one specified ordinary start. At biases strictly
between \(\theta_*\) and \(1/\gamma\), (1) gives zero limiting saving
rate almost surely even though the multiplier tends to zero.
