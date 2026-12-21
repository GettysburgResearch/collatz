# The harmonic law on Catalan words

**PROPOSED, SOURCE-QUALIFIED.** This uses [Meander (1)–(4)](MEANDER.md), [Grid](GRID.md), the incoming weight and terminal results of [Flux](../records/FLUX.md), and the signed version of [Reflection](../records/REFLECTION.md). The main external step is [PR 248, Erase §1][erase]. As in Flux use [Renewal (2)][renew] to identify natural densities. No assumption on individual convergence or escape speed enters.

## 1. A constant-height experiment

Take a binary word with t letters and write $b_i$ for twice the number of ones through i minus i. Keep just the words hitting h for the first time at t. Assume $1\le h\le C\sqrt t$ with $t-h$ even. If the ones have zero-based positions $i_1,\ldots,i_{(t+h)/2}$ define
$$
          x(w)=\left[-\sum_{j\ge1}2^{i_j}3^{-j}\right]_{2^t},
$$
summing over those positions with modular inverses and least nonnegative representatives. Write $x_+=x$ and $x_-=2^t-x$. Neither can vanish. By the parity bijection they are the ordinary positive launches below $2^t$ with exactly this departure tape, respectively for the shortcuts $T_\pm(v)=(3v\pm1)/2$ on odd v and $v/2$ on even v.

Let $p$ be the density reaching 1 for the plus rule, $\mu=1-\frac12\log_2 3$, $c=\mu\log 2$, $d_+=1-p,\ d_-=1$. Set
$$
    P_t(h)=2^{-t}\binom t{(t+h)/2},\qquad
    G(u)=2\Phi(u)-1
$$
with $\Phi$ the standard normal distribution function. Then for either sign
$$
 \boxed{\displaystyle
   \sum_w\frac1{x_\pm(w)}=
       (1-\mu)(\log 2)\,hP_t(h)
        +2c\,d_\pm G(h/\sqrt t)+o_C(h/\sqrt t).}                 \tag{1}
$$
In particular at $t=2n+1,\ h=1$ remove the final 1 to obtain exactly the Catalan words, with 0 as opening parenthesis. With $A_n$ their number, define $H_t=\sum_{1\le a<2^t}1/a$. We obtain
$$
   \boxed{\displaystyle
   \frac{2^t}{A_n H_t}\sum_w\frac1{x(w)}
         \longrightarrow 1+\mu-2\mu p,\qquad
   \frac{2^t}{A_n H_t}\sum_w\frac1{2^t-x(w)}
         \longrightarrow 1+\mu .}                               \tag{2}
$$
The first ratio tends to $1-\mu=\log_2(3)/2$ if and only if every positive integer reaches 1. Every failed orbit has strictly positive density in its component by Flux §5. Here $A_n/2^t=P_t(1)/t$ by reflection and $H_t\sim t\log 2$.

More precisely, give each word mass $2^t/(A_n H_t x_\pm(w))$ at $\log_2 x_\pm(w)/t$. These measures converge weakly on $[0,1]$ to
$$
                  1_{[\mu,1]}(v)\,dv+2\mu d_\pm\,\delta_\mu .     \tag{3}
$$
Thus both sides have exactly the same continuous part. For the positive representatives the only possible excess is a single atom. The signed difference is sensitive to its size.

## 2. The large launches

Use the strict records with score $11i-20Q_i$ from Grid. Let J be the time of the last such record above the cutoff and y its state. Starts in the fixed cutoff can be ignored for large t, since the positive rule then alternates. There is no cutoff state for the minus rule.

On every full octave $[2^a,2^{a+1})$ with $a\ge \mu t+t^{.6}$, Meander (1) and partial summation give harmonic mass
$$
                 (\log 2+o(1))\,hP_t(h)/t                       \tag{4}
$$
uniformly. For partial subintervals whose length is below $2^{\mu t+t^{.6}/2}$ use the trivial bound. Their relative length in this octave is exponentially small. Thus summing all these octaves below $2^t$ gives the first term of (1). Restricting to any fixed subinterval of the scaled log sizes gives the same density on the corresponding portion of $[\mu,1]$.

