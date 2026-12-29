# An integral test for one extra move before a fixed floor

**Explore · PROPOSED, SOURCE-QUALIFIED.** This sharpens [One](One.md).
It gives a cutoff for changing the outcome of an ordinary Collatz trajectory
by applying $3x+1$ at one even argument. It does not classify all individual
trajectories. This argument uses the proposed scalar pair, natural mean,
inverse-row and angular estimates in [PR 248][pr]. See [Reading](Reading.md),
[Records](Records.md) and [One §2](One.md) for the precise dependencies.
It does not require the separate first-landing theorem used in One.

## 1. Statement

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on the positive integers.
For raw steps write $U(s)=3s+1$ and $D(2w)=w$. Let $f$ be a Boolean
label with $f(Tx)=f(x)$ for $x$ above some fixed cutoff, with natural
mean $p>0$. A special case is the indicator of ever reaching a fixed
positive integer prime to 3. We call such integers units.

Choose any nondecreasing integer function $b(k)\ge0$ for $k\ge1$.
At an even site $s=2w$ of the ordinary raw path, allow the single
replacement $D\mapsto UUD$ only if
$$
    2^{b(\lfloor\log_2 s\rfloor)}\mid w.
$$
This changes the output of the division from $w$ to $E(w)=9w+2$.
No other step is changed. The test for the move to succeed is $f(E(w))=1$.
Consider the series
$$
      \mathcal S(b)=\sum_{k\ge1}\frac{(1+b(k))\,2^{-b(k)}}{\sqrt k}.       \tag{1}
$$

* **Divergence.** For every fixed $R\ge1$, almost every positive integer
  in natural density has a successful site $s>2R$ **before** the ordinary
  path first enters $[1,R]$. If it never enters, use the whole ordinary
  path. Any fixed number of distinct successful sites can be required,
  each used on a separate path.
* **Convergence.** As $R\to\infty$, the upper natural density of starts
  with an allowed site $s>2R$ before first entry at which
  $f(E(w))\ne f(w)$ tends to zero. This direction does not need $p>0$
  or angular mixing.

In particular, when $0<p<1$ the limiting fraction of all starts on
which one can flip the label before entering the floor, using such a
high site, is **one or zero** according as (1) diverges or converges.
For divergence, apply the result to $f$ and $1-f$ and take $R$ above
the invariant cutoff. For example $f$ may test a visit to 5. Positivity
of visits to 5 and 85 follows already by the unit lower bound of
Records (1), since one can use fixed large dyadic multiples of these
targets as the records. Their ordinary futures are incompatible.

For $b(k)$ the nonnegative part of
$\lceil \tfrac12\log_2 k+q\log_2\log_2 k\rceil$ at sufficiently large
$k$, adjusted on a finite initial part to be nondecreasing, the
divergent side is exactly $q\le2$. Indeed the terms have order
$1/(k(\log k)^{q-1})$. At $q=2$, this allows just a fraction of order
$1/(\sqrt k\,(\log k)^2)$ of even sites in the octave. Neither direction
requires random thinning.

## 2. Divergence, with the losses kept uniform

Fix $R$ and for $M>2R$ let $g_M(x)$ indicate seeing a successful allowed
site $2R<s\le M$ before first entry in $[1,R]$. This is invariant for
$T$ on arguments greater than $M$. The means $p_M$ exist by the
eventual-label input and are nondecreasing. Suppose $p_M\le 1-\beta$
for some $\beta>0$ and every $M$.

Take $n=16^l$, $M=2^{\lfloor n/4\rfloor}$, and $M'=2^{4n}$ (the next
cutoff). By [Records §2](Records.md) we can choose $m\in[n,n+J_\beta]$
such that $g_M$ misses a fixed positive fraction of the octave at $2^m$.
Hence $\int(1-(g_M)_m(v))\,dv\ge c_\beta'>0$ in the log-uniform
notation of One. Let
$$
 b_l=\max(1,b(4n)),\qquad
 w_l=\min(1,(1+b_l)\sqrt n\,2^{-b_l}).
$$
Then $\sum_l w_l=\infty$. Indeed $(1+b)2^{-b}$ is nonincreasing,
so the part of (1) over $4n\le k<64n$ is at most a constant times the
unclipped quantity. Clipping a divergent sum of nonnegative terms at
one preserves divergence. Retain only $l$ with $w_l\ge l^{-2}$.
The retained sum still diverges and the hypothesis of [Rare (1)](Rare.md)
holds with $m,b_l$ for all sufficiently large retained $l$.

Repeat [One §3](One.md) at this $m$ with $g=g_M$ and $b=b_l$, and use
[Rare](Rare.md) for the prefix probability. The resulting lower bound
for the number of odd unit starts in $[N,2N)$ of (2) there is
$c_1 w_l N$, with sites $2R<s\le M'$. Here are the needed uniformity
checks.

1. Choosing $d$ uses only the fixed angular estimate for $f$ and
   $\int(1-(g_M)_m)\ge c_\beta'$. No angular estimate for a changing
   label is used.
