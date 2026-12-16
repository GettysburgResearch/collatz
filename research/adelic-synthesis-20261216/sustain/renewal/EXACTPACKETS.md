# The inverse square root in a physical frequency band

**PROPOSED, conditional on [Source (1)](../bridge/SOURCE.md) from joint trit mixing (J) and the affine pair bound [Two groups (2)](../dual/TWOGROUP.md).** We sharpen the exponent in [Packets](../dual/PACKETS.md). A fixed-length shortcut word makes the structured errors particularly simple. In the discrepancy of the source trit each terminal residue with a nonzero coefficient is charged to one actual inverse word. As we move through that progression the launch has a fresh binary quotient after its prescribed low digits.

## 1. Result

Let $B\ge1$, $X=B2^R$, and let f take values of norm at most one in a Hilbert space, with $f(Tz)=f(z)$ for every integer $z>B$ under the shortcut map T. Set
$$
            g(x)=f(\lfloor x\rfloor),\qquad
            A_Jg(x)=J^{-1}\int_0^J g(x+v)\,dv .
$$
Use a fixed-factor shell $I=[c_1X,c_2X)$, $0<c_1<c_2$. For $1\le J\le 2^R$, $D=R-\log_2 J$, $J/C\le J'\le CJ$ and $|h|\le CJ$ with fixed $C>1$,
$$
        \boxed{\quad
        \frac1X\int_I\|A_{J'}g(x+h)-A_Jg(x)\|\,dx
                          \ll_C (1+D)^{-1/2}.\quad}                           \tag{1}
$$
Constants may depend on the shell. For bounded D extend g by zero if necessary on inputs below one. With integer widths and shifts the analogous discrete bound holds. When J is bounded one can also use a single point in place of the second average, with a constant depending on the bound for J.

In particular take integer X, $F(j)=f(X+j)$ on $\mathbb Z/X\mathbb Z$, normalized Fourier coefficients at physical frequencies $\xi\in X^{-1}\mathbb Z\cap(-1/2,1/2]$, and $2^{-R}\le t\le1/2$. Then
$$
     \boxed{\quad
       \max_{t\le|\xi|<2t}\|\widehat F(\xi)\|
         +\sum_{t\le|\xi|<2t}\|\widehat F(\xi)\|^2
                   \ll(1+R+\log_2 t)^{-1/2}.\quad}                           \tag{2}
$$
For $J\le2^{(1-\eta)R}$ with fixed $\eta>0$, the maximum squared Fourier norm of $F-E_JF$ is $O_\eta(R^{-1})$, with $E_J$ the discrete forward average. Empty maxima are zero. The proof of the integrated interval estimates also works in a normed space.

## 2. A centered trit discrepancy

Let $W\ge1$, $w=\log_2 W$ and $Y\ge c B2^D W$ with c fixed positive and D sufficiently large. Write $I_x=[x,x+W)$. For $a\bmod3$ we claim
$$
 \frac1Y\int_Y^{2Y}
    \left\|\frac1W\sum_{z\in I_x\cap\mathbb Z}
            (\mathbf1_{z\equiv a\bmod3}-1/3)(f(z)-g(x))\right\|dx
                \ll_{A,c} D^{-1/2}(1+w)^{-A}                                  \tag{3}
$$
for every fixed A. We will use the following elementary pair estimates throughout. Each fixed displacement of size $O(W)$ on a comparable shell costs $O(\sqrt{(1+w)/D})$ in integrated norm by the pair bound at gap zero, using deadline $\lfloor D/4\rfloor$. The shell covers many binary periods and the compared paths stay above B. For real arguments and floors it suffices to test the at most two possible integer shifts. These estimates are used on positive comparable shells.

For $w\ge D^{1/4}$ use the one-trit estimate [Harmonic (3)](../dual/HARMONIC.md) at exponent $A+2$, with the high-cutoff version in [Diffusion §2](../dual/DIFFUSION.md). Its log parameter is at least $w-O_c(1)$. The new anchor term has coefficient $O(1/W)$. This gives (3) in that range. Alternatively the uncentered argument with the fixed words below and trivial norm bounds gives the same estimate. For bounded w, the elementary pair estimate suffices by a bounded number of shifts. We treat large $w\le D^{1/4}$.

Use $t=\lfloor w/4\rfloor$ shortcut steps. A word with p odd departures gives
$$
       T^t z=G_p z+A_0,\qquad G_p=3^p2^{-t},
               \qquad 0\le A_0/G_p\le 2^t
$$
by [Prefix (7)](PREFIX.md). It fixes one class of z modulo $2^t$, and its terminal integers l form one class $A_0\bmod3^p$. The source residue a requires
$$
                A_0\equiv l-3^p2^{-t}a\pmod {3^{p+1}} .
$$
Take fair words of length t and put
$$
 \begin{split}
    \mu_p^+(b)&=\Pr(p_t=p,\ A_0\equiv b\bmod3^{p+1}),\\
    \mu_p^0(b)&=\Pr(p_t=p,\ A_0\equiv b\bmod3^p),\\
    \delta_p(l)&=\mu_p^+(l-3^p2^{-t}a)-\tfrac13\mu_p^0(l).
 \end{split}
$$
Then
$$
                   \sum_{p=0}^t\sum_{l\bmod3^{p+1}}|\delta_p(l)|
                           \ll_{A'}(1+t)^{-A'}                                \tag{4}
$$
for arbitrary $A'$. Indeed for $p\ge t/4$ read the word backwards. The positions of the first p ones are the partial sums $V_j$ of independent positive geometric letters in a fair infinite stream, and $A_0=\sum_{j=1}^p3^{j-1}2^{-V_j}$. To impose exactly p ones through t, weight the joint law at $V_p=v\le t$ by $2^{-(t-v)}$ and omit $v>t$. The weight is bounded and depends only on the clock. Apply [Source (1)](../bridge/SOURCE.md) with one extra trit, summing over v and increasing the exponent to sum over p. The permutation of lifts by the term $3^p2^{-t}a$ preserves the discrepancy norm. The remaining counts cost at most twice their binomial tail.

Replace the word-specific condition $z\in I_x$ by $l/G_p\in I_x$. Its integrated cost in (3) is
$$
                          O\left(\frac{2^t}{W}\sqrt{\frac{1+w}{D}}\right).
$$
Indeed each changed launch is within $2^t$ of an end of $I_x$, and occurs at most once by determinism. All resulting launches are positive, comparable to Y, and have paths above B through date t. Apply the elementary pair estimate against $g(x)$ for the $O(2^t)$ possible integer shifts relative to $\lfloor x\rfloor$. After the replacement the centered sum inside the norm of (3) is
$$
                 \frac{2^t}W\sum_p\sum_{l\in G_p I_x\cap\mathbb Z}
                              \delta_p(l)\,(f(l)-g(x)).                       \tag{5}
$$

## 3. The binary cost of one residue

For each p and each residue b modulo $3^{p+1}$ with $\delta_p(b)\ne0$, choose a single word whose offset $A_0$ is b modulo $3^p$. Such a word exists by the definition of the discrepancy. For $l=b+3^{p+1}j$ put
$$
                           z=(l-A_0)/G_p .
$$
Then z is a valid launch of the chosen word, and advances by $3\cdot2^t$ as j increases by one. When $l/G_p\in I_x$ we have $f(l)=f(z)$. With $u=l/G_p-x\in[0,W)$, the comparator is
$$
                     \lfloor x\rfloor=z+\lfloor A_0/G_p-u\rfloor .
$$
For each fixed u this is one integer displacement of size $O(W)$. The condition $Y\le x<2Y$ puts j in an interval of length $Y/(3\cdot2^t)$.

On this progression the first t low bits of both launches are fixed. After t steps, their grades are between zero and t, and their endpoints are integer affine functions of the unused quotient with slopes powers of three. More explicitly, use $z=z_0+2^t U$ with $0\le z_0<2^t$ and U advancing by three. The two constant terms are $T^t z_0$ and $T^t(z_0+\lfloor A_0/G_p-u\rfloor)$, allowing signed arguments in this affine computation. Their magnitudes are at most $\exp(O(1+w))$ by the branch formulas. The higher grade endpoint thus has the form $3^g$ times the lower plus an integer intercept with absolute value divided by $3^g$ at most $\exp(O(1+w))$, where $0\le g\le t$.

The fresh quotient U is uniform through $\lfloor D/4\rfloor$ further low bits up to exponentially small error, since three is odd and $Y/(3\cdot2^t)\gg 2^D$. Equivalently bound the normalized sum of the nonnegative failure test by a constant times its complete-period mean. All actual tested paths stay above B. By [Two groups (2)](../dual/TWOGROUP.md), the mean norm discrepancy on this progression is therefore
$$
                  O\left(\sqrt{\frac{1+t^2+w}{D}}\right)
                               =O((1+w)/\sqrt D).
$$
It is immaterial that the selected word may be very atypical. Integrate u over its length W and bound the number of possible j by $O(Y2^{-t})$ at each u. We get, uniformly in this residue,
$$
  \frac{2^t}{WY}\int_Y^{2Y}\sum_{\substack{l\in G_p I_x\cap\mathbb Z\\
                                        l\equiv b\bmod3^{p+1}}}
                   \|f(l)-g(x)\|\,dx\ll(1+w)/\sqrt D.
$$
Multiply by $|\delta_p(b)|$ and sum using (4) at exponent $A+1$ or larger. Together with the end cost in §2 this proves (3).

## 4. The interval equation with an integrated error

Retain the parameters of (3). Then
$$
 \frac1Y\int_Y^{2Y}\left\|A_W g(x)-\tfrac12 A_{W/2}g(x/2)
                   -\tfrac12 A_{3W/2}g(3x/2)\right\|\,dx
                          \ll_{A,c} D^{-1/2}(1+w)^{-A}.                        \tag{6}
$$
Subtract $g(x)$ from the integrands of all three means. In the first mean pass to full launch cells in $I_x$ and split into even and odd launches. The even part uses $f(2j)=f(j)$ on $I_x/2$, and the odd part uses $f(2j+1)=f(3j+2)$ on the integers congruent to 2 modulo 3 in $3I_x/2+1/2$. Drop the half-unit shift of this last interval. For the odd part apply (3) at $3x/2$ with width $3W/2$. Changing its center from $g(3x/2)$ to $g(x)$ costs $O(D^{-1/2}/W)$ in integrated norm. Indeed the sum of the unweighted trit coefficients is bounded, and $g(3x/2)$ and $g(x)$ can each be compared by a bounded shift to the corresponding member of $2j+1,3j+2$ for $j=\lfloor x/2\rfloor$. The uniform integer sums then give the two rescaled averages with coefficients one half.

All full-cell replacements and shifts of ends in this calculation involve $O(1)$ cells near the ends of the three intervals, divided by W. Their integrated centered norms are $O(\sqrt{(1+w)/D})$ per cell, by the elementary pair estimate of §2 applied at the relevant scale. The three anchors $g(x),g(x/2),g(3x/2)$ themselves differ by $O(D^{-1/2})$ in integrated norm using the even and odd identities. Thus every end cost fits (6), including bounded W. Changing the fixed-factor shell in (3) or (6) only changes the constants by a finite cover and a fixed adjustment of c.

## 5. Summation and the discrete version

Take D large in (1). For J larger than a fixed constant depending on C, use the independent fair choices of factors $1/2,3/2$ in (6). Stop the product G at the first time $GJ\le 4C$, so $2C<GJ\le4C$. At every date before stopping the width $GJ'$ is at least one. Apply (6) to both averages with the same ideal choices. The shell scale $GX$ divided by either current width is $\gg_C B2^D$, and the shift $Gh$ is at most $CGJ$. Thus after rescaling the integral, the bounds of (6) apply with fixed shell constants.

The expected number of visits to any unit interval of $\log_2(GJ)$ is bounded absolutely. After the first entrance, another visit l steps later requires an independent walk with negative drift to increase by at least $-1$ over those l steps, whose probability is exponentially small for large l by the binomial bound. Consequently the sum of (6) over the stopped walk in integrated norm is $O_C(D^{-1/2})$ using $A=2$. One may first truncate the walk and then use bounded convergence since the stopping time is almost surely finite. At the stop both widths and the shift are bounded in terms of C. The elementary pair estimate at rank at least $D-O_C(1)$ compares both terminal averages to the same point $g(Gx)$ with integrated cost $O_C(D^{-1/2})$. This proves (1), including bounded initial J by the last argument alone.

For an integer width J, a uniform point $i+z$ in the unit cell $0\le z<1$ gives exactly
$$
                A_Jg(i+z)-A_Jg(i)=\frac zJ(f(i+J)-f(i)).
$$
Thus passing between integer and continuous source measure costs
$O(J^{-1}\sqrt{(1+\log_2 J)/D})=O(D^{-1/2})$ by the pair estimate. The same holds for the other integer width and integer shift in (1). Partial cells cost $O(1/X)$. On the cyclic octave in (2) the ends cost $O(J/X)\le O(2^{-D})$. Hence the discrete difference $E_J F-E_{2J}F$ has normalized $L^1$ norm $O((1+D)^{-1/2})$. Taking $J=\max(1,\lfloor1/(8t)\rfloor)$ and using the multiplier computation of [Packets §2](../dual/PACKETS.md) gives (2). The last assertion about $F-E_JF$ follows by splitting at $|\xi|=2^{-(1-\eta/2)R}$ exactly as in Packets.
