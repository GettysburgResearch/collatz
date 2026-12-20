# Four corners in a single terminal parity table

**PROPOSED.** This gives a second ordinary one-bit experiment, using a single output date of order $n/\mu+o(n)$ and no random high word. Its first version is elementary and valid for every fixed positive input. A population version uses [Renewal](RENEWAL.md) and [Single](SINGLE.md). A different variant in §4 uses just two aligned launches as in [Window](WINDOW.md), now with a polylogarithmic high word. None of these proves the required vanishing bound.

Take $T(2r)=r$, $T(2r+1)=3r+2$, $b_t(x)=T^t x\bmod2$ and $Q_t(x)=\sum_{u<t}b_u(x)$. For $K\ge t\ge1$, let
$$
 H_t(x)=b_K(2^{K-t}x)\ \oplus\
                     b_K(2^{K-t}x+2^{K-1}).
$$
If $0<x<2^{t-1}$ this is an **ordinary toggle** of bit $K-1$ at the displayed input. A common leading bit in position $K+1$ may be added to give both launches length $K+2$. Let $x^i$ flip bit $i$ of $x$, both values positive and below $2^{t-1}$. Put
$$
                  R_t(x,i)=H_t(x)\oplus H_t(x^i).
$$
This is exactly the XOR of the terminal bits at the four corners formed by toggling positions $K-1$ and $K-t+i$ in the input. A time sequence of such probes for different $t$ uses the **same** terminal table at date $K$, moving the low word inside its zero padding.

## 1. Identity

The key two relations are
$$
        H_t(x)=Q_t(x)\bmod2,\qquad
        H_t(x)\oplus H_{t+2}(x)=b_t(x)\oplus b_{t+1}(x) .          \tag{1}
$$
Use $t+2\le K$ for the second. Strip the $K-t$ initial halvings. Until date $t-1$ on the resulting launch the shift by $2^{t-1}$ leaves all departures unchanged, then adds $3^{Q_{t-1}(x)}$ to the state $y=T^{t-1}x$. Since $b_1(y)=\lfloor y/2\rfloor\bmod2$ and $3^q\equiv1+2(q\bmod2)\bmod4$, the resulting bit change is $(y+q)\bmod2$ with $q=Q_{t-1}(x)$. This proves (1). Thus the terminal comparison also has a direct reading in the ordinary parity word. There is no need to simulate the padded launches to calculate it.

More generally write $\partial_i F(x)=F(x)\oplus F(x^i)$ and $x_i$ for the digit in position $i$. On a full binary period, allowing $T(0)=0$, the same calculation gives
$$
        \partial_{t-1} b_t(x)=(Q_t(x)\bmod2)\oplus x_{t-1},
    \qquad
        \partial_i\partial_{t-1} b_t(x)
                      =\partial_i(Q_t\bmod2)(x)\quad (i<t-1).
$$
Indeed when the toggled digit was one the shift after $t-1$ steps is the negative of the odd displacement, adding one to the bit-change formula modulo two. The second derivative removes the digit correction.

For an even length $2N$ and a starting date $j$ large enough for the bit conditions, set $K=j+2N$ and
$$
       E(x,i;j,N)=\frac1N\sum_{v=0}^{N-1}
          1_{\{R_{j+2v}(x,i)\ne R_{j+2v+2}(x,i)\}} .               \tag{2}
$$
If both low starts have entered $1\leftrightarrow2$ by $j$, $E=0$, regardless of their relative phase. If exactly one has entered and the other, say $y$, avoids 1 and 2 forever, then
$$
             E(x,i;j,N)\ \ge\
                     \frac{Q_K(y)-Q_j(y)-N}{N}.                   \tag{3}
$$
Indeed on the successful side every pair is mixed, so by (1) the probes change precisely at pairs with equal departures on the other side. The number of such pairs is at least the surplus of ones over $N$. No claim is needed for a pair of failures.

## 2. A criterion with an arbitrary fixed low edge

Fix $c>7$. For $j\to\infty$ take $N=\lfloor(c-1)j/2\rfloor$. Then
$$
  \boxed{\begin{aligned}
   &\text{Every positive integer reaches 1}\\
   &\quad\Longleftrightarrow\
     \text{for each integer }a\ge1,\quad
     \liminf_j E(2a,0;j,N)<\frac{c-7}{7(c-1)} .
  \end{aligned}}                                                   \tag{4}
$$
If every start succeeds, $E$ eventually vanishes for each fixed edge. Otherwise the least failure is odd, say $2a+1=y$, and $2a$ succeeds. Since $y$ avoids 1 and 2, each odd departure has multiplier at most $5/3$. Hence
$$
          1\le T^K y\le y(10/3)^{Q_K(y)}2^{-K},\qquad
                  Q_K(y)\ge 4K/7-O_y(1)
