# Four-row dominant principal part

`four_row_principal_part.txt` is the numerical output of the computation of the principal part
for Corollary "four-row growth". For the exact `P4/Q4` in `four_row_recurrence.json`, let `r` be
the positive dominant pole, write `rho = 1/r`, and let `H(z) = P4(z)(1-z/r)^5/Q4(z)`, extended
analytically at `r`. Then

```
c_j = (-r)^(5-j) H^(5-j)(r)/(5-j)!,       1 <= j <= 5,
B(m) = sum(j=1..5, c_j binomial(m+j-1,j-1)),
a_4(m) = rho^m B(m) + O((1000/341)^m).
```

The 5 `c_j` are coefficients in this **binomial basis**, and they are not the coefficients of
the ordinary powers `m^j` or `m^(j-1)`. In particular the leading coefficient of the degree-4
polynomial `B` is `c_5/24`, approximately `0.0000816109707754112490336898789612`.

The file contains rounded decimals and diagnostics. It has no exact algebraic numbers, no full
interval certificate and no explicit uniform remainder constant. The printed lower and upper
endpoints look equal since both are rounded to the same 30 significant digits, and they do not
assert a zero-width interval. The `c_j` have about 16 significant digits. Finite samples of the
scaled error do not bound the big-O constant for all widths, so these rounded decimals should not
be used to generate exact integer sequence terms.
