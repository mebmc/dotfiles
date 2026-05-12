import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

const DEFAULT_TOOLS = ["read", "bash", "edit", "write", "grep", "find", "ls"];

export default function defaultToolsExtension(pi: ExtensionAPI) {
  function applyDefaultTools() {
    const availableTools = new Set(pi.getAllTools().map((tool) => tool.name));
    pi.setActiveTools(DEFAULT_TOOLS.filter((tool) => availableTools.has(tool)));
  }

  pi.on("session_start", async () => {
    applyDefaultTools();
  });
}
