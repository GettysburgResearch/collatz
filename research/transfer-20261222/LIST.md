# A short cyclic list without a limit law

**PROPOSED.** This reconstructs the upper estimate of [#237, Entropy][E] used in [Parity](PARITY.md), with the tie calculation of [#248, Stream §4a][S] and a preliminary interval for general shifts. No limit law for the Collatz process is required.

Put $T(2v)=v,\ T(2v+1)=3v+2$, $Q_j(x)=\#\{0\le i<j:T^ix\ \text{odd}\}$, $M_j=2^{j+1}$. Write
$$
       f_{j,b}(x)=b_{Q_j(x)}(-1)^{T^j x},\qquad |b_q|=1 .
$$
This is a function on integers modulo $M_j$, antiperiodic under adding $M_j/2$. Indeed adding $2^j v$ preserves the first j departures and adds $3^{Q_j}v$ to the state. For $0<\epsilon<1$, a single list of at most $\exp(C\sqrt n/\epsilon)$ odd cyclic frequencies carries at least $1-\epsilon$ of the squared spectrum of $f_{n,b}$, simultaneously for every b. Use probability-normalized coefficients.

## 1. Counted ties on a fair tape

Expose independent low input bits. At date t, conditional on the t bits, the unexposed word has odd slope $3^{Q_t}$ in the state. Thus each individual departure sequence is fair and independent over time. For two arms driven by the same fresh bits with initial slopes $1,3^g$, include the initial g in the second count. Call equality of counts a tie and equality of both counts and states a merger. Differences at a tie are determined before reading the next bit. Statements on an infinite tape use consistent finite uniform residues.

At positive absolute count gap g let the lower state be U, the higher V, ordered by count. Then $V=3^g U+B$ for a known integer B. The next parity comparison either agrees or disagrees for both values of the unread bit. On disagreement the count gap takes a fair unit step. A hold lasting l steps requires identical parity words, equivalently $V\equiv U\bmod 2^l$ by triangularity. Its probability is at most $2^{-\max(0,l-v_2(3^g-1))}$. Factoring repeated differences of squares gives $v_2(3^g-1)\le2+v_2(g)$. Thus the mean wait for a step is at most $4+v_2(g)$.

Starting at gap d, the embedded walk until zero visits g in expectation at most $2\min(g,d)$. Use gambler's ruin to reach g, then probability $1/(2g)$ to hit zero before returning. Stop also at height $H>d$. The expected physical time until either boundary is $O(dH)$ by summing the wait bounds, and the upper exit probability is $d/H$. Taking $H\asymp\sqrt t$ yields a tail $O(d/\sqrt t)$ to the first tie.

Write $z=B/3^g$ and let u be the parity of U. Until the first tie, including the step reaching it, the new z equals $3^u z/2$ plus a number of modulus at most one. Take
$$
      \chi=(1+\sqrt3)/(2\sqrt2)<\rho<1,\qquad P=\rho^g\sqrt{|z|}.
$$
The conditional mean of the next P is at most $(\chi/\rho)P+\rho^{g-1}$. The additive terms until the tie have bounded total expectation by $\sum_{g\ge1}2g(4+v_2(g))\rho^{g-1}<\infty$. Stopping at a finite cap, then using Fatou, bounds the expected square root of the tie distance by the initial P plus an absolute constant.

From a tie of distance $D>0$ wait for the next tie after at least one date. If D is even the distance becomes $D/2$ or $3D/2$, equally likely. If odd the gap opens to one with $|z|\le D/2+1/6$. Thus the mean square root of the new distance is at most $\chi\sqrt D+C$. Make zero absorbing. The mean number of tie transitions to a fixed finite set is $O(\sqrt D)$ by unit drift outside the set. Every distance has a finite route to zero. Orient $V=U+D$ and choose U even. An even distance halves. For odd D the resulting gap is one with $B=(3D+1)/2$. Keep choosing the lower arm even while B is even, halving B. Once B is odd choose the lower arm odd. This returns to a tie with distance $(B-1)/2<D$. Every prescribed bit has conditional probability $1/2$.

On the finite set these trials have bounded length in tie transitions and a uniform positive chance of success. After a failed trial the expected cost of returning, multiplied by the failure probability, is bounded by the drift estimate iterated for that fixed length. Summing over trials gives expected $O(1+\sqrt D)$ tie transitions until merger. Each transition has conditional expected duration truncated at t of $O(\sqrt t)$ by the tail from gap one. Summing over started transitions and using the same truncation for the initial wait shows
$$
  \Pr(\text{no merger by }t)\ll (1+g+\rho^g\sqrt{|z|})/\sqrt t.       \tag{1}
$$
At an initial tie interpret z as the signed distance.

## 2. Large translations

For starts $x,x+c$, $1\le c\le2^A$, first expose $l=\lceil C_0(A+1)\rceil$ bits for a large constant $C_0$. We claim nonmerger by j costs $O(\sqrt{(1+A)/(j+1)})$. Assume $l<j/2$, as otherwise this is trivial. Each marginal count is binomial so the mean gap is $O(\sqrt l)$. If q is the lesser count then
$$
             |z|\le c\,3^q2^{-l}+I_l(x)+I_l(x+c),
  \qquad I_l(w)=T^l w-3^{Q_l(w)}2^{-l}w .
$$
Cancel the common x after dividing the higher state by $3^g$. Each $\mathbb E\sqrt{I_l}\le 1/(1-\chi)$ by conditioning on the next bit. The first term has mean square root at most $2^{A/2}\chi^l$, bounded by choice of $C_0$. Apply (1) on the remaining bits.

## 3. Encoding the frequencies

Let $p_{j,b}(h)=|\widehat f_{j,b}(h)|^2$ and use centered representatives $-M_j/2<h\le M_j/2$. By Parseval,
$$
    \sum_h p_{j,b}(h)(1-\cos(2\pi ch/M_j))
       =\tfrac12\mathbb E |f_{j,b}(x+c)-f_{j,b}(x)|^2
       \ll\sqrt{(1+A)/(j+1)}
$$
for $1\le c\le2^A$. Average in c up to $2^{s+1}$ and use the geometric sum to obtain
$$
                 \Pr(|h|/M_j\ge2^{-s})\ll\sqrt{(1+s)/(j+1)}.        \tag{2}
$$

Under projection modulo $M_j$, the law $p_{j+1,b}$ is the equal mixture of $p_{j,b}$ and the law of three times a sample of $p_{j,b^+}$, $b^+_q=b_{q+1}$. Split even and odd inputs. The odd contribution uses $f_{j,b^+}(3x+2)$ and changes sign between frequency lifts, canceling the cross term. Recursively choose the mixture branch, sample the shorter path for that branch and then draw the lift conditionally. This couples frequencies $h_0,\ldots,h_n$ with
$$
               h_{j+1}\equiv3^{e_j}h_j\bmod M_j,\qquad e_j\in\{0,1\}.
$$
Each marginal is a mixture obeying (2), $h_0=1$, and $h_n$ has the desired law.

On an interval $[i,i+l]$ call the move simple if $h_{i+l}=3^a h_i$ as integers for some $0\le a\le l$. Modulo $M_i$ this always holds. If $|h_i|/M_i<2^{-2l-2}$ and $|h_{i+l}|/M_{i+l}<2^{-l-2}$ it holds as integers. Thus the cost in probability of a nonsimple move is $O(\sqrt{l/(i+1)})$ by (2).

Partition the n steps by descending powers in the binary expansion of n. On each piece send a flag. If simple send a in $\lceil\log_2(l+1)\rceil$ bits. Otherwise bisect and recurse, sending the exponent and lift bit instead at length one. For each dyadic l the expected number of pieces visited is $O(\sqrt{n/l})$, by summing the nonsimple probabilities of aligned parents starting at multiples of $2l$ and allowing one initial piece. The expected cost summed over l is $O(\sqrt n)$ since $\sum_{a\ge0}(1+a)2^{-a/2}<\infty$. The decoding rule is independent of b. All codes of length at most $C\sqrt n/\epsilon$ give the asserted list by Markov.

[E]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/ENTROPY.md
[S]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/space/STREAM.md
