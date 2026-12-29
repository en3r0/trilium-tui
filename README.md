# trilium-tui

**Your [Trilium Next](https://github.com/TriliumNext/Trilium) notes, in the terminal. Fast, offline-first, and it syncs with your server.**

<p align="center">
  <img src="docs/media/demo.gif" alt="trilium-tui demo: browsing notes, editing in place, search, command palette" width="800">
</p>
<p align="center"><a href="docs/media/demo.mp4">Watch the demo as a video (MP4, 85 s, with key hints)</a></p>

trilium-tui keeps a **local copy** of your notes and talks to your Trilium server in the background, using the same sync protocol as the official desktop app. Every keystroke is handled locally, so the interface never waits on the network. No server? It works fully offline too.

It ships two programs: `trilium-tui` (the interface) and `trilium-cli` (the same notes from scripts and pipes, with `--json` everywhere).

## Why use it

- **Instant.** Browse, search and edit against a local SQLite database. Sync happens in the background.
- **Edit like a document, not like HTML.** Press `e` and edit formatted text right in the note pane: no tags on screen, bold/italic/code, lists, tables, links to other notes, pictures. Only the paragraph you touch is rewritten; the rest of the note is saved byte for byte. And when you want full control, edit the stored source too: `Ctrl+e` opens it in the built-in editor, `Shift+E` in your own `$EDITOR`. Nothing in a note is out of reach.
- **Safe with real data.** Writes copy Trilium's own bookkeeping (revisions, hashes, entity changes) and were checked against real Trilium v0.106.0, v0.107.0, v0.108 and v0.109.0 servers. A daily backup is made automatically, and unsaved text is kept in `lost-edits/` if a save ever fails.
- **Trilium's search, unchanged.** `#label`, `~relation.title`, `note.title *=* x`, `orderBy`: the full query syntax.
- **Bring your notes with you.** Import Obsidian, Notion, Anytype, Google Keep, Evernote and OPML. Export to Trilium ZIP, Markdown, OPML, Evernote, or a static website.
- **Encrypted notes work.** Protected notes use Trilium's own encryption and stay compatible with the web app.
- **Scriptable.** `trilium-cli` can search, read, append, export and import from a shell, with `--json` output.

## Install

**Prebuilt binaries (Linux, x86_64 and aarch64)** are attached to each [release](https://github.com/en3r0/trilium-tui/releases). They need nothing installed (no Rust, no OpenSSL) and run on any distribution with glibc 2.35 or newer (Ubuntu 22.04, Debian 12, Fedora, Arch, ...).

```sh
tar -xzf trilium-tui-*-linux.tar.gz
cd trilium-tui-*-linux
./install.sh
```

This copies `trilium-tui` and `trilium-cli` into `~/.local/bin` and adds shell completions. On Omarchy it also adds a launcher entry. It needs no root. Make sure `~/.local/bin` is on your `PATH`. To check the download first: `sha256sum -c trilium-tui-*.tar.gz.sha256`.

**From source** needs a Rust toolchain (1.85 or newer, edition 2024):

```sh
git clone https://github.com/en3r0/trilium-tui
cd trilium-tui
packaging/install.sh
```

This builds a release binary and installs the same files as above. It does not touch your Hyprland config (it prints an optional keybinding). Arch users can instead run `makepkg -si` in `packaging/`. Prefer to build by hand? `cargo build --release` puts both binaries in `target/release/`.

## Get started in a minute

**A. You already use a Trilium server**

```sh
TRILIUM_PASSWORD='your-password' trilium-cli sync http://your-server:8080
trilium-tui
```

The first command downloads a copy of your notes to `~/.local/share/trilium-tui/default.db`. After that the TUI syncs on its own, and `Ctrl+R` syncs on demand. Because edits are pushed back to the server, take a Trilium backup before your first sync if your notes matter to you.

**B. Just try it, no server**

```sh
trilium-tui --new
```

This creates an empty local notebook. You can connect it to a server later.

Press **`F1`** inside the app for the full key list.

## The keys you need first

| Key | Does |
|---|---|
| `↑` `↓` `→` `←` | move in the tree, expand, collapse |
| `Ctrl+J` | jump to a note by title (fuzzy) |
| `Ctrl+S` or `/` | search titles and content |
| `:` or `Ctrl+Shift+J` | command palette (import, export, protect, sync, ...) |
| `e` | edit the open note in place; `Ctrl+S` saves, `Esc` closes |
| `Ctrl+e` | edit the stored source (HTML, Markdown or code) in the built-in editor |
| `E` (Shift+E) | edit the source in your `$EDITOR` (nvim, helix, ...) |
| `Alt+P` / `Alt+V` | while editing: insert a picture from a file or the clipboard / show pictures inline |
| `a` / `c` | append a line to the note / capture a line into today's journal |
| `t` | open today's journal note |
| `Ctrl+T` / `Ctrl+W` | new / close tab |
| `Z` or `F11` | zen mode: just the text |
| `F1` | all keys |
| `q` | quit |

Keys follow the Trilium web app wherever a terminal allows. Rebind them in `~/.config/trilium-tui/keys.json`.

## A look around

<table>
  <tr>
    <td width="50%" valign="top"><img src="docs/media/garden.png" alt="Read." width="100%"><br><b>Read.</b> Notes are rendered for the terminal: lists, tables, to-do items, quotes, images.</td>
    <td width="50%" valign="top"><img src="docs/media/edit.png" alt="Edit in place." width="100%"><br><b>Edit in place.</b> Formatted text, no tags, with a hint bar for the keys.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/media/code.png" alt="Code notes" width="100%"><br><b>Code notes</b> are highlighted in your terminal's own palette (it follows the Omarchy theme).</td>
    <td width="50%" valign="top"><img src="docs/media/search.png" alt="Search" width="100%"><br><b>Search</b> with Trilium's query syntax, results with their path.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/media/palette.png" alt="Command palette" width="100%"><br><b>Command palette</b> for everything else: import, export, sync, protect, journal.</td>
    <td width="50%" valign="top"><img src="docs/media/zen.png" alt="Zen mode" width="100%"><br><b>Zen mode</b> hides all chrome and centres the text.</td>
  </tr>
  <tr>
    <td width="50%" valign="top"><img src="docs/media/picture.png" alt="Pictures" width="100%"><br><b>Pictures</b> are attached with <code>Alt+P</code> and shown inline (sixel, kitty or iTerm2 graphics where the terminal supports them, half-blocks elsewhere).</td>
    <td width="50%" valign="top"><img src="docs/media/source.png" alt="Source editing" width="100%"><br><b>Source editing</b> with <code>Shift+E</code> opens the stored HTML in your <code>$EDITOR</code>; saving it updates the note.</td>
  </tr>
</table>

(Demo screenshots use a made-up notebook, not real data. The cat photo is ["Tabby cat with blue eyes"](https://commons.wikimedia.org/wiki/File:Tabby_cat_with_blue_eyes-3336579.jpg) from Wikimedia Commons, released under CC0 and cropped.)

## Use it from scripts

```sh
trilium-cli search '#project'              # find notes with Trilium's query syntax
trilium-cli get <noteId>                   # print a note
trilium-cli daily --append "Called the plumber"   # add to today's journal
echo "buy timber" | trilium-cli append <noteId> -
trilium-cli export <noteId> out.md.zip --format markdown
trilium-cli import ~/Obsidian/MyVault.zip
trilium-cli search '#todo' --json | jq '.[].title'
```

`trilium-cli --help` lists every command; completions for bash, zsh and fish are installed by `install.sh`.

## What's new

**2026-12-29: Trilium v0.109.0 support** (sync protocol 42, database version 249)

- **Sync:** update trilium-tui before or after your server; it speaks both old and new. Older builds of trilium-tui are refused at login by a v0.109.0 server. Checked against a real v0.109.0 server, including upgrading a v0.108.1 database with an existing local copy.
- **Notifications** sync into the local copy (there is no screen for them here). Reminders and due dates are ordinary labels (`#reminder`, `#due`) that you can set and edit as usual; whether the server then raises them was not verified.
- **Trilium's own reminder state** (`#reminder:state`, `#reminder:activated`, `#reminder:mark`) can't be edited, and is left out of copies, imports and exports, as Trilium does.
- **Changing the protected-notes password** (also your login password) makes a v0.109.0 server end every session; sync now logs in again by itself.
- **One safeguard is coarser:** a v0.109.0 server no longer tells a sync client its database version, so the app opens read-only when the server's release is newer than v0.109.x. A database change within v0.109.x would not be noticed. While read-only it still pulls, but sends nothing; unsent edits wait until trilium-tui is updated. The TUI status line and `trilium-cli` (including `--sync`) say so.
- **Protecting a note** here removes the text of notifications about it; only Trilium itself can keep that text encrypted.
- **Also fixed:** saving a note no longer cuts the address off outside links whose anchor starts with `#root`, and Markdown `[[root/…/note]]` links keep their link record.

**2026-11-30: Trilium v0.108.0 support**

- **Sync:** v0.108.0 keeps sync protocol 41 and database version 242, so sync works unchanged. It was checked against a real v0.108.0 server: pull, push of every kind of change, a second fresh copy and the content hash check.
- **Links stay in step with Trilium:** saving a note now keeps the same links Trilium would: notes embedded with v0.107's embeds, bookmark anchors in text notes, and `[[note?…]]` links and embedded notes in Markdown notes. For the same content, trilium-tui now records exactly the links the real server does.
- **Links to a heading** (`?block=`, `?bookmark=`, `?page=` …) survive ZIP export and import in both directions, also for plain folder archives. Links to another note's attachment point at its file again in exports.
- **Handwriting notes** (new in v0.108.0) are read-only: they show their source, press `o` to open them in the browser. Editing or duplicating them is refused, imports leave them out and say how many, and templates are applied without them.
- **Collapsed headings** stay collapsed when you edit the note here.
- **Quick append** to today's note keeps your text in `lost-edits/` if today's note can't be created.

**2026-11-09: Trilium v0.107.0 support** (sync protocol 41, database version 242; the in-app help notes that became virtual are removed from the local copy).

## Questions you might have

**Does it replace the Trilium server?** No. It is a client, like the desktop app. Run a server if you want sync between devices.

**Which Trilium versions work?** Released Trilium Next servers up to v0.109.0 (sync protocol 39 to 42). Sync, push and the content hash check were verified against v0.107.0, v0.108 and v0.109.0. A server with an unknown sync protocol is refused; a server release (or, up to v0.108, a database) newer than this build knows also makes the app read-only.

**What about the new v0.109.0 features?** Notifications sync but have no screen here. The new code-block options (line numbers, word wrap, read-only and so on) and the Task List collection are **untested**. Back up your Trilium data before upgrading a server to v0.109.0: earlier versions can't open the database afterwards.

**What about the new v0.107.0 features?** The new text-note features (editable embedded notes, live excerpts, block references, multicolumn layouts, embedded drawings and attachments, merged table cells) are **untested** in trilium-tui. They should sync like any other note, and the in-place editor is designed to open notes it cannot round-trip as source rather than rewrite them, but neither has been tried on these features, and how they look in the reading view and how the editor treats them has not been checked. Edit such notes in Trilium itself until this is verified. Links that embedded notes and bookmarks create are kept up to date the same way Trilium does it.

**And v0.108.0?** Links to a heading (`?block=`) work and survive ZIP export and import in both directions, and collapsed headings stay collapsed when edited here. **Handwriting notes are read-only**: they show their stored source (press `o` to open them in the browser), and editing or duplicating them is refused. Imports leave them out (and say how many), and templates are applied without them. Trilium rewrites their links and pictures in ways this client does not reproduce.

**Can I use it without a server?** Yes: `trilium-tui --new`.

**Where is my data?** `~/.local/share/trilium-tui/default.db`, with daily backups next to it (`*.bak-DATE.db`, newest 7 kept). The file holds your sync secret, so it is created readable by you only.

**Which terminal should I use?** Any. For the best experience use one with the kitty keyboard protocol (foot, Alacritty, Kitty, Ghostty). Images use sixel/kitty/iTerm2 graphics where available and half-blocks elsewhere.

**What can't it do?** It cannot run Trilium's JavaScript notes (there is no browser in a terminal), and OneNote cannot be imported because it needs a Microsoft account. In the in-place editor you cannot yet add or remove table rows and columns, or resize pictures; use the source editor (`Ctrl+e`) for those. The full list is in the [reference](docs/FEATURES.md).

**Something looks wrong on my data.** Please open an issue. Include the Trilium server version and what you pressed.

## More

- [Full feature list, importers, protected notes, safety details](docs/FEATURES.md)
- [Protocol notes and the verification log](docs/P0-findings.md)

## License

AGPL-3.0-or-later. The database schema and sync behaviour are derived from [Trilium Next](https://github.com/TriliumNext/Trilium) (AGPL-3.0-or-later); see `LICENSE`. The static-site export bundles Trilium Next's share theme and Boxicons (CC BY 4.0).
