# PlantUML Preview for Zed

Highlights `.puml`, `.plantuml`, `.pu`, `.wsd` and `.iuml` files, and shows their diagrams in a Zed tab.

## Install (macOS / Linux)

1. `brew install plantuml`
2. The `zed` command must be on your `PATH` (`cli: install cli binary` in the command palette).
3. In Zed, run `zed: install dev extension` and choose this folder.

If the "PlantUML" extension is installed, uninstall it: both define the same language.

## Use

Click the run button next to `@startuml`. The file is saved, rendered locally and opened as a PNG.
Run `task: rerun` after an edit to refresh it. Images go to the temp folder, not your project.

Optional shortcut, in `keymap.json`:

```json
{
  "context": "Editor && extension == puml",
  "bindings": { "cmd-shift-u": ["task::Spawn", { "task_name": "Preview UML diagram" }] }
}
```

## Test

`./test.sh`
# puml4zed
