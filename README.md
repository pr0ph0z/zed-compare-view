# zed-compare-view

A Zed port of the VS Code extension [Compare View](https://github.com/tanchekwei/compare-view).
It opens two scratch files in a Zed diff view, so you can paste two texts and compare them.

## Why this is not a Zed extension

Zed extensions run as WebAssembly. They can add languages, themes, language servers,
debug adapters, MCP servers and slash commands. They cannot add command palette
commands, open tabs or open a diff view.

This tool uses Zed features that already exist:

- `zed --diff <old> <new>` opens a side-by-side diff view.
- A global Zed task runs the script.
- A keybinding runs the task.

## Install

```sh
./install.sh
```

The script does these steps:

1. Links `bin/zed-compare-view` to `~/.local/bin`.
2. Copies `zed/tasks.json` and `zed/keymap.json` to `~/.config/zed/`.
   If a file exists already, the script does not change it. Merge the entries by hand.

## Use

| Keys (macOS)      | Task                           | Result                                                                 |
| ----------------- | ------------------------------ | ---------------------------------------------------------------------- |
| `cmd-alt-shift-d` | `compare view: create`         | Opens an empty diff view and an empty left tab. The left tab has focus. |
| `cmd-alt-shift-v` | `compare view: from clipboard` | Puts the clipboard text on the left side and opens the diff view.      |

You can also run the tasks from the task picker (`cmd-shift-r`).

**Create:** paste text A in the `left.txt` tab. Go to the diff tab and paste text B on the right side.

**From clipboard:** copy text A, then press `cmd-alt-shift-v`. Paste text B on the right side.

The diff updates while you type. You do not have to save.

### Syntax highlighting

Use `--ext` to set the file type, for example `zed-compare-view --ext json`.
In the task picker, press `tab` on a task to change its command before you run it.

## Limits

- The left side of the Zed diff view is read-only. Type or paste left text in the `left.*` tab.
- Zed asks to save when you close an edited scratch tab. Saving is safe; the files are temporary.
- Zed does not close the `left.*` tab when you close the diff view (VS Code setting `compareView.closeRelatedView`).

## Scratch files

Files go to `$TMPDIR/zed-compare-view/cv-*`. Each run deletes `cv-*` folders older than one day.

| Variable                     | Default                    | Use                                  |
| ---------------------------- | -------------------------- | ------------------------------------ |
| `ZED_CLI`                    | `zed` on PATH, then Zed.app | Path to the Zed CLI                  |
| `ZED_COMPARE_VIEW_DIR`       | `$TMPDIR/zed-compare-view` | Folder for scratch files             |
| `ZED_COMPARE_VIEW_KEEP_DAYS` | `1`                        | Age in days before cleanup           |

## Built-in Zed alternatives

| VS Code                                   | Zed                                                                                         |
| ----------------------------------------- | ------------------------------------------------------------------------------------------- |
| Select for Compare / Compare with Selected | In the project panel, select two files (`cmd-click`), then press `alt-d` (Compare Marked Files). |
| Compare clipboard with a selection        | Select text, then run `editor: diff clipboard with selection` from the command palette.     |

## Note on `--add`

The script calls `zed --add`, not `zed --existing`.
With `--existing`, a diff-only request also adds the shell's current folder to the window as a project.
With `--add` and a focused Zed window, Zed opens the diff in that window and adds no project.
