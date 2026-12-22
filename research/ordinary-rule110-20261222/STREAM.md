# An unbounded row, one pass, no mask

**PROPOSED.** Every bit of a Rule 110 row of width $w$ can be read at equally spaced times on **one ordinary Collatz trajectory** from a seed affine in the original $w+2$ bits. There are two choices. One uses ten steps per cell. The other uses 17 and has exponential multiplicative growth over the row. Both remember the overlapping inputs. The cell values are observations at successive dates. They do not form a clean second row of stored data.

## 1. Two tables

For consecutive bits $a,b,c$ write $m=b(1+a)$ and $m'=c(1+b)$. For the positive shortcut $T$, the constants in either row satisfy

$$
 T^k(x_c+p_m)=y_c+p_{m'},\quad Q_k=q,\quad
 T^s(x_c+p_m)\bmod2=1-R(a,b,c).
$$

| $k$ | $q$ | $s$ | $(p_0,p_1,p_2)$ | $(x_0,x_1)$ | $(y_0,y_1)$ |
|---:|---:|---:|---|---|---|
| 10 | 4 | 2 | $(0,-6,-7)$ | $(441,355)$ | $(35,35)$ |
| 17 | 11 | 3 | $(0,-18,-14)$ | $(131042,114342)$ | $(177146,154561)$ |

These are six cases per table. For $c=0$ all three records merge. For $c=1$ the second and third merge. The sample precedes the merger whenever the answers differ. To reproduce a search one can start with the $c=1$ anchor $z$ and guess the second offset $p_1$. It forces $y_1=T^k(z)-p_1$ and $p_2=T^k(z+p_1)-y_1$. Test the third point and then search for the reset anchor. [stream.py](stream.py) checks both identities and positive launches up to width 512.

Set $\rho=2^k/3^q$. On bits $b_0,\ldots,b_{w+1}$ launch at

$$
 p_{b_1(1+b_0)} + \sum_{j=0}^{w-1}\rho^j
        (x_{b_{j+2}}-\rho y_{b_{j+2}}) +\rho^w A.
$$

This form has one quadratic boundary term. To get a fully affine launch, initialize the register at $p_0$ and feed **all** bits starting at $b_0$, increasing the total by two slots. Then

$$
 T^{k(j+2)+s}(X)\bmod2=1-R(b_j,b_{j+1},b_{j+2}),\qquad 0\le j<w.
$$

In either convention, for $L$ total slots pick a positive representative modulo $2^{kL+h}$ for $h$ desired bits of terminal precision. The lift identity proves the formula by induction since $p_{m'}$ is exactly the offset required at the next slot. The terminal residue is $A+p_{b_{w+1}(1+b_w)}\bmod2^h$. With the same $A$ the inputs 00000 and 00100 give 000 and 110 as outputs but identical terminal residues. In the second table the common multiplier is $(177147/131072)^L$ even though this collision persists at every prescribed precision.

## 2. What it would take to feed these same slots back

Here is an obstruction for this **particular** schedule. Start with $n$ raw bits. Feed the entire initial row, the entire next row and so on, losing two cells per generation, in chronological order. Use the same table throughout, including two zero input slots after each row to clear the register. Require the actual departures of the listed slots, starting from the zero register. Equivalently one may require their input residues modulo $2^k$. The first $k$ departures characterize that residue, by the odd coefficient on the next unread bit. The terminal anchor is free. If rows $0,\ldots,t$ are fed and $n\ge4t+4$, then the unique multilinear representation of the required seed modulo the total clock power of two has degree $\Omega(\sqrt t)$ in the initial bits.

This says more than loss of an endpoint with a fixed continuation. It also allows arbitrary choice of the high digits at launch. It does **not** exclude a logspace encoder, since logspace can compute some functions of very high degree.

### The last input bit

Use stationary indices in the right-moving convention $f_i^{j+1}=R(f_{i-2}^j,f_{i-1}^j,f_i^j)$, retaining $i\ge2(j+1)$. Use $u=\lfloor t/2\rfloor$ so that a further full row is still available after the observation. Let $i=n-1$ and take the difference $g$ of $f_i^u$ when the last raw bit changes from 0 to 1. At the all-zero prefix $g=1$. At a prefix with a single one at distance $d$ to its left, consider the frontier of that isolated one with the last bit set to zero. It advances exactly one site to the right per step as long as there are zeros ahead, since $R(a,1,0)=1$ and $R(1,0,0)=0$.

Write $s_j$ for the bit just behind that frontier at time $j$, with $s_0=0$. There are no three consecutive ones in $s$. If $s_j=s_{j+1}=1$, the bit two behind the frontier at time $j$ must be zero, because $R(a,1,1)=1-a$. Therefore the bit two behind it at time $j+1$ is one by $R(a,0,1)=1$, and $s_{j+2}=0$. Translation invariance gives the same sequence for each chosen distance. All sites used are in the retained region by the assumed width.

For $1\le d\le u$ with $s_{d-1}=0$ the sites immediately to the left of $i$ form 01 at time $d-1$. That pair is independent of the last raw bit. Since $R(0,1,c)=1$, the last bit loses all influence forever in this cone. Thus on at least $m=\lfloor u/3\rfloor$ singletons $g=0$.

Restrict to those coordinates. If $g$ has real multilinear degree $D$, averaging over each Hamming weight gives a polynomial $P$ of degree at most $D$, since the average of a degree-$l$ monomial at weight $z$ is $\binom{z}{l}/\binom{m}{l}$. Its absolute value is at most one at integer points, with $P(0)=1,P(1)=0$. For $m\ge1$, the classical Markov inequality on $[0,m]$ gives $\|P'\|_\infty\le 2D^2\|P\|_\infty/m$. If $D^2<m/4$, comparison to the nearest integer first gives $\|P\|_\infty\le 4/3$ and then $\|P'\|_\infty<1$, a contradiction. This is the [Nisan–Szegedy symmetrization argument](https://web.vu.lt/mif/s.jukna/boolean/Nisan-Szegedy.pdf). Thus $f_i^u$ has a nonzero monomial containing the last variable of degree at least $1+\sqrt m/2$.

### No cancellation at the launch

Let $S$ be that monomial, of size at most $2u+1$. Each row contains just one symbol possibly depending on the last variable, its last cell. Let $j$ be the first row where the coefficient on $S$ is nonzero. Its absolute integer value is at most $2^{|S|}$ by inclusion-exclusion. The inverse formula in §1 is forced modulo $2^{kL}$ with $L$ the total number of slots including resets. In a slot at index $l$ the variable coefficient is

$$
 \rho^l((x_1-x_0)-\rho(y_1-y_0)).
$$

The bracket has two-adic valuation 1 or 2 in the displayed tables. For the last cell of row $j$, the contribution on $S$ therefore has valuation at most $kl+2+|S|$. Since $j\le u<t$ for positive $t$, another full row follows. Later contributions occur at least $n-2t+2$ slots afterward, too late to cancel it, and the available precision keeps the term. Uniqueness of multilinear coefficients over the residue ring follows by inclusion-exclusion. This proves the schedule-specific claim.
