# The conditional estimate above critical bias

**Proposed written extension.** Use the law of independent
Bernoulli-p bits, with
\[
          \alpha=\log_3 2\le p\le 1-\epsilon_0
\]
for any fixed \(\epsilon_0>0\). Keep **all** geometric and
arithmetic definitions in [RUN_COST](RUN_COST.md) unchanged.
Then the moment bound (1) there holds uniformly in p. Consequently
[FREQUENCIES](FREQUENCIES.md) and equations (4)–(6) of
[SOURCE](SOURCE.md) hold under this law, with a positive cutoff
exponent independent of p. This includes conditioning on **any**
specified total \(r\in[\alpha n,(1-\epsilon_0)n]\) at polynomial
cost by setting \(p=r/n\).

Here and below the odd progression step in SOURCE is independent
of the letter probability p. Only the constants can depend on
\(\epsilon_0\). We give the changes to RUN_COST because an
uncontrolled deterministic drift in its product estimate would
accumulate over the whole interval.

## 1. Exits and a uniform truncation

Write \(d=4\lambda(p-\alpha)\) for the mean block increment of H.
The case \(d=0\) is already proved. Suppose \(d>0\), and let
\[
                       M=\lfloor c_*d^{-4}\rfloor
\]
with a sufficiently small fixed \(c_*>0\) chosen below. Use
\(l\wedge M=\min(l,M)\). A zero truncation is allowed.

The stopped count estimate RUN_COST (2) holds unchanged, with the
center of the crossing window now \(s/(4p)\). The maximal binomial
atom bound and concentration at the two ends of the window are
uniform in this compact bias range. The seed computation depends
on the increase in count, not its mean. The forward observation
still has exponentially small probability of fewer than P ones
in P blocks, with P the observation length there.

For any black entrance, a run ending with a **side** exit at length l
has \(H_{t+l}<L\le H_t\). The probability for each specified l is
at most \(\exp(-c d^2 l)\) by Hoeffding. For \(l>M\) we have
\(d^2l>\sqrt{c_*l}\). Therefore the expectation, conditional at
entrance, of
\[
    (1+l)\,1_{\{l>M,\ {\rm side\ exit\ in}\ I\}}
\]
is bounded uniformly, by summing a convergent series. This applies
to an entrance in the middle of a run as well. Thus **all** the
longer completed side runs can be paid for in the scan of
RUN_COST §4 by this estimate alone. The target bound uses a small
positive power of their lengths, so Cauchy–Schwarz or Hölder
allows this additional factor with a uniform per-stage constant.

## 2. Shorter side runs

In RUN_COST §3 cap each active duration T by M. Keep the notation
T for the capped value. Ignore zero durations. All distance,
residual and separation bounds continue to hold. Each active
function satisfies
\[
                        d f_i(H_t)\le24 c_*^{1/4}.
\]
For the product function P of §3 at a black vertex, the Taylor
bound now includes \(d P'(0)\), with
\[
   |d P'(0)|\le\eta\sum_i d z_i
                       \le24 c_*^{1/4}\eta\sum_i z_i^2.
\]
The second derivative estimate holds pointwise as before and
\(\mathbb E\Delta^2\) has a uniform positive lower bound. Choose
\(c_*\) small enough that the displayed cost uses less than
half the negative second-order term. Thus the product still has
mean at most one after reducing the fixed reward coefficient
\(b_0\). The good-vertex estimate did not use the mean.
The telescoping proof gives (3) there with
\(\log(1+\min(r,M))\) instead of \(\log(1+r)\), up to fixed
per-label factors already allowed in that proof.

For a repeated-label entrance, the conditional probability of
covering at least l black vertices with \(2\le l\le M\) is
\(O(l^{-1/8})\). To see this, test just the first
\(j=\lfloor\sqrt{l-1}\rfloor\) subsequent blocks. Under the
critical law, the side condition for these blocks costs
\(O((j+1)^{-1/2})\), since the entrance is within four of the side.
The second moment of the likelihood ratio on these \(4j\) bits is
\[
           \left(1+\frac{(p-\alpha)^2}{\alpha(1-\alpha)}
                       \right)^{4j}=O(1)
\]
because \(d^2\sqrt M\) is bounded. Cauchy–Schwarz gives the
claim. Hence (7) there holds uniformly for the sum of
\(\log(1+\min(l,M))\) on repeated runs, by using a power strictly
below \(1/8\).

## 3. Completing the scan

In (8) of RUN_COST retain the original W, and add the log costs
of all processed side runs longer than M by §1. The two other
entrance estimates in that scan use only uniform binomial bounds.
For example one can first obtain (8) and its counterpart solely
for the additional log costs at half the discount each, then
combine the two by Cauchy–Schwarz with a reduced exponent.

A processed count exit, repeated label or otherwise, is covered
by W. A processed side exit longer than M was added above.
For a remaining side run of length \(l\le M\), charge its
truncated cost to the repeated-run estimate if its label already
occurred. Otherwise the small-residual argument of §4 there
still works. At a large residual
\(r>(1+s)^{1/4}\) use
\[
  \log(1+l)\le
       \log(1+l/(1+s))+4\log(1+\min(r,M)).
\]
If \(r\le M\) this is the original inequality, and if \(r>M\)
it holds because \(l\le M\). Any skipped portion of the run is
paid for by the same skipped-vertex bound as before. An unfinished
run still costs \(O(\log(n+1))\). This proves the uniform moment.

The deterministic identification and coding in FREQUENCIES are
unchanged. Regular paths there still have exponentially small
exceptional probability, uniformly here. The block opportunity
probability is now \(2p^3(1-p)\), bounded away from zero, and
conditional swap choices remain fair. Thus the same summation
and Fourier comparison prove the stated extension.
