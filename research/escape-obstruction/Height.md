# Leading digits and the physical descent after parity saturation

**Explore · PROPOSED, source-qualified written proof.** This is
a consequence of [Erasure §§1,4,5](Erasure.md) and its arithmetic
inputs. It addresses the ordinary *size* of an input, including
when it is the least positive representative of a parity word.
Neither its high binary digits nor its scale are initially
assumed typical.

Use binary logs, $\gamma=\log 3$, $\nu_2=1-\gamma/2$.
Use the shortcut $T x=(3^e x+e)/2$, $e=x\bmod2$, with
$Q_m$ odd departures in the first $m$ dates. Take **the first
hypothesis of Erasure**, its (1). Thus in a proportional interval
$I\subset[0,m)$ of $l$ letters we have entropy saturation
given $C$. The records $C$ include the upper integer
$B=\lfloor X/2^m\rfloor$ and all exterior parity letters
before date $m$. The stationary local limit $\mu$ on $I$
has positive entropy components almost surely.

## 1. A list cannot supply the missing high bits

Fix $\delta>0$ and $\delta m\le d\le l/2$. Let
$L=L(C,W_{[m-d,m)})$ be any list of at most $2^{o(m)}$
integers chosen from the indicated data. Then
$$
 \boxed{\displaystyle
       \Pr\!\left(\left\lfloor X/2^{m-d}\right\rfloor\in L\right)
                                     \longrightarrow 0 .}       \tag{1}
$$
In particular the conditional entropy of this integer given
the data has a strictly positive lower limiting rate per $m$.
Indeed along any subsequence with conditional entropy $o(m)$,
the outcomes of conditional probability at least $2^{-o(m)}$
for a suitable choice of exponent would supply such a list of
success probability tending to one, by Markov's inequality
on conditional information.

To prove (1), condition on a successful event of probability
bounded below along a subsequence. On passing to a further
subsequence the averaged local word law in $I$ has a stationary
limit $\mu'$ on this event and the saturation assumption
continues to hold with that law. Indeed decompose the original
law into the success and failure laws, taking converging
probabilities and averaged word laws on both. The conditional
entropy upper bound for each part follows by partitioning
into fixed length blocks as in Later §2. The weighted sum of
their limiting rates is $h(\mu)$ by affinity under stationary
mixtures, and the event flag costs at most one bit. Hence every
part of positive limiting probability must saturate, and its
limiting law has positive entropy components almost surely by
the same decomposition. A vanishing complement costs $o(m)$.