$$
by $(10/3)^4<2^7$. Use $Q_j(y)\le j$ in (3) to get the reverse implication. This proof uses no angular estimates, renewal law, uniform-tape assumption or assertion about the growth rate of a fixed escaping orbit. It still requires a bound for **every** fixed edge for the forward goal.

## 3. A population test and a constraint on compression

Take $X$ uniform on $[2^n,2^{n+1})$ in the integers and $i$ uniform in a fixed nonempty proportional band of free bits as in Single. Let $t_*=\lfloor n/\mu\rfloor$, $\mu=1-\tfrac12\log_2 3$. Choose an even integer $m=m_n$ with $\sqrt n=o(m)$ and $m=o(n)$, for instance $2\lfloor n^{2/3}/2\rfloor$. Use
$$
              j=t_*+m,\qquad K=t_*+c m,\qquad N=(c-1)m/2
$$
for any integer $c>7$. More generally take $m$ and $c$ increasing with $(c-1)m$ even and $cm=o(n)$. Let $D$ be the limiting disagreement in [Single (1)](SINGLE.md) for the test of reaching 1 in the chosen band. For fixed $c$,
$$
              \liminf_n \mathbb E E(X,i;j,N)
                              \ge \frac{c-7}{7(c-1)}D.            \tag{5}
$$
For $c\to\infty$ replace the coefficient by $1/7$. If every positive input succeeds the left side is zero. On the middle third one has $D=0.9275116040809\ldots\,p(1-p)$, where $p$ is the success density.

To check (5), outside arbitrarily small exceptional probability, on either marginal all successes have reached 1 by $j$, and some $y_0$ in a fixed finite set is visited at date $S=t_*+O_{\Pr}(\sqrt n)$ by [Renewal §3.1](RENEWAL.md). For the latter use the finite terminal set and clock of Renewal §3, with the error tolerance chosen before fixing the set. On failure from $y$, the same growth inequality from $y_0$ gives
$$
           Q_K(y)-Q_S(y)\ge4(K-S)/7-O_{y_0}(1).
$$
For $S\le j$ subtract at most $j-S$ to bound the increment after $j$. Therefore on mixed edges, except at arbitrarily small cost, (3) gives the coefficient of (5) up to $o(1)$. The probability of a mixed edge tends to $D$ since toggling preserves the uniform distribution. At $c\to\infty$ the same division by $N$ applies. Success of all inputs makes both sides of the edge successful by $j$ with probability tending to one. Positivity of $D$ under any failure uses Renewal §7 in addition to Single.

One consequence concerns very simple descriptions of the response sequence. Even allowing the description to depend on the entire pair $(X,i)$, any binary sequence $\widehat R_v$ with $o(N)$ changes over $v=0,\ldots,N$ must have mean error fraction at least half the right side of (5) in liminf. The bound holds also with $o(N)$ **expected** changes. Indeed one wrongly described vertex can cover at most two changes of the true sequence absent from the description. In particular this applies to signs of real univariate polynomials of degree $o(N)$ in $v$, since each root can account for at most two sign changes including a fixed zero convention. This is a restriction on the number of changes. Alternation can have a short algorithmic description, so the estimate does not give a general time or circuit lower bound.

## 4. Keeping just two launches and a short random word

Here is a different late test. It uses the two launches from [Window §1](WINDOW.md), with $k=K$ and $j$ as in §3, $d=k-j=2N$ and $L=1$. Take the same high word $U$ uniform modulo $2^{h+1}$, and read the two parities at the single date $k+h$. For any sufficiently large absolute $A$ we may take
$$
                               h=\lceil(\log n)^A\rceil .
$$
An option requiring no knowledge of the threshold on $A$ is $h=\lceil\exp((\log\log n)^2)\rceil$. For the conditional probability $a_n(X)$ of unequal parities,
$$
                \mathbb E|a_n(X)-g(X)/2|\longrightarrow0,        \tag{6}
$$
where $g$ indicates failure. Thus the source-toggle conclusions (2) of Window at $\lambda=+\infty$ hold as well. We give details of the extra estimate required for this very short high word. This use relies on the [Kernel](../response/KERNEL.md) proof with its cited Wiener input.

On success by $j$, both intercepts in Window (9) are identical since $d$ is even. The grades are identical as well. Hence **every high word** gives equality. On failure, by the argument of (5), except at arbitrarily small cost,
$$
       Q_k-Q_j-d/2\ \ge\ c' m,\qquad  c'>0 .
$$
This gap exceeds $h$ but can be as large as $O(n)$, far outside the stated polynomial-in-$h$ hypothesis of Kernel. The following extension suffices.

### Extending the terminal estimate

In [Kernel (6)](../response/KERNEL.md) write $H$ for its $N$, $u$ for its initial absolute gap and allow
$$
                  H<u,\qquad \log(2+u)=o(H^{\delta/2})             \tag{7}
