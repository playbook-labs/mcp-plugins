# OpenAI submission

The ChatGPT and Codex listing is submitted as a zip at [platform.openai.com/plugins](https://platform.openai.com/plugins). It is the `playbook-mcp/` folder plus an icon.

**Keep images and fonts out of `playbook-mcp/`.** The Claude directory reads that folder, and its automated review can hold an update that changes text while the plugin contains an image. The icon lives here instead, and the script adds it to the zip.

## Build the zip

1. In `playbook-mcp/plugin.json`, update `extensions.com.openai.publication.release_notes`.
2. Bump `version` in both `playbook-mcp/plugin.json` and `playbook-mcp/.claude-plugin/plugin.json`.
3. Commit. The script packs committed files only.
4. Run the script (needs `jq`). It writes to the Desktop unless you pass another folder:

   ```
   openai/build-zip.sh
   ```

The script copies `icon.png` to `assets/icon.png` inside the zip and sets `composerIcon` and `logo` in the zipped `plugin.json`. It changes nothing in the repo.
