# Keeping visible input bits inside the same affine launch

**PROPOSED.** In the constructions of [LAUNCH](LAUNCH.md) and [SWITCH](SWITCH.md), each used input bit can additionally be recovered by reading **one fixed digit** of the positive integer $X$. The digit is exactly that bit. Different variables use disjoint positions. Any prescribed polynomial number of copies can be made visible. The cost is polynomial in the number of requested copies and the previous bound on the length. The result is nonuniform and inherits the respective hypotheses of the two notes. The map from $x$ to $X$ is still integer-affine with nonnegative coefficients. The digit projection applies in the inverse direction only.

The orbit remains ordinary $T(2z)=z$, $T(2z+1)=3z+2$. Both the prediction bit and the first descent by binary length still equal the requested answer. This extra property is useful for distinguishing information that is present in the launch from information that is usable repeatedly inside the computation.

## 1. A two-point erasure with controllable low digits

Let $d\ne0$ be a signed integer divisible by four with $|d|\le 2^b$, and let $u=v_2(d)$. For the inputs $Z,Z+d$ require identical endpoints and counts and a freely translatable common output. We may prescribe **any** first $u+1$ parities for $Z$, with the clock and count of the erasure fixed in advance as functions of $b$.

Use the first $u$ parities as prescribed on both inputs. The difference becomes the odd integer $e=3^q d/2^u$ with $q\le u$. For the next six steps choose two word constants $a,c$ of common count $t$ such that

$$
       3^t e+c-a\equiv0\bmod64,\qquad 3^t\nmid c-a ,
$$

with $a$ of the prescribed next parity. All 64 cases (odd residues modulo 64 and both prescribed parities) have such a choice, by **choices** in [tags.py](tags.py). The signed difference $v=(3^t e+c-a)/64$ is nonzero for every lift. Its bit length is $O(b+1)$. Apply the contraction and sign adjustment in LAUNCH §3 to reach difference one.

To see explicitly that the layout is fixed, take $P=100(b+1)$, a bound on the steps so far. Indeed $|e|\le 3^b2^b$, $|v|\le2^{3b+6}$, and the contraction needs at most $4(3b+6)$ moves of length at most three before the eight-step orientation change. For totals $l,s$ add $P-l+2s$ loops of type $(5,2)$ and $5P-s-2(P-l+2s)$ loops of type $(2,1)$ at difference one. The numbers are nonnegative. This makes $11P$ steps and $5P$ odds. Finish with $2,3\mapsto2,2$ in four steps with two odds. As always, the backwards lift makes the terminal anchor free. Thus the marker for $x_i$ starts with displacement $d x_i$ and erases it completely in $11P+4$ steps with $5P+2$ odds.

## 2. Simultaneous small residues

Prepend such markers to the body of LAUNCH §4, **after** the eight-step word and the all-odd ascent. Allow one copy of the entire marker list for each of the twelve candidate initial words. Use $m$ for the total number of markers including these copies. Set

$$
               R=256m\,2^h,\qquad H=R^{m+1},\qquad
               b=\lceil\log_2(4H)\rceil.
$$

Here $h=0$ suffices, or use the relative precision of LAUNCH. The total added body length is $O(m^2(1+h+\log(m+1)))$. The total clock and count are fixed before choosing the displacements. Use the new totals for the ascent and deadline and set $N=2^{n+1}$ as before. Shrink the original formula or switch coefficients using twice the previous subdivision count, allowing $N/(256\cdot2^h)$ of total variation there. In the switch construction use polynomially bounded $2^h$, as required for its size bound.

For marker $i$ let $a_i,q_i$ be the total clock and count before it, starting from the actual launch. Its coefficient is $\alpha_i d_i\bmod N$ with $\alpha_i=2^{a_i}3^{-q_i}$. Choose the signed $d_i$ **backwards in marker order**. For each later marker $j$ the position $s_j=a_j+v_2(d_j)$ is already fixed. For $l=0,\ldots,H$ consider the vector of residues of $4l\alpha_i$ modulo

$$
                          N,\qquad 2^{s_j+1}\quad (j>i).
$$

Split every residue circle into $R$ equal intervals. There are at most $R^m$ cells. Subtract two points in one cell in the order giving a nonnegative representative at modulus $N$. This selects a nonzero $d_i$ divisible by four with $|d_i|\le4H$. Its contribution is at most $N/R$ at full precision and has a signed representative of magnitude at most $2^{s_j+1}/R$ at each later position. At position $s_i$ its own residue is exactly $2^{s_i}\bmod 2^{s_i+1}$. All terms entering after marker $i$ vanish at this precision.

## 3. Avoiding carries at the visible digits

For each marker use its designated initial eight-step word from the twelve alternatives. Work **forwards** through the markers to set their reference parities with every input variable zero. Once the earlier reference words are fixed, the next $u+1$ parities can specify the next $u+1$ raw binary digits of the zero-input launch arbitrarily. Indeed, at date $t$ adding $2^t$ to the raw launch preserves all earlier parities and toggles the current one by odd multiplication. This bijection is triangular. The construction in §1 provides the prescribed parities without changing any layout parameter.

At marker $i$ require the three digits from positions $s_i$ down to $s_i-2$ of the constant launch to read 010, possible since $u\ge2$. Under the designated initial word the residue below position $s_i$ is then between $2^{s_i-1}$ and $3\cdot2^{s_i-2}$. Earlier markers on arbitrary inputs perturb it by at most $m2^{s_i+1}/R\le2^{s_i}/128$ in signed representatives. They cannot cause a carry or borrow across position $s_i$. The marker itself contributes exactly $2^{s_i}x$ modulo $2^{s_i+1}$ for its bit $x$. The designated digit therefore reads $x$ on every assignment.

Different markers may have been prepared for different initial words. A marker's own local choices are fixed once, by consulting its designated prefix and the actual earlier reference words. No assertion is needed about its visible digit under other prefix choices. The erasure, count and coefficient bounds hold regardless. Finally choose the actual initial word by the gap argument of LAUNCH §4. The copy of the list prepared for this word supplies the literal projections. All other copies are harmless. The total variation from both the markers and original terms is at most $N/(128\cdot 2^h)$.

The multidimensional pigeonhole step gives existence and may take exponential time to search. The selected integers have polynomial descriptions when the final length is polynomial. No uniform efficient selection algorithm is claimed. These visible raw bits are erased locally, so the proof does not give rereading of unknown computed answers.

Run **python3 -B tags.py** in this directory. It checks the six-step finite input, 576 signed marker instances with direct positive lifts and small examples of the final carry bound. The simultaneous existence argument is mathematical and was not exhaustively implemented.
