# A short window for entry above a power of two

[Lean proof](ShortBand.lean) in `Direct63.Short`. Count one departure each time the shortcut map acts on an odd input. Even steps cost zero.

Every positive start reaches an odd integer \(y\) with
\[
                    2^k\le y < (65/64)2^k
\]
within **167 odd departures**. If the entire window through 52 odd departures stays at or above 2048, **52 suffice**. This applies starting anywhere on an orbit missing 1. Indeed, [the finite check](../descent/Direct63Band.lean) gets from every positive integer below 2048 to 1 in at most 115 odd departures. If the window falls below 2048, follow that exit to 1, itself in the interval. This gives \(52+115=167\).

## Why 52 works

Minimize the significand \(y/2^k\in[1,2)\) over states reachable with \(q\le52\) odd departures. The set is finite since \(y\le2^{52}n\) from start \(n\). The proof compares integers after putting these fractions over a common denominator. Suppose the minimum is at least \(65/64\). Each odd numerator multiplier lies between 3 and \(6145/2048\) in the high window.

* If \(q<12\), go forward 41 odd departures to \(x\), taking \(a\) total steps. Then
  \[
        3^{41}y\le 2^a x\le(6145/2048)^{41}y.
  \]
  Since \(65\cdot3^{41}\ge64\cdot2^{65}\) and \((6145/2048)^{41}<2^{65}\), we get
  \(1\le2^a x/2^{k+65}<y/2^k\), contradicting minimality.
* If \(q\ge12\), go back 12 odd departures to \(x\), with \(a\) steps from there to \(y\). Then
  \[
       2^{19}x<3^{12}x\le2^a y\le(6145/2048)^{12}x\le(65/64)2^{19}x.
  \]
  Now \(1\le2^{19}x/2^{a+k}<y/2^k\), again impossible.

Removing any remaining factors of two preserves the significand and costs zero. This proves the odd entry statement. The [return theorem](../descent/Direct63Return.lean) separately handles later visits. Neither argument controls the change in the exponent across visits, which is essential for descent.
