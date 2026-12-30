# A superlogarithmic extension of the unary deadline

**Proposed elementary strengthening of [OneDeadline §2](OneDeadline.md).** Use the positive shortcut $T$, first hitting time $\tau$ of one (infinity on a miss), $\gamma=\log_2 3$ and $L(y)=\lfloor\log_2 y\rfloor$. The large-slack arithmetic conclusion in that note applies also to any unbounded nondecreasing schedule satisfying, eventually,
$$
 s(L)\le \gamma L+\frac{1}{200}\log_2 L\,\log_2\log_2 L .
$$
The improvement concerns a lower bound on how long the slow arm stays away from one. It does not prove eventual convergence of that arm.

The ingredient is a finite-clock bound for a specific sequence. For every fixed positive modulus $d$ and class $b\bmod d$, for a fraction $1-o(1)$ of $\ell\equiv b\pmod d$ in $[2^N,2^{N+1})$,
$$
 \tau(3^\ell-1)\ \ge\ \gamma\ell+\frac1{100}N\log_2 N.              \tag{1}
$$
All limiting statements below take $N\to\infty$. The proof is by elementary polynomial differencing followed by a count of parity words. It needs no asymptotic information about the Collatz basin.

## 1. Distribution on short arcs

Put
$$
 K=\lfloor(\log_2 N)/16\rfloor,\qquad H=KN,\qquad
 w=\lfloor\sqrt N\rfloor,\qquad D=2K.
$$
Take $\ell$ uniform in the progression in (1). Uniformly in integers $N\le j\le H$, $a\ge0$, every arc of length $2^{1-w}$ on the unit circle receives probability $O(2^{-w})$ from
$$
              3^{\ell+a}/2^j\pmod 1.                              \tag{2}
$$
Here is the differencing detail to control growth of the degree. Write $e(x)=\exp(2\pi i x)$. We bound each nonzero Fourier average with frequency $|h|\le2^w$ by $2^{-N^{3/4}}$ for all sufficiently large $N$.

Set $r=\lfloor j/(D+1/2)\rfloor$ and $R=r-2-v_2(d)>0$. Split the progression into classes of step $d2^R$. Within one such class write $\ell=\ell_0+d2^R t$, $0\le t<M$, with $M\ge2^{N/2}/(2d)$ since $R\le N/2$. For $C=3^{d2^R}-1$ we have $v_2(C)=r$ by factoring differences of squares. Also $(D+1)r\ge j$ for large $N$, since $j\ge N$ and $D=O(\log N)$. The Fourier phase is therefore the polynomial modulo one
$$
       P(t)=h3^{\ell_0+a}2^{-j}\sum_{v=0}^D\binom tv C^v .
$$
After $D-1$ differences with integer shifts $t_1,\ldots,t_{D-1}$, its linear coefficient is $h3^{\ell_0+a}C^D 2^{-j}\prod t_i$. The factorial in the leading coefficient cancels. The denominator before multiplying by the shifts is $Q=2^{j-Dr-v_2(h)}$, where
$$
                 N/(6K)\le\log_2 Q\le N/3.
$$
Indeed $j-Dr$ lies between $j/(2D+1)$ and $j/(2D+1)+D$ and $v_2(h)\le w$.

For an interval $I\subset[0,M)$ use $A(P,I)=M^{-1}|\sum_{t\in I} e(P(t))|$ with integer summation. Squaring and grouping by differences gives
$$
 A(P,I)^2\le 2\,\mathbb E_u A(P(\cdot+u)-P,I\cap(I-u)),
$$
with $u$ uniform on the integers $-M<u<M$. Iterating with Jensen gives, after $D-1$ differences, a bound on $A(P,I)^{2^{D-1}}$ by $2^{2^{D-1}-1}$ times the mean of the final normalized sums in absolute value. Each is bounded by $Q/M$ by summing full periods, except when $Q$ divides the product of the shifts. The exceptional probability is at most
$$
 (D-1)\big(2Q^{-1/(D-1)}+1/M\big),
