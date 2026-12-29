# Keeping the probability of a rare trial

**Explore · PROPOSED.** This strengthens [Timing](Timing.md) when long
strings of zero departures are scarce. The shortcut is $T(2x)=x$,
$T(2x+1)=3x+2$. All probability estimates in this note are on fair
low bits. No late-orbit input is used.

In the prefix lemma replace (1) by
$$
      b\ge1,\qquad w=\min\{1,(1+b)\sqrt m\,2^{-b}\}
                 \ \ge(\log_2 m)^{-3}.                             \tag{1}
$$
Keep all other parameters and the conclusions about timing and counts,
but use the lower bound $c w$ on the probability, with a constant $c>0$
independent of $b,H,m$. The offset claim with any $D>2$ still applies.
The power 3 on the right is merely a convenient truncation.

## 1. Conditioning on an early successful trial

We use exactly the tilted process of Timing, with $g=2+\lfloor b/2\rfloor$,
$\lambda=B/\sqrt m$, $H\in[a\sqrt m,A\sqrt m]$. In particular $b=O(\log m)$
and $g=o(\sqrt m)$. Let $p$ denote the probability of winning a single
comparison on the tilted tape. For all sufficiently large fixed $B$ and
then large $m$,
$$
          c_0\lambda g\le p=\frac{1-r^g}{1-r^H}
                    \le C_0\lambda g,\qquad
                    r=(1-\lambda)/(1+\lambda).
$$
Here $r^H\le e^{-2Ba}$ and $\lambda g=o(1)$. The successive outcomes
are independent because only the signs of changes of gap determine them,
each drawn freshly with the same bias. More formally we can use a separate
stream of independent biased signs for moving steps and independent
fair bits at the other steps, including every waiting date. The choice
of stream at any date is made before revealing the next symbol. Each
positive holding time is finite almost surely by Timing §2.

Let $J$ be the index of the first winning comparison and take
$$
            J_*=\left\lfloor\frac{w}{\lambda g}\right\rfloor.
$$
For fixed $B$ the unfloored expression tends uniformly to infinity,
and $\Pr(J\le J_*)=1-(1-p)^{J_*}\gg w$.

Conditional on $J=j\le J_*$ the $j$ waits still take total mean at most
$j2^{b+1}\ll m/B$. This uses $w 2^b\le(1+b)\sqrt m$. The conditional
expected active time through the win is $O(H/\lambda)$ as well.
To see the latter carefully, at every comparison start the initial
relation is the same $Y=3^g X+T^b(2)$, and the subsequent recursion
uses fresh digits. The durations and outcomes are therefore identically
distributed independent pairs across trials. Let the mean durations
given a failure and a win be $u_0,u_1$. By Timing §2,
$$
         (1/p-1)u_0+u_1\ll H/\lambda .
$$
Since $j\le C_0/p$ and $p=o(1)$, the conditional mean
$(j-1)u_0+u_1$ has the same upper order. These independence statements
apply to restarted comparisons with fresh digits at stopping dates.
They do not apply to the later outcomes of all the discarded paths.

The fair-bit martingale estimate for $M$ in Timing §3 holds even after
specifying the entire stream of moving signs. The remaining fair stream
is independent, and whether its next bit is consumed is predictable.
This allows conditioning on $J=j$. The ordinary digits after success
are also still fair. Since $g j\le\sqrt m/B$, choose $\delta$ small
then $B$ large as in Timing. Given any $j\le J_*$, the success is
achieved by $h$ with both count bounds in Timing (2), with probability
at least $1/2$. A prescribed first odd bit is harmless since it is
skipped before the first wait.

## 2. Removing the tilt without squaring the probability

On a path successful by $h$, the likelihood ratio of tilted to fair
bits satisfies
$$
 \log L_h
    =\sum_{\rm moves}\log(1+\lambda\,{\rm sign})
    \le\lambda(H-gJ)\le BA .
$$
The sum is over every move, including those of the discarded comparisons.
The total signed change is exact. Hence the probability on fair bits is
at least $c w$. The offset exception $O(m^{2-D})$ in Timing §4 is $o(w)$.
This proves the claim. A second moment bound on the likelihood alone
would lose a factor of $w$ here.
