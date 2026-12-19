import { world, system } from "@minecraft/server";

const BOOT_OBJECTIVE = "og_runtime";
const BOOT_MARKER = "$world_bootstrapped";
const RADIUS = 14;
let bootstrapInProgress = false;

const NPC_NAMES = [
  "Rowan the Guide", "Bram the Guard", "Mira the Farmer", "Elowen the Archivist",
  "Doran the Blacksmith", "Pip the Merchant", "Nessa the Innkeeper", "Ari the Healer",
  "Kael the Ranger", "Sylvi the Elf Scout", "Thorin the Dwarf", "Zara the Desert Guide",
  "Frost the Ice Warden", "Riven the Rogue", "Lyra the Mage", "Orin the Beast Tamer",
  "Vexa the Enchanter", "Cedric the Guild Master", "Iris the Royal Envoy", "Mako the Fisher",
  "Bela the Cook", "Rune the Treasure Hunter"
];

function spawnRandomNpcs(player) {
  const dimension = player.dimension;
  const base = player.location;
  for (let i = 0; i < NPC_NAMES.length; i++) {
    const angle = Math.random() * Math.PI * 2;
    const radius = 5 + Math.random() * 13;
    const x = Math.floor(base.x + Math.cos(angle) * radius);
    const z = Math.floor(base.z + Math.sin(angle) * radius);
    const y = Math.floor(base.y);
    try {
      const npc = dimension.spawnEntity("minecraft:villager", { x, y, z });
      npc.nameTag = NPC_NAMES[i];
      npc.addTag("og_named_npc");
    } catch (e) {
      player.sendMessage("§cCould not place " + NPC_NAMES[i] + ". Try a clearer spawn area.");
    }
  }
}

function objective(name) {
  return world.scoreboard.getObjective(name) ?? world.scoreboard.addObjective(name, name);
}

function isBootstrapped() {
  try { return (objective(BOOT_OBJECTIVE).getScore(BOOT_MARKER) ?? 0) === 1; }
  catch { return false; }
}

function markBootstrapped() {
  try { objective(BOOT_OBJECTIVE).setScore(BOOT_MARKER, 1); } catch {}
}

function bootstrap(player) {
  if (isBootstrapped() || bootstrapInProgress) return;
  bootstrapInProgress = true;
  try {
    player.runCommand("function og/setup/install");
    player.runCommand("function og/setup/starter_village");
    spawnRandomNpcs(player);
    player.runCommand("function og/menu/main");
    markBootstrapped();
    player.sendMessage("§6[ SATISFY ]§r World setup completed automatically. Talk to nearby NPCs by name in chat.");
  } catch (e) {
    player.sendMessage("§c[SATISFY] Automatic setup hit an error. Please report this message: " + String(e));
  } finally {
    bootstrapInProgress = false;
  }
}

const replies = {
  guide: {
    default: "The Seven Seals are weakening. Start with the Guild and learn the roads around Valoria.",
    quest: "The Guild posts local work first. Ask Cedric about available contracts.",
    where: "I usually stay near the village road. The capital, Asterhold, lies beyond the eastern route.",
    king: "Valoria is ruled from Asterhold. The royal court has its own interests in the Seven Seals."
  },
  guard: {
    default: "Keep your eyes open. The roads have been less safe lately.",
    quest: "I need supplies and reports from the road. The Guild may have a contract.",
    danger: "Stay near the settlement walls and report unusual activity."
  },
  farmer: {
    default: "The fields keep the village alive. A good harvest helps everyone.",
    work: "I tend the crops and bring food to the settlement.",
    help: "If you can spare wheat, the village store could use some."
  },
  blacksmith: {
    default: "A weapon is only as good as its maker and the material. Bring me better resources.",
    craft: "I can teach the basics of forging. Rare materials may reveal unusual recipes.",
    item: "Quality gear takes time. The best patterns are discovered, not simply purchased."
  },
  merchant: {
    default: "Supply changes with the roads. When monsters block a route, prices and stock change too.",
    trade: "I trade useful supplies. Check back after the next caravan."
  },
  guild: {
    default: "The Adventurers Guild records deeds, reputation and contracts. Prove yourself before asking for a high rank.",
    quest: "Ask me about contracts, reports and guild standing.",
    rank: "Your rank follows your deeds. Reputation matters as much as strength."
  },
  archivist: {
    default: "Old records speak of seven seals and kingdoms that once stood together.",
    seal: "Each seal is tied to a realm. The archive has only fragments of the original record."
  },
  innkeeper: {
    default: "Travellers bring news from every road. Rest here before your next journey.",
    news: "Caravans have reported strange movement beyond the old watch."
  }
};

