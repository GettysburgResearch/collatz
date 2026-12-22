# An affine first-passage test covering cycles as well as escape

**PROPOSED.** The score in [Escape](ESCAPE.md) detects one start of each escaping component. It necessarily loses on all cycles. Here is a different test which detects the ordinary minimum of *every* component. It gives a uniform summable bound on false detections of a smaller start, even over unlimited clocks.

The two readings use exactly the same parity word. One keeps the real displacement, including the additive correction. The other asks whether all the inverse divisions by three are allowed. These readings need not belong to the same ordinary integer.

## 1. Test

Use $T(2a)=a,\ T(2a+1)=3a+2$. For a fixed $m\ge32$ mark the positive orbit $y_i=T^i m$ until just before the first repeated state, or forever if none repeats. For a uniform ternary integer $U$ and $J\ge1$, the marked pair at date $t$ is
$$
      \left(y_t,\ y_t+3^{Q_t(m)+J}2^{-t}U\right),
$$
where $Q_t$ counts odd departures. Use the same $U$ at every date. Try all finite walks backwards from any marked pair, acting identically on both coordinates by
$$
                 x\mapsto2x,\qquad x\mapsto(2x-1)/3 .
$$
The second operation is allowed only when it gives a ternary integer on the second coordinate. Stop a walk if the real coordinate drops strictly below $m$ (a **hit**) or, after at least one step, returns to any of $y_0,\ldots,y_t$ (discard). Check for a hit first, including at the starting mark. Denote the probability of any hit by $P_J(m)$.

Let $p=\log_3 2$ and $H=h_2(p)=0.9499555\ldots$. The following dichotomy holds.

* If some smaller positive start merges with $m$, then $P_J(m)=1$ for all sufficiently large $J$. A fixed finite pair of clocks suffices, for every $U$.
* If $m$ is the smallest positive start in its component, then
$$
       \boxed{\displaystyle
          \sum_{J\ge1}P_J(m)
                  \ \ll\ \frac{m^H}{(1+\log m)^{3/2}}.}              \tag{1}
$$
  In particular almost surely every sufficiently large $J$ prevents hits at **every** pair of clocks.

As a consequence ordinary Collatz convergence is equivalent to $P_J(m)$ having positive limsup for each $m\ge32$. Indeed the component of 1 contains all smaller positive integers through 31, checked by iterating each one to 1 (at most 70 shortcut steps). Any other component has a minimum in the range of the test.

One can also impose the finite clocks $t\le J$ and at most $2J$ inverse steps. These probabilities are finite rational numbers computed by enumerating $U\bmod3^{2J}$. The same dichotomy and equivalence hold. This does not provide an efficient decision method for the conjecture. The test follows the marked orbit and does not prove the lower bound on hit probabilities one would need.

## 2. Charges to actual integers

Suppose first there is a smaller merging start. Take the earliest marked date reached by any such start and then a shortest such incoming walk. It satisfies the stopping rules, by the two minimalities. At the true endpoint all its divisions are integral, so displacing by a multiple of $3^{Q_t+J}$ preserves legality for all sufficiently large $J$.

Now assume $m$ is smallest. Until the $(Q_t+J)$-th inverse division by three inclusive, every allowed walk agrees in its real coordinate with a true inverse integer orbit. This follows by applying the two affine inverses to the displacement. Each division so far is exact on the real integer because it is exact on the ternary coordinate with which it agrees modulo three. Such inverse integer orbits have positive states and cannot visit a smaller start. Thus a hitting walk reaches a positive integer $a\ge m$ at that cut, after some $l$ steps, with ternary coordinate
$$
                          a+2^{l-t}U .
$$
The point is uniform for this fixed choice of $a,l,t$. Bound the probability of *some* continuation from the point without conditioning on the earlier walk.

Every real state up to the hit is at least $m/2$ because the last inverse move drops from at least $m$ to at least $(2m-1)/3$. Hence every forward odd multiplier on this part is at most $C/2$ with $C=3+2/m$. The entire continuation has $C^s/2^d>a/m$ for its length $d$ and odd count $s$. Stop the reversed continuation at the first crossing of this bound. These stopping words are prefix-free. Their ternary costs obey
$$
         3^{-s}<(m/a)^\sigma
                    (2^{-\sigma})^{d-s}
                    \left(\frac{C^\sigma}{3\cdot2^\sigma}\right)^s,
                  \qquad \sigma=3/2 .
