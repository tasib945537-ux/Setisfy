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


function seededRandom(seed) {
  let state = seed >>> 0;
  return () => {
    state = (state * 1664525 + 1013904223) >>> 0;
    return state / 4294967296;
  };
}

function run(player, command) {
  try { player.runCommand(command); return true; }
  catch (e) { player.sendMessage("§c[SATISFY] Build step skipped: " + command.split(" ").slice(0, 3).join(" ")); return false; }
}

function buildHouse(player, x, y, z, style, size) {
  const h = Math.max(4, size);
  const half = style === "stone" ? 4 : 3;
  const x1=x-half, x2=x+half, z1=z-half, z2=z+half, roof=y+h;
  const wall = style === "stone" ? "stone_bricks" : style === "sand" ? "sandstone" : style === "spruce" ? "spruce_planks" : "oak_planks";
  const roofBlock = style === "sand" ? "cut_sandstone" : style === "spruce" ? "spruce_planks" : style === "stone" ? "stone_bricks" : "oak_planks";
  run(player, `fill ${x1} ${y} ${z1} ${x2} ${y} ${z2} ${wall}`);
  run(player, `fill ${x1} ${y+1} ${z1} ${x2} ${roof-1} ${z2} ${wall} hollow`);
  run(player, `fill ${x1-1} ${roof} ${z1-1} ${x2+1} ${roof} ${z2+1} ${roofBlock}`);
  run(player, `fill ${x-1} ${y+1} ${z1} ${x+1} ${y+2} ${z1} air`);
  run(player, `setblock ${x-2} ${y+1} ${z1} glass_pane`);
  run(player, `setblock ${x+2} ${y+1} ${z1} glass_pane`);
  run(player, `setblock ${x} ${y+1} ${z} crafting_table`);
}

function buildStarterDistrict(player) {
  const p=player.location, x=Math.floor(p.x), y=Math.floor(p.y), z=Math.floor(p.z);
  const seed=(Math.abs(x*73856093 ^ z*19349663 ^ Math.floor(Date.now()/1000)) >>> 0) || 20261219;
  const rand=seededRandom(seed);
  // A compact, bounded district: guild hall, inn, smithy, market and four varied homes.
  run(player, `fill ${x-18} ${y-1} ${z-18} ${x+18} ${y-1} ${z+18} grass_block`);
  run(player, `fill ${x-2} ${y} ${z-18} ${x+2} ${y} ${z+18} dirt_path`);
  run(player, `fill ${x-18} ${y} ${z-2} ${x+18} ${y} ${z+2} dirt_path`);
  buildHouse(player,x,y,z-11,"stone",6); // Guild Hall
  buildHouse(player,x-11,y,z,"spruce",5); // Inn
  buildHouse(player,x+11,y,z,"stone",5); // Smithy
  const palettes=["oak","spruce","stone","sand"];
  for(let i=0;i<4;i++){
    const dx=(rand()<0.5?-1:1)*(7+Math.floor(rand()*7));
    const dz=(rand()<0.5?-1:1)*(7+Math.floor(rand()*7));
    buildHouse(player,x+dx,y,z+dz,palettes[Math.floor(rand()*palettes.length)],4+Math.floor(rand()*2));
  }
  run(player, `fill ${x-5} ${y} ${z+8} ${x+5} ${y} ${z+13} farmland`);
  run(player, `fill ${x-5} ${y+1} ${z+8} ${x+5} ${y+1} ${z+13} air`);
  run(player, `setblock ${x} ${y} ${z+7} water`);
  // Kingdom name board and a compact live status sidebar.
  try {
    const board=player.dimension.spawnEntity("minecraft:armor_stand",{x:x+1,y:y+1,z:z-16});
    board.nameTag="§6VALORIA KINGDOM §f| §eASTERHOLD";
    board.addTag("og_kingdom_board");
  } catch {}
  run(player,"scoreboard objectives add og_status dummy §6VALORIA | ASTERHOLD");
  run(player,"scoreboard players set §eKingdom og_status 7");
  run(player,"scoreboard players set §eCapital og_status 1");
  run(player,"scoreboard players set §eGuild og_status 1");
  run(player,"scoreboard players set §eRealms og_status 7");
  run(player,"scoreboard objectives setdisplay sidebar og_status");
  run(player,"time set day");
  player.sendMessage("§6[VALORIA]§r §eAsterhold Outskirts§r generated. Guild Hall, Inn, Smithy, Market road, farms and randomized homes are ready.");
}

