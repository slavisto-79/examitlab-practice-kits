# Reconstruct a sign-in timeline

Open the [printable case](sign-in-worksheet.pdf) or [25 fictional sign-in events](SignIns.csv). Use 22 September 2026 from 02:00:00 UTC inclusive to 05:00:00 UTC exclusive.

1. Count the failed events in the window.
2. Group failures by source IP. Compare event count with distinct account count.
3. For the source affecting the most accounts, find the first later success for one of those accounts from the same IP.
4. Write a two-sentence handoff. Separate what the log shows from what would require more evidence.

<details>
<summary>Check the timeline</summary>

There are 20 failures. The source 10.20.1.15 has nine for one account. The source 198.51.100.23 has eleven across four accounts. The latter source records a successful sign-in for alex.novak@examitlab.com at 04:12:44 UTC. The later success at 04:19:27 is a different event. Review device and authentication details before drawing conclusions about account ownership.

</details>

[Check your findings in the SC-200 worksheet](https://examitlab.com/labs/sc-200#sign-in-worksheet).
