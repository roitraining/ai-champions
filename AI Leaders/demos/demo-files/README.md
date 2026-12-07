# AI for Executives: demo files

Files for the five instructor-led demos, plus three take-home handouts. ROI Training. Everything is fictional: Lakeside Freight, its people, its rates, its customers and its code. No real company, secret, or key appears anywhere here. Windows only.

## Set up

Open PowerShell in this folder (in File Explorer, open `demo-files`, click the address bar, type `powershell`, press Enter). Then run the machine check, and build the demo folders:

```
powershell -ExecutionPolicy Bypass -File .\setup\check_trainer_machine.ps1
powershell -ExecutionPolicy Bypass -File .\setup\prepare_class.ps1
```

`-ExecutionPolicy Bypass` is there because many Windows laptops block scripts by default. It applies to that one command and needs no administrator rights. The second command builds working copies for all five demos in `C:\demo\`, copies each request text to `C:\demo\requests\`, and writes `C:\demo\reset.ps1`. You delete `C:\demo` after class. Nothing in this folder is ever edited by a demo.

## The five demos

| Demo | The one thing to land | Working folder |
|---|---|---|
| 1 | Claude Code does the work. A chatbot only talks about it. | `C:\demo\lakeside-d1` |
| 2 | "Done" and "all tests pass" do not mean your business rules were followed. | `C:\demo\lakeside-d2` |
| 3 | Ask for proof you can watch, not reassurance. | `C:\demo\lakeside-d3` |
| 4 | A rule written once as an automatic check is enforced on every change. | `C:\demo\lakeside-d4` |
| 5 | Your most urgent problem has a safe first step. Start there. | `C:\demo\lakeside-d5` |

Reset any demo from any folder: `powershell -ExecutionPolicy Bypass -File C:\demo\reset.ps1 -Demo 2`

## What is in each folder

| Folder or file | Used by | What it holds |
|---|---|---|
| `lakeside-api/` | Demos 1, 2, 4 | A tiny fictional shipping-price project. The demos work on copies. |
| `demo1-claude-acts/` | Demo 1 | The request to paste, and an example of what chat said |
| `demo2-done-is-not-right/` | Demo 2 | The request to paste, and a backup request |
| `demo3-data-boundary/` | Demo 3 | A fictional customer file and the rule that blocks Claude from reading it |
| `demo4-enforced-rule/` | Demo 4 | The request, a backup request, and the automatic pricing-rule check |
| `demo5-first-pilot/` | Demo 5 | A fictional team description and the prompt to paste |
| `setup/check_trainer_machine.ps1` | all demos | Checks Python, Git, Claude Code, and that Claude Code is signed in |
| `setup/prepare_class.ps1` | all demos | Builds and tests the working folders. Run it again to reset. `-Demo 2` resets one. |
| `setup/new_sample.ps1` | used by `prepare_class.ps1` | Makes a fresh git copy of the sample project |
| `handouts/` | take-home | The question card, the value-and-risk grid, and the expectations statement, each as `.docx` and `.md` |

## Notes

- Claude words things differently each time. The numbers in the reveals do not change.
- The demos use a live model and spend usage on the signed-in seat.