function findNpcSpawnSpot(dimension, x, baseY, z) {
  // Search a small vertical range for solid ground with two clear blocks above.
  for (let y = baseY + 8; y >= baseY - 12; y--) {
    try {
      const floor = dimension.getBlock({ x, y: y - 1, z });
      const feet = dimension.getBlock({ x, y, z });
      const head = dimension.getBlock({ x, y: y + 1, z });
      if (!floor || !feet || !head) continue;
      const floorId = floor.typeId;
      const safeFloor = !floor.isAir && !floor.isLiquid &&
        !["minecraft:leaves", "minecraft:leaves2", "minecraft:glass", "minecraft:ice", "minecraft:packed_ice", "minecraft:blue_ice"].includes(floorId);
      if (safeFloor && feet.isAir && head.isAir) return { x: x + 0.5, y, z: z + 0.5 };
    } catch {}
  }
  return undefined;
}

function spawnRandomNpcs(player) {
  const dimension = player.dimension;
  const base = player.location;
  const placed = [];
  for (let i = 0; i < NPC_NAMES.length; i++) {
    const angle = (i / NPC_NAMES.length) * Math.PI * 2;
    const radius = 10 + (i % 4) * 3;
    const x = Math.floor(base.x + Math.cos(angle) * radius);
    const z = Math.floor(base.z + Math.sin(angle) * radius);
    const spot = findNpcSpawnSpot(dimension, x, Math.floor(base.y), z);
    if (!spot) {
      player.sendMessage("§e[SATISFY] No safe ground found for " + NPC_NAMES[i] + "; skipped instead of spawning inside blocks.");
      continue;
    }
    try {
      const role = roleFromName(NPC_NAMES[i]);
      const archetype = role === "elf" ? "og:elf_scout" : role === "innkeeper" ? "og:innkeeper" : role === "guard" ? "og:guard" : role === "mage" ? "og:mage" : (i % 2 === 0 ? "og:guard" : "og:innkeeper");
      const npc = dimension.spawnEntity(archetype, spot);
      npc.nameTag = NPC_NAMES[i];
      npc.addTag("og_named_npc");
      npc.addTag("og_npc_" + roleFromName(NPC_NAMES[i]));
      // Keep named NPCs as traveller-style characters; do not disguise them as villagers.
      placed.push(npc);
    } catch (e) {
      player.sendMessage("§cCould not place " + NPC_NAMES[i] + ": " + String(e));
    }
  }
  player.sendMessage("§a[SATISFY] " + placed.length + " traveller NPCs placed on checked ground.");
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
    buildStarterDistrict(player);
    spawnRandomNpcs(player);
    player.runCommand("function og/menu/main");
    markBootstrapped();
    player.sendMessage("§6[ SATISFY ]§r Starter settlement and NPCs are ready. Seven-realm expansion will begin automatically in small batches.");
    // Start the seven-realm expansion automatically after the starter area settles.
    // The queue is throttled to four commands per tick to reduce device load.
    system.runTimeout(() => {
      try { queueRealmBuild(player); }
      catch (error) { player.sendMessage("§c[SATISFY] Realm auto-build could not start: " + String(error)); }
    }, 40);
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
  if (n.includes("ari") || n.includes("healer")) return "healer";
  if (n.includes("kael") || n.includes("ranger")) return "ranger";
  if (n.includes("sylvi") || n.includes("elf")) return "elf";
  if (n.includes("thorin") || n.includes("dwarf")) return "dwarf";
  if (n.includes("zara") || n.includes("desert")) return "guide";
  if (n.includes("frost") || n.includes("warden")) return "guard";
  if (n.includes("riven") || n.includes("rogue")) return "ranger";
  if (n.includes("lyra") || n.includes("mage")) return "mage";
  if (n.includes("orin") || n.includes("beast")) return "ranger";
  if (n.includes("vexa") || n.includes("enchanter")) return "mage";
  if (n.includes("iris") || n.includes("royal")) return "guild";
  if (n.includes("mako") || n.includes("fisher")) return "farmer";
  if (n.includes("bela") || n.includes("cook")) return "innkeeper";
  if (n.includes("rune") || n.includes("treasure")) return "ranger";
  return "generic";
}


