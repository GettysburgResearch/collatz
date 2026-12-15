# A bounded integer lift with contacts at every date

**Proposed written theorem.** There is a bounded nonnegative integer $c(x)$ on odd ternary units, obtained entirely from the inverse tree of x. On any escaping component use the integers
$$
                               X=2^{c(x)}x .
$$
At **every** odd date take the least such integer and its whole minimizing class as specified below. There is a binary clock on all dates, with actual minimizing representatives at every date. Each adjacent pair of classes is connected, and a single ordinary path connects any block of twos followed by ones. No bound on the spread of the original orbit is needed.

The lift fixes the missing dates of [LAYERS](LAYERS.md) by a bounded change of scale. It does not show that the original unscaled $B_i$ equal $C_i$. The comparison with the unscaled clock below works also when they differ. A precise description of the remaining difficulty is given by an explicit map on positive integers at the end of §3.

The input for uniform boundedness is the inverse excess theorem of [PR 238](https://github.com/GettysburgResearch/collatz/blob/68a0d5c0/research/dual-trace-20261213/labels/INVERSE_EXCESS.md). The comparisons to the ordinary order use the external cutoff verification in [SEPARATION](SEPARATION.md).

## 1. The lift

Write $Sx=(3x+1)/2^{a(x)}$ on positive odds. Restrict to units modulo three. Every forward image is a unit. On an infinite **unit** inverse path $x_0=y,\ Sx_{j+1}=x_j$ put $A_n=\sum_{j=1}^n a(x_j)$. Define
$$
                c(y)=\min_{\rm paths}\sup_{n\ge0}(A_n-2n).
$$
There is an absolute integer K with $0\le c(y)\le K$ for every y. Indeed PR 238 supplies a uniform length K for a legal inverse shortcut block ending at a unit with excess of odd over even bits at least one. Concatenate such blocks. The excess is at least $-K$ throughout, and all intermediate states are units since an inverse path cannot leave a multiple of three once it enters one. Stopping at each inverse odd bit gives the required inverse odd path. The minimum in c is attained since it ranges over nonnegative integers and possibly infinity.

One has
$$
 c(y)=\max\left(0,\ \min_{Sx=y,\ 3\nmid x}\{a(x)+c(x)-2\}\right),
 \qquad \alpha(x)=a(x)+c(x)-c(Sx).                                   \tag{1}
$$
Indeed first take one inverse step, keeping the empty prefix in the supremum. The following are consequences.

* $\alpha(x)\ge1$ everywhere. Every y has a unit predecessor with $\alpha\le2$. If $c(y)>0$, the least incoming $\alpha$ is exactly two.
* $\alpha(x)=1$ holds exactly when $a(x)=1$ and $c(x)=0$. It forces $c(Sx)=0$.
* The definition is entirely local to inverse histories. Requiring prefixes only through n gives increasing approximations to c. Their limit equals c by finite branching at bounded excess, since the gap at position j is at most $2j+K$ in any feasible prefix. Uniform stabilization of these approximations is unnecessary.

## 2. Actual contacts

Use the synchronized odd dates $L_i$ and $V(Sx)=3V(x)/2^{a(x)}$ of LAYERS. Every $L_i$ contains units since $x\mapsto4x+1$ preserves an odd date and adds one modulo three. Put
$$
       \widetilde V(x)=2^{c(x)}V(x),\qquad
       P_i=\min_{x\in L_i,\ 3\nmid x}\widetilde V(x),\qquad
       \mathcal X_i=\{2^{c(x)}x:\widetilde V(x)=P_i,\ x\in L_i,\ 3\nmid x\}.
$$
These sets are finite nonempty, because $\widetilde V(x)>X\ge x$. All ratios in a layer are powers of two. Thus
$$
          2^{p_i}P_{i+1}=3P_i,\qquad p_i\in\{1,2\}.                    \tag{2}
$$
In fact taking a minimizing x at i and following it gives the lower bound $p_i\ge1$ by (1). Taking a minimizing y at $i+1$ and an inverse step of adjusted cost at most two gives $p_i\le2$. The power of two follows by comparison with the successor of any minimizer. This proves more.

* If $p_i=1$, **every** minimizer at i has $\alpha=1$ and maps to a minimizer at $i+1$.
* If $p_i=2$, **every** minimizer at $i+1$ has an incoming minimum at i of adjusted cost two.

These assertions use only the inverse input and the layer construction. By SEPARATION, $X/\widetilde V(x)=x/V(x)>3/4$ on this component. Thus the least member of $\mathcal X_i$ is the least lifted integer among all units of date i. Choosing a different power-of-two class of $\widetilde V$ always gives a larger integer.

There is a second characterization, for which the minimum is over all infinite inverse paths in the component with endpoint in $L_i$ and with units throughout:
$$
         P_i=\min_{\rm paths}\sup_{n\ge0} (3/4)^n V(x_n).
$$
This follows by substituting $V(x_n)=2^{A_n}3^{-n}V(x_0)$. Thus $P_i$ accounts simultaneously for the whole history. Taking separate minima at each earlier date instead could only decrease this value.

## 3. The exact integer map

For all positive integers X define
$$
 \boxed{\qquad
  \Phi(X)=
     \frac{3X+2^{v_2(X)}}{2^{\,2-{\bf1}_{X\equiv3\bmod4}}}.
      \qquad}                                                         \tag{3}
$$
This is integral. Its odd part is always S of the current odd part. In fact if $X=2^d x$ with x odd, the next exponent of two is
$$
                    \max(0,d+a(x)-2).
$$
Thus the lift c is the least possible current exponent over infinite unit histories. The exponent after n steps from exponent zero is the maximum of zero and the excess of total gap over twice the length on all suffixes of the n-step word. This also explains why unbounded ordinary trajectories are not automatically confined to a bounded range of exponents.

For a minimizing X at date i the adjusted cost satisfies $\alpha(x)\le p_i$ by (2). Hence it is 1 exactly for $X\equiv3\bmod4$, and 2 otherwise. In particular
$$
                    \Phi(X)=2^{c(Sx)}Sx\qquad(X\in\mathcal X_i).
$$
For a general lifted integer this identity may fail, since the minimizing exponent at the next date can be lower than the inherited one.

Consequently the following are exact.

1. On a one, $\Phi$ injects $\mathcal X_i$ into $\mathcal X_{i+1}$ using the ordinary gap one. A consecutive run of ones is realized by every initial minimum, with exponent zero all along it.
2. On a two, $\Phi$ maps the members of $\mathcal X_i$ **outside** $3\bmod4$ onto $\mathcal X_{i+1}$. Every remaining member is $3\bmod4$ and exits the minimum by an ordinary gap one. Its lifted successor has weight $2P_{i+1}$.
3. Any finite block $2^u1^v$ in the clock, where superscripts mean repetition, has a single path of actual odd states realizing all its minimum contacts. Choose a minimizer at the central date, pull back the twos and follow the ones. Cutting at transitions $1,2$ suffices for a covering by such paths.

In particular an exit from a chosen path of contacts is possible only at an increasing step of (3), with both exponents zero. If an entire run of r ones cannot be continued through the following two from **any** of its initial minima, all those initial integers satisfy
$$
                               X\equiv-1\pmod{2^{r+2}}.
$$
They have $r+1$ actual successive gaps one, and $Sx+1=3(x+1)/2$ at each such step.

A single orbit visiting every $\mathcal X_i$ in succession would give a bounded-exponent realization. The one-sided injection and surjection above do not by themselves choose a compatible orbit through multiple transitions $1,2$.

## 4. Returning to the original clock

We can also keep the clock $k_i$ of LAYERS unchanged. Its unfilled and filled minima were $B_i=\min_{x\in L_i}V(x)$ and $C_i=\min_{j\ge i}(4/3)^{j-i}B_j$. We have
$$
              C_i\le B_i\le P_i\le 2^{K+2} C_i.                       \tag{4}
$$
For the upper bound take j attaining the minimum in $C_i$ and a minimizing state y of $B_j$. Use y if it is a unit and $4y+1$ otherwise. The latter is a unit with V exactly $4V(y)$. So $P_j\le 2^{K+2}B_j$, and (2) gives the claimed estimate. In particular $0\le f_i=\log_2(P_i/C_i)\le K+2$, and
$$
                \sum_{j=i}^{i+h-1}(k_j-p_j)=f_{i+h}-f_i .
$$
The two binary clocks have bounded discrepancy on **every** interval, independently of the escaping component.

For an integer $D\ge K+2$, take the finite nonempty sets
$$
 \mathcal Y_i(D)=
        \{x\in L_i:3\nmid x,\ \widetilde V(x)\le 2^D C_i\}.
$$
Writing $r_i(x)=\log_2(V(x)/C_i)$, membership means $r_i(x)+c(x)\le D$. The original odd map connects these sets at each step:

* If $k_i=1$ every member maps into $\mathcal Y_{i+1}(D)$.
* If $k_i=2$ every member of $\mathcal Y_{i+1}(D)$ has a predecessor in $\mathcal Y_i(D)$.

This follows by tracking $r_i(x)+c(x)$, which changes by $k_i-\alpha(x)$, and using (1). Every state in the band has the integer representation $Z=2^{D-r_i(x)}x$. For successive states in the band,
$$
                           2^{k_i} Z'=3Z+2^{v_2(Z)}.                   \tag{5}
$$
Thus actual contacts can be maintained with **the original binary clock** on every block of twos followed by ones if one allows bounded powers of two in the integer representation. The exponent of Z here can exceed c, so the denominator in (5) is prescribed by $k_i$.

More generally every interval of L steps can be covered by a single path in these bands at cost
$$
                  D=K+2+\min(\#1,\#2),
$$
counting letters on the interval. Indeed start at a minimizing state of P at the left end and go forward, increasing $r+c$ by at most one on each two and never on a one. Or start at the right end and take incoming steps with $\alpha\le2$, increasing it by at most one on each one and never on a two. For a fixed D, paths on **all** finite intervals with that D would give one bilateral ordinary path by compactness of the finite sets. Uniform boundedness of the necessary D as L increases is open.

## 5. A finite contact test inside one component

At a fixed D, restrict to the contact band above. For each starting date i consider the least integer t such that no path from $\mathcal Y_i(D)$ stays in the band through time $i+t$, or set it to infinity. If it is finite, any longest such path is forced out on a two of the clock $k$ at a state with
$$
          r+c=D,\qquad c=0,\qquad a=1 .
$$
Indeed these are necessary and sufficient for a forward exit by (1). In particular the exiting state has weight $2^D C$, is $3\bmod4$, and has the ordinary (unlifted) value in (5). The same reasoning for backward extensions gives a dual obstruction. If a target in $\mathcal Y_{i+1}(D)$ has no band predecessor, then $k_i=1$, the target has $r+c=D$, and the least incoming adjusted cost is two. Conversely these three conditions preclude a band predecessor. These two tests isolate all possible failures to extend in either direction. The sets defining them involve the escaping component and are not supplied by an effective enumeration of such components.

## Replay

[buffer.py](buffer.py) checks (3) and applies the contact identities to finite inverse trees with gaps at most six and boundary exponent zero. The tests are for the finite constructions, without computing the universal K or the infinite c.
