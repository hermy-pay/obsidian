---
up:
  - "[[Home]]"
icon: 📋
vf_pinned: true
---

> [!TLDR] These are the Next Actions of your current projects
> > This workspace is where you actually get work DONE. It is a distraction-free space with document headings and footnotes on the right, the tree and properties on the left.
> 
> To avoid distraction and overwhelm, each project's first unchecked checkbox is shown in this table, allowing an overview of exactly what is next up.
> The progress bar indicates how far through the project's checkboxes you are.
> All projects without the state of `done` appear here by default, though you can and should customise the query to suit you.

> [!NOTE] NEXT ACTIONS
> ```dataview
> TABLE WITHOUT ID
>     split(filter(file.tasks, (t) => !t.completed)[0].text, "\n")[0] AS "Action",
>     file.link + "<br/>_" + state + "_" as "Project",
>     "<progress value='" + Progress + "' max='100'></progress> " + round(Progress) + "%" as "Progress"
> FROM 
>     #project
> AND 
>     -"Resources/Meta/templates"
> AND -"Archive"
> WHERE 
>     state != "done"
>     AND start
>     AND start <= date(today)
>     AND length(filter(file.tasks, (t) => !t.completed)) > 0
>     
> FLATTEN 
>     (
>         length(filter(file.tasks.completed, (t) => t = true))
>         / length(file.tasks.toal) * 100
>     ) as "Progress"
> SORT 
>     due ASC
> LIMIT 10
> ```