// Seven-realm expansion: player-triggered, bounded build queue.
// Each realm gets a compact themed outpost; this is a playable starter layout,
// not the final 45-house-per-realm target. Commands are spread over ticks.
const REALM_OUTPOSTS = [
  { name:"VALORIA | ASTERHOLD", style:"oak", wall:"stone_bricks", roof:"stone_bricks", dx:0, dz:88 },
  { name:"SAHAR | QASR ZAHRA", style:"sand", wall:"sandstone", roof:"cut_sandstone", dx:88, dz:0 },
  { name:"NIVARIA | FROSTHEIM", style:"spruce", wall:"spruce_planks", roof:"snow_block", dx:0, dz:-88 },
  { name:"SYLVANDOR | LETHARIEL", style:"oak", wall:"mossy_stone_bricks", roof:"oak_leaves", dx:-88, dz:0 },
  { name:"KHAZ-MOR | IRONDEEP", style:"stone", wall:"deepslate_bricks", roof:"polished_deepslate", dx:124, dz:88 },
  { name:"VARKHUL | BLACKSPIRE", style:"stone", wall:"blackstone", roof:"polished_blackstone", dx:-124, dz:88 },
  { name:"DRAKORIA | WYRMREST", style:"stone", wall:"stone_bricks", roof:"cobblestone", dx:0, dz:160 }
];
let realmBuildQueue = [];
let realmBuildRunning = false;

