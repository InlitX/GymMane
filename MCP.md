# GymMane MCP server

Let an AI app on your computer read your GymMane training log, so you can ask
things like *"how did my bench press go this month?"* or *"am I training legs
enough?"*.

It is a small program that speaks the [Model Context Protocol](https://modelcontextprotocol.io)
over stdio. Any app that supports MCP servers can use it. It is **read-only**:
it never changes your data, and the GymMane app itself stays offline as always.

## Where it reads from

The app lives on your phone, so your data needs a way to reach the computer.
Pick one:

- **Sync folder** (`--sync`): on the phone, turn on **Settings › Data & backup ›
  Auto backup** and point it at a folder that Syncthing, Nextcloud or any sync
  app copies to your computer. If several devices write there (phone, watch,
  self-hosted server), their newest backups are merged.
- **One backup** (`--backup`): a `.zip` you exported from the app.
- **Self-hosted server** (`--state`): the `state.json` in your server's data
  folder ([SELFHOST.md](SELFHOST.md)).

The answers are as fresh as the last backup the phone wrote.

## Run it

For now it runs with the [Dart SDK](https://dart.dev/get-dart) (3.11 or newer):

```sh
git clone https://github.com/InlitX/GymMane.git
cd GymMane/mcp
dart pub get
```

Then add it to your AI app's MCP settings. Most apps take a JSON block like
this one (use your own paths):

```json
{
  "mcpServers": {
    "gymmane": {
      "command": "dart",
      "args": [
        "run",
        "/path/to/GymMane/mcp/bin/gymmane_mcp.dart",
        "--sync",
        "/path/to/your/GymMane/sync/folder"
      ]
    }
  }
}
```

On Windows, write paths with forward slashes, like `C:/Users/you/Sync/GymMane`.

## What it can answer

| Tool | What it gives |
|---|---|
| `get_overview` | Age, height, body weight, units, weekly goal, recent workout count, goal streak and the last workout |
| `list_workouts` | Workouts from the last days with every exercise and set (`days`, `limit`) |
| `exercise_history` | Every session of one exercise with sets, estimated 1RM and volume (`exercise`, `limit`) |
| `personal_records` | Heaviest set and best estimated 1RM per exercise (`limit`) |
| `weekly_summary` | Workouts, minutes, sets, volume and most trained muscles per week (`weeks`) |
| `body_weight` | Logged body weight and the change (`days`) |

Weights come in the units you picked in the app.

## Privacy

The server only reads files on your computer and only answers the app that
started it. What happens to those answers depends on the AI app you connect it
to: check where that app sends your conversations.
