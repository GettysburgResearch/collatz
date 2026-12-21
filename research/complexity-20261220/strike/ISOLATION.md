# Nearby integers versus nearby times

**PROPOSED.** Extend the trit function G of [Green](GREEN.md) to all positive integers by the same trit series. Let y be uniform among the odd integers in $[Y,2Y)$ conditioned on $G(y)>u$, $u\to\infty$ and $u\le Y^{1/25}$. Write $A_j=3^{Q_j(y)}/2^j$ for the linear multiplier of j shortcuts. There exist absolute constants $\beta,\delta,\epsilon>0$ such that with conditional probability $1-O(u^{-\epsilon})$, simultaneously
$$
 \begin{split}
    G(y+b)&\le u^{1-\delta}
                  &&(0<|b|\le u^\beta,\ b\in\mathbb Z),\\
     0\le G(T^j y)-A_j^2 G(y)&\le u^{-\delta} A_j^2 G(y)
                  &&(0\le j\le\beta\log u).
 \end{split}                                                     \tag{1}
$$
The first assertion says that very large values are typically separated in the ordinary ordering. The second gives a different conclusion along one forward trajectory. It controls the **entire** incoming mass at all those later points, including paths entering from other branches at any time. The exponents here are existence statements.

## 1. Transfer with a power error

For a union B of depth-n trit cylinders with $3^n\le v^{1/2}$ we use
$$
 \#\{Y\le z<2Y:G(z)>v,\ z\in B\}
       \ll\frac{Y}{v}\left(\sqrt{\sigma(B)}+Y^{-10^{-5}}\right)    \tag{2}
$$
uniformly for $v\to\infty$, $v\le Y^{1/25}$, with fixed constant factors in these cutoffs allowed. The count includes even z. For Haar P the first term follows from the proof of [Green (7)](GREEN.md), as the earlier depths cost at most $O(\sqrt v)$ and $q\log(2/q)\ll\sqrt q$. To transfer the inequality truncate at $d=\lfloor.99\log_3 Y\rfloor$. Apply the Haar upper bound at $v/2$ and count the complete trit periods for the truncated part. For the remainder use [Ordinary §2](ORDINARY.md), with $U=Y^{1.00002}$. The cutoff $.9797$ still works since $.9797+.00002<.9798$. The second exception costs at most $O(Y^{.9595+.00002}\log^2Y+Y^{.950})$. Including the first, the exception count is $O(Y^{.9596})$. The remaining tail sum is $O(Y^{.99998}\log Y)$ by the same visit argument. Markov's inequality proves (2).

For clarity, at an even endpoint the inverse gap list still gives integral positive odd predecessors. A list of d gaps corresponds to d odd departures followed by the specified halvings, stopping partway through the last halving run. For each occurrence of the given positive endpoint on the forward shortcut orbit of an odd start there is a unique such list at its count d. This is all the visit argument needs. The empty contribution is 1 at both parities. Finiteness at even z also follows by bounding G there by a power of 4 times G at its odd part via the recursion below.

## 2. Two types of separation

Set $n=\lfloor(\log u)/5\rfloor$. The [Lift](LIFT.md) theorem, with bias $3/4$, gives constants $c,\beta_0>0$ with the following properties, after reducing them if needed.

* For every $0<|b|\le u^{\beta_0}$ there is a set $B_b$ of n-trit cells such that $\sigma(B_b)+\sigma((B_b^c)+b)\ll u^{-c}$. Take the side with the smaller of the two masses in each cell, using Lift (3).
* For $j\le\beta_0\log u$ there is a decoder on n trits of the j **outermost** binary maps $f_e(t)=(3^e t+e)/2$, $e=0,1$, in the iid address. Its error under the joint coding law is $O(u^{-c})$. Indeed the first j gaps determine the first j bits of the outer tape, by writing each gap g as $g-1$ zeros and a one. Use the lookahead estimate in Lift with $n-j$ spare trits.

For an ordered outer tape w let $F_w=f_{w_1}\circ\cdots\circ f_{w_j}$ and $B_w=\{z:\text{decoder}(F_w z)\ne w\}$. This set uses at most n trits. The one probability of the iid tape is $3/4$, so every tape of length j has probability at least $4^{-j}$ and fresh tail law $\sigma$. Thus
$$
                              \sigma(B_w)\ll4^j u^{-c}.           \tag{3}
$$

Choose $d_1>0$ small compared to $c,10^{-5}$, and $\beta>0$ still smaller compared to $d_1,\beta_0$. Put $v=u^{1-d_1}$. Every interval scale X between $Y u^{-2\beta}$ and $Y u^{2\beta}$ satisfies $v\ll X^{1/25}$, $3^n\le v^{1/2}$ for all large u. On each of those scales, for any of the above bad sets of mass $O(u^{-c})$ or $O(4^j u^{-c})$, (2) gives
$$
   O\big((Y/u) u^{2\beta+d_1}(u^{\beta\log 2-c/2}
                                     +u^{-(25-2\beta)10^{-5}})\big). \tag{4}
$$
In particular one may take $d_1<\min(c/20,10^{-5})$ and $\beta<\min(d_1/100,\beta_0)$, so that even multiplying this bound by $u^{4\beta}$ costs $O((Y/u)u^{-\epsilon})$ for some $\epsilon>0$. If both y and $y+b$ are high at level v, either y belongs to $B_b$ or $y+b$ belongs to $(B_b^c)+b$. Sum (4) over these shifts. Divide by the count in [Ordinary (1)](ORDINARY.md) to get the first assertion.

## 3. Temporal transport

Regrouping the inverse gaps gives, exactly on the positive integers,
$$
  G(z)=\tfrac34+\tfrac14 G(2z)
             +\tfrac94\,\mathbf1_{\{z\equiv2\bmod3\}}
                              G((2z-1)/3).
$$
Here an absent term is omitted. Iterating j times gives a remainder bounded by $O((5/2)^j)$ from the constants and at most $2^j$ terms $A_w^2G(x)$, where $F_w x=z$ and $A_w=3^{|w|_1}/2^j$. Every legal x is positive and follows the corresponding reversed tape to z. For $z=T^j y$ one of the terms is $A_j^2G(y)$.

If another term has $G(x)>v$, then at least one of y and x fails to decode its own tape at z, so belongs to its corresponding bad set in (3). For a fixed ordered pair of distinct tapes the map from y to x is injective and $x=3^{Q_j(y)-|w|_1}y+O(3^{2j})$ by the affine formula. Thus x lies in a bounded number of dyadic intervals of scales covered by (4), for all large u. Summing over all pairs and j costs at most $O(u^{4\beta})$. This excludes such a term with the stated conditional probability. The remaining competing sum is at most $O((5/2)^j)(1+v)$ by summing coefficients, while $A_j^2G(y)\ge4^{-j}u$. Their ratio is $O(10^ju^{-d_1})\le u^{-d_1/2}$ eventually. This proves (1) with $\delta=d_1/2$.

Combined with [Clock](CLOCK.md), the normalized forward log-weight process on this time range differs uniformly by $o_{\Pr}(1)$ from twice the log multiplier driven by a fair tape after its first prescribed one, under a suitable coupling. This does not make the fair tape a model of a specified exceptional orbit.