$$
since some shift then has valuation at least $\lceil(\log_2 Q)/(D-1)\rceil$, including zero as infinite valuation. Hence
$$
 A(P,[0,M))\le 2\left(Q/M+
           (D-1)(2Q^{-1/(D-1)}+1/M)\right)^{1/2^{D-1}}
          \le 2^{-N^{3/4}}
$$
eventually, using $2^D\le N^{1/8}$ and $K=O(\log N)$. Averaging over the classes preserves this bound.

To pass to an arc centered at $y$, put $U=2^{w-3}$ and use
$|U^{-1}\sum_{j'=0}^{U-1}e(j'(x-y))|^2$. This function is at least $1/2$ on that arc by taking real parts. Its average at (2) is at most $U^{-1}+2^{-N^{3/4}}$ by the Fourier bound. This proves the claimed estimate.

## 2. Odd departures on the actual trajectory

Write $x_i=T^i(3^\ell-1)$ and let $q_i$ be its cumulative odd count before step $i$. Track the exact additive error
$$
       x_i=3^{\ell+q_i}2^{-i}+u_i,\qquad
       u_0=-1,\qquad u_{i+1}=(3^{e_i}u_i+e_i)/2,
$$
where $e_i=x_i\bmod2$. Call a date good if $|u_i|\le1$.

With probability $1-o(1)$, at **every** good date $N\le i\le H-w$ there are at least $w/4$ odd departures in the next $w$ steps. Indeed fewer departures require $x_i\bmod 2^w$ to belong to at most $2^{H_2(1/4)w}$ classes, by the parity bijection and binary entropy estimate. For each class $z$ and every possible $0\le a=q_i\le H$, goodness forces (2) at $j=i+w$ into the arc of radius $2^{-w}$ centered at $z/2^w$. Taking the union over all dates, counts and classes costs only
$$
       O\left(H^2 2^{-(1-H_2(1/4))w}\right)=o(1).
$$
There is no conditioning on a parity history in this use of (2).

Put $Q_*=q_H$. For $V_i=\log_2(1+|u_i|)$, an odd step increases $V_i$ by at most $\log_2(3/2)$, and an even step never increases it. An even step at a date with $|u_i|>1$ decreases it by at least $\log_2(4/3)$. As $V_0=1$ and $V_H\ge0$, at most
$$
 Q_*+\frac{1+Q_*\log_2(3/2)}{\log_2(4/3)}\le3Q_*+3
$$
dates before $H$ are not good. Sum the lower bounds of $w/4$ over the good dates above. Each odd departure is charged at most $w$ times, so
$$
        wQ_*\ge(w/4)(H-w-N-3Q_*-3).
$$
Consequently $Q_*\ge H/8$ for sufficiently large $N$. The starting size prevents a hit before $H$. If the hit is finite, the linear part up to the hit gives
$$
      \tau(3^\ell-1)\ge \log_2(3^\ell-1)+\gamma Q_*
                 \ge \gamma\ell-1+\gamma H/8.
$$
Since $\gamma/128>1/100$, this gives (1).

## 3. Consequence for the arithmetic construction

In [OneDeadline §2](OneDeadline.md) the endpoint $D=3^a z+u$ is made $2^\ell$ by choosing $\ell$ in a fixed residue modulo $2\cdot3^{a-1}$. Choose arbitrarily large such $\ell$ satisfying (1). Then the slow endpoint $2^\ell-1$ takes $\ell$ odd steps to $3^\ell-1$. Its first hitting time has the lower bound
$$
   h+(1+\gamma)\ell+\frac{1}{100}N\log_2 N .
$$
Every relevant original input has $L=\ell+O(1)$ and $N=\log_2\ell+O(1)$. This absorbs the stated $1/200$ slack with room to spare. The fast side still hits in $h+\ell$, and the argument survives every finite list of fixed binary scalings. The other steps of that note are unchanged.

## 4. More slack using two published exponential-sum estimates

