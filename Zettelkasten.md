---
icon: 📥
vf_pinned: true
---

> [!TLDR] Welcome to your Zettelkasten, home of your network of Atomic Notes
> > The primary goal in this workspace is to process fleeting and unfiled literature notes from the right panel into atomic notes in the left panel.
> 
> ### THE METHOD
> 1. Fleeting notes get rewritten to atomic notes, keeping the original wording of the thought as reference, then are tagged `#atomic`
> 2. `#literature/unfiled` notes are linked to from new atomic notes, then retagged `#literature` for long-term reference
> ```mermaid
> flowchart TD 
>     subgraph SYSTEM INPUTS
>         Fleeting@{ shape: docs, label: "#Fleeting" }
>         Literature@{ shape: docs, label: "#Literature" }
>     end
>     
>     Atomic@{ shape: database, label: "#Atomic Notes" }
>     IsAtomic@{ shape: braces, label: "Atomic, teachable unit of knowledge?" }
>     DDDD@{ shape: processes, label: "Delete/Delegate/Defer/Do" }
>     
>     Fleeting ==> IsAtomic 
>     IsAtomic ==>|yes: process into| Atomic
>     IsAtomic -->|no: do it| DDDD
>     Literature ==>|reference from| Atomic
> ```