For $J\ge t$ the entire path through t has bounded multiplicative correction, uniformly by Flux (5)–(6), also for the minus rule. The positive state at time t therefore forces
$$
                    \log_2 x_\pm\ge \mu t-\gamma h/2-O(1),
                         \qquad \gamma=\log_2 3.
$$
There are $O_C(t^{.6})$ intervening octaves between that lower bound and (4). Their total for $J\ge t$ is $O_C(t^{.6}h K^2 t^{-3/2})=o(h/\sqrt t)$ by Meander (4), since $K=\lceil t^{.08}\rceil$. It remains to evaluate the contribution with $J<t$ and check that it does not overlap appreciably with (4).

## 3. The small launches

As in [Ballot §2](../records/BALLOT.md), for each terminal y put $M(y)=\sup_i b_i(y)$ and $s_k(y)$ equal to the first date at level k. All positive levels $k\le M(y)$ are attained with
$$
                         k\le s_k(y)\le 10k+2.
$$
This holds for both signs, with $M=\infty$ on all minus terminals and on precisely the failed plus terminals. For $J<t$, every contributing launch has exactly one pair $y,k$ with
$$
                  J=t-s_k,\qquad b_J=h-k .
$$
Conversely the incoming paths at time J counted by Meander (2) with distances h and k all work if $x_\pm<2^t$. The surviving prefix avoids h, and the terminal suffix reaches the remaining k for the first time. The weight at this pair is $L^y_J(h,k)/y$ before the size restriction. The grading parity is automatic because $s_k\equiv k\bmod 2$.

If $J<t/2$, then $k\ge (t/2-2)/10$. This requires a linear deviation in the prefix. For the actual launches below $2^t$, sum [Concentration (1)](../records/CONCENTRATION.md) over the octaves to obtain an exponentially small bound. For $J\ge t/2$, (3) of Meander gives
$$
               L^y_J(h,k)/y\ll_{C,B}
                         \frac{h}{ty}(1+k/\sqrt t)^{-B}.
$$
Hence the tails $k<\epsilon\sqrt t$ and $k>A\sqrt t$ together cost at most $O_C(\epsilon+A^{-1})h/(y\sqrt t)$ for each y. This is summable over y by Flux (3). For fixed y and $\epsilon\sqrt t\le k\le A\sqrt t$, $J=t-O_A(\sqrt t)$. Also
$$
               \log_2 x_\pm=\mu J-\gamma(h-k)/2+\log_2 y+O(1)
                            =\mu t+O_{C,A,y}(\sqrt t).
$$
Thus the size condition is automatic here, and there is no appreciable overlap with (4). The scaled log sizes converge to $\mu$. For a fixed successful plus terminal there are no such levels eventually, since M is finite.

On the retained levels for a terminal with $M=\infty$, Meander (2) gives the mass
$$
        H(y)\big[p_J(k-h)-p_J(k+h)\big]+o_{C,A,\epsilon}(h/(ty))
$$
at each k, in the displacement notation of that note. By Meander (7) the difference can be replaced by
$$
          \sqrt{\frac2{\pi t}}\left(
            e^{-(k-h)^2/(2t)}-e^{-(k+h)^2/(2t)}\right)
$$
with error $o(h/t)$ uniformly there. In particular, when the parity of J differs from that of t we still use the displayed Gaussian, with no thinning of the k sum. The Riemann sum over all positive integer k gives $2G(h/\sqrt t)+o(h/\sqrt t)$. For uniformity divide the difference of the two exponentials by $h/\sqrt t$ and extend continuously to zero in this parameter. The functions have integrable Gaussian tails times a linear polynomial uniformly on the bounded parameter range. Truncate first to $[\epsilon,A]$ and then take the limits.

Finally $\sum_{M=\infty}H(y)=c d_\pm$ by Flux (2) and Reflection §1. The summable bounds above permit this passage even when there are infinitely many failed components. This proves (1) and the atomic part of (3). The formula supplies no upper bound smaller than $2\mu$ on the possible excess just from counting Catalan words. The endpoint at $p=1$ is open.

[erase]: https://github.com/GettysburgResearch/collatz/blob/115c956643a5cb21435eee5f069cd200be97cdb9/research/complexity-20261220/strike/ERASE.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
