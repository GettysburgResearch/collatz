# One smaller tripling pair cannot settle a whole separating dyadic class

Write \(T(x)=x/2\) on even inputs and \(T(x)=(3x+1)/2\) on odd inputs. A natural induction would transfer the two ordinary components of \(q,3q\) to those of one smaller \(p,3p\), possibly in reverse order. It could allow arbitrarily large excursions at an individual transfer and arbitrarily many recursive transfers. We show this cannot prove the tripling comparison on **even one** of the dyadic classes on which the directed-separation theorem of paper 225 applies, when all transfers are identities of nonconstant affine functions and terminal numerical pairs have bounded grade discrepancy. The obstruction has size proportional to the bit length. Allowing more than one charged pair on a route changes the argument.

## The clock and odd-count quantity preserved by both contacts

For a positive integer \(x\) reaching 1, define \(E(x)=2a-t\), where \(t\) steps with \(a\) odd departures take \(x\) to 1. The \(1,2\) cycle makes this independent of the choice of visit. Multiplication step by step gives
\[
 E(x)\ge-\log_2 x,
\]
since each odd step multiplies the input by at most 2 and each even one halves it. This is the standard-component estimate in the [terminal corner analysis](../creative/CORNER_MERGER_COST.md), with the opposite sign convention.

Define \(D(q)=E(3q)-E(q)+2\) when both inputs are standard. Suppose that on a nonconstant arithmetic progression, ordinary words equate a forward iterate of an affine input \(x\) with a forward iterate of \(y=\alpha x+\beta\). The same statement covers any finite undirected ordinary word when its path is written from the two sources to a common descendant. Write \(\alpha=2^a3^b>0\), as forced by equality of the slopes. If the paths from \(x,y\) have clocks \(t_x,t_y\) and odd counts \(j_x,j_y\), equality of slopes gives \(j_x-j_y=b,\ t_x-t_y=-a\). Therefore \(E(x)-E(y)=2b+a\) whenever both reach 1.

Apply this calculation to \((q,3q)\) and \((p,3p)\). A contact on each corresponding arm has the same slope ratio, so **\(D(q)=D(p)\)**. With the arms reversed, the slope ratios acquire a factor of three and its reciprocal, giving **\(D(q)=-D(p)\)**. A direct affine ordinary fusion of \(q,3q\) has \(D(q)=0\). Consequently every chain of single-pair transfers terminating at known standard numerical pairs of bounded \(|D|\), or direct affine fusions, has the same bound on its starting \(|D|\) when both inputs are standard. In the case of a direct fusion with one standard input, that input also certifies standardness of the other. Neither the number of transfers nor their physical heights enter.

## Every relevant dyadic class has a family escaping that bound

Fix a class of positive odd \(q\bmod 2^k\), \(k\ge1\), for which \(T^k(q)\) and \(T^k(3q)\) are distinct affine functions of the unread integer. Equal functions already give an ordinary merger. The [two-slope steering argument of paper 225](https://rstation.ai/problems/collatz/papers/225/v1) refines the class to one where after a common clock \(s\) the two values, in some order, are \(X,X-d\) for a fixed positive integer \(d\). Here \(X=A+3^g z\) as the new unread integer \(z\) varies. Each endpoint is a unit modulo three because both original starts are odd and any odd departure followed by any number of halvings has unit output.

For completeness, if the two current functions are \(x,3^h x+c\), \(h>0\), make a nonzero even \(c\) odd by making both arms even until its powers of two have been removed. At \(c=0\) make both odd once to get \((1-3^h)/2\ne0\). With \(c\) odd, taking the lower-slope arm odd and the other even replaces the pair of parameters by \((h-1,(c-3^{h-1})/2)\). The exceptional final state \((1,1)\) uses lower-arm parities even, even, odd, odd, through \((2,2),(2,1),(1,-1),(0,-1)\). Each parity choice is a true binary refinement since the slope in the unread parameter is odd. A nonzero offset at equal slope is the desired conclusion.

Powers of two run through all units modulo \(3^g\). Thus for an entire unbounded progression of \(H\), choose the positive ordinary rank with \(X=2^H\). One original arm now certainly reaches 1. Write \(P_H\) for the number of odd departures of the **signed integer** \(-d\) through clock \(H\). Its trajectory stays negative. Lifting its first \(H\) parity bits gives
\[
 T^H(2^H-d)=3^{P_H}+T^H(-d).
\]
This is a positive ordinary integer less than \(3^{P_H}\) when \(2^H>d\). On the negative path, absolute value multiplies by at most \(3/2\) on an odd step and exactly \(1/2\) on an even step. Its terminal absolute value is at least 1, hence \(3^{P_H}d\ge 2^H\).

If the second original arm misses 1, the pair already disagrees. Otherwise both are standard. At the slope tie the native odd counts satisfy \(j_q=j_{3q}+1\), since the upper initial slope was three. Hence \(|D(q)|=|E(2^H-d)-E(2^H)|\), and
\[
 |D(q)|\ \ge\ (2-\log_2 3)P_H
 \ \ge\ \left(\frac{2}{\log_2 3}-1\right)(H-\log_2 d).
\]
The first inequality uses \(E(2^H)=-H\) and the terminal bound above. The original \(q\) is a fixed positive affine function of \(2^H\), so \(H=\log_2 q+O(1)\). There is no assumption on negative Collatz convergence, and the result holds whether or not the positive conjecture is true.

In particular, a whole such dyadic class cannot be certified by the proposed single-pair recursion with bounded terminal discrepancy. If the always-standard arm met the other through such a certificate, it would violate the displayed inequality for large \(H\). This also applies to nonuniform choices among infinitely many affine contact templates, when each chosen pair of physical identities holds as an identity on a nonconstant progression. An ordinary coincidence valid only at one numerical rank need not balance slopes and need not preserve \(D\).

As a short instance, \(q=(4^k-1)/3\) has \(E(q)=2-2k\), and \(3q=4^k-1\) takes \(2k\) odd steps to \(3^{2k}-1\). If this latter start reaches 1, \(|D(q)|\ge(4-2\log_2 3)k\); if it misses 1 then \(q,3q\) disagree. The general construction puts the obstruction into **every** nonfused dyadic class, with either orientation.

The earlier [corner analysis](../creative/CORNER_MERGER_COST.md) gave an error bound at a fixed terminal family, and [paper 228](https://rstation.ai/problems/collatz/papers/228/v1) gave time and height obstructions for smaller-cofactor tests. Here the invariant rules out arbitrarily long *recursive paired* transfers, with no height cap, on each prescribed nonfused dyadic class. The forced ranks above are sparse. An almost-cover with exceptional count too small for the directed-separation lower bound, several charged pairs, and numerical contacts away from their affine identities remain possible. [Exact replay](check_paired_descent_obstruction.py).
