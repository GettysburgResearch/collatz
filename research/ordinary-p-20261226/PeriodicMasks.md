# Many periodic signals with no short common period

**PROPOSED.** On the ordinary shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, consider a family of positive launches in a small interval carrying unknown data. Divide a finite orbit segment into equal-length blocks with the same total odd count. Allow **all** the data to interact at every block. If the additive difference from a moving reference is a sum of periodic signals, the relevant bound below uses the **sum of their periods**, even when the least common multiple is exponential. The conclusion applies to actual finite integer trajectories.

This extends the single-period test of [Displacement §4](Displacement.md). The spacing argument in §2 is related to the deletion method of [PR 258, Positions](https://github.com/GettysburgResearch/collatz/blob/f06ded6be2b64010ec554a5057154bbed834d8fb/research/stream-rank-20261222/barrierwork/Positions.md). There is no assumption of reusable encoders or arbitrarily long streams.

## 1. Statement

Use $p\ge1$ ordinary steps per block, $L$ blocks and $q$ odd departures in each block for each launch. Define $A=3^q$, $B=2^p$, $M=A/B$, $\gamma=\log_2(3/2)$. Write $y_j(x)=T^{pj}(x)$ and
$$
                C_j(x)=B y_{j+1}(x)-A y_j(x)
                \qquad (0\le j<L).
$$
Consider launches of diameter at most $2^H$, with integer $H\ge0$. Suppose for **each pair** $x,x'$ the difference $C_j(x)-C_j(x')$ obeys a homogeneous linear recurrence with monic integer characteristic polynomial $P$ of degree $1\le r\le R<L$. All roots of $P$ have absolute value one. The polynomial may depend on the pair. Explicitly, $(P(E)(C(x)-C(x')))_j=0$ for $0\le j<L-r$, where $E$ advances the index by one.

Put
$$
 W=H+2+\gamma p R+R+\log_2(R+1)+R\log_2(L+R),\qquad N=p(L-R).
$$
If
$$
                      (L-R)\log_2 M > W,                      \tag{1}
$$
then the number of distinct launches is $O((H+1)(N+1)^3)$. In particular $w$ freely variable bits encoded injectively in the launches require $w=O(\log(pL+1))$, since (1) already implies $H\le pL$. There is no need to require distinguishable final states separately.

A sufficient recurrence condition is
$$
       C_j(x)=a_j+\sum_{\nu} b_{x,\nu}(j)
$$
where $a_j$ is arbitrary, each $b_{x,\nu}$ is periodic of period $l_{x,\nu}$, and $\sum_\nu l_{x,\nu}\le R/2$ for each $x$. Indeed multiply the factors $z^{l_{x,\nu}}-1$ for both labels. This also covers polynomials in $j$ times periodic signals by repeating a factor one more time than the degree. Distinct labels can have unrelated period lists. There is no restriction on the magnitude of a component before summing. For a single common period the earlier [displacement test](Displacement.md) has a shorter horizon requirement.

The condition (1) is explicit. For $M>1$ it eventually holds with $L$ polynomial in $p,R,H+1$. This asymptotic formulation uses the same lower bound $\log_2 M\gg(p+1)^{-C}$ as [Displacement](Displacement.md) from linear forms in logarithms. For a fixed expansion gap the assertion is elementary. We make no comparable inference for arbitrary changing counts, general nonperiodic signals or a computation finished before this horizon.

## 2. How many distinct trajectories can stay in a narrow interval?

Here we use a separate elementary fact that needs only the **terminal** odd count, without block assumptions. Let a set of distinct positive integers of diameter at most $2^H$ have distinct values at a common date $n\ge1$. Assume the same count $Q_n$ for all launches. Put $m_n=3^{Q_n}2^{-n}$ and suppose the terminal diameter is at most $m_n$. Then the set has cardinality $O((H+1)(n+1)^3)$.

For a current subfamily of diameter $D>Y=2n+2$, use prefix multipliers $m_j(x)=3^{Q_j(x)}2^{-j}$ and write
$$
       T^j x=m_j(x)(x+h_j(x)),\qquad
       h_j(x)=\frac12\sum_{i<j}\frac{e_i(x)}{m_{i+1}(x)} .
$$
Remove all launches for which $m_j(x)\le Y/D$ somewhere by date $n$. At the first such $j$, every factor $m_j/m_{i+1}$ in the additive correction is at most one. For fixed $j,Q_j$ the states therefore occupy an interval of length at most $Y+n/2$. They are distinct since the terminal states are distinct. The number removed is $O((n+1)^3)$ by grouping the dates and counts.

For the survivors $0\le h_n\le nD/(2Y)<D/4$. Their normalized terminal diameter is at most one, so their original diameter is at most $1+D/4\le D/2$. Repeat with the new family until its diameter is at most $Y$. There are $O(H+1)$ rounds, and the remaining interval has at most $Y+1$ integers. This proves the fact.

## 3. From the masks to a bounded recurrence of actual differences

Fix two launches and abbreviate $d_j=y_j(x)-y_j(x')$. For $0\le j\le L-r$ set $u_j=(P(E)d)_j$. The recurrence on the intercept differences gives
$$
                         B u_{j+1}=A u_j
                         \qquad (0\le j<L-r).
$$
All these values are integers and $\gcd(A,B)=1$, so $2^{p(L-r)}\mid u_0$. The sum of the absolute coefficients of $P$ is at most $2^r$ by expanding its linear factors. The actual values at date $pj$, $j\le r$, have diameter at most $(3/2)^{pj}(2^H+1)$ by the common count. Thus
$$
                  |u_0|\le 2^{H+1+\gamma pR+R}.
$$
Condition (1) implies $p(L-r)>W$, since $\log_2 M\le\gamma p<p$. Consequently $u_0=0$ and every $u_j=0$. The differences themselves now obey the recurrence on the whole finite interval. Its constant coefficient is a unit. If two trajectories merge by block $L-R$, at least $R+1$ consecutive final differences vanish, so backward recurrence makes $d_0=0$.

It remains to bound the terminal diameter without using a long common period. Define
$$
                     Q(z)=z^rP(1/z)=\prod_{i=1}^r(1-\xi_i z).
$$
Multiplying $\sum_{j=0}^L d_j z^j$ by $Q(z)$ modulo $z^{L+1}$ gives a polynomial of degree below $r$ with coefficients bounded by $2^{H+1+\gamma pR+R}$. The coefficient of $z^t$ in $1/Q(z)$ has absolute value at most $\binom{t+r-1}{r-1}$ by expanding the geometric series and using $|\xi_i|=1$. Thus for every $j\le L$,
$$
 |d_j|\le r\, 2^{H+1+\gamma pR+R}(L+R)^R < 2^W .
$$
At block $L-R$ this is less than $M^{L-R}$ by (1). The values are distinct there by backward recurrence. Apply §2 at date $N=p(L-R)$ with that multiplier. This proves the statement.

The conclusion also applies to launch residues modulo $2^{pL}$ with a choice of representatives satisfying the diameter bound. A common multiple of $2^{pL}$ can be added to make all representatives positive. The parities and intercepts in the tested range are unchanged, and differences at block boundaries are unchanged under this **common** lift by the common counts.

## 4. Checks

Run **python3 -B check_masks.py**. The replay tests the short-interval estimate on ordinary trajectories, the difference recurrence on repeated parity words, and the generating-series bound on finite periodic data. The last check concerns formal recurrences and does not assert their realization by the ordinary map.
