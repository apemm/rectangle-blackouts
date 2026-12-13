# Witnesses on nearby grids

These examples are lower bounds. The [independent checker](check_search.py) builds every rectangle from perpendicular sides and checks that the presentations are distinct. It uses the table itself, so the original run logs are unnecessary. The random search used diagonals. Grid coordinates start at zero and the bit for column \(x\) and row \(y\) is \(hx+y\), counting from the low bit.

| Grid | Size | Hexadecimal mask |
|---|---:|---|
| 8 x 10 | 19 | 49501012800214A48083 |
| 8 x 11 | 21 | A0890202028202061C7041 |
| 8 x 12 | 22 | C9241201040202060C183060 |
| 8 x 13 | 23 | 486024408082808080C030180F |
| 8 x 14 | 25 | 70180C06020301020204091224C1 |
| 8 x 15 | 26 | 38206342060404040409821014809 |
| 8 x 16 | 27 | 81010D481840404080C0602010302682 |
| 9 x 9 | 19 | 18260100C03A040201905 |
| 9 x 10 | 20 | 3041A04020100C018048364 |
| 9 x 11 | 22 | 405061C281008040305020826 |
| 9 x 12 | 23 | C03C02208040201018840208907 |
| 10 x 10 | 21 | 6310004418004010C101006E2 |
| 10 x 11 | 23 | 1B6800090040180401086029004C |
| 11 x 11 | 24 | 23200A02C000460008184100000976 |

The [8 by 11 proof](eight_eleven.md) excludes a further point there. In particular the proposed cost of three columns per extra point over the boundary cross would give \(8+14-1+\lfloor(14-3)/3\rfloor=24\) at \(8\times14\). The displayed board has at least 25. No restriction to double columns was used.

Run the verification with assertions enabled.

~~~sh
python research/001/check_search.py
~~~
