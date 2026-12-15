# When every finite prefix is the unique fastest history

**Proposed elementary theorem.** Consider the shortcut map $T(2u)=u$, $T(2u+1)=3u+2$. Take any finite trajectory $z_i=T^i z_0$, $0\le i\le N$, with $z_0$ positive odd. Suppose every two even departures are at least three dates apart. Thus the binary word starts with a one and contains neither $00$ nor $010$. On the odd clock this allows gap words on $\{1,2\}$ with no neighboring twos. The condition applies only to the reference path. Its competitors are completely unrestricted.

There are exponentially many allowed words. They include **only growing asymptotic rates** on an infinite path. Nevertheless every segment has the best possible incoming odd count, the reference state is the unique winner of the remaining logarithmic toll at its date, and at odd sites its history to every later endpoint is the unique fastest one. The obstruction comes from a small negative cycle.

## 1. All the layers in a finite tree

Fix $0\le i\le N$ and let x run over all positive integers with $T^{N-i}x=z_N$. Write $q$ for the number of odd departures from $z_i$ through date $N-1$, $q'$ for that from x in the same number of steps, and put
$$
                      k=q-q',\qquad \delta=x-3^k z_i.
$$
Define $h_N=5$. At earlier dates set
$$
 h_i=
 \begin{cases}
       10 & z_i\text{ even},\\
        7 & z_i\text{ odd and } i+1<N\text{ with }z_{i+1}\text{ even},\\
        5 & \text{otherwise}.
 \end{cases}
$$

**Claim.** Every x has $k\ge0$. For $x\ne z_i$,
$$
       \boxed{\qquad 1\le\delta\le 3^k h_i-9,\qquad
                             \delta\ne 3^k h_i-10.\qquad}            \tag{1}
$$
In particular **each layer k has a width independent of the actual size of $z_i$**. At $k=0$ the complete set is as follows.

* At every odd site and at the terminal site it is the singleton $\{z_i\}$.
* At an even departure i let j be the next even departure in the word, if one exists. The set is $\{z_i,z_i+1\}$ precisely when j exists and $N\ge j+2$. Otherwise it is $\{z_i\}$.

