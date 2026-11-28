# Positive first-upcrossing fibres can have polynomial size

Use $N_H$ from [the upper-exit law](UPWARD_GAIN_EXIT.md). For **every**
fixed real $H>1$ there are arbitrarily large positive targets $y$ with
$N_H(y)\ge y^{c}$ for an absolute $c>0$, by an elementary construction.
The written central fixed-total floor gives this for every
$$
 c<c_*=
 \frac{\log(4/3)}
 {\log3\,[1+\log(4/3)/\log(3/2)]}
 =\frac{\log(4/3)\log(3/2)}{\log3\log2}>0.15.                 \tag{1}
$$
These are positive integer targets with genuine positive visitors at the
same raw date and the same odd grade. A single high target per sparse scale
does not violate the harmonic first-moment Haar value.

## An elementary signed construction and its positive lift

At a negative odd ternary unit $z$, select two distinct negative unit
parents $(2^e z-1)/3$, using $e\in\{2,4,6\}$ when $z=1\bmod3$ and
$e\in\{3,5,7\}$ otherwise. In either triple exactly one candidate is
a multiple of three, since successive parents have residues advanced
by one modulo three under $x\mapsto4x+1$. The reverse magnitudes grow.
After $l$ levels from $-1$ there are $2^l$ distinct words and sources,
since forward parity recovers each word. Some total $d\le7l$ has at
least $2^l/(7l+1)$ words. Every complete forward odd gap has gain
at most $3/4$, and the largest gain inside a gap is at its first raw
step. Thus the entire forward trip to $-1$ has gain at most $3/2$
at every prefix.

Prepend $E$ raw halvings to each word, multiplying its source by $2^E$.
Choose a fixed $E$ with $2^{-E}(3/2)<H$. All gains before the first hit
of $-1$ are now below $H$. Append $s$ repetitions of its actual odd
self-loop, with $s$ least such that $2^{-E}3^l2^{-d}(3/2)^s\ge H$.
All the resulting words have the same raw length $t=E+d+s$ and grade
$q=l+s$. Their first upward crossing is exactly at their common final
state $-1$. This construction uses the negative state only to obtain
finite words.

The same word maps its source plus $2^t$ to $y=3^q-1$. The new source
is positive: the complete source is in the binary class of a positive
endpoint, and lifting $-1$ through one ternary period gives its first
positive endpoint. Equivalently this follows directly at every reverse
step from positivity of the inverse of a positive legal integer.
The crossing condition uses only the raw symbols, so all of these words
give first upcrossings on the positive integers once lifted. Distinct
words of that fixed length have distinct positive sources. Here
$q\le [1+(7\log2-\log3)/\log(3/2)]l+O_H(1)$, proving a fixed
positive exponent without any outside mixing input.

## Sharper exponent

Use the uniform residue estimate [Weaver 202, Input 2](https://rstation.ai/problems/collatz/papers/202/v1)
with an even central total $d=2k$ and one extra ternary digit.
As in [the fixed-clock tree](PRESCRIBED_CLOCK_FIBRES.md), from each
negative odd unit it supplies at least $m\gg (4/3)^k/\sqrt k$ distinct
actual negative unit ancestors at this common clock. Repeating blocks
gives at least $m^l$ words of length $dl$, grade $kl$, and total
gain $A^l$, where $A=(3/4)^k$. Within any individual block the forward
raw partial gain is at most $(3/2)^d$. Each earlier full forward block
only reduces it. Choose the same fixed initial $E$ with
$2^{-E}(3/2)^d<H$. The identical $-1$ continuation and positive
lift now have
$$
 q=kl+\left\lceil\frac{\log(H2^E)+lk\log(4/3)}{\log(3/2)}\right\rceil .
$$
Taking $l\to\infty$ then choosing a sufficiently large fixed $k$
gives (1). An earlier visit to the signed root would cause no problem:
the bounded-prefix and final-clock checks, rather than a first visit
to the signed root, are what define the upper exit.

## How much of the native first moment is still at issue

For actual targets $m\le Y$, every first upward crossing originates
at some $v\le Y/H$, with no double counting between targets. Thus
$$
     Y^{-1}\sum_{m\le Y}N_H(m)\le H^{-1},\qquad
     Y^{-1}\sum_{m\le Y}G_H(m)\le3/2 .                              \tag{2}
$$
Together with the total variation estimate from the companion, (2)
gives genuinely uncapped convergence to the Haar moment for **every**
power $0<p<1$ of $G_H$. In the range $1<H\le Y^{1/100}$ its
absolute error is $O_p(Y^{-c_0(1-p)})$: clip the variable at
$K=Y^{c_0}$, use total variation on the bounded $p$th power at cost
$O(Y^{-c_0}K^p)$, and use the native and Haar first moment bounds
on the remaining tails at cost $O(K^{p-1})$. At the exponent one,
(2) gives bounded total means but does not establish uniform
integrability. The explicit positive target family above shows why
attacking this threshold with a subpolynomial pointwise degree
bound cannot succeed.