2. The coupling in Reading is label-independent. Its true trajectories
   have size at least $2^{2m/3-O(\sqrt m)}$ through the comparison,
   well above $M$. Thus the bad cells still have measure $O(\xi)+o(1)$.
   This cost is taken **before** multiplication by the prefix probability.
3. All test sites and true states up to $t=8h$ are between $2^{n/2}$
   and $2^{3n}$ for large $n$ and small fixed $\delta$. So $b_l$ suffices,
   the sites exceed $M$, and no early floor hit is possible.
   The low-bit errors from the periods inside each cell and on the
   whole interval are exponentially small. The increment loss after the
   first $h$ bits is at most a fixed small fraction of the prefix probability,
   plus that period error. The offset exception $O(m^{-2})$ is $o(w_l)$.
   The constants in Rare are uniform in the relevant range.

At each of these starts $g_{M'}-g_M=1$. The same holds on entering
any one of them at a record. Earlier shortcut values are all larger
by Records §1, and skipped raw values on odd shortcuts exceed the
departing values. The unit lower bound and bounded number of records
in $[N,2N)$ now give, by logarithmic sampling and then equality of
natural and logarithmic means,
$$
                   p_{M'}-p_M\gg_{\beta,f} w_l .
$$
Summing over the retained $l$ contradicts $p_M\le1$. This proves
density one. As in One §4, successive disjoint windows give any
fixed finite number of different successful sites. For a later window
use a new lower floor above the preceding window, so a success before
that floor is also before the original smaller floor.

## 3. Convergence, counted at the preceding record

Take $R$ large compared with the cutoff. If the raw path sees a
site $s=2w>2R$ before entering $[1,R]$, then $w>R$ is a shortcut state.
Take the last strict score record $y$ at or before this occurrence of
$w$, including date zero. Write $2^k\le y<2^{k+1}$ and
$w=T^j y$ with $0\le j<\sigma(y)$ as in Records. In particular $y>R$.

Sample $y$ uniformly in this octave for the moment. The chance that
$\sigma(y)>\lfloor k/4\rfloor$ is $O(e^{-ck})$ by Records §2. For
$j\le\lfloor k/4\rfloor$ the probability that $j<\sigma(y)$ is
$O(e^{-cj})$, using the same bound or 1 at zero. This depends only
on the first $j$ bits. Given those bits, $w$ has uniform low $k-j$ bits,
since its slope in the unread quotient is odd. Also $w\ge2^{3k/4}$.
Put $b'=b(\lfloor k/2\rfloor)$. The site test forces $2^{b'}\mid w$.
If $b'>k/4$ this costs at most $2^{-\lfloor k/4\rfloor}$ already.

Otherwise, conditional on the required $b'$ zero bits, write $w=2^{b'}v$.
After $b'$ more shortcuts the two states for comparison are
$$
       v,\qquad 3^{2+\lfloor b'/2\rfloor}v+T^{b'}(2).
$$
There remain at least $\lfloor k/4\rfloor$ fresh bits of $v$.
All states stay above the cutoff for this long since $w\ge2^{3k/4}$
and $E(w)>w$. If their labels differ they cannot meet in that time.
[Pair (P)][pair] bounds the conditional probability of this by
$O((1+b')/\sqrt k)$. We used just a necessary binary prefix test for
different ultimate labels. Sum over $j$ using the geometric tail.
The fraction of record candidates $y$ in the octave allowing such a
sighting before the next record is therefore
$$
          \ll e^{-c' k}+(1+b')2^{-b'}/\sqrt k .
$$

By Records (1), for the actual launch in **harmonic** sampling up to any
$X$, the probability of the union is at most a constant times the sum
of the last display over $k\ge\lfloor\log_2 R\rfloor$. This vanishes
as $R\to\infty$ by (1). No flat law for the occurrence of individual
nonrecord states was assumed.

Finally use Records §3 to pass to upper natural density. For clarity,
the initial tests there have density zero at each fixed $v_2(x)=a$.
Before the first odd departure each possible $w$ is a fixed dyadic
multiple of the odd part. At the raw intermediate site of the first
odd departure $w=3l+2$ with the odd part $2l+1$. Since convergence
in (1) forces $b(k)\to\infty$, the former sites are eventually forbidden.
The latter progression has vanishing fraction divisible by the required
growing power of two, by first testing any fixed power. This completes
the transfer.

## 4. A criterion involving the ordinary graph

Choose one divergent schedule, for instance $q=2$. For ordinary starts
that reach 1, test whether a permitted site **before reaching 1** would,
if used as the sole violation, produce a start never reaching 1.
If there is any counterexample, the failure label has positive density
by Records (1), using an odd departure to obtain a unit and doubling
to a fixed high record if needed. Success has positive density by the
same argument. By §1, for almost every ordinary success such a site
then exists, even above any fixed lower height. A positive lower density
of ordinary successes with no such site would therefore prove Collatz.
The latter statement holds trivially if every start converges.
This criterion still asks an all-time question about the altered
continuations. A finite list of successes on those continuations is
not the required density estimate.

[pr]: https://github.com/GettysburgResearch/collatz/pull/248
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