function queueRealmBuild(player) {
  if (realmBuildRunning) {
    player.sendMessage("§e[SATISFY] Realm construction is already running.");
    return;
  }
  const origin = { x:Math.floor(player.location.x), y:Math.floor(player.location.y), z:Math.floor(player.location.z) };
  realmBuildQueue = [];
  for (const realm of REALM_OUTPOSTS) {
    const cx=origin.x+realm.dx, cz=origin.z+realm.dz, y=origin.y;
    const add=(cmd)=>realmBuildQueue.push(cmd);
    // Capital district and royal castle, generated as part of each realm.
    add(`tickingarea add circle ${cx} ${y} ${cz} 4 og_${realm.name.toLowerCase().split("|")[0].trim().replace(/[^a-z0-9]+/g,"_")}`);
    add(`fill ${cx-42} ${y-1} ${cz-42} ${cx+42} ${y-1} ${cz+42} grass_block`);
    add(`fill ${cx-2} ${y} ${cz-42} ${cx+2} ${y} ${cz+42} dirt_path`);
    add(`fill ${cx-42} ${y} ${cz-2} ${cx+42} ${y} ${cz+2} dirt_path`);
    add(`fill ${cx-40} ${y} ${cz-40} ${cx+40} ${y+6} ${cz-40} ${realm.wall}`);
    add(`fill ${cx-40} ${y} ${cz+40} ${cx+40} ${y+6} ${cz+40} ${realm.wall}`);
    add(`fill ${cx-40} ${y} ${cz-40} ${cx-40} ${y+6} ${cz+40} ${realm.wall}`);
    add(`fill ${cx+40} ${y} ${cz-40} ${cx+40} ${y+6} ${cz+40} ${realm.wall}`);
    for (const [tx,tz] of [[-40,-40],[40,-40],[-40,40],[40,40]]) {
      add(`fill ${cx+tx-2} ${y} ${cz+tz-2} ${cx+tx+2} ${y+12} ${cz+tz+2} ${realm.wall} hollow`);
      add(`fill ${cx+tx-3} ${y+13} ${cz+tz-3} ${cx+tx+3} ${y+13} ${cz+tz+3} ${realm.roof}`);
      add(`setblock ${cx+tx} ${y+10} ${cz+tz} lantern`);
    }
    add(`fill ${cx-4} ${y+1} ${cz-40} ${cx+4} ${y+4} ${cz-40} air`);
    add(`fill ${cx-4} ${y+1} ${cz+40} ${cx+4} ${y+4} ${cz+40} air`);
    add(`fill ${cx-40} ${y+1} ${cz-4} ${cx-40} ${y+4} ${cz+4} air`);
    add(`fill ${cx+40} ${y+1} ${cz-4} ${cx+40} ${y+4} ${cz+4} air`);
    add(`fill ${cx-12} ${y} ${cz-12} ${cx+12} ${y+18} ${cz+12} ${realm.wall} hollow`);
    add(`fill ${cx-14} ${y+19} ${cz-14} ${cx+14} ${y+19} ${cz+14} ${realm.roof}`);
    add(`fill ${cx-3} ${y+1} ${cz-12} ${cx+3} ${y+5} ${cz-12} air`);
    add(`fill ${cx-10} ${y+2} ${cz-10} ${cx+10} ${y+2} ${cz+10} ${realm.roof}`);
    for (const [tx,tz] of [[-12,-12],[12,-12],[-12,12],[12,12]]) {
      add(`fill ${cx+tx-2} ${y} ${cz+tz-2} ${cx+tx+2} ${y+22} ${cz+tz+2} ${realm.wall} hollow`);
      add(`fill ${cx+tx-3} ${y+23} ${cz+tz-3} ${cx+tx+3} ${y+23} ${cz+tz+3} ${realm.roof}`);
      add(`setblock ${cx+tx} ${y+20} ${cz+tz} lantern`);
    }
    add(`setblock ${cx} ${y+4} ${cz} lectern`);
    add(`setblock ${cx-2} ${y+4} ${cz} gold_block`);
    add(`setblock ${cx+2} ${y+4} ${cz} gold_block`);
    for (const [hx,hz] of [[-30,-22],[30,-22],[-30,22],[30,22],[-22,-30],[22,-30],[-22,30],[22,30]]) {
      const home=realm.style==="sand"?"sandstone":realm.style==="spruce"?"spruce_planks":realm.style==="stone"?"stone_bricks":"oak_planks";
      add(`fill ${cx+hx-4} ${y} ${cz+hz-4} ${cx+hx+4} ${y} ${cz+hz+4} ${home}`);
      add(`fill ${cx+hx-4} ${y+1} ${cz+hz-4} ${cx+hx+4} ${y+6} ${cz+hz+4} ${home} hollow`);
      add(`fill ${cx+hx-5} ${y+7} ${cz+hz-5} ${cx+hx+5} ${y+7} ${cz+hz+5} ${realm.roof}`);
      add(`setblock ${cx+hx} ${y+1} ${cz+hz-4} air`);
      add(`setblock ${cx+hx-2} ${y+3} ${cz+hz-4} glass_pane`);
      add(`setblock ${cx+hx+2} ${y+3} ${cz+hz-4} glass_pane`);
      add(`setblock ${cx+hx+3} ${y+1} ${cz+hz+3} composter`);
    }
    add(`fill ${cx-13} ${y-1} ${cz-13} ${cx+13} ${y-1} ${cz+13} grass_block`);
    add(`fill ${cx-2} ${y} ${cz-13} ${cx+2} ${y} ${cz+13} dirt_path`);
    add(`fill ${cx-13} ${y} ${cz-2} ${cx+13} ${y} ${cz+2} dirt_path`);
    add(`fill ${cx-14} ${y} ${cz-14} ${cx+14} ${y+3} ${cz-14} ${realm.wall}`);
    add(`fill ${cx-14} ${y} ${cz+14} ${cx+14} ${y+3} ${cz+14} ${realm.wall}`);
    add(`fill ${cx-14} ${y} ${cz-14} ${cx-14} ${y+3} ${cz+14} ${realm.wall}`);
    add(`fill ${cx+14} ${y} ${cz-14} ${cx+14} ${y+3} ${cz+14} ${realm.wall}`);
    add(`fill ${cx-3} ${y+1} ${cz-3} ${cx+3} ${y+1} ${cz+3} ${realm.roof}`);
    add(`setblock ${cx} ${y+1} ${cz} lantern`);
    add(`setblock ${cx-7} ${y+1} ${cz-7} barrel`);
    add(`setblock ${cx+7} ${y+1} ${cz+7} hay_block`);
    add(`setblock ${cx-7} ${y+1} ${cz+7} composter`);
    add(`setblock ${cx+7} ${y+1} ${cz-7} oak_sign`);
    // Four small, non-overlapping houses around each plaza.
    for (const [hx,hz] of [[-8,-8],[8,-8],[-8,8],[8,8]]) {
      const x=cx+hx, z=cz+hz, w=realm.wall;
      add(`fill ${x-2} ${y} ${z-2} ${x+2} ${y} ${z+2} ${w}`);
      add(`fill ${x-2} ${y+1} ${z-2} ${x+2} ${y+3} ${z+2} ${realm.style==="sand"?"sandstone":realm.style==="spruce"?"spruce_planks":realm.style==="stone"?"stone_bricks":"oak_planks"} hollow`);
      add(`fill ${x-3} ${y+4} ${z-3} ${x+3} ${y+4} ${z+3} ${realm.roof}`);
      add(`setblock ${x} ${y+1} ${z-2} air`);
      add(`setblock ${x-1} ${y+2} ${z-2} glass_pane`);
      add(`setblock ${x+1} ${y+2} ${z-2} glass_pane`);
    }
    add(`setblock ${cx} ${y+1} ${cz-12} lodestone`);
    // A recognizable civic core: raised keep, gatehouse, market stalls,
    // crop plots, wells and a ring road. Kept compact for mobile devices.
    add(`fill ${cx-5} ${y} ${cz-5} ${cx+5} ${y+8} ${cz+5} ${realm.wall} hollow`);
    add(`fill ${cx-7} ${y+9} ${cz-7} ${cx+7} ${y+9} ${cz+7} ${realm.roof}`);
    add(`fill ${cx-2} ${y+1} ${cz-5} ${cx+2} ${y+3} ${cz-5} air`);
    add(`fill ${cx-1} ${y+1} ${cz-6} ${cx+1} ${y+2} ${cz-6} air`);
    add(`setblock ${cx-4} ${y+2} ${cz-4} lantern`);
    add(`setblock ${cx+4} ${y+2} ${cz-4} lantern`);
    add(`setblock ${cx-4} ${y+2} ${cz+4} lantern`);
    add(`setblock ${cx+4} ${y+2} ${cz+4} lantern`);
    // Market square with four stalls and storage.
    for (const [mx,mz,mat] of [[-9,0,"oak_planks"],[9,0,"spruce_planks"],[0,9,"oak_planks"],[0,-9,"spruce_planks"]]) {
      add(`fill ${cx+mx-2} ${y+1} ${cz+mz-2} ${cx+mx+2} ${y+1} ${cz+mz+2} ${mat}`);
      add(`fill ${cx+mx-2} ${y+3} ${cz+mz-2} ${cx+mx+2} ${y+3} ${cz+mz+2} ${realm.roof}`);
      add(`setblock ${cx+mx} ${y+2} ${cz+mz} barrel`);
    }
    // Farm, water channel and public well.
    add(`fill ${cx-12} ${y} ${cz+17} ${cx+12} ${y} ${cz+25} farmland`);
    add(`fill ${cx-12} ${y+1} ${cz+17} ${cx+12} ${y+1} ${cz+25} air`);
    add(`fill ${cx-12} ${y} ${cz+20} ${cx+12} ${y} ${cz+20} water`);
    add(`fill ${cx-2} ${y} ${cz+28} ${cx+2} ${y+2} ${cz+32} ${realm.wall} hollow`);
    add(`setblock ${cx} ${y+1} ${cz+30} water`);
    // Four extra homes outside the original plaza, with a small garden lane.
    for (const [hx,hz] of [[-20,-12],[20,-12],[-20,12],[20,12]]) {
      const home=realm.style==="sand"?"sandstone":realm.style==="spruce"?"spruce_planks":realm.style==="stone"?"stone_bricks":"oak_planks";
      add(`fill ${cx+hx-3} ${y} ${cz+hz-3} ${cx+hx+3} ${y} ${cz+hz+3} ${home}`);
      add(`fill ${cx+hx-3} ${y+1} ${cz+hz-3} ${cx+hx+3} ${y+4} ${cz+hz+3} ${home} hollow`);
      add(`fill ${cx+hx-4} ${y+5} ${cz+hz-4} ${cx+hx+4} ${y+5} ${cz+hz+4} ${realm.roof}`);
      add(`setblock ${cx+hx} ${y+1} ${cz+hz-3} air`);
      add(`setblock ${cx+hx-2} ${y+2} ${cz+hz-3} glass_pane`);
      add(`setblock ${cx+hx+2} ${y+2} ${cz+hz-3} glass_pane`);
      add(`setblock ${cx+hx+2} ${y+1} ${cz+hz+2} composter`);
    }
  }
  realmBuildRunning = true;
  let completed=0;
  const handle=system.runInterval(()=>{
    let budget=4;
    while(budget-->0 && realmBuildQueue.length) {
      const command=realmBuildQueue.shift();
      try { player.runCommand(command); completed++; } catch {}
    }
    if(!realmBuildQueue.length) {
      system.clearRun(handle);
      for (const realm of REALM_OUTPOSTS) {
        const rx=origin.x+realm.dx, rz=origin.z+realm.dz, ry=origin.y;
        const realmKey=realm.name.toLowerCase().replace(/[^a-z0-9]+/g,"_").replace(/^_|_$/g,"");
        const markerTag="og_realm_"+realmKey;
        let marker;
        try {
          marker=player.dimension.getEntities({type:"minecraft:armor_stand",location:{x:rx,y:ry+1,z:rz},maxDistance:8,tags:["og_realm_marker",markerTag]})[0];
        } catch {}
        if (!marker) {
          try {
            marker=player.dimension.spawnEntity("minecraft:armor_stand",{x:rx+0.5,y:ry+1,z:rz+0.5});
            marker.nameTag=realm.name;
            marker.addTag("og_realm_marker");
            marker.addTag(markerTag);
          } catch {}
        }
        let builderExists=false;
        try {
          builderExists=player.dimension.getEntities({type:"minecraft:wandering_trader",location:{x:rx+10,y:ry+1,z:rz+10},maxDistance:8,tags:["og_npc_builder",markerTag]}).length>0;
        } catch {}
        if (!builderExists) {
          try {
            const builder=player.dimension.spawnEntity("minecraft:wandering_trader",{x:rx+10,y:ry+1,z:rz+10});
            builder.nameTag="§aRealm Builder";
            builder.addTag("og_named_npc");
            builder.addTag("og_npc_builder");
            builder.addTag(markerTag);
          } catch {}
        }
      }
      for (const realm of REALM_OUTPOSTS) {
        const area="og_"+realm.name.toLowerCase().split("|")[0].trim().replace(/[^a-z0-9]+/g,"_");
        try { player.runCommand(`tickingarea remove ${area}`); } catch {}
      }
      realmBuildRunning=false;
      player.sendMessage("§a[SATISFY] Seven realm cities finished: castles, outer walls, watchtowers, gates, markets, farms and residential quarters generated.");
    }
  },1);
  player.sendMessage("§6[SATISFY]§r Building seven realm outposts in small batches. Stay in the world until the queue finishes.");
}