The origin $z_i$ uniquely minimizes $3^{q'}x$. Equivalently it uniquely maximizes
$$
             \sum_{0\le u<N-i,\ T^u x\ {\rm odd}}
                                \log(1+1/(3T^u x))
$$
over all ancestors at that date. This follows by telescoping the forward equations to $2^{N-i}z_N$ and using the strict lower bound in (1).

## 2. Proof by a negative cycle

Follow any competing path $x_s$ through dates $i,\ldots,N$. At each date s use $k_s,\delta_s$ as above for the remaining segment. At the end $k_N=\delta_N=0$. Use departure parities $e_s$ for $z_s$ and $b_s$ for $x_s$. The change-of-scale equations are
$$
      k_s=k_{s+1}+e_s-b_s,\qquad
      3^{b_s}\delta_s=2\delta_{s+1}+3^{k_{s+1}}e_s-b_s.               \tag{2}
$$
Now let
$$
    L_s=3^{k_s}(z_s+h_s)-x_s=3^{k_s}h_s-\delta_s,\qquad
    c_s=3^{e_s}h_s-e_s-2h_{s+1}.
$$
The allowed transitions give $c_s=0$ except at $5\to5$, where $c_s=4$. The negative-magnitude shortcut $S_-$ acts as $n/2$ on evens and $(3n-1)/2$ on odds. With $c_s=0$ the reference h follows the cycle $5\to7\to10\to5$ of this map. Direct substitution gives
$$
                 3^{b_s}L_s=2L_{s+1}+b_s+3^{k_{s+1}}c_s .           \tag{3}
$$

We induct backwards, with the joint conclusions $k_s\ge0$, $\delta_s\ge0$ with equality only on the reference, $L_s\ge5$, and
$$
                 L_s\in\{5,7,10\}\ \Longrightarrow\
                         x_s=z_s,\quad k_s=0.                        \tag{4}
$$
At any earlier odd date these imply a singleton at $k_s=0$. In fact $L_s\le7$ there, and the value 6 is impossible since at an even L the right side of (3) with $b_s=0$ forces $L_s\ge10$. Here $L_s\equiv b_s\bmod 2$ follows from (3) because $c_s$ is even. The same argument excludes 8. No parity condition at the terminal date is used.

Assume the conclusions at $s+1$. The only way to have $k_s<0$ would be $e_s=0,\ b_s=1,\ k_{s+1}=0$. The next competitor must then be the reference, since the next date is odd or terminal. But $z_{s+1}\equiv1\bmod3$ because the even departure at s was preceded by an odd departure, and the given path starts odd. Such a state has no odd predecessor. This proves $k_s\ge0$.

For the lower bound on $\delta_s$ use (2). If both departures are odd then $3^{k_{s+1}}e_s-b_s\ge0$, with equality only at $k_{s+1}=0$. If both are even, equality in $\delta_s\ge0$ requires equality at the next date as well. An odd reference and an even competitor give strict positivity. For an even reference and an odd competitor, $k_{s+1}\ge1$ so $\delta_{s+1}\ge1$ by induction, again giving strict positivity. The equality cases in the matching parities recover the same predecessor and $k_s=0$.

Equation (3) now gives $L_s\ge5$ since the lower bound in the odd case is $11/3$ and the result is an odd integer. If $c_s=0$ and $L_s$ lies in the three-cycle, then $L_{s+1}=S_-(L_s)$ is on this cycle too. By induction it equals $h_{s+1}$ and $k_{s+1}=0$. The map permutes the three-cycle and $h_{s+1}=S_-(h_s)$, so $L_s=h_s$, the parities match and $k_s=\delta_s=0$.

For $c_s=4$ we have $h_s=h_{s+1}=5$ and $e_s=1$. The possibility $L_s=10$ is excluded by (3). If $L_s=5$ or 7 then $b_s=1$ and $k_s=k_{s+1}$. At $k_{s+1}\ge1$, (3) would force $2L_{s+1}\le20-12<10$. At zero, $\delta_s\ge0$ requires $L_s\le5$, giving exactly the reference. This proves (4) and completes the induction. Since 6 and 8 are excluded, a nonreference state has $L_s\ge9$, $L_s\ne10$, proving (1).

At an even departure i the possible additional origin is therefore precisely $z_i+1$. Start from it. At date $i+1$ its value is $3z_{i+1}+2$. This formula persists through all intervening odd departures of the reference, up to and including the state at the next even date j. At date $j+1$ the new value is $3z_{j+1}+1$, which is even when $j+1<N$. It then halves to the common state at date $j+2$. The total odd counts agree there, since the extra odd departure at i was paid for by the even departure at $j+1$. Before this meeting these formulas give strictly larger states. This proves the exact pair rule.

## 3. Consequences for the inverse choices

In the notation of [FRONT](FRONT.md), every forward gap word w on $\{1,2\}$ avoiding 22 is the unique word of **minimum total clock**, even before comparing the intercept, at its terminal trit class. Indeed choose any positive odd endpoint in the class and the corresponding positive source. Take the reference path to be exactly that trajectory. Any competing word at this endpoint with the same number of gaps and shorter clock could be padded by initial even departures, and a tie would already have the same length. Both give level zero at the odd launch. Its singleton property forces no padding and exactly the given word by deterministic iteration. The same applies to every factor of w.

Suppose a positive odd orbit used only these words forever. In n odd steps it would grow by at least
$$
          3^n 2^{-n-\lceil n/2\rceil}
                         \ge 2^{-1/2}(9/8)^{n/2}
$$
times its initial size. Along the shortcut ray, consider its component and the dates $d(Tx)=d(x)+1$ of [FLOOR](../weights/FLOOR.md). At each nonnegative date every other origin eventually meets the reference at the same later date. Its corrected height
$$
                P(x)=x\prod_{r\ge0,\ T^r x\ {\rm odd}}
                                     (1+1/(3T^r x))
$$
is $3^k P(z_i)$ by the common future, with precisely the k of (1). The product converges since the tail is exponentially growing. Thus the reference always lies on the least corrected height, and is the unique winner of the full toll. The minimizing set is a singleton at every odd site and consists exactly of the adjacent pair at each even site. The next even departure always exists since from any positive odd s a run of odd departures has length $v_2(s+1)$.

These properties hold on **all finite words** in this language. To count gap words of length n, split by the last letter. One obtains the Fibonacci recurrence with counts 1 and 2 at lengths zero and one. Each finite word has arbitrarily large ordinary positive realizations by trit lifting or the parity dictionary. The proof does not put all prefixes on one fixed positive integer. Excluding that possibility would require an additional argument.

[separated.py](separated.py) checks the layer inequalities and the complete equality cases on finite unrestricted inverse trees.

