# The shifted odd price is computable from a short list

**Explore · PROPOSED.** Use the unit phases, gaps and prices of
[Peak](Peak.md). This varies the shift in the prefix test of
[PR 251][pairs] and complements the shortcut price of
[Quarter](../geometry/Quarter.md). It applies unchanged to finite
depths where phase membership means reaching a fixed terminal at
the stated odd depth. At finite depth use that deadline throughout.

## 1. The candidate list

For $0\le c\le 1/3$ put
$$
 V_i(c)=\inf_y 2^{h_i(y)}(y+c),\qquad
 R_i(c)=(x_i+c)/V_i(c).
$$
At zero this agrees with [Peak](Peak.md). Fix the next winner
$z=z_{i+1}$ and put $s=h_{i+1}(z)$. Multiply all prices at i
by $3\cdot 2^{-s-g_i}$. Write $r=h_i(y)-s-g_i$. By (2) there,
$$
        2^r(3y+1)\ge z,\qquad
        2^r(3y+3c)=2^r(3y+1)-(1-3c)2^r .
$$
For the predecessor $P(z)$ the second expression equals
$z-(1-3c)2^{-m(z)}$. For $c<1/3$ a candidate doing at least
as well must have
$$
                    0<z-2^r3y\le 2^r.
$$
For $r\le0$, after multiplying by $2^{-r}$ the positive
integer is one. Thus $Sy=z$ and only $P(z)$ is needed.
For $r>0$ this gives
$$
  \lfloor z/2^r\rfloor=3y,\qquad
                  e=z-3\cdot 2^r y\in[1,2^r).
$$
Retain such y only if the actual meeting and clock conditions
hold. These lines and the one predecessor compute the entire
interval, including the endpoint by (2). At $c=1/3$ there may
be other ties. Membership at unlimited time is an **open**
arithmetic test. At finite depth every candidate can be checked
by forward iteration.

The normalized optimum equals z minus the largest of
$(1-3c)2^{-m(z)}$ and $e-3c2^r$ on this short list.
In particular $V_i$ is piecewise affine, concave, and positive.
$R_i(c)$ is the maximum of finitely many monotone ratios of
affine functions and hence
$$
   R_i(c)\le\max(R_i(0),R_i(1/3))=\max(R_i,R_{i+1}).
$$
On an interval where a single candidate y wins, the logarithmic
derivative of $R_i(c)$ is $1/(x_i+c)-1/(y+c)$. Its integral
over all pieces is $\log R_{i+1}-\log R_i$. In particular
there is no missing loss between odd dates.

## 2. A crossing forces a reversal in the clock difference

Suppose two distinct active lines cross at $0<c<1/3$. Their
launches $a<b$ meet at equal depth n. Write
$J=h_i(a)-h_i(b)=B_n(b)-B_n(a)>0$. Then
$$
         b=2^J a+d,\qquad 0<3d+1<2^J .
$$
Indeed $d=(2^J-1)c$ is an odd positive integer. In particular
$J\ge3$ and $g(b)=v_2(3d+1)<J$. Define
$$
 j_t=J+B_t(a)-B_t(b),\qquad D_t=S^t b-2^{j_t}S^t a .
$$
Then $j_n=D_n=0$ and
$$
             D_{t+1}=2^{-g(S^t b)}(3D_t+1-2^{j_t}).
$$
Thus $D_1<0$ while $j_1>0$. As long as $j_t\ge0$,
a negative D remains negative. Therefore $j_t<0$ must
occur before the meeting. This concerns the two **actual**
paths at a switch of the optimum. [PR 266, Flip][flip] studies
changes of order in a different finite comparison. The sign
reversal alone is insufficient to rule out meeting.

[pairs]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/Collatz-Winner-Pairs.md
[flip]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/adversarial/Flip.md
