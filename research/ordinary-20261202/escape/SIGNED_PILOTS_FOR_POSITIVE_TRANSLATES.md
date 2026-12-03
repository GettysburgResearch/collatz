# Whole positive-translate cylinders from negative cycles

Use the shortcut Collatz map on signed integers,
\(T(2n)=n,\ T(2n+1)=3n+2\). A positive integer is good if it reaches 1. Write \(c(z)\) for the positive integer left after removing factors of two and three. Under a positive counterexample let \(u=\min_{z\ {\rm bad}}c(z)\) and \(v=\min_{z\ {\rm bad}}c(z+1)\). Fix any positive odd \(w<\min(u,v)\) and write
\[
 W=w+1,\quad h=v_2(W),\qquad K_j(w)=2\cdot3^jw+1.
\]

**Theorem.** Fix \(j\ge3\). Suppose the signed integer \(1-2\cdot3^j\) reaches one of \(-1,-5,-17\). Then there is an effectively computable \(H_j\) such that every \(w\) as above with \(2^{H_j}\mid W\) has good \(K_j(w)\). For \(3\le j\le256\), every one of the 254 signed entrances is verified and the common value \(H=2050\) suffices. For \(j\ge256\), one can take \(H_j=\max(1,t-1)\), where \(t\) is the first entrance clock into the three marked sites. The exclusion uses positive integers on their unmodified native trajectories.

In particular, if some fixed \(j\ge3\) allows bad \(K_j(w)\) at arbitrarily large binary depths under these minima, its negative signed trajectory avoids all three marked cycles. The conclusions allow a bad \(K_j\) at a smaller depth and a first bad exponent varying with \(w\). The cases \(j=1,2\) have separate pointwise restrictions, including \(u\le (9w+1)/8\) for \(j=2\) when \(h\ge10\). [First positive exponent](FIRST_POSITIVE_TRANSLATE.md) · [Integer replay](check_signed_positive_translates.py)

## Two windings give actual equal sites

