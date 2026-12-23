# What the hit set looks like inside a small ternary ball

**PROPOSED.** We give bounds on *every subball*, not only the balls centered at the prescribed integer. The basic comparison and the upper exponent are elementary. The sharper lower exponent uses [Pressure](PRESSURE.md). No Mandelbrot theorem is assumed.

## 1. A transfer formula down to the first possible hole

Use the positive shortcut map and the notation of [the original note](Collatz-ternary-holes.md) and [Overlap](OVERLAP.md). Suppose $m\ge32$ is the minimum of a component. It is odd. Mark the distinct states $y_t$ of its trajectory. Write $q_c$ for the number of odd departures per cycle if a cycle occurs and 0 otherwise. Throughout take $J>q_c+1$. Every cut $(a,t,\ell)\in\mathcal C_J$ has $a$ outside the marked orbit. Indeed a marked start could reach an earlier mark only by wrapping around the cycle, with at most $q_c$ odd departures before the first arrival. Put $k=\ell-t$ as before.

Let
$$
 H_J(u,r)=\Pr(u+3^r V\text{ is a successful }U\text{ at scale }J)
$$
for $u\in\mathbb Z_3$, $r\ge0$ and $V$ Haar. Thus $H_J(u,0)=P_J(m)$ and $H_J(0,r)=P_{J+r}(m)$. The same $V$ is used at all dates. Define $h_0=1$ and for $r>0$
$$
 h_r(z)=\sum_{\mathbf g}\left(3^r/2^{S(\mathbf g)}\right)^2 ,
