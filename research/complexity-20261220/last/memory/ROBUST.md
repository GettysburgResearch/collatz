# A two-round obstruction from ordinary states alone

**Proposed proof.** This variant of [Masks](MASKS.md) needs no exponent labels, modular code precision, assumption on the counts or uniform success on all cases. It works directly with positive launches in a single octave whose images agree as **integers** at the specified interfaces. Thus it treats a stronger output requirement than a reduction that reads only one bit. The two physical lengths are fixed.

Let $S=\{0,1\}^w$ with addition by XOR and $N=2^w$. Fix $k,l\ge1$, $K=\max(k,l)$. Encode initial data $x$ and two controls $u,v$ by positive integers
$$
              X(x,u,v)=A_x+H_{u,v},\qquad
                H_{u,v}\equiv H_{u,0}\pmod {2^k}.                 \tag{1}
$$
The table of programs may depend arbitrarily on **both** controls. The data table is also arbitrary. The congruence means that the first $k$ departures do not need the second control. Take all launches in $[B,2B)$ with $B\ge 4(k+l)$. Consider ordinary $T(2x)=x,T(2x+1)=3x+2$ and the following success conditions on uniform independent $x,u,v$.

* The physical state at step $k$ equals $b(x+u,v)$.
* At step $k+l$ it equals $c(x+u+v)$ with $c$ injective.
* The trajectory has not fallen below its launch before step $k+l$.

Here $b,c$ are arbitrary integer tables. The third condition can be dropped for $B>2\cdot 3^{k+l}$. Suppose failure of the joint requirements has probability at most $1/(1000(K+1)^2)$. Then
$$
                          N\le 10^5(K+1)^8.                        \tag{2}
$$
Thus even the intermediate table may encode all the remaining programming in a nonlinear way. We do not ask that different values of the second control be separate additive contributions to the launch.

## 1. Counts on the successful entries

At either cut $j=k,k+l$, the state of a successful entry lies in
$$
                  [3^p B/2^j,\ 3^{p+1}B/2^j)
$$
where $p=Q_j$ counts its odd departures. Indeed the product of the correction factors over the odd steps is at most $\exp((k+l)/(3B))<3/2$ under the third hypothesis. In the large-$B$ alternative, $2^j T^j X=3^p X+C$ with $0\le C<3^j$ suffices. Thus each actual successful value of $b,c$ determines the count at its cut. Denote these by $p(z,v),r(y)$ when the logical labels are $z,y$. Assign arbitrary counts within range for absent values.

Fix a second control $v_0$. Color each label $z$ by
$$
                     (p(z,v_0),r(z+v_0)).
$$
There are at most $D=(K+1)(k+l+1)\le2(K+1)^2$ colors. Order each color class by $b(z,v_0)$, breaking ties arbitrarily. Split at the median into two parts as equal as possible. The number of ordered pairs $(z,z')$ with $z$ in the first part and $z'$ in the second is at least $(N^2/D-D)/4$ by Cauchy–Schwarz. This count holds for every $v_0$.

## 2. Only eight entries per pair

Choose $v_0$, a reference input $s$ and a first control $u_0$ independently uniformly. For each ordered pair put $h=z+z'$. Require success on the following entries of (1).

1. With $v=v_0$, take both data $s,s+h$ and both first controls $s+z,s+z'$ in all four combinations.
2. With $u=u_0$, take both data $z+u_0,z'+u_0$ and both second controls $v_0,v_0+h$ in all four combinations.

On averaging over all $N^2$ ordered pairs and the three random choices, each tested triple is uniform. For example in the second group $h$ is uniform independently of $z$ or separately of $z'$, and $v_0$ is fresh. No independence of the eight tests is required. The expected number of pairs spoilt by any failure, **before** testing the color and median conditions, is at most $8N^2/(1000(K+1)^2)$. For $N\ge 2D$ we can therefore fix the three choices leaving at least $N^2/(10D)$ successful crossing pairs. Smaller $N$ already satisfies (2).

Take one surviving pair, and write $d=b(z',v_0)-b(z,v_0)$. The second group with $v_0$ and injectivity of $c$ show $d>0$. The four first-group runs have the same count by color, and swapping the data interchanges their output labels. Subtract the two control differences of $2^k T^k X=3^p X+C$. The input terms cancel by (1), giving $2^{k+1}d$ as a signed sum of four constants $C$. Thus $d\le 3^K$.

In the second group, the input to the last $l$ steps at control $v_0+h$ is the one at $v_0$ plus
$$
               3^{p(z,v_0)}(H_{u_0,v_0+h}-H_{u_0,v_0})/2^k .
$$
This is the same integer translation for the two data labels. All four last blocks have a common count by color, since their initial counts agree by (1) and their final counts agree by $r$. Their two output labels exchange when the control changes. The difference identity in [Masks §3](MASKS.md) now applies over the integers with equal slopes. One of the four last blocks has minimum prefix multiplier at most $K/d$.

## 3. Counting witnesses

Fix the color, $h$, one of the two witnessing controls, a dyadic scale $\delta\le d<2\delta$ and the date and odd count at the witnessing minimum. All the witnessing inputs for the last $l$ steps lie in an interval of length $4\delta$, since the corresponding $b$ values lie within $2\delta$ of the common median and any control translation is common at the fixed color. At the minimum, the common multiplier is at most $K/\delta$ and the additive term lies between zero and $K/2$ by the prefix formula. There are at most $6(K+1)$ distinct integer states there. Each identifies its final label by injectivity of $c$, and hence identifies the starting label for the last block. This identifies the crossing pair since $h$ and the order are fixed.

There are at most $3(K+1)$ scales, $(K+1)^2$ minimum parameters, two controls per $h$, at most $N$ choices of $h$ and $D$ colors. Hence
$$
          N^2/(10D)\le 36DN(K+1)^4,
$$
giving (2).

The reason this argument can tolerate errors is that a fixed number of physical executions witnesses each pair. Success on a single intended run, or agreement only after arbitrary decoding at both boundaries, would not ensure even one of these rectangles.
