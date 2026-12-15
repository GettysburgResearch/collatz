# Positive integer completion of a growing array of differences

**PROPOSED elementary reformulation and limit theorems.** The same scalar recurrence below detects all three cases of the positive ordinary problem. It uses a growing order of nonnegative differences and the parity of one leading integer. The order is chosen by whether the most recent inequality was tight. Its smoothed growth rate has a limit for every launch, even without a known parity frequency for an escape.

## 1. A crossing criterion

Begin with $A_0=x$, any positive ordinary integer, and $d_0=0$. Use $\Delta a_r=a_{r+1}-a_r$. Given $A_n$ and the preceding terms of $E$, choose the **least** integer $E_n\equiv A_n\bmod2$ such that
$$
                   \Delta^j E_{n-j}\ge0 \qquad(0\le j\le d_n).    \tag{1}
$$
Update
$$
              A_{n+1}=(3A_n+E_n)/2,\qquad
              d_{n+1}=d_n+\mathbf1_{\{\Delta^{d_n}E_{n-d_n}=0\}}.  \tag{2}
$$
This is defined for all dates. Only nonnegative additions, one parity and exact division by two are needed. At date $n$ store the list of the preceding rightmost differences of orders $0,\ldots,d_n-1$, empty initially. Let $H$ be their sum. Set
$$
              b_n=(A_n-H)\bmod2,\qquad E_n=H+b_n.
$$
The next list contains $b_n$ plus the successive suffix sums of the old list, beginning with the full sum. Include the empty suffix exactly when $b_n=0$. Indeed each rightmost difference at the new date equals $E_n$ minus the sum of all preceding rightmost differences of smaller orders. The last condition in (1) is the strongest, and its left side is $b_n$.

Write $T(x)=(3^e x+e)/2$ with $e=x\bmod2$. Then
$$
 \boxed{\quad T^i x=1\text{ for some }i
       \quad\Longleftrightarrow\quad
         5 A_{n+1}>8 A_n\text{ for some }n.\quad}                   \tag{3}
$$
Moreover $\lim A_{n+1}/A_n$ always exists.

* If the orbit reaches one, the limit is $(1+\sqrt5)/2$.
* If it enters a different cycle with odd fraction $p$ in shortcut time, the limit is the unique $\lambda>1$ with $\lambda^p(\lambda-1)^{1-p}=1$. It lies strictly between $3/2$ and $8/5$.
* If it escapes, the limit is $3/2$ and $A_n(2/3)^n$ increases weakly to a finite positive number.

Thus proving a single strict crossing for every launch would suffice for the full conjecture. The threshold is separated from the limiting growth of either hypothetical failure. Proving $E_n>A_n/5$ at even one date is open in general.

## 2. The Pascal identity and exact recovery

For the proof write $x_i=T^i x$, $e_i=x_i\bmod 2$, and $s_i$ for the number of zero bits among $e_0,\ldots,e_{i-1}$. We will show $s_i=d_i$ and $e_i=b_i$. Work first with formal series
$$
  X(u)=\sum_{i\ge0}\frac{x_i u^i}{(1-u)^{s_{i+1}}},\qquad
  D(u)=\sum_{i\ge0}\frac{e_i u^i}{(1-u)^{s_i}}.
$$
All coefficients are nonnegative integers. For a general boundary sequence $f_i$ set
$$
      Y(u)=\sum_{i\ge0}\frac{f_i u^i}{(1-u)^{s_{i+1}}}
             =\sum_{n\ge0}Y_n u^n .
$$
Both series above have this form because $s_i=s_{i+1}$ when $e_i=1$. The array $\Delta^jY_r$ satisfies
$$
            \Delta^jY_{r+1}=\Delta^jY_r+\Delta^{j+1}Y_r .
$$
On date $n=r+j$,
$$
      \Delta^jY_{n-j}=[u^n](1-u)^jY(u).
$$
For $0\le j\le s_n$ this is a nonnegative linear combination of $f_i$, $0\le i\le n$, with coefficient one at $i=n$. Indeed at each $i<n$ a nonnegative exponent $j-s_{i+1}$ is at most $n-i-1$, yielding zero contribution, and a negative exponent gives nonnegative binomial coefficients. At $j=s_n$ only $f_n$ remains. In particular the boundary values of the arrays of $X$ and $D$ are the states and the bits.

Now
$$
                        (2-3u)X(u)=2x+uD(u).                        \tag{4}
$$
For each $i$, separate the factor $1-u$ on the even step and use $2x_{i+1}=3x_i+e_i$. Explicitly
$$
       \frac{(2-3u)x_i}{(1-u)^{s_{i+1}}}
           =\frac{2x_i}{(1-u)^{s_i}}
            -\frac{2u x_{i+1}}{(1-u)^{s_{i+1}}}
            +\frac{u e_i}{(1-u)^{s_i}} .
$$
Multiply by $u^i$ and telescope. The coefficients obey $2X_{n+1}=3X_n+D_n$, so $D_n\equiv X_n\bmod2$. By the boundary formula all differences in (1) through $s_n$ are nonnegative and the last is $e_n\in\{0,1\}$. Decreasing $D_n$ by two would violate that condition. Induction in the completion rule proves the identifications
$$
                X_n=A_n,\quad D_n=E_n,\quad d_n=s_n,\quad b_n=e_n.
