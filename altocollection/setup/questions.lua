-- Asked by PortMaster's patcher before the setup starts (PATCHER_QUESTIONS in the launcher);
-- each answer reaches setup/patchscript as <id>=<value> in its environment.
return {
  {
    id = "TEXTURE_QUALITY",
    question = "Texture quality? High is recommended for crisp silhouettes and gradients.",
    options = {
      { "medium", "High (recommended)" },
      { "fast", "Fast (shorter setup)" },
    },
  },
}
