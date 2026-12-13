# An explicit ordinary source bound for the stationary six-branch chart

**Proposed elementary theorem.** For the exact chart of
[L-0041](../../../claims/lemmas/L-0041-six-branch-root-cap-recurrence.md),
write
$$
 P=3^{12},\qquad Q=2^{19},\qquad \lambda=P/Q,\qquad
 A_i=8^{5-i}9^i\quad(0\le i\le5).
$$
At every legal step the actual positive integers satisfy
$$
                 QX_{t+1}=PX_t+7A_{i_t}.
$$
In particular these are exactly the six allowed digits in the
cited chart. We prove the following lower bound for the least root
over **all** legal words, with no restriction on the directive.
$$
                \boxed{\qquad m_{1\,900\,000}>2^{176}.\qquad}     \tag{1}
$$
Thus every ordinary root at most $2^{176}$ fails this chart
within the displayed number of steps. No enumeration of the
$6^{1\,900\,000}$ words is involved. We also get a restriction on
all-time legality. Sums of any 26 values from an infinite legal
trajectory, allowing repetitions, determine their multiset of
indices uniquely.

These are statements about the auxiliary integer in the chart.
They do not verify ordinary Collatz convergence up to this bound.
The question whether $m_n\to\infty$ is still open. The result
uses only the affine identity above and
[small integer checks](check_six_branch.py).

## 1. A small relation propagates

For a finite family of integer coefficients $b_j$ of sum zero
write $h=\sum_j(b_j)_+$, so $\sum_j |b_j|=2h$. If $h\le26$ then
$$
            Q\mid \sum_j b_j A_{i_j}
        \quad\Longrightarrow\quad
                 \sum_j b_j A_{i_j}=0.                           \tag{2}
$$
Here the $i_j$ are arbitrary letters. The magnitude is bounded
by $h(A_5-A_0)<2Q$, so we need only rule out Q, reversing all
signs if necessary.

Collect the coefficients at the six letters into $w_0,\ldots,w_5$,
and put $t_i=\sum_{j>i}w_j$ for $0\le i<5$. Then $|t_i|\le h$,
and
$$
 \sum_{j=0}^5 w_j A_j
   =4096t_0+4608t_1+5184t_2+5832t_3+6561t_4 .
$$
In the list $(0,t_0,t_1,t_2,t_3,t_4,0)$ the sum of positive drops
equals the sum of the positive $w_j$, at most h. For right side Q
and $|t_i|\le27$ there are only twelve candidates, with minimum
positive-drop sum 27. The script finds them from right to left,
trying each integer in the stated range and requiring the remaining
target to be divisible by $8^{5-i}$ after choosing $t_i$ for
$i=4,3,2,1$. All earlier weights have that divisor. Then $t_0$
is determined. For example $(11,23,27,22,16)$ attains 27.
This proves (2) and gives the limit of this particular one-step test.

Now take any polynomial $f(z)=\sum_{j=0}^m b_j z^j$ with the
above coefficient conditions and let $Y_t=\sum_{j=0}^m b_j X_{t+j}$.
If $Y_t=0$, then $QY_{t+1}=7\sum_j b_j A_{i_{t+j}}$.
Since Q is prime to seven, (2) forces $Y_{t+1}=0$ as long as
all steps are available. The equality therefore propagates through
every later window.

## 2. When propagation is impossible

A nonzero such f cannot vanish at $\lambda$. The denominator Q
in lowest terms would divide the leading coefficient, whose
magnitude is at most 26. Consequently $|f(\lambda)|\ge Q^{-m}$.
By iteration and the digit bound $7A_5<58(P-Q)$,
$$
  0\le X_{t+j}-\lambda^jX_t<58\lambda^j,\qquad X_t\ge\lambda^t .
$$
Thus $Y_t=0$ implies
$$
       \lambda^t Q^{-m}\le X_t|f(\lambda)|
                                  <52\cdot58\lambda^m .
$$
On an infinite path this contradicts propagation. Subtracting
two sums gives the 26-term uniqueness assertion.

For $m=1918$, $N=1\,900\,000$, take $t=N-m$.
Since $\lambda^{52}>2$ and $\lambda^{50}<2$,
$$
 \lambda^t>2^{36501},\qquad
 52\cdot58\lambda^m Q^m < 2^{12+39+19m}=2^{36493}.
$$
Hence on any N-step trajectory no such nonzero relation holds
among $X_0,\ldots,X_m$.

## 3. Counting signed sums

Use all coefficient lists on these $m+1$ positions with positive
part of total 13 and negative part of total magnitude 13.
Two such lists give different sums, since their difference has
positive part at most 26. Choosing the two disjoint supports
and positive compositions gives
$$
 B=\sum_{r,s=1}^{13}
     \binom{m+1}{r}\binom{m+1-r}{s}
     \binom{12}{r-1}\binom{12}{s-1}
$$
distinct integers, all in $[-13X_m,13X_m]$ since the states
increase. In particular
$$
      B-1\le26X_m\le26\lambda^m(X_0+58).
$$
The final integer comparison in the script is
$(B-1)Q^m>26P^m(2^{176}+58)$, proving (1).

For arbitrarily large starting heights the number of sums in
this argument grows only polynomially in m for fixed h, whereas
the available size grows exponentially. Extending the same
observation window cannot by itself decide ordinary stabilization.
