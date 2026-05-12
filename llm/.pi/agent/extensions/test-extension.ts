import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";
import { Type } from "typebox";

export default function (pi: ExtensionAPI) {

  // React to events
  pi.on("session_start", async (_event, ctx) => {
    pi.registerFlag("test-extension-debug", {
      description: "Start in debug mode",
      type: "boolean",
      default: false,
    });

    if (pi.getFlag("test-extension-debug")) {
      ctx.ui.notify("test-extension loaded!", "debug");
    }
  });

  pi.on("tool_call", async (event, ctx) => {
    if (event.toolName === "bash" && event.input.command?.includes("abc xyz")) {
      const ok = await ctx.ui.confirm("Dangerous!", "Allow abc xyz?");
      if (!ok) return { block: true, reason: "Blocked by user" };
    }
  });

  // Register a custom tool
  pi.registerTool({
    name: "greet",
    label: "Greet",
    description: "Greet someone by name",
    parameters: Type.Object({
      name: Type.String({ description: "Name to greet" }),
    }),
    async execute(toolCallId, params, signal, onUpdate, ctx) {
      return {
        content: [{ type: "text", text: `Hello, ${params.name}!` }],
        details: {},
      };
    },
  });

  // Register a command
  pi.registerCommand("test-extension-hello", {
    description: "Say hello",
    handler: async (args, ctx) => {
      ctx.ui.notify(`Hello ${args || "world"}!`, "info");
    },
  });

  pi.registerCommand("load-test-extension", {
    description: "Say hello",
    handler: async (args, ctx) => {
      const active = pi.getActiveTools();
      pi.setActiveTools([
        ...new Set([
          ...active,
          "greet",
        ]),
      ]);
    },
  });
}
