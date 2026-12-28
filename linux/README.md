# Which orders appear twice?

Use a local shell with awk, sort and uniq. From this folder, read [the refresh](../pl-300/Sales-refresh.csv) without editing it. The sample uses plain comma-separated fields with no quoted commas.

1. Print the header. Find the order ID, quantity and unit price columns.
2. Skip the header and count occurrences of each order ID. Print only IDs occurring more than once.
3. Compute the revenue represented by the extra copies. Compare the complete rows with [the approved file](../pl-300/Sales.csv) before deciding whether to discard anything.

<details>
<summary>Commands and expected output</summary>

```sh
head -n 1 ../pl-300/Sales-refresh.csv
awk -F, 'NR > 1 {print $1}' ../pl-300/Sales-refresh.csv | sort | uniq -c | awk '$1 > 1'
awk -F, 'NR > 1 && seen[$1]++ {extra += $5 * $6} END {print extra}' ../pl-300/Sales-refresh.csv
grep -E '^2024-1-(0|1),' ../pl-300/Sales*.csv
```

2024-1-0 and 2024-1-1 each appear twice in the refresh and once in the approved file. One extra copy of each adds $275. The counter uses the one-line-per-order rule in this case. Use a CSV parser for data with quoted commas or embedded newlines.

</details>

[Practice more shell commands in a browser](https://examitlab.com/tools/linux-terminal). The browser terminal uses its own files.
