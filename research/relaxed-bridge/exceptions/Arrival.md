# One permitted change near the nominal arrival

**Explore · PROPOSED, SOURCE-QUALIFIED.** We use the ordinary shortcut,
division clock, raw violations and Boolean labels of [Destinations](Destinations.md).
Write $\alpha=1-\tfrac12\log_2 3$ and $s_*=1/\alpha=4.8188\ldots$.
This is the time per binary digit predicted by a fair shortcut parity
tape. Here it locates an intervention, **not** the final visit to a target.

Take a fixed eventually invariant label $f$ of natural mean $p>0$.
At division $i$ of the ordinary path the even raw input is $s=2T^i x$.
A success means that the sole replacement of $D$ there by $UUD$ yields
$f(9T^i x+2)=1$. Fix any positive integer $L$ and any $\delta>0$.
For $x$ uniform in the octave $[2^n,2^{n+1})$ and any deterministic
sequence with $\liminf h_n/n\ge s_*$, with probability tending to one
there are at least $L$ distinct successful sites, separately usable, at
dates
$$
                    (s_*-\delta)n<i\le h_n.                       \tag{1}
$$
They may all be required to satisfy the thin site restriction of
[PR 264, One §1][one], namely
$$
     2^{\lceil\log_2(\sqrt{\log_2(4+s)}\,\log_2\log_2(4+s))\rceil}
                         \mid s.                                  \tag{2}
$$
The conclusion holds simultaneously for any fixed finite list of labels.
For the indicator of visits to a fixed unit target this gives actual paths
to the target, using the positivity input of [Renewal §7][renew].
The altered path can take additional time after the indicated division.

This is a moving-window argument. Taking a fixed lower floor and then
substituting an increasing one in a density-one theorem would not suffice.

## 1. A uniform gain at moving floors

Take $a=16^j$ with $j\ge1$ and let $M_a=2^{a/4}$, so
$M_{16a}=2^{4a}$. For integers $R\le M_a/4$, let $g_a$ indicate
the existence of a successful site satisfying (2), in $2R<s\le M_a$,
before ordinary first entry in $[1,R]$. Here and in this section $R$
is held constant when comparing different cutoffs. The function is
invariant under $T$ above $M_a$ and has a natural mean $p_a$ by
[Renewal §§3–6][renew]. It is nondecreasing with the cutoff.

For every fixed $\beta>0$, all sufficiently large $a$ and **every**
such $R$, we have
$$
                    p_a\le 1-\beta
          \quad\Longrightarrow\quad p_{16a}-p_a\ge c(\beta,f)>0.  \tag{3}
$$
This is the constant-gain case of [Threshold §2][thresh].
We specify the uniformity in $R$.

* By [Records §2][records] at some $m\in[a,a+J_\beta]$ a fixed
  fraction of the octave misses $g_a$. This uses $M_a\le2^{a/3}$
  and the bound on the mean, with uniform constants.
* Use [One §3][one] with this $m$, $g=g_a$ and the fixed $f$.
  Its angular averaging concerns only $f$. The lower bound on the
  mean of $1-(g_a)_m$ replaces convergence of the changing zero mode.
  The two-arm reading comparison is by common actual state,
  independent of the label, above $2^{2m/3-O(\sqrt m)}$ as in
  [Reading][read]. This exceeds $M_a$ uniformly. The timing prefix
  of One §3 gives the divisibility in (2) with fixed positive success
  probability. The actual test sites and ordinary prefix up to the
  comparison are between $2^{a/2}$ and $2^{3a}$ for sufficiently
  small fixed time fraction and large $a$. Thus the new site is above
  $M_a$, is at most $M_{16a}$, and comes before any floor entry.
  We get $\gg_{\beta,f} N$ odd units in one interval $[N,2N)$ with
  $g_{16a}=1$, $g_a=0$.
* On entering any such point at a high score record, all earlier states
  were larger, including intermediate raw states. Hence the difference
  persists. The lower estimate in [Records §1][records] and the bounded
  number of records per octave give (3) in logarithmic means, hence in
  natural means. This uses the limiting estimate at each fixed point
  after $a,R$ have been fixed. No uniform convergence rate for a mean
  is used.

## 2. Returning to a specified octave

Suppose $g$ is invariant above $M\le2^{n/2}$ and has mean greater than
$1-\beta$. Uniformly in $g,M$ we claim
$$
        \Pr_{[2^n,2^{n+1})}\{g=0\}\ll\beta+2^{-n/4}.              \tag{4}
$$
In any high octave at exponent $k$ with $2^k>M$, unit starts with
$g=0$ have fraction $O(\beta)$ of the entire octave. Indeed every
earlier value on entering such a point at a record was larger, so
the failure pulls back. Apply the lower estimate in Records §1 and
bounded records per octave exactly as for (3). This bound is uniform
in the chosen octave and in the onset of the natural mean.

Now split launches according to $j=v_2(x)\le\lfloor n/4\rfloor$.
They reach a unit $T(x/2^j)=3l+2$ from $x/2^j=2l+1$. This map is
injective within a fixed $j$ and the state lies in at most three octaves
above $M$, of total size $O(2^{n-j})$. The label has been preserved.
Summing $O(\beta 2^{n-j})$ and adding the large-valuation remainder
proves (4).

## 3. Localization in time

Take $0<\lambda<\min(1/4,\alpha\delta/4)$ fixed. Choose $a_{\rm top}$
as the largest power of 16 with $a_{\rm top}/4\le\lambda n$.
Proceed downward through a fixed number of consecutive powers of 16.
Group these scales into $L$ successive bands of $J$ transitions each.
In one band with bottom $a$ and top $a'=16^J a$ set
$R=\lfloor M_a/4\rfloor$ and use (3) throughout it. With
$J>1/c(\beta,f)$ the top mean exceeds $1-\beta$. By (4) the current
octave misses a site in $(2R,M_{a'}]$ before the floor with
probability $O(\beta)+o(1)$. To keep the bands disjoint, leave one
unused transition between adjacent bands. There are only finitely
many of them at fixed $\beta$. In particular the smallest floor is
at least $2^{c_\beta n}$ for some constant $c_\beta>0$, decreasing
it as necessary.

For every fixed $0<S<s_*$ the one-arm comparison and residual bound
of [PR 248, Reference (3)–(4)][ref] give
$$
         \log_2 T^i x=n-\alpha i+O_{\Pr}(\sqrt n)
                       \qquad (0\le i\le Sn)                       \tag{5}
$$
simultaneously. Indeed the linear prediction is exponentially large
in this range and the additive error is polynomial outside arbitrarily
small limiting probability. Thus no candidate $2T^i x\le 2^{\lambda n}$
can occur before the lower time in (1), except with vanishing probability.
At the fixed time fraction $(1-c_\beta/2)/\alpha$ the ordinary state is
already below every selected floor with probability tending to one.
This date is eventually at most $h_n$. Both assertions hold for each
fixed $\beta$ before shrinking it. Union bound the $L$ misses and send
$\beta$ to zero, proving (1).

The dependence of $c_\beta$ on the error tolerance prevents replacing
the left endpoint in (1) by an arbitrary sublinear distance from
$s_* n$. No assertion is made about all individual integers.

[one]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/One.md
[records]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Records.md
[thresh]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Threshold.md
[read]: https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/Reading.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md