// Realm identity markers are placed at each generated outpost. Players receive
// a persistent actionbar label while inside a realm's marked district.
function placeRealmMarker(player, realm, x, y, z) {
  try {
    const marker=player.dimension.spawnEntity("minecraft:armor_stand",{x:x+0.5,y:y+1,z:z+0.5});
    marker.nameTag=realm.name;
    marker.addTag("og_realm_marker");
    marker.addTag("og_realm_"+realm.name.toLowerCase().split("|")[0].trim());
  } catch {}
}
const realmPresence = new Map();
system.runInterval(() => {
  for (const player of world.getPlayers()) {
    try {
      const markers=player.dimension.getEntities({type:"minecraft:armor_stand",location:player.location,maxDistance:34,tags:["og_realm_marker"]});
      if (!markers.length) { 
        const previous=realmPresence.get(player.id);
        if (previous) { player.onScreenDisplay.setActionBar("§7Uncharted lands"); realmPresence.delete(player.id); }
        continue;
      }
      let closest=markers[0], best=Infinity;
      for (const m of markers) {
        const dx=m.location.x-player.location.x, dy=m.location.y-player.location.y, dz=m.location.z-player.location.z;
        const d=dx*dx+dy*dy+dz*dz;
        if(d<best){best=d;closest=m;}
      }
      const label=String(closest.nameTag||"Unknown Realm");
      if(realmPresence.get(player.id)!==label) realmPresence.set(player.id,label);
      player.onScreenDisplay.setActionBar("§6✦ §e"+label+" §6✦");
    } catch {}
  }
},20);