Now put $m'=m-d$, $I'=I\cap[0,m')$ and $l'=|I'|\ge l/2$.
Give the conditioning data the last $d$ letters as well.
The saturation property persists for $I'$ with its own
averaged local limit, taking further subsequences as necessary.
To see this, split the word on $I$ into its two subwords.
Conditional entropy is the sum of the removed subword's
conditional entropy and the retained subword's entropy also
given the removed part. Each has the corresponding limiting
upper rate, and the two averaged local laws mix to $\mu'$
with their limiting relative lengths. Boundary frequencies
cost $o(1)$ and a part of length $o(m)$ is harmless. The
removed letters outside $I$ were known anyway. This proves
the assertion by the same affinity argument.

On success the integer $\lfloor X/2^{m'}\rfloor$ can now
be included at an additional cost $o(m)$ by the list size.
Thus we have exactly the information required for Erasure
with horizon $m'$, together with all the next $d$ letters.
This is impossible. Indeed pass to a deterministic limiting
profile as in Erasure §5, keeping these data when defining
the conditional information. The selected profile has positive
mean inside $I'$, since every positive entropy component
has positive mean. Hence $Q_{m'}/m'$ has positive limiting
value there, after retaining the grade coordinate too. Use
the **conditional** conclusion of Erasure §4, the last
paragraph proving (7), with $k=0$ and $t=\lfloor a l'\rfloor$
for sufficiently small fixed $a>0$. It gives a strictly
positive entropy rate for the next $t$ letters even given the
data, while $t\le d$ and they are already known. This proves (1).

## 2. Actual heights

Write $b_m=\log(1+B)$. We obtain, in probability,
$$
 \begin{aligned}
    \log X &=m+b_m+o(m),\\
 \max_{0\le t\le\gamma Q_m/\nu_2}
     \big|\log T^{m+t} X-(b_m+\gamma Q_m-\nu_2 t)\big|
                                      &=o(m).                    \tag{2}
 \end{aligned}
$$
In the first line for $B\ge1$ the error is bounded by one.
For $B=0$ apply (1) to the singleton 0 for any fixed small
positive proportion $d/m$. By the affine identity,
$$
    T^m X/3^{Q_m}=X/2^m+Z(W_{[0,m)})/(2^m3^{Q_m})
$$
with the second term between zero and one, giving the second
line at $t=0$. By Erasure (2) for the one-letter word 1,
the log multiplier on every additional interval of length $u$
in the displayed horizon is $-\nu_2 u+o(m)$ uniformly in
probability, by subtracting two prefix estimates. The
additive part of the shortcut on any such interval is at most
$O(m)2^{o(m)}$, since it is bounded by the sum of its suffix
multipliers. The predicted main log height is nonnegative
throughout, proving the second line by upper and lower
comparison.

In particular for $B=0$ the input is of size $2^{m+o(m)}$,
and by the time
$m+\lfloor\gamma Q_m/\nu_2\rfloor$ the size is $2^{o(m)}$
in probability. This says nothing about its behavior from
that point onward.

## 3. Exponential estimates for ordinary families

Fix $c>0$ and a compact interval $J\subset(0,1)$. Take
any $I$ of length $l\ge c m$, any fixed exterior parity
letters before date $m$, and any fixed upper integer $B$.
Sample the letters in $I$ independently with bias $p\in J$.
The resulting parity word and upper part specify the ordinary
integer uniquely. Omit the zero input by conditioning it away
if necessary, at an exponentially small change in probability.

For each fixed accuracy $\epsilon>0$ and each finite list of
test words, there is $\eta>0$ uniform over those choices of
interval, exterior, upper part and bias such that the following
hold for all sufficiently large $m$.

* The probability of any error exceeding $\epsilon m$ in
  (2) or in Erasure (2) for the specified test words is
  at most $2^{-\eta m}$.
* For fixed $\delta>0$, decreasing $\eta$ if necessary,
  even a list of size $2^{\eta m}$ in (1) has success
  probability at most $2^{-\eta m}$, uniformly over the
  allowed $d$ and all choices of the list.
* Both bounds hold also for the uniform law on words with
  a prescribed number $k$ of ones in $I$, $k/l\in J$.

For the first two assertions, failure gives a subsequence of
bad events of probability $2^{-o(m)}$ (and lists of size
$2^{o(m)}$ for the second assertion). Pass to $p\to p_0\in J$.
Conditioning on the events leaves empirical frequencies in
$I$ tending to those of independent letters of bias $p_0$.
Indeed every fixed word frequency away by a fixed amount
has exponentially small original probability, by partitioning
its starting dates into residue classes modulo the word length
and using the independent bounded sum estimate in each class.
The entropy of the conditioned letters is $l H_2(p_0)+o(m)$
by taking expected negative log of their original product
probability and adding the log probability of the event.
Thus Erasure (1) applies to this conditioned sequence, with
fixed exterior and upper part as its side information. This
contradicts (1), (2) or Erasure (2) as appropriate. Finally
the uniform fixed-count experiment is the product law at
$p=k/l$ conditioned on its binomial mode, of probability at
least $1/(l+1)$. Decreasing $\eta$ absorbs this loss.

For example with $B=0$, $I=[0,m)$ and $k/m\in J$, all but at
most $\binom mk 2^{-\eta m}$ of the ordinary representatives
of grade $k$ have reached height at most $2^{\epsilon m}$
by the **specified date** $m+\lfloor\gamma k/\nu_2\rfloor$.
The count allows exceptional representatives. In particular
it does not decide the future of an individual seed.

The elementary finite checks of [check_erasure.py](check_erasure.py)
and [check_later.py](check_later.py) concern the underlying
digit identities. The estimates here are analytic implications
of the entropy theorem.