function answerFor(role, text) {
  const data = replies[role];
  if (!data) return "I heard you. Tell me a little more.";
  const t = text.toLowerCase();
  if (t.includes("quest") || t.includes("mission") || t.includes("contract")) return data.quest ?? data.default;
  if (t.includes("where") || t.includes("going") || t.includes("location")) return data.where ?? data.default;
  if (t.includes("king") || t.includes("queen") || t.includes("royal")) return data.king ?? data.default;
  if (t.includes("work") || t.includes("job")) return data.work ?? data.default;
  if (t.includes("craft") || t.includes("forge") || t.includes("item") || t.includes("gear")) return data.craft ?? data.item ?? data.default;
  if (t.includes("help")) return data.help ?? data.default;
  if (t.includes("danger") || t.includes("monster")) return data.danger ?? data.default;
  if (t.includes("rank") || t.includes("guild")) return data.rank ?? data.default;
  if (t.includes("news") || t.includes("happened")) return data.news ?? data.default;
  if (t.includes("seal")) return data.seal ?? data.default;
  if (t.includes("trade") || t.includes("buy") || t.includes("sell")) return data.trade ?? data.default;
  return data.default;
}

function roleFromName(name) {
  const n = name.toLowerCase();
  if (n.includes("rowan") || n.includes("guide")) return "guide";
  if (n.includes("bram") || n.includes("guard")) return "guard";
  if (n.includes("mira") || n.includes("farmer")) return "farmer";
  if (n.includes("doran") || n.includes("blacksmith")) return "blacksmith";
  if (n.includes("pip") || n.includes("merchant")) return "merchant";
  if (n.includes("cedric") || n.includes("guild master")) return "guild";
  if (n.includes("elowen") || n.includes("archivist")) return "archivist";
  if (n.includes("nessa") || n.includes("innkeeper")) return "innkeeper";
  return "generic";
}

world.afterEvents.playerSpawn.subscribe((ev) => {
  if (ev.initialSpawn) system.runTimeout(() => bootstrap(ev.player), 20);
});

// Chat remains normal player chat. The NPC reply is an additional local scripted message.
const chatSignal = world.afterEvents.chatSend;
if (chatSignal && typeof chatSignal.subscribe === "function") {
  chatSignal.subscribe((ev) => {
    const player = ev.sender;
    const message = String(ev.message ?? "").trim();
    if (!message) return;
    const nearby = player.dimension.getEntities({
      type: "minecraft:villager",
      location: player.location,
      maxDistance: RADIUS
    });
    const lower = message.toLowerCase();
    const npc = nearby.find((entity) => {
      const name = String(entity.nameTag ?? "").toLowerCase();
      if (!name) return false;
      const first = name.split(/\s+/)[0].replace(/[^a-z0-9]/g, "");
      return lower.startsWith(first + ",") || lower.startsWith(first + " ") || lower.startsWith(name + ",");
    });
    if (!npc) return;
    const role = roleFromName(npc.nameTag ?? "");
    const reply = answerFor(role, message);
    system.runTimeout(() => {
      try { player.sendMessage("§e" + npc.nameTag + "§r: " + reply); } catch {}
    }, 1);
  });
}

world.afterEvents.entityDie.subscribe((ev) => {
  const entity = ev.deadEntity;
  if (entity.typeId !== "minecraft:villager") return;
  const name = String(entity.nameTag ?? "");
  if (!name) return;
  try {
    const ledger = objective("og_npc_deaths");
    const key = "$" + name.toLowerCase().replace(/[^a-z0-9]/g, "_").slice(0, 38);
    ledger.setScore(key, 1);
  } catch {}
});

system.runInterval(() => {
  // Lightweight heartbeat only; distant NPCs are not constantly scanned.
  try {
    objective("og_runtime").setScore("$runtime_version", 1);
  } catch {}
}, 1200);
