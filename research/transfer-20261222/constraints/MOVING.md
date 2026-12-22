# Moving the digit band and testing nearby parity copies

**PROPOSED corollaries of [Precision](PRECISION.md) and [Low](LOW.md).** Use the same samples of N odd departures, either a prefix on an escape or an entire growing primitive cycle. Dates i below use **shortcut time**, $h_i=\log_2 x_i$, $\gamma=\log_2 3$, and $\delta=1-1/\gamma$. Fix $\epsilon>0$, a finite list of nonempty binary words and any nonnegative integer radius $R(h)=o(h)$. On cycles shifts can be cyclic and on escapes use only nonnegative dates. A parity word is read forward in shortcut time, even departures included.

## 1. A joint test with no additional exceptional fraction

Fix $0\le a<b<1$. At least $1-\delta(1-b)-o(1)$ of the N odd dates pass **all** the following tests.

* Each listed word occurs at least $h_i^{1-\epsilon}$ times wholly in the bit positions $[a h_i,b h_i]$ of $x_i$, numbered from the right as in Low.
* The $\lceil b h_i\rceil$ consecutive departure parities starting at **any** date j with $|j-i|\le R(h_i)$ do not agree with those of any rational $c/D$ with positive odd denominator D and
  $\log_2\max(D,1+|c|)\le R(h_i)$. Parity and the shortcut rule for these rationals use the residue modulo two, so the denominator remains odd.
* The words of $\lceil b h_i\rceil$ consecutive departure parities starting at the different such dates j are all distinct. This includes overlaps and any choice of the two dates after seeing the path.

Here is why the two added tests have no extra cost. Equal length-L parity words are equivalent to congruence modulo $2^L$ for inputs with odd denominators. Induct after checking parity, since the common first branch multiplies a difference by either $1/2$ or $3/2$. A match to a rational thus gives
$$
           v_2(D x_j-c)\ge L .
$$
A match between dates $j<k$ at distance $l=k-j$ gives $x_j\equiv x_k\bmod 2^L$ and $2^l x_k=3^u x_j+C$ for $0\le u\le l$ and $0\le C<2^l3^u$. Hence
$$
           v_2\bigl((2^l-3^u)x_j-C\bigr)\ge L+l .
$$
The coefficient of $x_j$ is nonzero. In either case transporting the linear test to i by the exact forward or backward shortcut formula gives
$$
     v_2(D' x_i-c')\ge L,\qquad
       1\le D',\qquad \log_2\max(D',1+|c'|)=O(1+R(h_i)).
$$
Indeed, for $j\ge i$ multiply by $2^{j-i}$ and substitute the forward formula. For $j<i$ multiply by the odd numerator slope from j to i and use the same identity solved for $x_j$.

Choose $a<\sigma<\theta'<\theta<b$ and use (1) of [Precision](PRECISION.md) at precision $\theta'$ with coefficient exponent $\sigma$. Allow all denominators of log size at most $C(1+R(h_i))+\log_2(1+h_i)$ with C large and all numerators of size at most $2^{\sigma h_i}$. This catches every added failure at high dates. Among the remaining dates a positive proportion of failures of any one digit test is impossible by [Low §3](LOW.md). That proof gives one fixed denominator and the excluded congruence at precision $\lfloor\theta h_i\rfloor$ with numerator at most $2^{\sigma h_i}$. Thus the **union** of all failures costs at most $\delta(1-\theta')+o(1)$ of the N dates. Send $\theta'$ to b.

The shortcut parity statement by itself also permits weighting even and odd starting dates differently. Let $M_0,M_1$ count even and odd dates i failing either parity test over the shortcut sample from the initial date through the N odd departures, ending just before the next odd date. Then
$$
               M_0+\frac{\gamma}{1-b}M_1\le(\gamma-1)N+o(N).
$$
In fact [Precision §§1–2](PRECISION.md) never uses oddness of marks until its final count. Mark also the even failures with subpower coefficients as above, using coefficient exponent zero and precision b. In each group from s to t, the term $t-s$ pays both its odd and even dates before t. The term $b h_t$ pays at least $b\gamma(Q_t-Q_s)/(1-b)-o(H)$ by (5) there. Moving $(\gamma-1)Q_{\rm in}$ to the left gives the displayed odd weight while retaining weight one on even dates. The bounded number of endpoints costs $o(H)$ within each segment. Sum by [Precision §3](PRECISION.md).

## 2. Every band of a chosen length, on the same date

For fixed $0<r<1$ let
$$
         J(r)=\sum_{j\ge1}(1-jr)_+ .
$$
At least $1-\delta J(r)-o(1)$ of the N odd dates have the required $h_i^{1-\epsilon}$ copies of **each** listed word inside **every** interval of bit positions of length $r h_i$ within $[0,h_i]$. The interval can be chosen after seeing the digits. On these same dates both parity tests in §1 can be required with $b=r$.

To see this choose $s<r$ close to r with $1/s$ nonintegral, and $0<\eta<\min(s,r-s)$. Use the finitely many fixed normalized bands
$$
            [js-\eta,js],\qquad 1\le j\le\lfloor1/s\rfloor .
$$
Every interval $[v,v+r]\subset[0,1]$ contains one band by taking the first grid point at least $v+\eta$. There is uniform slack to allow integer roundings by shrinking the bands slightly at both ends if necessary. Apply §1 to all bands. The first band's parity tests already give those for the longer length r. A union bound costs at most $\delta J(s)+o(1)$. Let $s\uparrow r$ using continuity.

| Band length as a fraction of the state | Lower bound on simultaneous success among odd dates, up to $o(1)$ |
| --- | --- |
| $1/2$ | $1-\delta/2$, about 81.55% |
| $1/3$ | $1-\delta$, about 63.09% |
| $1/4$ | $1-3\delta/2$, about 44.64% |
| $1/5$ | $1-2\delta$, about 26.19% |
| $1/6$ | $1-5\delta/2$, about 7.73% |

For shorter bands with $\delta J(r)\ge1$ this last guarantee becomes vacuous. The fixed-band theorem of §1 still holds for each positive width. None of these tests decides the next departure on a specified date.

## Replay boundary

Run `python3 -B check_precision.py` here. The script checks the exact affine identities, rational denominators, group telescoping, divisibility for equal normalized centers and transport of parity copies. It uses 349 positive launches. It does not verify the asymptotic estimates, the stationary or geometric arguments, or the Subspace Theorem.
