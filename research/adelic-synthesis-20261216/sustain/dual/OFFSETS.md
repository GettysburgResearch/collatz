# Individual displacements, including polynomial subsequences

**PROPOSED, conditional on [Additive](../renewal/ADDITIVE.md) and
its outside inputs.** A limit for the *average* over offsets does
not usually determine the law at a typical single offset. Here
continuity of the first-landing energy across logarithmic scales
allows this step even on some sparse sets. The argument uses the
ordinary integer frequency variable and retains the full vector
of landing labels.

## 1. Statement

Use $B,R\to\infty$, $X=B2^R$, $c_1,c_2,\lambda=3^M2^{-\nu},s$
of Additive (1). For integer D let $p_B(D)$ be the proportion
among the integer x of $[c_1X,c_2X)$ for which the two lists
starting at $x,\lfloor\lambda x\rfloor+D$ have a state in common
strictly before either first enters $[1,B]$. No probability over
D is included in this definition.

Let $P\in\mathbb Z[t]$ be fixed of degree $j\ge1$ with positive
leading coefficient. Take $L\to\infty$ an integer, $H=L^j\le CX$,
and assume $(1-\log_2 H/R)_+\to a$. In particular $P(k)$ is
eventually positive and its finitely many negative values do not
put either starting point outside the positive integers for
large X. Then
$$
 \boxed{\quad
        \frac1L\sum_{k=1}^L |p_B(P(k))-\Psi_a(s)|^2\to0 ,
      \quad}                                                    \tag{1}
$$
where $\Psi_a$ is given in Additive (1). The same result holds for
equality of the first states at most B, requiring both to exist.
In particular the limit holds, outside a set of $o(L)$ exceptions
at each fixed tolerance, for the individual displacements $k$,
$k^2$, or any other fixed polynomial as above. For example with
$\lambda=1$, $B=X^{1/4}$ and $1\le k\le\lfloor X^{3/16}\rfloor$,
the proportion of x for the single shift $k^2$ approaches $1/2$
in this sense. This statement does not cover every k.

## 2. Frequency content of the landing vector

