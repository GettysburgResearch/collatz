# What the entire first excursion reveals about the outcome

**Explore · PROPOSED, SOURCE-QUALIFIED.** Combine
[Peak](Peak.md) and [Progressions](Progressions.md).
A mark is a fixed finite or countable label $f$ constant
on $x\mapsto Tx$ above a fixed cutoff, having ordinary
limiting probability distribution $\pi$ with the inputs of
Progressions for the singleton labels. Examples under those
inputs are a component label or the indicator of an eventual
visit to a chosen target. The result does not evaluate $\pi$.

## 1. Full stopped words, even after a rare climb

Let $x$ be uniform in $[2^n,2^{n+1})$. Write $D$ for the
first strict descent time and $P$ for the peak ratio before
that descent under the shortcut. Define the data $W$ to be
the entire parity word of departures up to the descent
(length $D$), with one special symbol if the descent never
occurs. For $H\to\infty,\ H\le C2^{.09046n}$, we have
$$
 \left\|\mathcal L(W,f(x)\mid P\ge H)
           -\mathcal L(W\mid P\ge H)\otimes\pi\right\|_{\rm TV}
                                                        \to0 .     \tag{1}
$$
The same holds without conditioning. This is total variation
over the **whole growing word**, not only weak convergence
of an ascent time. In particular any classification of these
excursions into an arbitrary number of groups by their words
has expected conditional label discrepancy $o(1)$.

There are two extensions.

* One can use the $2^k$ starts $x=u+d z,\ 0\le z<2^k$ for
  fixed-prime odd strides as in [Late](Late.md), with
  $u\asymp d2^k$ and the upper bound on $H$ expressed in
  $k$. The label distribution remains the ordinary $\pi$.
* For the same samples, every fixed label value $i$ of
  mass $\pi_i>0$ has the same peak asymptotic and the same
  joint limiting clocks of Peak conditional on $f(x)=i$.
  In particular
  $$
       \Pr(P\ge H,\ f(x)=i)\sim
                \pi_i\,\frac{0.31614044741027858\ldots}{H}.
  $$
  The distinction between an additive $o(1)$ and a relative
  $o(1)$ on this event is essential.

### Proof

Use $k=n,d=1$ in the original sample. Fix $.92<\theta<1$
and $h=\lfloor\theta k\rfloor$. Every individual length-$h$
parity prefix gives exactly one residue class of $x$ modulo
$2^h$. Since $d$ is odd, conditioning on it leaves a progression
of $2^{k-h}$ integers of step $2^h d$ covering the same
macroscopic range up to one step at each end. Its scale has
logarithm $k+\log d+O(1)=O(k)$ and the log of its number of
terms is a positive fraction of this. Apply Progressions (1)
in its smooth form, splitting across octave boundaries as in
its §5. Thus
$$
     \sup_{w\in\{0,1\}^h}
       \|\mathcal L(f(x)\mid\text{prefix}=w)-\pi\|_{\rm TV}=o(1).
                                                                    \tag{2}
$$
There is no probability cost for selecting even a single
prescribed prefix. The same proof works for any fixed
$0<\theta<1$.

In the fair walk of Peak use the upper crossing before the
lower crossing, requiring also the return by $h$. This event
and the returned word are functions of the prefix. By
Peak §§3–4, replacing the actual high event by this prefix
event, and its stopped word by this function, changes a total
probability $o(1/H)$. Both clocks are identified on that
coupling. Equation (2) applies to the conditional mixture of
prefixes on the model event with the **same** uniform error.
Divide the coupling error by the high-event probability,
asymptotic to a positive constant over $H$, to obtain (1)
and the clock assertion. Without conditioning the first
negative date of the fair walk is finite almost surely.
Its sign tests up to any fixed time agree with those of the
actual launch for all sufficiently large $k$ because
$\log_2 3$ is irrational and the affine errors tend to zero.
Truncating at such a time and using (2) proves the claim.

The result concerns parity data. Exact state heights would
make a different question since they could encode the launch
itself. Nor does (1) promise success for every individual
stopped word selected after conditioning on the true peak.

## 2. A separation in the costs of observing an outcome

Under the same inputs, take a binary mark of mean $0<p<1$.
Consider any decision rule that knows the scale $n$ and
reads the shortcut parities of the launch, in order, before
guessing the mark. Allow private randomness independent of
the launch. On $n$-bit octaves the following bounds hold.

* After any prescribed history of length at most
  $(1-\delta)n$, even one selected by an adaptive rule, the
  best success probability is $\max(p,1-p)+o(1)$ uniformly
  for fixed $\delta>0$. This is true on every individual
  random tape of the rule for which the history occurs.
* To make error $o(1)$, the expected number of readings
  must be at least $(1-o(1))n$. This also holds on the
  rare high experiments in §1 when the rule is told that
  the high event occurred.
* Conversely, $n$ readings identify $x$ exactly by the
  parity bijection. Unlimited advice may then store the
  true answer for every launch in the octave.

The first conclusion follows from (2) by averaging over
completions of shorter prefixes. For the second, on the
event of deciding before $(1-\delta)n$ the error contribution
is at least $(\min(p,1-p)-o(1))$ times the probability
of that decision. For the conditional experiment use a
fixed $\theta>\max(1-\delta,.92)$ in the proof of (1).
The joint law of the whole $\theta n$ prefix and the label
on the high event is within $o(1)$ in total variation of
the product with $\pi$. The same lower bound thus holds
up to additive $o(1)$. Send $\delta$ to zero.

For example, ever visiting 5 gives a nonconstant mark under
the positive-supply hypotheses of [One §2](../one-even/One.md),
since 5 and 85 have disjoint visit basins. For the mark of
reaching 1, nonconstancy would itself require a failure of
ordinary Collatz. These are limits for ordered parity
observations and a uniform input law. They give no general
circuit lower bound.
