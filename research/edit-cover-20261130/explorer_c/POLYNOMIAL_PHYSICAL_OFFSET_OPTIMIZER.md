# A polynomial physical optimizer at an arbitrary positive terminal

For a positive odd terminal \(z\) and odd depth \(m\), find the largest real normalized inverse offset
\[
     \beta=\sum_{i=1}^m 3^{i-1}2^{-E_i}
\]
over all true positive inverse exponent words, with arbitrary raw clock \(E_m\). The outer leaf may be any odd positive integer or may be required to be a ternary unit. The algorithm below simultaneously constructs both unique winners, their full outward words, actual sources and raw clocks, at every depth through \(Q\). It uses \(O(Q^3)\) elementary integer and actual trajectory operations on numbers of \(O(Q+\log(2z))\) bits for positive \(Q\). The terminal is any supplied ordinary positive odd integer. No native starting trajectory is part of the input.

The earlier [finite residue dynamic program](../coordinator/EXACT_NORMALIZED_OFFSET_OPTIMIZER.md) is an independent exact reference. The [scalar crossing algorithm](../explorer_b/LINEAR_CLOCK_OFFSET_WITNESSES.md) independently gives polynomial strict-comparison decisions at a supplied native source. Here the output is the actual *global maximum* at an arbitrary positive terminal. Weaver’s inverse-minimum comparisons establish division and source rigidity on specified valuation-word families, including the no-consecutive-twos language. Weaver’s least-peak problem minimizes the physical peak with both clocks free. [Inverse minima](https://rstation.ai/problems/collatz/papers/1) · [Least meeting peak](https://rstation.ai/problems/collatz/papers/213).

## How the next sources are selected

A nonunit terminal admits no positive-depth odd word. At depth zero the unique path is empty. For a unit \(z\) begin with its depth-zero unit winner \(w=z,s=0\). At each subsequent depth \(m\), let \(w,s\) now denote the unit winner and clock at depth \(m-1\).

For either choice of the next outer restriction, the default candidate is the least-exponent admissible parent \(I_e(w)=(2^e w-1)/3\), with clock \(s+e\). Also test the following ordinary binary prefixes of \(w\), in descending order of \(b\).
\[
  1\le b\le s-m,\qquad
  \left\lfloor w/2^b\right\rfloor=3y,\qquad y>0\ \text{odd}.
\]
Enforce the specified unit restriction on \(y\) and test its actual forward trajectory. It must reach \(z\) in exactly \(m\) odd steps with total raw clock exactly \(s-b\). The first successful candidate is the new winner for that restriction. If every such test fails, use the default parent. At the next depth retain the **unit** winner as the reference even when the ordinary and unit winners differ.

To prove this, put \(B\) for the previous unit maximum and \(B'\) for the current maximum with the chosen final restriction. Extending the previous winner gives \(B'>B\). The first \(m-1\) positions of every candidate have unit outer source, so the gain from \(B\) to a current winner of clock \(s'\) is at most its final term, \(3^{m-1}2^{-s'}\). The two affine identities for the winners give
\[
            0< 2^{s'-s} w-3y\le1.
\]
If \(s'\ge s\), the difference is an integer and is exactly one. Oddness forces \(s'-s\ge1\), and the actual odd step from \(y\) goes to \(w\) with that exponent. Only the least admissible exponent on this same final parent branch can maximize. If \(s'=s-b<s\), then \(w=3\,2^b y+c\) with \(0<c<2^b\) and odd \(c\), giving precisely the enumerated binary cut. Also \(s-b\ge m\).

At this fixed depth maximizing \(\beta\) is equivalent to minimizing \(y2^{-s'}\). A successful binary cut gives
\[
    y2^{-(s-b)}
       =\frac{w}{3\,2^s}-\frac{c}{3\,2^s},
        \qquad c=w\bmod 2^b\ge1.
\]
The default parent has the same formula with \(c=2^{-e}<1\). Hence every genuine cut beats the default. The remainders \(w\bmod2^b\) are nondecreasing in \(b\). Two distinct successful cuts cannot have equal remainders because their two quotients \(\lfloor w/2^b\rfloor=3y\) are odd. This proves the descending selection rule and supplies the full outward word by reversing the genuine forward exponents. [Previous finite clock and adjacent-depth comparisons](LINEAR_OPTIMIZER_CLOCKS_AND_A_FIXED_ORDINARY_CORE.md).

There are \(O(m)\) cuts at depth \(m\), since \(s\le4(m-1)\), with the sharper \(s\le3(m-1)+3\) available. Each surviving candidate takes at most \(m\) ordinary odd-map iterations to test. The physical source is \(O(z(8/3)^m)\) for the maxima and smaller than the preceding unit winner for every binary cut. Over at most \(m\) odd steps a positive source grows by at most a factor \(2^m\), giving the stated bit sizes and operation count. The word reconstruction and the exact dyadic offset fit within this bound. The simultaneous search can stream the output levels. [Subternary physical bound](SUBTERNARY_PHYSICAL_SIZE_OF_OPTIMAL_INVERSE_LEAVES.md).

## When prescribing the outer ternary residue forces its exact integer

There is also a two-candidate consequence for modularly restricted optimization. Fix the preceding unit winner \(w,s,B\) and a residue \(a\bmod3^k\), with \(k\ge1\). Use the representative \(0\le a<3^k\), and suppose \(3^k>2^s z/3^m\). For unit-leaf output assume \(3\nmid a\); the all-odd version allows any residue. In this residue class the largest reward is achieved by one of these two physical sources.

- the least-exponent parent \(I_e(w)\) in the residue, where \(2^e w\equiv1+3a\pmod{3^{k+1}}\);
- the integer \(a\) itself, when it is a positive odd source of a genuine depth-\(m\) path to \(z\).

The parent exists since powers of two generate the units modulo \(3^{k+1}\); its own reward is strictly above \(B\). Every other word whose reward exceeds \(B\) has a unit penultimate-depth source \(w'\) and clock \(s'\). If this penultimate word equals the previous winner it is another parent of \(w\); the least exponent in the prescribed residue dominates it. Otherwise the penultimate reward deficit is
\[
      3^{m-1}(w'2^{-s'}-w2^{-s})
              \ge 3^{m-1} 2^{-\max(s,s')}.
\]
Positivity of the deficit follows by uniqueness. The lower bound is dyadic integrality. To exceed \(B\), the final bonus \(3^{m-1}2^{-E_m}\) must beat this deficit. Since \(E_m>s'\), necessarily \(E_m<s\). The outer source then satisfies \(0<y<2^s z/3^m<3^k\), so the prescribed residue forces \(y=a\). This applies to every improvement above \(B\), including nonmaximal ones. The hypothesis holds in particular at \(k=m\) for all large \(m\) at fixed \(z\), by the subternary cap. The potentially very large discrete logarithm for the restricted parent is separate from the polynomial algorithm for the unrestricted maximizers.

Thus exhibiting any restricted reward which beats that explicit parent certifies an *actual* path \(U^m(a)=z\) from the prescribed ordinary representative. A supply of such improvements for standard representatives and arbitrary terminals is not established.

## Local replay

The checker reconstructed the ordinary output from the independent coordinator residue DP, and the unit output from a separate exact-rational residue recurrence. It tested every unit class modulo \(3^{m+1}\) at each \(1\le m\le7\), and replayed the returned ordinary states and words. This gave 6,558 comparisons of each kind, including 496 unit clock drops and 2,186 differing ordinary/unit outputs. Depth-100 planted all-one words at a more than 550-bit positive root, and the standard depth-100 all-two words at one, checked both output restrictions. [Polynomial optimizer](physical_offset_winner.py) · [Exact checker](check_physical_offset_winner.py).

The finite maximum computation applies to every supplied ordinary positive terminal. The open fixed-source problem still requires some depth at which the native word fails to maximize for every odd positive \(x>1\).
