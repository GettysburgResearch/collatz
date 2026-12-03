# The unbounded least-disagreement excursion skips a growing band

**Proposed pointwise theorem.** In the [PR205 least-disagreement excursion](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md), let \(n=3q\), \(s=(n-1)/2\), and let \(y\) be the first odd-run entry above \(2n\) on its specified chain. The terminology “crossing” in this note refers to those entries. Odd inputs inside a run can exceed its ending entry. The assertions apply whenever a first crossing exists, including when a later tail is periodic, except where escape is explicitly required.

* If the original source \(n\) escapes, then \(y\ne 2n+1\) at every height.
* For \(2^{1152}\le s\le 2^{65536}\), every first crossing satisfies \(y-2n>2^{-31}s^{521/1000}\). In particular it exceeds \(\sqrt{s}\) for \(s\ge2^{1500}\) in this range.
* There are arbitrarily long strings of consecutive multiplicative octaves at unbounded heights in which every such first crossing satisfies \(y-2n>s^{51/100}\). This assertion uses no computed continued-fraction digits.

The starting excursion and the strip exponent are prior theorems. The new restrictions address the growing branch and exclude its first threshold at every escaping source. Higher crossings and source heights between the certified ranges remain possible.

## The exact first candidate

The initial site \(a\) is \(n\) on the direct branch and \(s\) on the recentered branch. Each launch before the crossing is a singleton exit. With \(x+1=2^m u\), \(u\) odd, a singleton exit has \(R=3^m u\equiv3\pmod4\) and next entry \(F(x)=(R-1)/2\). In particular \(R-1\) itself is the only even input after the odd run.

If the initial \(n\) has a singleton exit, the paths from \(n\) and \(2n+1\) merge with a one-clock difference:
\[
 T^{m+2}n=(3R-1)/4=T^{m+3}(2n+1).
\]
In fact the first path passes through \((R-1)/2\), an odd number, and the second runs through \(3R-1\), divisible by four. If \(T^t n=2n+1\) at any future clock, this identity gives a repeated state. Consequently an escaping direct-branch orbit can never visit this candidate, even away from its first crossing.

On the recentered branch PR205 proves \(q\equiv1\pmod{12}\). Every launching site \(x\) satisfies \(3\nmid x+1\), so its run length is recovered exactly as \(m=v_3(2y+1)\). At \(y=2n+1\) this would be \(v_3(3(4q+1))=1\). A length-one singleton exit gives \(y=(3x+1)/4<x\) for \(x>1\), contradicting a first crossing from \(x\le2n\). This argument needs only the stated minimum-source hypotheses and permits any later fate.

## The finite band

Let \(p\) be the number of odd departures and \(h\) the number of shortcuts from \(a\) through the first crossing, excluding departure from \(y\) itself. For \(s\ge2^{71}\),
\[
                         1\le p<2^{14}s^{479/1000}.                    \tag{1}
\]
Here are the transient allowances in applying the [bounded-strip count and rational certificate](../coordinator/BOUNDED_MINIMUM_INTERVAL.md). Through the completed interior runs, every odd input is in \([s,(16s+7)/3]\), with successive odd gaps one or two. Take \(k=\lceil\log_3(6s)\rceil\). After exempting the first \(k\) sites, every remaining odd site has a \(k\)-step past. That word specifies its terminal residue modulo \(3^k\), so at most one integer in the strip has that residue. The ordinary sites before a first crossing are distinct. A repeated odd state would repeat all subsequent run entries from the same successor and prevent a new first crossing. The certificate bounds the number of words by \(2^{10} 3^{479k/1000}<2^{13}s^{479/1000}\). The final launch costs at most \(\log_2(2n+1)\) odd departures since its site \(x\le2n\) has run length \(v_2(x+1)\). The additional \(k+\log_2(2n+1)+1\) fits inside the second allowance of \(2^{13}s^{479/1000}\). For example, writing \(l=\log_2 s\ge71\) this overhead is at most \(3l+10\), and \(3l+10<2^{l/4}\) there by monotonicity of the ratio. The argument includes a crossing on the first launch.

Set \(j=1\) if \(a=n\), \(j=2\) if \(a=s\), and put \(d=y-2^j a>0\). Thus \(d=y-2n\) or \(d=y-2n+2\). Since every odd departure exceeds or equals \(s\), its logarithmic correction is at most \(1/(3s\log 2)<1/(2s)\). Put \(\gamma=\log_2 3\). The exact product along the finite path, \(2^j a\ge4s\), and \(\log_2(1+u)\le u/\log 2\) now give
\[
           |p\gamma-(h+j)| < (p+d)/(2s).                              \tag{2}
\]
This is a two-sided estimate. An undershoot of the nominal multiplier can be masked by the sum of the genuine additive corrections.

For the specified finite range, (1) gives \(p<2^{32768}\). For every positive \(p\) below this bound and every integer \(b\),
\[
                    |p\gamma-b|>1/((32768+2)p).
\]
Indeed, after reducing \(b/p\), Legendre's criterion gives the stronger \(1/(2p)\) lower bound unless it is a convergent. At a convergent use the lower bound for its error from the next partial quotient. The [coordinator's integer replay](../coordinator/check_bounded_interval.py) checks every needed next quotient, finding a maximum of 24,477. Reducing the fraction can only strengthen the claimed bound. Combining this with (1) and (2) gives
\[
 d>2^{-29}s^{521/1000}-2^{14}s^{479/1000}
       >2^{-30}s^{521/1000}.
\]
The second inequality follows from \(1152\cdot42/1000>44\). Subtracting at most two gives the first-crossing bound. The square-root consequence uses \(1500\cdot21/1000>31\).

## Unbounded certified height windows

Let \(Q\) run through sufficiently large denominators of convergents of \(\gamma\). Best approximation of the second kind and the error of its preceding convergent give \(\|p\gamma\|>1/(2Q)\) for every integer \(1\le p<Q\). Take
\[
                    Q^{200/97}\le s\le Q^{25/12}.
\]
Then \(Q\le s^{485/1000}\), and (1) guarantees \(p<Q\) for all sufficiently large \(Q\), since \((25/12)(479/1000)<1\). From (2),
\[
       d>s/Q-p\ge s^{515/1000}-2^{14}s^{479/1000},
\]
which yields \(y-2n>s^{51/100}\) eventually. The upper to lower height ratio is \(Q^{25/1164}\), tending to infinity. Both endpoints and the margin depend only on convergents of the fixed real logarithm. The same estimates allow any fixed exponent below \(521/1000\) on suitably chosen windows.
