# Fast first passages and right exponential moments of the true inverse law

**Status.** Proposed written theorem. The passage bound uses
[LANDING](LANDING.md), Theorem A. The inverse conclusions also use the
fixed-target density and harmonicity results in
[Weaver, paper 12](https://rstation.ai/problems/collatz/papers/12).
The last Gaussian asymptotic is conditional on the previously proposed
odd information central limit theorem specified below. No input on how
long any individual seed takes to converge is used.

Let U be the odd map, \(D=\log(4/3)\), and
\(\tau_b(x)=\inf\{j\ge0:U^j x\le b\}\) for odd x, with value infinity
if the set is empty. For \(n\ge0,t\ge0\), put
\[
                  F(n,t)=\min\{t^2/(n+1),t\}.
\]

## 1. A uniform bound for a fast descent

For \(b\ge1\), \(R=b e^{Dn+t}\),
\[
   \frac1R\#\{1\le x\le R:\ x\text{ odd},\ \tau_b(x)\le n\}
           \ll e^{-cF(n,t)}                                    \tag{1}
\]
with absolute constants. The proof gives subgaussian control from
the central-limit scale through linear deviations. It does not treat
unusually slow final approaches to a small target.

We use the consequence of [LANDING](LANDING.md) that for a uniform odd
source up to R, \(2\le Y\le R\), and any subset A of odd integers
up to Y,
\[
         \Pr(\operatorname{Pass}_Y\in A)
                 \ll (|A|/Y)^{1/2}+Y^{-c_1}.                 \tag{2}
\]
Indeed, cover the sources above Y by octaves starting at Y, doubling
until R, and count the immediate landings directly. The last octave
can be completed before applying the count. This is where one needs a
uniform dependence on the **relative** size and a power in the error.

Write \(r=Dn+t\), \(\gamma=0.99\), \(r_j=\gamma^j r\) and
\(Y_j=b e^{r_j}\). We may assume t large and \(t^2\ge r\), enlarging
constants in the other cases. Stop at the first J with \(r_J\le t/4\).
Let
\[
 u_j=\tfrac18(1-\gamma^{1/4}) t\gamma^{j/4},\qquad
 k_j=\left\lfloor\frac{r_j-r_{j+1}-u_j}{D}\right\rfloor
                      \quad(0\le j<J).
\]
Here \(\sum_j u_j\le t/8\), \(0<u_j<0.01 r_j\) for \(j<J\).
If \(\tau_b(x)\le n\) then at some j the landing
\(y=\operatorname{Pass}_{Y_j}(x)\) belongs to
\[
            A_j=\{y\le Y_j:\ y\text{ odd},\ \tau_{Y_{j+1}}(y)\le k_j\}.
\]
Indeed the successive first-passage times telescope, including zero
times for overshoots. Without such a j the total time to reach \(Y_J\)
would exceed \((r-r_J-\sum_{j<J}u_j)/D>n\).

We claim
\[
                          |A_j|/Y_j\ll e^{-c_2 u_j^2/r_j}.     \tag{3}
\]
The fraction at most \(Y_j e^{-u_j/2}\) is already small enough.
For an odd start y above that cutoff, write
\(G_i=v_2(3U^{i-1}(y)+1)\). If it lands by time \(k_j\), the positive
affine terms force
\[
     \max_{i\le k_j}\sum_{l=1}^i (G_l-2)\log2\ge u_j/2 .
\]
For an unrestricted uniform odd source up to \(Y_j\) the first
\(k_j\le0.035 r_j\) valuations can be compared to independent positive
geometric letters at error \(O(e^{-c_3 r_j})\). Use the exact odd
residue dictionary modulo \(2^{B+1}\), with
\(B=\lfloor r_j/(2\log2)\rfloor\), losing \(O(2^B/Y_j)\) by interval
counting. A total above B is exponentially unlikely for the independent
letters. For those letters the centered log increment has moment
generating function at most \(e^{C s^2}\) for small positive s.
The exponential submartingale maximal inequality with
\(s=c_4 u_j/r_j\) bounds the displayed maximum event by
\(e^{-c_5u_j^2/r_j}\). This proves (3) without a factor for the number
of possible dates.

Now apply (2) and sum over j. Since \(u_j\le r_j\), the error in (2)
is absorbed by reducing the exponent. The result is at most
\[
    C\sum_{j=0}^{J-1}\exp(-c_6(t^2/r)\gamma^{-j/2})
                       \ll\exp(-c_7 t^2/r).
\]
Use \(\gamma^{-j/2}\ge1+c_8j\) and \(t^2/r\ge1\). This proves (1).

## 2. Least ancestors and cylinder information

Fix an odd nonperiodic unit a, i.e. \(3\nmid a\) and \(U^i(a)\ne a\)
for every \(i>0\). Write \(h_x\) for the relative natural density among
odd starts of the basin of x, meaning the starts whose U-orbits ever visit
x. At a positive unit, the input from paper 12 gives \(h_x\ge c_0/x\)
for an absolute \(c_0>0\). The depth-n inverse law at a has probabilities
\[
        p_n(x)=h_x/h_a\quad(U^n x=a),\qquad I_n=-\log p_n(X_n)
\]
for its sampled point \(X_n\), by odd-parent harmonicity. Define
\(m(x)\) to be the least positive odd ancestor of x, allowing x itself.

The following bound concerns a **genuine inverse ray**, with no
independence assumption on its steps,
\[
       \Pr\{\log(m(X_n)/a)>Dn+t\}\ll h_a^{-1}e^{-c F(n,t)}.
                                                               \tag{4}
\]
To prove it set \(R=a e^{Dn+t}\). For any finite collection of
depth-n points x with \(m(x)>R\), every start in one of their basins
has all its values above R through that point. Afterwards it reaches
a within n odd steps. Its first landing at or below R therefore belongs
to \(A=\{y\le R:\ y\text{ odd},\ \tau_a(y)\le n\}\). Apply (1) to
this A and (2) to sources from a growing initial interval. Since
\(R^{-c_1}\le e^{-c_1t}\), the right side of (4) follows after division
by \(h_a\). The basins are disjoint because a is nonperiodic, so taking
the supremum over finite collections suffices. This avoids using
countable additivity of natural density.

For positive mass x one has \(h_x\ge c_0/(2m(x))\). If the minimum
ancestor is a unit, its whole basin suffices. Otherwise its next U-value
is a unit at most \(2m(x)\), still in the basin, because x itself has
positive mass. Consequently (4) gives
\[
 \Pr\{ I_n>Dn+\log(2a h_a/c_0)+t\}\ll h_a^{-1}e^{-c F(n,t)}.
                                                               \tag{5}
\]
This also works with an adjusted fixed constant at a root whose path law
has cylinder probabilities uniformly comparable in both directions to
the natural law, as in [paper 12, §10.1](https://rstation.ai/problems/collatz/papers/12).

In particular for fixed a, some absolute \(s_0>0\) and all
\(0<s<s_0\), the pressure from the right satisfies
\[
 \sum_x p_n(x)^{1-s}=\mathbb E e^{s I_n}
     \ll_a (1+s\sqrt{n+1})\exp(s Dn + C s^2(n+1)).               \tag{6}
\]
To obtain (6) integrate the positive tail in (5) with weight
\(s e^{st}\), completing the square up to \(n+1\) and using the
exponential bound beyond it. The coefficient of the linear term in s
is the odd drift D.

## 3. Gaussian-scale orders

In addition assume the odd information central limit theorem from the
[PR 214 inverse information argument](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/ordinary/INVERSE_RAY_CYLINDER_INFORMATION.md),
including its dependencies. In its notation
\((I_n-Dn)/\sqrt n\Rightarrow N(0,2(\log2)^2)\).
Then for each fixed \(\lambda>0\),
\[
    \sum_x p_n(x)^{1-\lambda/\sqrt n}
       =\exp\!\left(\lambda D\sqrt n+
                    \lambda^2(\log2)^2+o(1)\right).              \tag{7}
\]
Indeed (6) with \(2\lambda/\sqrt n\) implies uniform integrability of
\(\exp(\lambda(I_n-Dn)/\sqrt n)\) along large n. Weak convergence
identifies the expectation. In particular for this moving order the
Rényi entropy is \(Dn+\lambda(\log2)^2\sqrt n+o(\sqrt n)\).
Similarly the ordinary Shannon entropy divided by n tends to D because
\(I_n\ge0\) and (5) gives uniform integrability after division by n.

## 4. Why the direction matters

A corresponding exponential lower-deviation bound would already
control deterministic convergence times. For instance, suppose for
this a that \(\Pr(I_n\le Dn/2)\le C_a e^{-c n}\). For any unit x with
\(U^n x=a\), either its cylinder has mass below \(e^{-Dn/2}\) or it
is counted in that tail. In either case \(c_0/(x h_a)\le C'_a e^{-c'n}\),
giving \(n\ll_a\log(2x)\) for every such x. A nonunit start adds just
one preliminary step. Neither (4) nor (5) proves this. They also leave
open the physical upper tail of \(X_n\), since a low ancestor can feed
a very high excursion.