// Realm builders complete a tiny, fixed public-work blueprint near their
// own realm marker. One block is placed per work interval; the marker tag
// prevents repeating a finished job. Native villager AI handles movement,
// beds and work-site routines. This is bounded scripted work, not player-level AI.
const builderProgress = new Map();
const BUILDER_BLUEPRINT = [
  [0,0,0,"oak_planks"], [0,1,0,"oak_fence"], [0,2,0,"lantern"],
  [1,0,0,"oak_planks"], [-1,0,0,"oak_planks"], [0,0,1,"oak_planks"],
  [0,0,-1,"oak_planks"], [1,1,0,"oak_fence"], [-1,1,0,"oak_fence"]
];
system.runInterval(() => {
  for (const player of world.getPlayers()) {
    let builders=[];
    try { builders=player.dimension.getEntities({type:"minecraft:wandering_trader",location:player.location,maxDistance:28,tags:["og_npc_builder"]}); } catch {}
    for (const builder of builders.slice(0,1)) {
      let markers=[];
      try { markers=player.dimension.getEntities({type:"minecraft:armor_stand",location:builder.location,maxDistance:34,tags:["og_realm_marker"]}); } catch {}
      if (!markers.length) continue;
      let marker=markers[0], best=Infinity;
      for (const candidate of markers) {
        const dx=candidate.location.x-builder.location.x, dz=candidate.location.z-builder.location.z;
        const d=dx*dx+dz*dz;
        if(d<best){best=d;marker=candidate;}
      }
      if (marker.hasTag("og_builder_done")) continue;
      const key=String(marker.id);
      const step=builderProgress.get(key) ?? 0;
      const task=BUILDER_BLUEPRINT[step];
      if (!task) { try { marker.addTag("og_builder_done"); } catch {} builderProgress.delete(key); continue; }
      const x=Math.floor(marker.location.x)+5+task[0];
      const y=Math.floor(marker.location.y)-1+task[1];
      const z=Math.floor(marker.location.z)+5+task[2];
      try {
        const block=player.dimension.getBlock({x,y,z});
        if (block && (block.isAir || block.typeId===task[3])) block.setType(task[3]);
        builderProgress.set(key,step+1);
        if (step+1>=BUILDER_BLUEPRINT.length) {
          try { marker.addTag("og_builder_done"); } catch {}
          builderProgress.delete(key);
          player.sendMessage("§a[SATISFY] A realm builder finished a small public lantern stand.");
        }
      } catch {}
      break;
    }
  }
},200);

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
    if (message.toLowerCase() === "satisfy realms") {
      queueRealmBuild(player);
      return;
    }
    const nearby = player.dimension.getEntities({
      type: "minecraft:wandering_trader",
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
  if (entity.typeId !== "minecraft:wandering_trader") return;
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


// NPC interaction layer: villagers keep Minecraft's native navigation/idle AI,
// while this layer adds role-aware dialogue and lightweight per-player cooldowns.
const npcInteractionCooldown = new Map();
const npcGreetings = {
  guide: "Welcome, adventurer. Ask me about the roads, quests, or the Seven Seals.",
  guard: "Halt a moment. The settlement is safe, but keep watch beyond the roads.",
  farmer: "Good day! The fields need tending. Have you visited the farm?",
  blacksmith: "Welcome to the smithy. Ask me about crafting, gear, or materials.",
  merchant: "Welcome! Ask me about trade, supplies, or the caravan.",
  guild: "The Adventurers Guild is open. Ask about quests, contracts, or your rank.",
  archivist: "The archive holds fragments of the old kingdoms. Ask about the Seven Seals.",
  innkeeper: "Welcome to the inn. Travellers always have news to share.",
  healer: "I help travellers recover. Ask the Guild about safe routes and supplies.",
  ranger: "I scout the roads and wild places. Keep your map close, adventurer.",
  elf: "The old forests remember the first kingdoms. Walk gently beneath their boughs.",
  dwarf: "Stone, steel and patience make lasting work. The mountain halls hold old secrets.",
  mage: "Magic follows knowledge and discipline. The Seven Seals are tied to ancient powers.",
  generic: "Hello, adventurer. I am part of the people of Valoria. Ask me about this kingdom."
};

const interactSignal = world.afterEvents.playerInteractWithEntity;
if (interactSignal && typeof interactSignal.subscribe === "function") {
  interactSignal.subscribe((ev) => {
    const npc = ev.target;
    if (!npc || npc.typeId !== "minecraft:wandering_trader" || !npc.hasTag("og_named_npc")) return;
    const player = ev.player;
    const key = player.id + ":" + npc.id;
    const now = Date.now();
    if ((npcInteractionCooldown.get(key) ?? 0) > now) return;
    npcInteractionCooldown.set(key, now + 1800);
    const role = roleFromName(npc.nameTag ?? "");
    const greeting = npcGreetings[role] ?? npcGreetings.generic;
    system.runTimeout(() => {
      try { player.sendMessage("§e" + (npc.nameTag || "Villager") + "§r: " + greeting); } catch {}
    }, 1);
  });
}