$$
for a sufficiently small fixed $\delta>0$. Then its conclusion $O(H^{-c_1})$ still holds for the terminal sign correlation with arbitrary integer intercepts. The uniformity needed for (6) follows along every such sequence.

To verify (7) as a sufficient hypothesis, take the block length $L_0=\lfloor H^\delta\rfloor$ in Kernel §2. No tie is possible through time $H$. At every block start all possible grades differ by at most $u+H$. In the occupation sum of Kernel §1, the sum of weights $v_2(3^{|d|}-1)+2$ on nonzero $d$ in an interval of length $R$ with fixed direction modulo $2^\ell$ is
$$
                    O\big((1+\ell)R2^{-\ell}+\log(2+u+2H)\big).
$$
Indeed the exponents in that direction lie in one residue class modulo the order of 3. For each level of extra divisibility by two beyond this order there is at most one endpoint loss and a geometric main term. This is the same count as in [Haar §2](HAAR.md) with the new maximum possible two-order. The extra loss in the expected block occupation divided by $L_0$ is consequently $O(\log(2+u+2H)/\sqrt{L_0})=o(1)$ by (7). At every **fixed** incidence test length the conclusion of Kernel (2) still follows, taking $H\to\infty$ first. Its conditional variance conclusion on the blocks of length $L_0$ is all that the smooth majorant in Kernel §2 uses.

For clarity about the choice of $\delta$, let $\rho<1$ be the fixed rate of the Wiener estimate used in Kernel §3. Choose $0<\epsilon<\min(1/4,-\log_2(\rho)/4)$ and then $\beta\in(1/2-\epsilon/2,1/2)$ and $\delta>0$ with $\beta(1-2\delta)>1/2-\epsilon$. The same Taylor argument of Kernel §2 gives the point bound $O(H^{-1/2+\epsilon})$ for the grade gap at time $H-l$, where $l=\lfloor(\log_2 H)/4\rfloor$. Use blocks $L_0$ as above, with the possible short remainder at the start. Its constants depend only on the chosen parameters, since the block variance is uniform in the starting prefix. The bound for increments outside $\sqrt H\log H$ is $O(e^{-c\log^2 H})$ by Azuma. The last $l$-date correlation bound averaged over the full slope period is $O(\rho^{2l})$, with period at most $2^{l+1}$. Partitioning the gap interval of length $O(\sqrt H\log H)$ into whole periods, allowing an extra period for the remainder by nonnegativity, yields
$$
                   O(H^\epsilon\log H\,\rho^{2l})+O(e^{-c\log^2 H})
                                  =O(H^{-c_1})
$$
for some $c_1>0$. The position of the gap interval is irrelevant. This proves the extension. For $H=h$ in §4 and $u=O(n)$ it suffices to take $A>2/\delta$, giving (6).

### A logarithmic deterministic alternative

If one only asks whether **some** high word gives a difference, $h=\lceil\log_2(8n)\rceil$ suffices in §4 without the Wiener estimate. In fact for $h\ge3$, two affine inputs $3^a U+r$, $3^b U+s$ give the same terminal parity at date $h$ for every $U$ modulo $2^{h+1}$ if and only if the two affine maps are identical there.

For a proof, after changing variables the parity function $b_h$ would be invariant under $F(x)=Ax+C$ with $A=3^{b-a}$ modulo $2^{h+1}$. It always satisfies $b_h(x+2^h)=1-b_h(x)$ by the odd-slope lifting identity. If $A\equiv1\bmod4$ and $F$ moves any $x$, let $v=v_2(F(x)-x)\le h$. Then $F^{2^{h-v}}(x)-x$ is exactly $2^h$ modulo $2^{h+1}$, since each squaring multiplies the displacement by $1+A^{2^j}$ of valuation one. This contradicts invariance. If $A\equiv3\bmod4$, the exponent difference is odd and $A^2\equiv9\bmod16$. Apply the first argument to $F^2$, whose slope is nonidentity for $h\ge3$. This proves the assertion including signed differences by reduction modulo the period.

Since $d/2=O(m c)=o(n)$, a nonzero grade difference in the displayed range of §4 cannot give identical slopes by $v_2(3^{|a-b|}-1)\le 2+\log_2 |a-b|$. On success by $j$ the maps agree exactly. Thus the Boolean OR of these $O(n)$ two-launch terminal comparisons differs from $g(X)$ on $o(1)$ of the octave by Renewal alone. Its one-bit source disagreement tends to $D$ under Single. This finite stabilizer calculation gives no lower bound comparable to $1/2$ for a random high word of that logarithmic length.

[check_probes.py](check_probes.py) replays the identities of (1)–(3), the lifted launches in Window and the finite stabilizer tests. The checks do not test asymptotic error bounds.
