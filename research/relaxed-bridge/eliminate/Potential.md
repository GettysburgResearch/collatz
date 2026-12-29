# Certifying a signed potential at the last failing edge

**Explore · PROPOSED, elementary.** This is a finite reduction for
the rational negative orbits in [First](First.md) and [Ghost](Ghost.md).
It checks the entire inverse basin of a specified finite list of
cycles. No theorem about other orbits is needed.

Fix an odd denominator $D>0$ prime to three. Use numerator dynamics
$S_D(x)=x/2$ at even $x$ and $(3x-D)/2$ at odd $x$, corresponding
to the ordinary shortcut on $-x/D$. Choose coprime $0<a<b$ with
$2^b<3^a$, and a finite set of anchors $C>D$ with assigned
nonnegative integers $w(C)$. Assume each anchor returns to itself
before encountering any other anchor, with $al-bp=0$ for its period
$l$ and odd count $p$.

For all positive $x$ reaching an anchor define

$$
           w(x)=al-bp+w(C)
$$

using any path to $C$. This is well defined by the return assumption.
These $x$ exceed $D$ since the half-line up to $D$ is forward invariant.
Put $V(x)=\max(W,x)$ for a fixed $W>D$. We want

$$
                  V(x)^a\le W^a2^{w(x)}.                     \tag{1}
$$

This includes $w(x)\ge0$. Choose an integer $U>W$ with
$(3U-D)^a\ge2^b U^a$. First check (1) at the anchors.

## Only a short interval of grades and a few residue classes

If (1) fails anywhere there is a **last failing point** $x$ before
an anchor. Write $y=S_D(x)$. The point $x$ is odd, since an even
step has $V(x)\le2V(y)$ and $w(x)=w(y)+a$. Also $x<U$, since
for odd $x\ge U$ we have $2y\ge2^{b/a}x$ and
$w(x)=w(y)+a-b$. Both cases would transport (1) backwards from $y$.

Set $k=w(x)$ and $t=w(y)=k+b-a$. Since $x>D$ is odd, $y>x$,
so $V(y)\ge V(x)\ge W$. The failure and success tests are exactly

$$
           V(y)^a\le W^a2^t < V(x)^a2^{b-a}.
$$

Thus $t\ge0$. When $t=0$, $y\le W$ and $k=a-b<0$. In that case
(1) at $y$ alone does not exclude failure at $x$. The implementation
also checks this boundary. The upper cutoff is $W^a2^t<U^a2^{b-a}$.

If $x$ reaches $C$ in $l$ steps with $p$ odd departures, then

$$
             2^l C\equiv3^p x\pmod D,\qquad al-bp=k-w(C).
$$

Take $ai-bj=1$, set $f=2^i3^{-j}$ and $r=2^b3^{-a}$ modulo $D$.
The integer solutions for $(l,p)$ differ by multiples of $(b,a)$,
so $x$ belongs to the classes

$$
             x\equiv C f^{k-w(C)} r^h\pmod D.
$$

In all applications here $r^2\equiv1$, leaving only $h=0,1$.
The [checker](signed_potential.py) enumerates these candidates,
applies the two exact inequalities and follows each survivor until
it falls below or at $D$ or repeats without hitting an anchor.
Exceeding the iteration guard is a failed check, never a rejection
of a candidate.

This criterion is useful when $U$ is large. The finite tests depend
on the interval of grades and $U/D$ instead of scanning every
integer up to $U$.