Write \(Q_t(x)\) for the number of odd departures in the first \(t\) signed shortcuts. For \(2^t\mid B\) the first \(t\) decisions from \(x+B\) agree with those from \(x\), so
\[
             T^t(x+B)=T^t x+3^{Q_t(x)} B/2^t.
\]
Suppose \(s=1-2\cdot3^j\) first reaches \(c\) after \(t\) steps and \(p\) odd departures. A signed control \(-3^k\) reaches the same \(c\) after \(r\) steps and \(q\) odd departures. Let \(L,G\) be the period and number of odd departures on the cycle of \(c\). Set \(e=v_3(W)\), or use any lower bound \(0\le e\le v_3(W)\), and define
\[
 m=\left\lfloor\frac{j+p-k-q+e}{G}\right\rfloor,\qquad
 t'=t+\max(0,-m)L,\qquad r'=r+\max(0,m)L,\qquad
 b=j+p-k-q-mG .
\]
Here \(b\ge-e\). With
\[
 \lambda=2^{1+r'-t'}3^b,\qquad D=\lambda W-1,
\]
if \(h+1\ge t'\) the two positive sites satisfy the exact ordinary equality
\[
               T^{t'}K_j(w)=T^{r'}(3^kD).
\]
Indeed \(3^bW\) has no ternary denominator and \(v_2(D+1)\ge r'\). The lifts of the two signed controls have exactly equal displacements at their common signed endpoint. The left is positive, so \(D>0\), since zero and negative integers remain nonpositive under \(T\). If \(\lambda\le1\), then \(D\le w<u\) and \(3^kD\) is good. If \(k=0\) and \(e=0\), then \(c(D+1)=c(W)\le(w+1)/2<v\) and \(D\) is good at any scale. The same argument holds with \(e>0\) when the ternary denominator is paid. The opposite winding directions allow the native path either to wait on the signed cycle or to meet an incoming lift that waited there.

For \(1\le j\le256\), the three signed basin counts are 71, 137 and 48, in the order \(-1,-5,-17\). Testing \(0\le k\le24\) gives at least one of these paid certificates for every \(3\le j\le256\). One informative case is \(j=7\). Its pilot reaches \(-17\) after 27 ticks and 12 odds. The control \(-3^5\) uses seven initial ticks, two odds, and one additional eleven-tick, seven-odd lap. This gives \(D=243W/256-1<w\) on \(h\ge26\). For \(j=2\), one lap on the left against seven right ticks instead gives \(D=9W/8-1\), \(T^{11}K_2=T^7(243D)\). If \(K_2\) is bad, \(u\le D=(9w+1)/8\). When \(3^{12}\mid W\), a right lap gives \(D=2^{19}W/3^{12}-1<w\) already at \(h\ge1\). The analogous \(j=1\) certificate with \(3^7\mid W\) has \(D=2^{11}W/3^7-1<w\), again at \(h\ge1\).

## Uniform estimate for unbounded exponents

Take the following fixed controls.

| \(c\) | \(L\) | \(G\) | \(k\) | \(r\) | \(q\) |
|---:|---:|---:|---:|---:|---:|
| −1 | 1 | 1 | 0 | 0 | 0 |
| −5 | 3 | 2 | 2 | 7 | 4 |
| −17 | 11 | 7 | 5 | 7 | 2 |

Let \(N=2\cdot3^j-1\) and let \(n_i=|T^i(-N)|\) for \(0\le i<t\). These positive integers are distinct, since the chosen marked endpoint occurs for the first time at \(t\). At an odd departure the signed magnitude changes by \((3n_i-1)/2\). Hence
\[
 F=\prod_{i<t,\ n_i\ {\rm odd}}\left(1-\frac1{3n_i}\right)^{-1}
   =\frac{3^p N}{2^t |c|}.
\]
After sorting the visited odd magnitudes, the \(i\)-th is at least \(2i-1\). The first factor is at most \(3/2\). For each \(i\ge2\), the logarithm of that factor is at most \(1/(6i-4)\le\tfrac14\log(i/(i-1))\). Thus
\[
                       F\le\tfrac32\max(1,p)^{1/4}.
\]
With \(e=0\), \(j\ge256\), the winding is nonnegative and \(t'=t\). The scale factors exactly as
\[
 \lambda=\frac{N+1}{N}\,
           \frac{2^r|c|}{3^{k+q}}\,
           F\left(\frac{2^L}{3^G}\right)^m .
\]
The control table gives \(2^r|c|/3^{k+q}\le1\), \(2^L/3^G\le15/16\) and \(m\ge(j+p-13)/7\ge33+p/7\). We have \((15/16)^{33}<1/8\) and \(\max(1,p)^{1/4}(15/16)^{p/7}\le2\). For the latter use \(e^{-p/112}\) and the positive maximum at \(p=28\) of \(p^{1/4}e^{-p/112}\). Since \((N+1)/N\le2\), these inequalities give \(\lambda<3/4\). Every such signed entrance therefore yields an ordinary source below \(w\), uniformly in its length.

## A fixed exponent near minus one at both primes

For every \(j\ge0\), suppose its signed pilot is eventually periodic, including a possibly different negative cycle. There are finite \(H_j,E_j\) such that \(2^{H_j}3^{E_j}\mid W\) implies that \(K_j(w)\) is good whenever \(w<u\). Indeed take any eventual cycle site \(c<0\) at clock \(t\) with \(p\) odd departures from the pilot. A full lap of duration \(L\) with \(G\) odd departures has \(3^G>2^L\), since the accumulated shortcut numerator is positive and \(2^Lc=3^Gc+A\) with \(A>0\). Use \(c\) itself as the incoming control and take \(m\) right laps. Its positive lift is
\[
 D=2^{1-t}3^{j+p}(2^L/3^G)^m W+c,\qquad T^{mL}D=T^tK_j(w).
\]
Choose \(m\) large enough that the coefficient of \(W\) is strictly below one. The choices \(H_j=\max(1,t-1)\), \(E_j=\max(0,mG-j-p)\) provide integrality and the required binary precision. Positivity of the left trajectory implies \(D>0\), and \(c\le-1\) gives \(D<w\). This proves the claim without classifying any negative cycles. Persistent bad examples at a fixed exponent arbitrarily deep at both primes would imply an unbounded signed orbit.

## Relation to earlier merger estimates

There is a separate exponent-frequency bound. In every interval of \(J\) exponents and for every fixed positive odd \(w\), all but \(O(J/\sqrt{\log(2+J)})\) of the \(K_j(w)\) meet the bare \(3^{j+1}w\) on native trajectories. In fact \(T K_j=3^{j+1}w+2\), and the counted fusion tail for a fixed difference two is \(O(1/\sqrt t)\) under dyadic Haar measure. The successful classes mod \(2^t\) work for every lift. The inputs \(3^{j+1}w\bmod 2^t\) have period \(2^{t-2}\) and cover one quarter of the residues for \(t\ge3\). Taking \(t=\lfloor\log_2J\rfloor\) gives the estimate by the earlier exponent-sampling argument. The same good exponents work simultaneously for all odd \(w\) in any one fixed class mod \(2^H\) if \(t\) is reduced to \(\min(H,\lfloor\log_2J\rfloor)\), with the corresponding error \(O(J/\sqrt{1+t})\). This density bound is an application of the earlier method. The pointwise signed winding above treats particular exponents by actual transfers into small positive bases. [Scalar native absorption, Paper 124](https://rstation.ai/problems/collatz/papers/124) · [Exponent sampling, PR222](https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/arithmetic/EXPONENT_SAMPLED_TRIPLING.md)
