# Height bounds for finite complementary rational trajectories

**Proposed written theorems.** Let \(T(2x)=x,\ T(2x+1)=3x+2\), using the equivalent rational branch formulas \(u/2,(3u+1)/2\) on rationals with odd denominator. The binary itinerary bijection defines \(\Omega(n)\in\mathbb Z_2\) as the unique state having the opposite parity to \(T^i n\) at every date \(i\). Finite complementary trajectories through \(t\) departures are the same as the congruence \(y\equiv\Omega(n)\pmod{2^t}\). Monks and Yazinski established the autoconjugacy, connected rational preservation to exclusion of divergence, and classified self-conjugate integer cycles. The quantitative estimates here concern rational companions of increasing height on finite ordinary segments. [Monks and Yazinski, *The autoconjugacy of the 3x+1 function*, §§2–4](https://monks.scranton.edu/files/pubs/AutoConjV13.pdf)

Set \(G_0=1,\ G_k=\prod_{j=1}^k(1+3^{j-1})\). In particular \(\log_2 G_k=(\log_2 3)k(k-1)/2+O(1)\). Take a positive integer \(n\) and a reduced signed rational \(a/3^k\), \(k\ge0\), whose parity histories are complementary for \(t\) departures. Put \(x_i=T^i n\).

1. If \(x_i\ne1\) throughout \(0\le i<t\), then
   \[
   t\le10\{1+\log_2[(n+1)(1+|a|)G_k]\}.                         \tag{1}
   \]
2. If in addition \(a>0\) and \(x_t\ge n\), then the source height drops out:
   \[
   t\le 9\log_2(aG_k).                                           \tag{2}
   \]
3. Suppose \(n\) escapes, and set \(H_i=H(x_i)\), its homogeneous corrected height. At every strict record \(H_t> \max_{i<t}H_i\) after the first even departure, let \(e_t\) be the number of even departures through time \(t\). Every matching signed companion with \(k\le e_t\) satisfies
   \[
     a>0\ \Longrightarrow\quad \frac{a}{3^k}\ge
          \frac14(4/3)^t\frac{H_t}{H_0},\qquad
     a<0\ \Longrightarrow\quad \frac{|a|}{3^k}\ge
          \frac1{4H_0}(4/3)^t .                                  \tag{3}
   \]
   Strict records occur arbitrarily late and \(e_t\to\infty\).

As a consequence of (1), \(n\) reaches 1 exactly when \(\Omega(n)\in\mathbb Z[1/3]\). The converse direction pulls the complementary standard cycle backward through the finite ordinary prefix, gaining only powers of three in its denominator. This specializes the classical rational-autoconjugacy setting to the complete positive basin of one. Equations (1) and (2) bound a finite deadline from an approximate congruence. At a record, (3) also applies when the denominator exponent grows as far as the full observed even count.

The denominator in that exact basin statement also counts an ordinary clock. The only positive ordinary pairs with complementary parities forever are \((1,2),(2,1)\). Their product is a nonincreasing positive integer. Eventual constancy requires each departing odd integer in either coordinate to be 1. From either standard pair the only integral complementary predecessor is the other pair, by the two explicit inverse branches. A negative integer companion to a positive integer stays negative. Its absolute product contracts strictly whenever the positive coordinate is even, and such dates are infinite. An integer zero companion would require the positive state to stay odd forever. Thus if \(n\) reaches the standard pair and \(\tau_*(n)\) is its first date in \(\{1,2\}\), the reduced denominator of \(\Omega(n)\) is exactly
\[
                 3^{\,\#\{i<\tau_*(n):x_i\ {\rm even}\}}.         \tag{4a}
\]
Indeed the first date when the complementary state is integral must be the first standard-pair date, and each original even departure consumes exactly one factor of three before that date. For every \(n\ge3\) in this basin the first standard-pair state is 2, since the only positive preimage of 1 is 2. With \(k\) even and \(q\) odd steps before that visit, positivity gives \(2\ge n(3/2)^q2^{-k}\), hence \(3^k\ge(n/2)^{\log_2 3}\).

## Clearing the rational denominator

Write \(y_i=T^i(a/3^k)\). As long as its reduced denominator is \(3^j\) with \(j>0\), its current numerator \(u\) halves on an even \(y_i\). An odd \(y_i\) sends the fraction to
\[
                        \frac{(u+3^{j-1})/2}{3^{j-1}} .
\]
For \(j>1\) the displayed numerator is prime to three, so the exponent decreases by exactly one. If \(j=1\) the next state is an integer, possibly zero. Each nonzero \(u\) satisfies \(|u+3^{j-1}|\le |u|(1+3^{j-1})\). Thus after \(s\) steps through this phase, including the clearing step when it occurs, the new numerator has magnitude at most \(2^{-s}|a|G_k\). A nonzero numerator is at least one in magnitude. If \(a\ne0\), either clearing has not occurred by \(t\) and \(t\le\log_2(|a|G_k)\), or the clearing time \(\tau\) obeys
\[
   \tau\le 1+\log_2(|a|G_k),\qquad
   |y_\tau|\le 2^{-\tau}|a|G_k .
\]
The additive one allows a zero numerator at the last step. For \(a>0\) it can be omitted. For an initial integer take \(\tau=0\).

## The signed integer product

If \(y_\tau\ne0\), the integer \(y_i\) retains its sign thereafter. At a departure with \(x_i\) odd, necessarily \(x_i\ge3\), and \(x_i|y_i|\) is multiplied by \((3+1/x_i)/4\le5/6\). At every other departure the multiplier is \(|3y_i+1|/(4|y_i|)\le1\). Write \(q'\) for the odd count in the suffix \([\tau,t)\). Then
\[
 x_t|y_t|\le x_\tau |y_\tau|(5/6)^{q'},\qquad
 2^{t-\tau} x_t \le x_\tau(10/3)^{q'} .                          \tag{4}
\]
The latter uses \(3+1/x_i\le10/3\) at odd departures. Always \(x_s+1\le(3/2)^s(n+1)\). Consequently \(x_\tau|y_\tau|\le(n+1)|a|G_k(3/4)^\tau\).

Put \(D=\log_2[(n+1)(1+|a|)G_k]\). From \(x_t|y_t|\ge1\) we get \(q'\le D/\log_2(6/5)\). Also \(\log_2 x_\tau\le D+\tau\log_2(3/2)\). Inserting these in (4), together with \(\tau\le1+D\), gives (1). If \(y_\tau=0\), every remaining \(x_i\) departure is odd. The exact odd-run formula \(T^h(x)+1=(3/2)^h(x+1)\) forces \(t-\tau\le\log_2(x_\tau+1)\). The same bound applies starting at \(\tau=0\) when \(a=0\), proving (1) in these cases.

For (2), positivity gives \(x_\tau y_\tau\le n\,aG_k\): use \(x_\tau\le n(5/3)^\tau\) under \(x_i\ne1\) and the numerator bound. Since \(x_t y_t\ge n\), (4) yields \(q'\le\log_2(aG_k)/\log_2(6/5)\). The original odd count through time \(t\) is at most \(\tau+q'\). Moreover \(n\le x_t\le 2^{-t}n(10/3)^{\tau+q'}\). The resulting coefficient is \(\log_2(10/3)[1+1/\log_2(6/5)]<9\). Before clearing the direct numerator bound already suffices.

## A moving denominator at the strict records

Apply the complementary affine letters selected by \(x_i\) to the real initial state zero, and denote the result by \(z_i\). Here zero is a formal initial value for those letters. Its own native parity history need not match them. Let \(b_i=x_i\bmod2\). Homogeneous transport \(H_{i+1}=3^{b_i}H_i/2\) gives
\[
 H_t z_t=\frac14\sum_{\substack{0\le i<t\\ b_i=0}}(3/4)^{t-1-i}H_i,
 \qquad
 y_t=z_t+\frac{3^{e_t}}{2^t}y_0,\qquad
 \frac{2^t}{3^{e_t}}=(4/3)^t H_t/H_0.                           \tag{5}
\]
A strict record must arrive on an odd \(x_{t-1}\). Then \(H_i<H_t\) for \(i<t\), and the last summand potentially occurs at \(i=t-2\), giving \(0<z_t<3/4\) after the first even. With \(k\le e_t\), \(y_t\) is an integer. For \(a>0\) it is at least one, proving the positive bound in (3). For \(a<0\) it is at most zero. If \(L\) is the number of trailing odd departures, the last original even step injects at least \(1/2\) into the formal complement, and its subsequent \(L\) branches halve. Thus \(z_t\ge2^{-L-1}\). At the start of this run \(x_{t-L}+1\) is divisible by \(2^L\), so \(H_{t-L}\ge x_{t-L}\ge2^{L-1}\) for \(L\ge1\). Therefore \(H_t2^{-L}\ge(3/2)^L/2\). Substitution in (5) proves the negative bound. Finally \(H_t\ge x_t\to\infty\). An infinite run of original odd steps is impossible at an ordinary positive integer, so \(e_t\to\infty\). The only imported fact in (3) is existence of the corrected height on escape. [Corrected height and simple-orbit packing](ORDINARY_CONFORMAL_PRESSURE.md)

## Unresolved extraction

A \(t\)-bit congruence alone has integral representatives of size up to \(2^t\), which can satisfy all the lower bounds above. Allowing many powers of three in the denominator introduces genuine extra choices, while a denominator larger than the observed even count can persist to the endpoint. We have no simultaneous upper bound on numerator and denominator for approximating \(\Omega(n)\) at the late records of an arbitrary ordinary source. The compact parity system also has infinite high-odd histories, so exclusion neighborhoods around rational companions do not exhaust its state space.

The [exact finite checker](check_complementary_rational_height.py) exercises 20,000 direct pairs, 48,144 longer matched rational prefixes and 3,724 signed record bounds. The record tests use a finite terminal amplitude dominating every earlier ordinary state after homogeneous transport. This verifies the finite calculation without simulating an escaping orbit.
