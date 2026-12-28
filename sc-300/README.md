# Who is in the MFA pilot?

Use the [pilot roster](PilotUsers.csv) and [Conditional Access guide](conditional-access-guide.pdf). This is a paper exercise with fictional accounts. You do not need a tenant.

1. Count unique employees in CA Pilot. List the IDs that also belong to Emergency Access.
2. Exclude members of Emergency Access. Count the remaining employees and identify those marked No for MFA registration.
3. The pilot policy is in report-only mode. Does this policy enforce MFA? Explain why the registration field alone cannot tell you what happened during a sign-in.

<details>
<summary>Check the roster</summary>

11 employees are in CA Pilot. E04 and E19 are also in Emergency Access, leaving 9 in scope. E03, E09 and E17 need registration follow-up. Report-only evaluates this policy without enforcing it. Another policy can still apply.

</details>

[Check your group in the SC-300 simulator](https://examitlab.com/labs/sc-300#access-worksheet).