One can push the same proof further by using [Kerr, Mérai and Shparlinski, *On digits of Mersenne numbers*, Lemmas 2.4 and 2.5, pp. 1905–1906][kms]. Only their two polynomial-sum lemmas are used. Their main prime-modulus application has different hypotheses. The two lemmas, a form of Ford's explicit Vinogradov mean value estimate and a double-sum bound of Korobov, put no oddness restriction on the rational denominators.

With these inputs, the margin in (1) may be replaced by
$$
               10^{-9}\,\frac{N^{3/2}}{\sqrt{\log_2 N}} .
$$
Hence the unary deadline assertion also holds if eventually
$$
 s(L)\le\gamma L+10^{-10}
             \frac{(\log_2 L)^{3/2}}{\sqrt{\log_2\log_2 L}}.
$$

Set $H=\lfloor10^{-8}N^{3/2}/\sqrt{\log_2 N}\rfloor$ and $w=\lceil100\log_2 N\rceil$. All of §2 goes through if each frequency $0<|h|\le2^w$ in §1 has Fourier average $O(2^{-w})$. The union bound there tends to zero since $H^2\le N^3$ and $100(1-H_2(1/4))>3$. We verify the Fourier estimate.

Take $R=\lfloor N/256\rfloor$, $r=R+2+v_2(d)$, $P=2^r$. Shift $\ell$ by $d2^R uv$, averaged over $1\le u,v\le P$. This changes the progression average by at most $O_d(2^{R+2r-N})$ by the endpoint count. For each fixed original $\ell$, the shifted sum is a double polynomial sum. Put $J=j-v_2(h)$, $k=\lfloor(J-1)/r\rfloor$, $C=3^{d2^R}-1$. For large $N$ uniformly in the indicated frequencies,
$$
      129\le k\le300 H/N,\qquad r\ge N/300,\qquad v_2(C)=r .
$$
Modulo $2^J$ the multiplier $(1+C)^{uv}$ is
$\sum_{i=0}^k C^i\binom{uv}{i}$. Express this as a polynomial in $uv$ with coefficients reduced modulo $2^J$, inverting the odd part of each factorial after cancelling its powers of two. The coefficient of $(uv)^i$ for $1\le i\le k$ has valuation exactly $ir-v_2(i!)$. Indeed the term of binomial degree $i$ gives this value, and every higher degree has larger valuation since $r>\log_2 k$. The other factor in the reduced Fourier numerator is odd. Thus after removing the constant phase the polynomial coefficients have reduced denominators
$$
       q_i=2^{J-ir+v_2(i!)} .
$$

Let $S$ be the unnormalized double sum, $Q=\max_i q_i$. The cited lemmas with exact rational coefficients give an integer $2k^2\le l\le4k^2$ for which
$$
 \left|\frac{S}{P^2}\right|^{2l^2}
 \le (64l^2\log(3Q))^{k/2}\,k^{3k^3}P^{k^2/1000}
        \prod_{i=1}^k\min\{1, q_i^{-1/2}+P^{-i}q_i^{1/2}\}.
$$
For $k/2\le i\le3k/4$ one has $P^{k/4}\le q_i\le P^{k/2+2}$, since $J/r\in(k,k+1]$ and $v_2(i!)/r\le k/r=o(1)$. Each such factor is at most $2P^{-k/8}$ and there are at least $k/5$ of them. The first two prefactors together are $P^{o(k^2)}$, since $\log Q\le H\log2$, $r\gg N$, and $k\log k=o(N)$. It follows that the displayed bound is at most $P^{-k^2/100}$ for large $N$, and
$$
 |S|/P^2\le P^{-1/(4000k^2)}
      \le2^{-N^3/(300\cdot4000\cdot300^2 H^2)}
      \le 2^{-2w}.
$$
The shifting error is negligible too. This supplies the estimate needed for §2. The constants in the new margin follow from $\gamma Q_*\ge\gamma H/8$ and $N=\log_2 L+O(1)$.

[kms]: https://ems.press/content/serial-article-files/39096