Take one orthonormal vector per first-landing symbol, including
nonarrival, and let $\Phi(y)$ be the corresponding vector at the
integer y as in Additive. Choose a fixed-factor interval
$I=[cX,C'X)$ with positive lower endpoint covering all second
arguments above as well as the undisplaced $\lfloor\lambda x\rfloor$,
enlarged at both ends by a fixed positive fraction of X.
Let $F=\Phi\mathbf1_I$ on integers, extended periodically with
period $T=\lceil 3 C'X\rceil$ using $[0,T)$ as representatives.
For $J\ge1$ an integer put
$$
        A_J F(y)=J^{-1}\sum_{0\le m<J} F(y+m),\qquad
        E(J)=T^{-1}\sum_{y\bmod T}\|A_J F(y)\|^2 .
$$
Use the normalized Fourier coefficients on this period, with
frequencies $\xi\in T^{-1}\mathbb Z\cap(-1/2,1/2]$ and
$e(z)=\exp(2\pi iz)$. If $1\le J\le C''2^R$ with $C''$ fixed,
then uniformly
$$
 E(J)=\frac{\#(I\cap\mathbb Z)}{T}\,
        \Psi_{(1-\log_2 J/R)_+}(0)+o(1).                       \tag{2}
$$
The boundary cost from the truncation is $O(J/T)=o(1)$.
For $J\to\infty$, replace the integer starting point by a uniform
real point in its unit cell, at cost $O(1/J)$ in the average,
and apply Additive (3). For J bounded, each fixed shift has
identical landing symbol except on a fraction $O_J(R^{-1/2})$
by the pair bound through $\lfloor R/4\rfloor$ dates. Uniformity
follows by subsequences, also for convergent endpoint constants
in I bounded away from zero with nondegenerate limiting interval.

Write $m_J(\xi)=J^{-1}\sum_{l<J,\ l\ge0} e(l\xi)$. Since
$A_{2J}F$ averages two translates of $A_J F$, Parseval gives
$$
 E(J)-E(2J)=\sum_\xi |m_J(\xi)|^2\sin^2(\pi J\xi)
                                           \|\widehat F(\xi)\|^2 .
$$
By (2) and continuity of the profile the left side is uniformly
$o(1)$ on the indicated range. Therefore for any fixed $c_0>0$
$$
 \sup_{c_0\,2^{-R}\le t\le1/2}
       \sum_{t\le|\xi|<2t}\|\widehat F(\xi)\|^2=o(1).            \tag{3}
$$
Indeed take $J=\max(1,\lfloor1/(8t)\rfloor)$, so
$1/16\le J|\xi|\le1/2$ on the band, and the factor in the sum
is bounded below. This is the discrete version of the band
identity in [Prefix §2](../renewal/PREFIX.md).

Put $J=\min(H,\lfloor2^R\rfloor)$ and $Q=F-A_JF$. On the circle
of frequencies we have, for every fixed K,
$$
                 \sup_{|I'|\le K/H}\sum_{\xi\in I'}
                         \|\widehat Q(\xi)\|^2=o(1).           \tag{4}
$$
In fact for $|\xi|<\epsilon/J$ the multiplier $1-m_J$ is
$O(\epsilon)$ and the total original energy is bounded. Above
that threshold an interval of length $K/H\le K/J$ meets only
$O_{K,\epsilon}(1)$ dyadic bands, splitting at a wrap if needed.
Use (3) then let $\epsilon$ decrease to zero. Another consequence is
$$
             \sup_{|h|\le KJ}\|A_JF(\cdot+h)-A_J F\|_2=o(1)    \tag{5}
$$
in normalized discrete measure. The same low frequencies now
have multiplier difference $O_K(\epsilon)$, the middle range
up to $1/(\epsilon J)$ uses (3), and at higher frequencies
$|m_J|\le1/(2J|\xi|)$. If $J<H$, then $\|A_J F\|_2=o(1)$
by (2), so all translations cost $o(1)$.

## 3. A fixed-size inverse estimate for polynomial phases

For every $\eta>0$ there is $K=K(P,\eta)$ such that for large L
$$
  \left|L^{-1}\sum_{k=1}^L e(\theta P(k))\right|\ge\eta
          \ \Longrightarrow\
   \|q\theta\|_{\mathbb R/\mathbb Z}\le K/L^j
              \quad\text{for some integer }1\le q\le K.        \tag{6}
$$
Here is an elementary proof to track the exact power of L without
extra log factors. First, if a proportion $\delta>0$ of
$1\le h\le L$ satisfy $\|h\gamma\|\le w$ with $w=o(1)$, two
such h have difference $q\ll_\delta 1$. Put $v=\|q\gamma\|\le2w$.
If $v>0$, the hits in each residue class modulo q come from a
progression with step v on the circle. Their number in that
class is $O((Lv+1)(1+w/v))$ by lifting to the line. Thus
$\delta L\ll_\delta Lw+1+w/v$, giving $v\ll_\delta w/L$.
The conclusion also holds for $v=0$.

For $j=1$ use the geometric sum. Otherwise apply $j-1$ finite
differences to the sum in (6), as in [Gauss §3.2](../orbit/GAUSS.md).
The $2^{j-1}$-st power of its normalized modulus is bounded by
a constant times the mean over $|h_i|<L$ of the absolute value
of the remaining linear sum divided by L. The latter is at most
one. Its slope is
$\theta j!p_j h_1\cdots h_{j-1}$ with $p_j$ the leading coefficient.
A positive proportion of tuples therefore satisfy
$$
             \|\theta j!p_j h_1\cdots h_{j-1}\|
                                    \ll_{\eta,j} 1/L
$$
by the geometric sum bound, allowing any shorter interval.
Omit zero shifts at negligible cost and take absolute values of
the shifts. Freeze all but one variable, retaining a positive
proportion of fibers with positive hit proportion. The preceding
observation removes that variable at the cost of a bounded
integer multiplier and improves $1/L$ to $1/L^2$. Keep a common
multiplier by pigeonholing. Repeat until all variables have been
removed. All constants depend only on the original fixed data,
which proves (6).

## 4. Testing one offset at a time

For **any** Hilbert-space-valued test $G$ on the same period with
$\|G\|_2\ll1$, define
$$
             C_Q(h)=T^{-1}\sum_y \langle G(y),Q(y+h)\rangle .
$$
Then
$$
                 L^{-1}\sum_{k=1}^L|C_Q(P(k))|^2=o(1)           \tag{7}
$$
uniformly in G with that bound. Indeed the Fourier coefficients
of $C_Q$ have absolute values at most
$z_\xi=\|\widehat G(\xi)\|\|\widehat Q(\xi)\|$, and
$\sum_\xi z_\xi=O(1)$. In the squared average, pairs with
polynomial phase average at most $\eta$ in modulus cost
$O(\eta)$. By (6) all other pairs, for fixed first frequency,
have their second frequency in a bounded number of intervals of
length $O_{P,\eta}(1/H)$. The sum of $z_\xi$ over these intervals
is $o_{P,\eta}(1)$ by Cauchy–Schwarz and (4). Sum the first
frequency and send $\eta$ to zero. This proves (7).

Let $\mathcal X$ be the given set of integer x. Take
$$
        G(y)=\frac{T}{|\mathcal X|}
                 \sum_{x\in\mathcal X:\lfloor\lambda x\rfloor=y}
                                    \Phi(x).
$$
Its norm is bounded even pointwise since $\lambda$ is bounded
above and away from zero. Using F in place of Q in this test
gives precisely the proportion of equal symbols. By (7) and
(5) its mean-square difference from the test with $A_J F$ at
zero displacement tends to zero. For $J=H$ this latter test has
limit $\Psi_a(s)$ by Additive, since the uniform displacements
keep the arguments inside I (enlarge I initially if necessary).
For $J<H$ it tends to zero by (2), as required when $a=0$.

Each displaced marginal is dominated by a constant times uniform
sampling on a fixed-factor interval, so nonarrival costs $o(1)$
uniformly over k. This proves (1) for equal first landings. Use
the same upper and lower comparisons with cutoffs B and $2B$ as
in Meeting to prove (1) for the lists. This yields a frequency
criterion on an entire family of ordinary shifts. No implication
for one prescribed member of an exceptional set follows from (7).