$$

There is a useful averaging inequality over the entire array. For $0\le j\le d_n$,
$$
         0\le\frac{\Delta^j E_{n-j}}{\Delta^j A_{n-j}}
                \le \max_{0\le i\le n}\frac{e_i}{x_i}.              \tag{5}
$$
The denominator is positive. The same nonnegative coefficients combine the data on both boundaries, proving the bound. In particular a crossing in (3) gives $E_n>A_n/5$, so an odd state smaller than five has already occurred. Both one and three reach one. This proves the forward certification from a finite observation.

## 3. Escapes

A positive orbit which never repeats escapes to infinity. Its reciprocal sum is finite, as in [STAIRS](STAIRS.md). For completeness, among initial values in $[2^l,2^{l+1})$ the length-$l$ parity words occur once each by successive lifting. The number with more than $3l/5$ ones is at most $3^l 2^{-3l/5}$ by summing two to the number of ones. The other launches have $l$-step image at most $2\cdot3^{3l/5}+(3/2)^l$ by the affine recursion. On a simple path these images are distinct. The two bounds divided by $2^l$ are summable in $l$.

At the real argument $2/3$, nonnegative summation now gives
$$
 \begin{split}
   \lim_{n\to\infty} (2/3)^n A_n
       &=x+\frac13\sum_{r\ge0} E_r(2/3)^r\\
       &=x+\sum_{i\ge0}\frac{2^i e_i}{3^{i-s_i+1}}\\
       &=x\prod_{\{i:e_i=1\}}\left(1+\frac1{3x_i}\right)<\infty .
 \end{split}                                                       \tag{6}
$$
The last equality follows by multiplying the equations or telescoping the normalized states. This proves the ratio limit at escape, without any drift or frequency assumption.

## 4. Smoothing of a forcing sequence

Here is a ratio theorem for **any** infinite binary tape of limiting one frequency $0<p<1$. No ordinary realization is needed. For $s_i$ as in §2, let $Y(u)$ have that same definition with $f_i$ uniformly bounded and nonnegative. Suppose $f_i\ge c>0$ on a set of positive limiting density. Then
$$
                   \lim_{n\to\infty}Y_{n+1}/Y_n=\lambda,\qquad
                   \lambda^p(\lambda-1)^{1-p}=1,\quad \lambda>1.   \tag{7}
$$
In particular the completion forcing $E_n$ has this ratio for any ordinary orbit with the indicated bit density, regardless of the correlations in the tape.

To see this put $q=1-p$. The binomial weight at $i\le n$ with $s=s_{i+1}>0$ is $\binom{n-i+s-1}{s-1}$. Its natural logarithm divided by $n$ is uniformly $g(i/n)+o(1)$, where
$$
       g(t)=(1-pt)\log(1-pt)-(1-t)\log(1-t)-qt\log(qt).
$$
This follows from the factorial estimate $\log m!=m\log m-m+O(\log(m+2))$, since $s_{i+1}=qi+o(n)$ uniformly in $0\le i\le n$. Use zero for $0\log0$. The finitely many terms with $s=0$ are absent eventually. The function has a unique interior maximum at $t_*$, since
$$
             g''(t)=-q/[t(1-t)(1-pt)]
$$
and the derivative goes from positive to negative. Every fixed open interval about $t_*$ contains a positive proportion of the scaled indices with $f_i\ge c$ for all sufficiently large $n$, by the density assumption. Thus outside any such interval the total contribution is exponentially small relative to $Y_n$. For $i\le n$ the ratio of weights at dates $n+1$ and $n$ is $(n-i+s)/(n+1-i)$. This is at most $O(n)$ everywhere and approaches $(1-pt_*)/(1-t_*)$ as $i/n\to t_*$. The new term $i=n+1$ is bounded. The concentration proves the ratio claim, with the stated equation by $g'(t_*)=0$.

For an eventually periodic ordinary orbit apply (7) to $f_i=x_i$. A shortcut period with odd fraction $p$ satisfies $1/p$ equal to the average of $\log_2(3+1/y)$ over the odd states $y$ there. This follows by multiplication. The standard cycle gives $p=1/2$ and limit $(1+\sqrt5)/2>8/5$, completing (3). In a different cycle all odd states are at least seven. Hence $\log_2 3<1/p<5/3$, since $(3+1/7)^3<2^5$. Thus $3/5<p<\log_3 2$, and evaluation at $3/2,8/5$ in (7) gives the strict inequalities in §1.

## 5. The boundary to a proof

The completion reformulates the entire problem as the interaction of a minimal nonnegative extension in (1) with a single parity in (2). The ratio theorem by itself does not force the required frequency. In fact dropping the parity compatibility allows the prescription of **every** binary tape by choosing the top difference at each date to be its desired bit. The resulting $A$ may cease to be integral. A proposed use of the averaging in (5) must keep this compatibility.

[pascal.py](pascal.py) checks the list implementation, the identities in §2 and the crossing on finite prefixes. These are finite arithmetic checks. Equivalence (3) gives a new representation of the successful stopping test, without a universal bound on its first successful time.
