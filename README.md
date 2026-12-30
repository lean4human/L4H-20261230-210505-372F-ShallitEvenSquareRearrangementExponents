# Even exponents are necessary for rearranging powers of two into squares

## Original statement

Call a nonnegative integer $n$ admissible if the decimal digits of $2^n$ can be rearranged to give $t^2$ for a positive integer $t$ that is not a power of two. Use every digit with its original multiplicity. No leading zero is allowed.

Every admissible exponent $n$ is even.

## Source or original work

Jeffrey Shallit gave the parity argument in the first comment when he introduced the sequence.

## Definitions and assumptions

Exponents are nonnegative integers. The root is positive. The excluded powers of two include $2^0=1$. The two decimal expansions must have equal lengths.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Jeffrey Shallit on rearranging decimal digits of powers of two into squares

https://raw.githubusercontent.com/oeis/oeisdata/faa633fea89877e0ae9f325dad0f9609bc33431e/seq/A337/A337252.seq

Paper 6b2ef6cdfe0c2a492dda9aff / 5 / root

SHA-256: 599cee1c3f17ca5ab29ea95e1d80586d0747565f5ff02aaec08a7ccca995b577

Jeffrey Shallit, OEIS A337252, revision forty nine, lines five and six, membership condition and the necessary parity in the first comment.

%N A337252 Digits of 2^n can be rearranged with no leading zeros to form t^2, for t not a power of 2.
%C A337252 n has to be even, since odd powers of 2 are congruent to 2,5,8 mod 9, while squares are congruent to 0,1,4,7 mod 9, and two numbers whose digits are rearrangements of each other are congruent modulo 9.