$$
The two base weights add to at most one for $m\ge32$. Thus the union costs at most $(m/a)^\sigma$ by summing on the binary tree.

For each fixed $a$, **at most two** triples $(t,l,J)$ can occur at a cut that admits a later hit. Indeed $T^l a=y_t$, and the forward orbit of $a$ avoids $y_0,\ldots,y_t$ up to this endpoint by the discard rule. Let $y_k$ be the first marked point ever reached from $a$, allowing $a$ itself. Then either $k=t$, or $k>t$ and the orbit must wrap around a cycle to reach $y_t$. In the latter case $t$ must be the entry date of the cycle, since otherwise the entry state would have been encountered earlier. For either possible $t$ the first arrival length $l$ is fixed, and $J=Q_l(a)-Q_t(m)$ is fixed. The inverse word to the cut is also fixed. This proves
$$
             \sum_J P_J(m)
              \ \le\ 2\sum_{a\ {\rm in\ component\ of}\ m}
                                (m/a)^{3/2}.                        \tag{2}
$$

## 3. A bound using only the height floor of the component

We prove that for fixed $c>0$, $\sigma>-\log_2(1-p)=1.438\ldots$ and large $m$,
$$
   \sum_{\substack{a\ge1:\\ \forall i\ge0,\ T^i a\ge c m}}
                   (m/a)^\sigma
              \ \ll_{c,\sigma}\ \frac{m^H}{(1+\log m)^{3/2}}.       \tag{3}
$$
Here $\forall i$ can even stop at $\lfloor\log_2 a\rfloor$. This proves (1) by (2). The bound in [Escape §3](ESCAPE.md) likewise gives this same order of upper bound for $\sum_J E_J(m)$ there, since all states in the component of the distinguished start satisfy $a\gg D(a)\ge D(m)\ge m$.

Write $2^h\le a<2^{h+1}$ and $u=h-\log_2(cm)\ge-1$. Through $h$ steps all additive factors in the product for $T^i a$ together cost at most $\exp(h/(3cm))$. Thus the first $h$ parities satisfy
$$
          Q_i-pi\ge-b,\qquad b=p(u+1)+h/(3cm\log 3),
                 \qquad 0\le i\le h .
$$
Here $\log$ in the correction is natural. The parity bijection and the following elementary count give at most
$$
        O\left(2^{Hh}(1+b)2^{\theta b}(1+h)^{-3/2}\right)
               \qquad \theta=\log_2(p/(1-p))
$$
starts. Multiplying by $(m/2^h)^\sigma$ and summing gives (3) because $H+\theta p=-\log_2(1-p)<\sigma$. The term $2^{O(h/m)}$ from the correction is absorbed by the geometric decay for large $m$.

For completeness, count the words under independent Bernoulli($p$) letters. For the centered walk $S_i=Q_i-pi$ the probability of staying above $-b$ through $h$ is $O((1+b)/\sqrt h)$. Stop at exit from $[-b,\sqrt h]$ or by time $h$. The stopped walk has mean zero and lies in $[-b-1,\sqrt h+1]$. Thus upper exit has probability at most $(b+1)/\sqrt h$ and the second moment at stopping is at most $(b+1)(\sqrt h+1)$. This moment equals $p(1-p)$ times the expected stopped duration, bounding the probability of no exit by the same order. The argument works also for $-S$.

For a fixed endpoint $S_h=e\ge-b$, apply this estimate to the first third and the reversed, sign-changed last third with allowances $b$ and $b+e$ respectively. On the middle third the needed count costs $O(1/\sqrt h)$ by the maximum binomial mass. Independence therefore bounds the probability with that endpoint by $O((1+b)(1+b+e)(1+h)^{-3/2})$. The reciprocal mass per word is $2^{Hh-\theta e}$. Sum over the unit-spaced endpoints to obtain the count used above.
