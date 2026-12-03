# Physical neighborhoods of a ninth multiple can protect its smooth core

Let the ordinary shortcut be \(T(2z)=z\), \(T(2z+1)=3z+2\). For every \(D\ge1\) there are arbitrarily large odd ternary units \(u\) with the following property. If \(T^t y=T^j(9u)\) for a positive integer \(y\), with \(0\le j,t\le D\), then

- \(y\ge(144u-1)/17>42u/5\).
- If \(3\mid y\), then \(y\ge9u\).
- The integer remaining after removing all twos and threes from \(y\) is at least \(u\), with equality only on the dyadic multiples of \(9u\).

The launch itself has smooth core \(u\). Thus a finite common-future search, even one retaining **every** genuine positive ancestor through the stated depths, cannot always force a smaller core, an ordinary integer below \((9u-1)/2\), or a triple below \(9u\) from the launch \(9u\). This covers the full radius-\(D\) neighborhood in the undirected shortcut graph, since vertices joined by a path in a functional graph have a common forward site at distances bounded by the path length. The construction allows \(D\) of order \(\log u\). It makes no assertion of a nontrivial cycle or bad orbit. In the valuation-two branch these controls allow a long initial excursion of \(9u\). They leave open methods using a later return, a second independently specified bad site, or a global sign condition.

Choose \(9u\equiv-1\pmod {2^{D+1}}\) and \(8u\equiv1\pmod {3^{4D+10}}\). These impose one residue class modulo the product. Representatives arbitrarily far out work, and one between one and two times that modulus gives \(\log_2u=O(D)\). The sites \(x_j=T^j(9u)=(3/2)^j(9u+1)-1\) are all odd for \(j\le D\). We may take any proposed source \(y\) odd, since an even source first removes all of its dyadic factors on its way to the odd meeting site.

Consider the true reverse word of \(t\) instructions, \(E(v)=2v\) and \(O(v)=(2v-1)/3\), from \(x_j\). Follow its first \(r=\min(j,t)\) ticks also from the signed reference \(-1\). Both values are congruent modulo \(3^{j-r}\) after those ticks, since each odd reverse instruction loses only one digit of the initial congruence modulo \(3^j\). The signed value is \(-d\), where \(1\le d\le2^e\) and \(e\) is the number of reverse doublings in these \(r\) ticks. Indeed an odd reverse instruction weakly decreases the magnitude at every negative integer. The physical endpoint is
\[
                  3^e(3/2)^{j-r}(9u+1)-d.                     \tag{1}
\]
If \(r=t\) and \(e+j-r>0\), the displayed leading term has higher ternary valuation than \(d\), because \(3^{e+j-r}>2^e\). Thus the odd source divided by its full ternary power is at least \((3/2)^{e+j-r}(9u+1)-1\ge9u\). When \(r=j\) and \(e=0\), the first \(j\) instructions exactly undo the ascent. All possible additional reverse instructions from \(9u\) are doublings. This handles that case at every depth.

It remains that \(r=j\), \(e\ge1\), and \(L=t-j\ge1\). Replace \(9u\) by the positive rational \(9/8\) in (1) at the end of those \(j\) inverse ticks. The virtual value is
\[
                       V_0=(17/8)3^e-d\ge35/8 .
\]
Continue the same \(L\) reverse instructions from this value. At tick \(k\), the virtual value \(V_k\) has denominator dividing \(2^{\max(3-k,0)}\). To see this, the difference between the physical and virtual sites initially has ternary valuation at least \(4D+12\). It loses at most one ternary digit per tick, so at every odd inverse instruction the virtual numerator is divisible by three in the dyadic rationals. Each inverse instruction also multiplies its input coefficient by two. Through tick three, \(V_k+1\ge(2/3)^k(V_0+1)>1\). All subsequent virtual values are positive integers, since a legal odd inverse at a positive integer requires an input at least two. Moreover \(8V_k\le17\cdot 6^D<3^{2D+3}\) and hence the true and virtual values have identical ternary valuation. Write this valuation at tick \(L\) as \(h\).

The physical source and virtual endpoint are the values of the same increasing affine transformation \(F\) at \(9u\) and \(9/8\). Its value at \(-1\) is at most \(-1\), because all real reverse instructions preserve that half-line. Its slope \(\lambda\) therefore satisfies
\[
 \lambda\ge(8/17)(V_L+1),\qquad y=V_L+\lambda(9u-9/8).
\]
For \(L=1,2\), writing \(b\) for the number of the last \(L\) inverse odd instructions gives \(\lambda=3^e2^L/3^b\ge4/3\), so \(y>9u\). For \(L\ge3\), the positive integer \(V_L\) gives the claimed lower bound \((144u-1)/17\). If \(3\mid y\), then \(V_L\ge3\) and the same inequality puts \(y>9u\). Finally \(V_L/3^h\ge1/4\) for every \(L\ge1\), including the two short cases. Consequently
\[
      y/3^h\ge \tfrac14+(8/17)\tfrac14(9u-9/8)
                  =(18u+2)/17>u .
\]
This proves the strict core conclusion away from the stated dyadic ray.

The [independent integer replay](check_ninth_neighborhood.py) enumerates every true positive reverse word through depth 24 for each corresponding ascent date and checks the three conclusions directly.
