# How many odd moduli can retain information?

**Proposed.** Use [Sharp](SHARP.md)'s $T,Q_n,\gamma,\mu$. Call an odd modulus $M$ bad at tolerance $\tau>0$ if on **some** translated interval of $M2^n$ consecutive positive integers, the law of $(Q_n,T^n)$ in **some** class differs by TV at least $\tau$ from the unrestricted law on that interval.

For $0<d<\mu$ and $N=2^{dn}$, the bad fraction among odd integers of $[N,2N]$ is $O_{d,\tau}(2^{-c n})$ for some $c>0$. More precisely, fix any small $\eta>0$. In any subfamily with pairwise gcds at most $2^{\xi n}$ for sufficiently small fixed $\xi>0$ depending on $d,\tau,\eta$, the **number** of bad members is
$$
                   O_{d,\tau,\eta}(1+2^{(2d-\mu+\eta)n}).          \tag{1}
$$
In particular if $d<\mu/2$ only a bounded number of primes in this band can be bad at a given tolerance. The argument does not show that the number is zero. For $d>\mu/2$ [Unrestricted §6](UNRESTRICTED.md) constructs exponentially many bad examples without any pairwise gcd restriction.

## 1. A finite family of count tests

Use [Sharp §§4–5](SHARP.md) with $M$ in place of $3^a$. Choose $L=\lfloor c_0 n\rfloor$ with $c_0>0$ sufficiently small, $t=n-L$. For a retained count bin $I$ of lower endpoint $q$, put $P=3^q M$. Then $P/2^t\le 2^{(d-\mu+\eta/4)n}$ for large $n$ by decreasing $c_0$. We may decrease $\eta$ to have $\eta<\mu-d$. Ignore $|m|>P2^{\eta n/4}$ in Sharp (9), at $o(1)$ cost by smooth decay. All remaining $m$ map injectively to $k\bmod 2^t$ with $Mk\equiv m\bmod 2^t$. Only $M\nmid m$ matter. Thus
$$
          \left\|k/2^t-a/J\right\|_{\mathbb R/\mathbb Z}\le
                       \Delta=2^{(-\mu+\eta/2)n},\quad
          J\mid M,\quad J>1,\quad \gcd(a,J)=1                     \tag{2}
$$
for some reduced nonintegral fraction. Indeed one may take the fraction $(Mk-m)/(M2^t)$.

Choose the clipping and bin parameters of Sharp so that the error from §5 of that note and the count tails together costs less than $\tau/2$ in comparing two classes. These choices give finitely many bins, their number independent of $n,M$ and the translation. By Parseval and the triangle inequality in §4 of that note, badness requires
$$
              \sum_I\sum_{k\text{ satisfying (2)}}|\widehat f_I(k)|^2
                            \ge c_1>0,\qquad f_I=\mathbf1_{Q_t\in I}.      \tag{3}
$$
In particular the functions used are common to all moduli. The sum over bins of their full squared norms is at most one.

We can require $J>2^{\xi n}$ in (3) at a cost of halving $c_1$. Smaller denominators force $\|k/2^t\|\ge 2^{-\xi n}/2$ if $\xi$ is small. The limiting upper mass in this high band tends to zero as $\xi\downarrow0$ by Sharp (4) and the count-bin trigonometric approximation of Sharp §3. More explicitly, approximate the finitely many standardized bin indicators to a fixed small $L^2$ error by finitely many exponential terms. The norm of each exponential on this band is $O(\xi^{1/4})$ using $l=\lceil\xi n\rceil$ in (4). Now choose $\xi$ after those approximations. This part and the rest of the present proof require only [Pair (P)](../logspace_audit/PAIR.md) as a Collatz input.

## 2. Counting rational approximants

At each fixed $k$ all distinct reduced fractions in (2) with $J\le 2N$ are spaced on the circle by at least $1/(4N^2)$. At most $O(1+\Delta N^2)$ can occur. Under the pairwise gcd condition each can serve at most one modulus since $J>2^{\xi n}$. Sum (3), using the full squared-norm bound, to prove (1).

For unrestricted moduli group the denominators in dyadic intervals $[Q,2Q)$. At most $O(1+\Delta Q^2)$ fractions occur and each can serve $O(N/Q)$ moduli. Summing this geometric estimate over the intervals from $2^{\xi n}$ to $2N$ bounds the fraction of moduli at a fixed $k$ by
$$
                         O(2^{-\xi n}+\Delta N).
$$
Again sum (3) and use the norm bound. This gives the claimed exponentially small fraction. The exponent may depend on the tolerance. In particular no exponential rate of TV decay for any fixed sequence of good moduli follows.

