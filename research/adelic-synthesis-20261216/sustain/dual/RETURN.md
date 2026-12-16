# A wrong branch can return only at rapidly increasing lengths

**PROPOSED elementary lemma.** Use the two affine maps
$$
       f_b(x)=(3^b x+b)/2,\quad b\in\{0,1\}.
$$
We compare two paths that use prescribed branch words, over a field of characteristic zero. Neither path has to be integral, real, or even rational initially. The conclusion is about an interval of dates, stronger than a bound on their density.

## 1. The denominator at a split

Suppose two such paths agree at time t, use **different bits** at t, and agree again at $t+m$ with $m\ge1$. Write the two m-step maps at t as $(3^a x+C)/2^m$ and $(3^b x+D)/2^m$. Then the common input is a rational
$$
                 w=(D-C)/(3^a-3^b).
$$
Indeed C and D have opposite parities, each matching its own initial bit, so they differ, forcing $a\ne b$. Consequently
$$
          1\le -v_2(w)=v_2(3^{|a-b|}-1)\le 2+\log_2 m.           \tag{1}
$$
For odd exponent the valuation is 1. For exponent twice an odd number it is 3 by factoring the difference of squares, and every additional squaring adds one. The result also covers the one-step merger of the two branches at $-1/2$.

From any rational of negative 2-order each branch decreases this order by exactly one, independently of all intervening bits. In particular if a second split from an agreement occurs h steps after the first and merges after $m'$ steps, then
$$
                        m'\ge 2^{h-1}.                           \tag{2}
$$
For paths agreeing outside a sparse set, this is a severe constraint.

## 2. A single short interval of wrong symbols

Consider two paths on dates $0,\ldots,L$ with different values on at most E dates. On the interval from the first to last agreement their bit words differ only inside one interval of length at most
$$
                      E+2+\log_2(E+1).                           \tag{3}
$$
Indeed every split from equality has its next agreement within $E+1$ steps. By (2), the last split starts within $1+\log_2(E+1)$ dates of the first one. All differing symbols between agreements belong to these split-to-return intervals. If there are no splits the words already agree. At most E initial and terminal dates altogether are lost if there is an agreement. Thus for $E=o(L)$ one needs at most three short exceptional intervals in total, even if each interval contains many changes. This is the feature needed in a fixed-dimensional Diophantine argument.

## 3. Local modular version

For comparison the same separation holds over any odd modulus M on a short window. Suppose the first split has length m, the next starts h dates later with $h\ge m$, and its length is $m'$. If
$$
                           M> 3^{m+h+m'+2},
$$
then (2) still holds. To check this, let the two split equations in their own initial variables be $A x=B$ and $A' x'=B'$, with B and $B'$ odd. Along one of the words take $2^h x'=3^q x+F$. The bounds $|A|,|B|\le 3^m$, $|A'|,|B'|\le3^{m'}$, $0\le F\le3^h$ follow by composition. If A or $A'$ is zero the corresponding nonzero right side is too small to vanish modulo M. Otherwise
$$
                   A'(3^q B+AF)-2^h A B'\equiv0\pmod M .
$$
Its size forces equality over the integers. This gives exactly the rational transport of the two split inputs, so the proof of (2) applies. No inverse of A modulo M is required.

This note gives no general prohibition of differing branch words. It rules out a particular mechanism by which characteristic-zero orbit approximations could conceal many separated parity mistakes. See [Local lifting](LOCAL.md) for the use with different prime-power fits on a single trajectory.
