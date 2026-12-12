# A parity bit predicted from an earlier clear date

**PROPOSED written improvement of [BAND_CODE](BAND_CODE.md).**
Let $x_0,\ldots,x_{N-1}$ be distinct positive integers along a
shortcut path, $T(2x)=x$ and $T(2x+1)=3x+2$. Read binary words from
high positions to low, with position zero at the right.

Fix a nonempty binary word $W$. Suppose all $x_t\le N^B$. In
each of the following cases there are constants $C,c>0$ and
$N_0$, depending only on $W,B$, such that at every $N\ge N_0$
and every indicated integer $A$ at least $cN$ of the odd departures
contain $W$ wholly inside $[A,A+C]$.

* $0<B\le3.3954$ and $0\le A\le (B/5)\log_2 N$.
* $0<B\le3.9028$ and $0\le A\le \eta_B\log_2 N$ for some
  $\eta_B>0$.

The first case increases the exponent 3.2705 of the previous note
at the same relative positions. In the second case the permitted
fraction of the positions can be smaller. Neither establishes
positive frequency for one prescribed residue or rules out escape.

## 1. Why only certain bits can carry entropy

Use the setting and construction of [BAND_CODE §§1–2](BAND_CODE.md).
In particular consider paths along a sequence with $\log x_0=o(N)$,
$L\to\infty$, $L=o(N)$, and $A/L\to\beta<1$. Suppose there are
$o(N)$ hit dates in $[A,A+C_N]$ with $C_N\to\infty$. The construction
only requires the bound on $A/L$ for its final optimization, so
its masks still apply here. They have $o(N)$ changes and $o(N)$
marked odd dates. Write $m_t\in\{0,1\}$ for the mark and
$e_t=x_t\bmod2$. At each unmarked date,
$$
           |D x_t-2^b V_t|<2^{b-3},\qquad b=A+o(L),\qquad b\to\infty
$$
with $D$ fixed and $V_t$ integral. Write $D=2^v D_0$ with $D_0$
odd. Put $d=b-v-1$, so $d/L\to\beta$.

**Prediction.** If $m_t=0$, the $d$ parities beginning at $t$
determine $e_{t+d}$. Indeed those parities determine
$x_t\bmod 2^d$. The two possible lifts modulo $2^{d+1}$ have
$D_0$-multiples separated by half a turn. The displayed bound
places $D_0x_t/2^{d+1}$ within one eighth of an integer, so only
one lift works. Its parity word of length $d+1$ is determined.

Consider the first $L$ parities at a uniform date $I$. As in the
preceding note work with cyclic windows for entropy estimates
and transmit the $L$ low input bits on the $O(L/N)$ fraction
that wrap. The mark mask costs $o(L)$ bits of entropy. We can
also supply all the marked parity bits for $o(L)$, since the
indicator of a marked odd date has marginal $o(1)$ at each offset.

A decoder now reads the parity window left to right.

* In its first $d$ positions it needs the unmarked bits.
* For the remaining positions $j$ it needs a fresh bit only if
  $m_{I+j-d}=1$ and $m_{I+j}=0$. The prediction covers an unmarked
  earlier date, and a marked present date is already supplied.

Let $p$ be a subsequential limit of the marked fraction.
Set $\alpha=\log_3 2$, $\delta=1-\alpha$. The parity frequency
is at least $\alpha-o(1)$ by the distinct-state product as in
[BAND_CODE §3](BAND_CODE.md). Hence $0\le p\le\delta$, and
the unmarked even fraction is at most $\delta-p+o(1)$. In the
first part a bit is requested with probability $1-p+o(1)$. In
the second it is requested with probability at most $p+o(1)$.
In both parts the probability of requesting an even bit is at
most $\delta-p+o(1)$.

## 2. A closed entropy bound

For a binary request assign probabilities $z$ to even and
$1-z$ to odd, with $0<z\le1/2$. If the probability of a request
is at most $a$ and the probability of an even request is at most
$u$, its entropy cost given the request indicator is at most
$$
       G(a,u,z)=a\log_2\frac1{1-z}
                        +u\log_2\frac{1-z}{z}.
$$
This is the cross-entropy bound, with nonnegative coefficients.
It remains valid given the entire mask by conditioning and averaging.
The costs can be summed by the chain rule. With
$K=\lfloor x_I/2^L\rfloor$, the cell and decoded parities recover
$x_I$. Thus for any two choices $z,w\in(0,1/2]$,
$$
 \limsup \frac{\log_2 N-H(K)}L
 \le \beta G(1-p,\delta-p,z)
                 +(1-\beta)G(p,\delta-p,w) .                    \tag{1}
$$
The limit superior is along the selected subsequence for $p$.

For $\beta=0$ choose $w=\varphi^{-2}$ with
$\varphi=(1+\sqrt5)/2$. Since $1-w=\varphi^{-1}$, a requested
odd costs $\log_2\varphi$ and a requested even costs twice that.
Consequently (1) gives
$$
                 \delta\log_2\varphi < 1/3.9028 .
$$
For $\beta=1/5$ choose $z=0.15595$ and $w=0.461485$. The right
side is affine in $p$, and both endpoint values at $0,\delta$
are below $1/3.3954$. For every fixed $p$ the best upper bound
is nondecreasing in $\beta$, because $1-p>p$ and the sets of
allowed weights are the same in both terms. The bound for $1/5$
therefore applies for smaller $\beta$ as well.

Use $L=\lfloor B\log_2 N\rfloor+1$ as in the proof of the first
note. Failure of the first statement produces paths with widths
$j\to\infty$ and at most $N/j$ hits, $N\ge j$ and a subsequence
with $\beta\le1/5$. Failure of the second for every $\eta_B$
allows the same choice with $A\le (\log_2 N)/j$, hence
$\beta=0$. Both contradict (1) with $K=0$.

## Replay and scope

[DelayedParity.lean](DelayedParity.lean) checks the prediction from
the actual shortcut iterations under the weaker distance bound
of strictly less than one quarter turn. Run
`lean -DwarningAsError=true DelayedParity.lean` with Lean 4.36.0
and Std. [check_delay.py](check_delay.py) verifies the numerical
inequalities by rational enclosures and tests the prediction on
32,560 aligned inputs. Run `python -OB check_delay.py` beside
[check_band.py](check_band.py). The mask construction and entropy
argument are written proofs.