$$
over all $r$-gap inverse words legal at $z$, with $S$ the sum of the positive gaps. Each inverse gap is $I_g(z)=(2^g z-1)/3$. The final output may be a nonunit. This is the tilted density in [PR #244, Mass §1](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/MASS.md). We include the necessary properties below.

**Transfer theorem.** For all $0\le r<d_J$ and all $u$,
$$
 \begin{split}
 V_J(u,r)&=\sum_{(a,t,\ell)\in\mathcal C_J}
                (m/a)^2 h_r(a+2^k u),\\
 \frac{c}{m}V_J(u,r)&\le H_J(u,r)\le C V_J(u,r).
 \end{split}                                                       \tag{1}
$$
The constants are absolute. The upper limit on $r$ is meaningful because
$$
 d_J=1+\left\lfloor\log_{3/2}\frac{a_J+1}{m+1}\right\rfloor,\qquad
 a_J=\min_{\mathcal C_J} a.                                       \tag{2}
$$
In fact $a_J\to\infty$ by the two-pair bound. The explicit construction in §2 of the original note supplies a cut for every $J$.

To prove (2), after the cut each extra inverse division multiplies the real coordinate plus one by $2/3$, and doublings only increase this quantity. Taking only inverse divisions attains the lower bound. There is no later discard because every inverse state leads forward to the unmarked $a$. This reasoning includes nonintegral states, using the shortcut extended to $\mathbb Z[1/3]$ by parity. Ternary legality is possible for the entire string, since $a+2^k U$ ranges over all of $\mathbb Z_3$. This proves the formula including the strict threshold.

## 2. Proof of the transfer theorem

Choose a cut and $r$ more gaps legal at $a+2^k u$. They are legal for every $V$ because their test uses just $r$ trits. They cannot give an earlier success since $r<d_J$. The resulting real and ternary states have the form
$$
        x=\frac{2^S}{3^r}\left(a-\sum_{i=1}^r3^{i-1}2^{-S_i}\right),
        \qquad z+2^{k+S}V ,
$$
where $S_i$ are partial gap sums, $S=S_r$ and $z$ is the output at $V=0$. Also
$$
        z=x+2^{k+S}3^{-r}u,\qquad
        0\le\sum_{i=1}^r3^{i-1}2^{-S_i}
                   \le(3/2)^r-1\le(a+1)/(m+1)-1 .
$$
Consequently $x\asymp 2^S a/3^r$, $x\ge m$, and $x$ is odd in $\mathbb Z[1/3]$. For $r=0$ use $x=a$. The continuation estimate with $(x+2)^{-2}$ proves the upper bound, since every successful word must reach this deeper cut.

For the lower bound, apply the stopping lemma of Overlap §3 with $X=x/m$ at each deeper cut. No preliminary letter is needed since all these states lead to $a$ outside the marked orbit. Reading a stopped word $w$ backwards, let $n=|w|$, $q=Q_n(w)$ and $L'=k+S+n$. For this paragraph only, use $D=L'$ as the effective clock. Its terminal real state and ternary coordinate are
$$
       b=x/M_w-R_w\in[-K,m),\qquad
       b+2^D 3^{-(q+r)}(u+3^r V).
$$
Ternary integrality of the second expression specifies one class of $V$ modulo $3^q$, since it is the inverse of a $q$-odd word starting at $z+2^{k+S}V$ with $z$ ternary integral. Thus the total labeled mass is $\gg V_J(u,r)$.

We spell out why the overlap argument remains uniform in $r,u$.

* We have $x/m\asymp 2^{k+S}/3^{J+r}$ by Overlap (2) and the estimate just proved. Hence $3^q\asymp 2^D3^{-(J+r)}$, and $D-(J+r)\log_2 3=n+\log_2(x/m)+O(1)$. Also $0\le\log_2(x/m)\le n\log_2(3/2)$.
* In a second event denote data by primes, $e=q'-q\ge0$, $\Delta=D'-D$. At an intersection the term in $u+3^rV$ cancels. Thus for $\Delta\ge0$, $c=3^e b'-2^\Delta b$ is again an integer of size $O(m2^\Delta)$. The same rescaling works for bounded negative $\Delta$.
* Given $e,\Delta,c$ the rational $b'$ is determined. Its forward orbit determines the unique possible length $n'$ as in Overlap §5 because $x'$ is odd and the prefix has $q'$ ones. From $x'$ the next $r$ odd-map steps recover the original $a'$ and their gap list uniquely. Indeed every gap in the reverse construction had an odd input and output, even as rationals of odd denominator. Along the chosen finite itinerary none of these odd-map steps encounters zero, since their real states are at least $m$. The two-pair bound now applies to $a'$.
* For large $\Delta$, the first $\lfloor\Delta/2\rfloor$ steps of $b'$ belong to a positive prefix, by the first bullet. The residue count of Overlap §5 gives $O(m2^\Delta 2^{-(1-H)\lfloor\Delta/2\rfloor})$ choices of $c$, with $H=h_2(\log_3 2)$. The conditional mass is $3^{-e}\asymp2^{-\Delta}$.

Summing the geometric bound and applying the same second moment argument proves (1). Work with finite lists before passing to the countable union.

## 3. A precise geometric consequence

Normalize the hit measure inside the ball by writing
$$
          \nu_J(u+3^r\mathbb Z_3)=3^{-r}H_J(u,r)/P_J(m).
$$
For $0\le r\le r+s<d_J$ and a subball of depth $r+s$ inside a ball of depth $r$, the ratio of their $\nu_J$ masses obeys
$$
 \boxed{\qquad
     c_m\,3^{-s}\min_{z\in\mathbb Z_3^\times}h_s(z)
       \ \le\ \frac{\nu_J(u+3^{r+s}\mathbb Z_3)}
                       {\nu_J(u+3^r\mathbb Z_3)}
       \ \le\ C_m(3/4)^s .\qquad}                                 \tag{3}
$$
Writing the same $u$ in both balls is harmless since it can be any point of the smaller one. Constants here depend only on $m$, not on the two depths.

For the upper bound use $\max h_s\le 2(9/4)^s$. Here is the count from [PR #244, Pressure](https://github.com/GettysburgResearch/collatz/blob/866b1092faa4e78a79dbb6117350e624c0182e40/research/adelic-synthesis-20261216/sustain/dual/PRESSURE.md). At total $s+j$, the affine correction $R_w$ of the corresponding forward word belongs to $[0,2^j)$ since there are only $j$ zeros. Eligibility fixes $3^s R_w$ modulo $3^s$. There are at most $2^j$ choices, each determining the word by the binary parity bijection. Multiply by $(9/4)^s4^{-j}$ and sum. Split every $r+s$ word after $r$ gaps to get the upper comparison in (3) from (1).

For the lower bound, if $r>0$ and the $r$-gap output is a nonunit, increase its last gap by two. This changes the trit state $z$ to $4z+1$, a unit, at a weight factor $1/16$. The map on such words is injective. Thus at least $1/17$ of the weight is at units. For $r=0$ the same assertion, with factor $1/26$, holds at the level of the original cuts. Send $(a,t,\ell)$ to $(4a+1,t,\ell+2)$. It gives the trit change $a+2^ku\mapsto4(a+2^ku)+1$ at a weight factor at least $1/25$. To check avoidance, $T(a)$ has excess $J-1>q_c$ on the remaining path to the same mark and hence is outside the marked orbit. The two additional states before it, and the new start, cannot be marks either. This gives the requisite injection. Now use the minimum of $h_s$ on the units in the split sum and apply (1) twice.

In particular the elementary choice of some legal unit gap at most six gives a positive uniform bound for each fixed $s$ in (3). With [Pressure](PRESSURE.md) and its stated stationary-law input, the lower bound for large $s$ becomes
$$
                 c_m\,3^{-s}2^{-(\rho+o(1))s}.
$$

## 4. Limits at the prescribed center

Every subsequential weak limit of the probabilities $\nu_J$ has full support, has no atoms and satisfies (3) at every pair of finite depths. Indeed $d_J\to\infty$ and ternary cylinders are clopen. In particular each such measure is doubling, meaning that the mass of any ball is bounded by a constant depending only on $m$ times the mass of any one child. Its Hausdorff dimension is at least $\log_3(4/3)$ by the upper mass bound in (3) and covering. More explicitly every set of smaller dimension has zero measure under it.

At the original center the same argument gives, for $s<d_J$,
$$
 \frac{P_{J+s}(m)}{P_J(m)}
       \ \ge\ c_m \min_{z\in\mathbb Z_3^\times} h_s(z).
$$
In fact this last inequality holds at **all** $s$, with another $c_m$. When $u=0$, the added gaps remain true integer paths and cannot hit below $m$. Each cut at $J+s$ factors uniquely through its cut at $J$, and every continuation at $J$ with $s$ more legal gaps is allowed because $a$ is outside the marked orbit. Its ordinary endpoint $a'$ satisfies $a'\le 2^S a/3^s$. Thus $W_{J+s}$ dominates the split expression and the unit replacement works exactly as before. Apply (1) at depth zero at both scales.

These conclusions control **relative** mass after normalization. At a hypothetical minimum, $P_J$ itself tends to zero. A doubling limit is compatible with an arbitrarily small normalizing mass. To force convergence one still needs a bound on the absolute mass across infinitely many scales at the same integer.
