# A quantitative transfer to surviving pairs

**PROPOSED, source-qualified.** This continues the angular-column method of [PR 251, Octave §§3–5][oct]. We prove a finite bound with a power of the one-input exceptional probability. This permits moment estimates even after multiplying rare probabilities by $\sqrt n$. The proof uses only binary prefix estimates, specifically the first two bounds of [PR 250, Ties (1)][tie] and the bounded mean absolute gap of [Tail §1][tail]. It does not use a Brownian limit, renewal or a terminal marking theorem.

## 1. Statement

Let $T(2x)=x,\ T(2x+1)=3x+2$, $Q_s$ count the odd departures before date s, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Use the record
$$
                   R_s(x)=(T^s x,Q_s(x)).
$$
X is uniform on the integers in $[2^n,2^{n+1})$, and $X'$ toggles a **fixed** bit $a\ge0$ from the low end. Write $N=\lfloor n/2\rfloor$.

For any set $E$ in this octave let $E^+$ consist of the octave points y for which some $x\in E$ and integers $r,t\in[0,N]$ satisfy
$$
          T^r x=T^t y,\qquad
        |r-t|,\ |Q_r(x)-Q_t(y)|\le 10\sqrt n .
$$
Write $q=\Pr(X\in E^+)$. Then, with an implied constant depending only on a,
$$
 \boxed{\displaystyle
  \sqrt n\,\Pr\{R_N(X)\ne R_N(X'),\ X\in E\text{ or }X'\in E\}
                                  \ll_a q^{1/3}.}                 \tag{1}
$$
Take $n>a$. For a fixed nonzero additive shift in place of the toggle the same proof applies to the first arm, and to the second with octave endpoint errors $O_a(\sqrt n\,2^{-n})$ when both exceptional sets are restricted to the octave. Our application only needs the toggle.

For example let $k=\lfloor n/\mu\rfloor$ and $M(x)=\max_{0\le u\le k}|2Q_u(x)-u|/\sqrt k$. In (1) one may restrict the defining r and t of $E^+$ to be at most $\lfloor N/2\rfloor$ as seen below. To bound moments of $M$ on surviving pairs use the following slight variant. For $u\ge N$, the difference of $2Q_u-u$ between x and y is at most $40\sqrt n$ under the displayed relation, by advancing both from the common state. Thus for $M_*(x)$ given by the maximum over **$N\le u\le k$**, the enlargement of $\{M_*>L\}$ lies in $\{M_*>L-40\}$. By [Uniform (1)](../response/UNIFORM.md) and (1), for every finite $b>0$,
$$
   \sqrt n\,\mathbb E[\mathbf1_{R_N(X)\ne R_N(X')}
                 (1+M_*(X)+M_*(X'))^b]\ll_{a,b}1 .              \tag{2}
$$
Indeed use an unconditional moment of order greater than $3b+3$ and integrate the resulting bound. This additional input enters only (2).

## 2. Three arms before a tie

At a common date use affine charts $3^{g_i}\xi+c_i$ with grades $g_i$ and a shared fresh fair binary tape $\xi$. Each revealed bit advances all arms one step and adds their respective parities to their grades. A class means identical grade and intercept, hence permanent equality. A tie means only equal grades.

For three ordered grades with positive adjacent gaps $g,h$, the probability of **no grade tie** through L more steps satisfies
$$
                         P_L(g,h)\ll gh/L                       \tag{3}
$$
uniformly over the intercepts. Indeed $gh$ stopped at the first tie is a nonnegative supermartingale. Each gap has zero mean increment, and the product of the two increments is either 0 or $-1$, since both use the middle parity with opposite signs. At $m=\lfloor L/2\rfloor$, the probability of survival with both gaps above $\epsilon\sqrt L$ is at most $gh/(\epsilon^2 L)$. Otherwise the chance of further survival from a surviving prefix with a small gap is at most $C\epsilon$, by the uniform first-tie estimate in [Ties §2][tie]. Thus the bound is $gh/(\epsilon^2 L)+C\epsilon P_m$. Fix $3C\epsilon<1$ and induct on L from 1. Only the one-bit increments and a two-arm estimate entered.

## 3. Bracketing one surviving pair

Use $0\le i\le 3H$, $1\le H\le\sqrt n$, and v uniform on $[0,1)$. Put
$$
 p_i=\lfloor v+\gamma i\rfloor,\qquad
 X_i=\lfloor 2^{n+\{v+\gamma i\}}\rfloor .
$$
Start the two arms $X_i,X'_i$ at common date $p_i$ with grade i. Put $B=\lfloor N/2\rfloor$, $D=\lfloor B/2\rfloor$. At B order the two classes in column i by grade, breaking ties arbitrarily. For $j>i$ call $X_j$ a good bracket if its class at B equals the upper class of i. For $j<i$ ask for the lower class instead. Let $S_i(t)$ mean column i has two classes at common t. We claim for $d=|j-i|>0$ that
$$
      \sqrt n\,\Pr(S_i(N),\ X_j\text{ is a bad bracket})
                           \ll_a d^{-1}+d/\sqrt n .               \tag{4}
$$

Use [Octave §3][oct] through common N. Conditional on the piece fixing all activation dates, replace the low N bits of the integer part of $2^{n+v}$ by a fair tape and its fractional part by an independent uniform, with total variation error $O((H+1)2^{N-n})$ averaged over pieces. A toggle is determined after exposing $a+1$ own bits, giving finitely many initial relative charts for the pair. Each arm has marginally fair independent parities from activation, since the starting slope is odd and the toggle permutes the low word. After these $a+1$ bits all three charts have the stated common form. As in Octave, for an arm with grade G at date t the residual from $3^G 2^{n+v-t}$ starts bounded by $1+2^a$ and updates as $e\mapsto(3^\eta e+\eta)/2$ for parity $\eta$. Write W for one plus the sum of the three square roots of absolute residuals. Its expectation is bounded uniformly. After all charts have been exposed,
$$
         \mathbb E(W_{t+1}\mid\mathcal F_t)\le \chi W_t+C,
                        \qquad \chi=(1+\sqrt3)/(2\sqrt2)<1 .
$$
For any two charts in grade order with states $x,3^g x+c$, their normalized displacement $V=|c|/3^g$ satisfies $\sqrt V\le W$ by cancellation. These estimates are on the tape with the real reference interpreted using any long enough truncation.

Set $u_0=\max(p_i,p_j)+a+1$. In what follows constants may depend on a. From Ties, for $t\ge1$,
$$
       \mathbb E[\mathbf1_{S_i(u_0+t)} W_{u_0+t}]\ll t^{-1/2}.    \tag{5}
$$
Indeed keep only survival to $u_0+\lfloor t/2\rfloor$, of probability $O(t^{-1/2})$, and iterate the contraction. The expected absolute grade gap within i is bounded by Tail §1. Its second moment after l own steps is $O(\sqrt{1+l})$, since after the fixed initial prefix its square increases in mean by at most the probability of surviving each step.

It suffices to handle large d with $s=u_0+d^2\le D/2$, by the two-arm bound otherwise. Except with probability $O(e^{-c d})$ the outside arm at $u_0+d$ lies strictly on the intended side of both i arms. The mean signed separation is $\mu(j-i)+O(1)$ and all relevant own lengths are $O(d)$, so this follows from binomial tails. After imposing $S_i(N)$ this error is $O(1/(d\sqrt n))$ by restarting Ties there, since the gaps and the logarithms of $2+V$ are deterministically $O(1+d)$.

### Early ties

For a cross pair consisting of $X_j$ and either arm of i we bound a tie between $u_0+d$ and s with that pair still distinct at B and column i surviving to N. At $u=u_0+t$, $d\le t\le d^2$, we have
$$
 \Pr\{ S_i(u),\ \text{a cross tie in }[u,u+t]\}
                        \ll t^{-1/2}e^{-c d^2/t}.                 \tag{6}
$$
Here is the weighted tail detail. Before $u_0$ a fluctuation larger than $\mu d/8$ on an arm costs $O(e^{-c d})$. On the interval from $u_0$ to $u_0+2t$ use consecutive blocks with endpoints $u_0+\lfloor 2t/2^l\rfloor$, $l=0,1,\ldots$, stopping at zero offset. On the block ending at offset $\lfloor 2t/2^l\rfloor$ charge a maximal centered fluctuation of $\alpha d\,2^{-l/4}$ with $\alpha>0$ small enough that the thresholds sum to less than $\mu d/8$. Its start is no later than u. Survival to that start costs $O(2^{l/2}/\sqrt t)$, and the conditional maximal tail costs $O(\exp(-c(d^2/t)2^{l/2}))$ by the fair marginal. Sum over l. These bounds preclude a cross tie in the absence of the charged deviations, proving (6). At $t=d^2$ the same proof gives
$$
 \Pr\{ S_i(s),\ |\text{cross gap at }s|>C Ld\}
                         \ll d^{-1}e^{-c L^2},\qquad L\ge1       \tag{7}
$$
by using thresholds multiplied by L.

At the first cross tie $\tau$ from u, Ties (1) gives
$\mathbb E[1+\sqrt{V_\tau}\mid\mathcal F_u]\ll W_u$.
On $\tau\le u+t$ the cost of distinct classes at B is at most
$C(1+\sqrt{\log(2+V_\tau)})/\sqrt n$ by the same source. Cauchy–Schwarz with (5) and (6) bounds the required probability on this block by
$C t^{-1/2}\exp(-c' d^2/t)/\sqrt n$. Summing over $t=d,2d,4d,\ldots\le d^2$ costs $O(1/(d\sqrt n))$. This argument also covers a cross tie in the same early range with survival of the cross pair to N.

### Late ties and the third class

For any of the three pairs, a tie from s through D followed by distinct classes at B costs $O(1/(d\sqrt n))$ when requiring $S_i(N)$. Use (5) at s, then the two tie bounds just used. The same estimate holds for a tie from s through B followed by distinct classes at N.

Outside these errors a cross tie by D gives the required bracket. Indeed the tied pair is fused by B. If the outside arm has ended on the wrong side at B it must also have tied the other arm by B, staying distinct from it through N. This includes a grade tie at B. If there is no cross tie by D, the outside arm is still on the prescribed side at s, and the central pair cannot have tied between s and D. Apply (3) at s through D. The expected product of the adjacent gaps there, restricted to $S_i(s)$, is $O(d)$ by Cauchy–Schwarz. The central second moment is $O(d)$ as above, and each cross second moment restricted to this event is $O(d)$ by (5), (7). Thus this last alternative costs $O(d/n)$. This proves (4).

## 4. A dyadic selection

Take $1\le b\le H$. For every center $H\le i\le 2H$ ask for both extreme brackets $0,3H$. Also for every power of two $m\in[b, H]$ ask for every column j in the chain divisible by m with $m\le |i-j|\le 8m$. There are boundedly many at each scale. On $S_i(N)$ any bracket failure has probability, after multiplication by $\sqrt n$, at most
$$
                    C(b^{-1}+H/\sqrt n)                         \tag{8}
$$
by the two geometric sums in (4).

For each realized chain there are at most $8b+1$ centers surviving with all brackets good. Indeed two such centers $i<i'$ with $i'-i\ge 8b$ have the same distinct lower and upper classes by the extremes. Take a power of two m with $4m\le i'-i<8m$. A multiple of m lying at least m inside both ends must carry the upper class of i and the lower class of $i'$, a contradiction.

If any such center has an arm in E then $X_0$ or $X_{3H}$ lies in $E^+$ by the common record at B. The individual dates differ by at most $3\gamma H+1$ and the odd counts by at most $3H$. Each extreme has the log-uniform octave law, of bounded density ratio in both directions to the uniform integer law. Each center also has that log-uniform law. Nonfusion at N own steps implies $S_i(N)$ since the classes merge permanently. Sum over centers, use (8) and divide by the number of centers to bound the left side of (1) by
$$
                  C\big(q b\sqrt n/H+b^{-1}+H/\sqrt n\big).
$$
For $q>0$ use $b=\lceil q^{-1/3}\rceil$ and $H=\lfloor q^{1/3}\sqrt n\rfloor$. If $H<b$, the trivial bound $2q\sqrt n$ suffices. If $q=0$ the assertion is immediate. This proves (1).

[oct]: https://github.com/GettysburgResearch/collatz/blob/738ed839c92ed142c20a1fc18f43d1f605326298/research/inverse-circuits-20261220/OCTAVE.md
[tie]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TIES.md
[tail]: https://github.com/GettysburgResearch/collatz/blob/0975ce790877a59bfa4fed416fb190f0e9d79e0c/research/tate-20261220/adjacent/TAIL.md
