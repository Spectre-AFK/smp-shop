# Checks the SMPShop datapack without running Minecraft.
#   powershell -ExecutionPolicy Bypass -File tools\check.ps1
# Exit code 0 = all checks passed, 1 = at least one problem.
param(
    [string]$PackPath = (Join-Path (Split-Path -Parent $PSScriptRoot) 'SMPShop'),
    [switch]$SkipSelfTest
)
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2

$MinFormat = 48
$MaxFormat = 129
# Every supported release: "release = data format, overlay it must use".
$ReleaseText = @'
1.21 = 48 legacy
1.21.1 = 48 legacy
1.21.2 = 57 legacy
1.21.3 = 57 legacy
1.21.4 = 61 legacy
1.21.5 = 71 modern
1.21.6 = 80 modern
1.21.7 = 81 modern
1.21.8 = 81 modern
1.21.9 = 88 modern
1.21.10 = 88 modern
1.21.11 = 94 modern
26.1 = 101 modern
26.1.1 = 101 modern
26.1.2 = 101 modern
26.2 = 107 modern
26.3 = 121 modern
26.4 = 129 modern
26.4.1 = 129 modern
'@
$Predicate = '[!minecraft:custom_name,!minecraft:custom_data,minecraft:enchantments={},minecraft:lore=[]]'

# --- Price data -------------------------------------------------------------
# Recipes: "output count = ingredients". Water, fuel and the wood in tripwire hooks count as free.
# Not every recipe in the game is here: only ones that connect tradeable goods.
$RecipeText = @'
9 iron_ingot = 1 iron_block
1 iron_block = 9 iron_ingot
9 iron_nugget = 1 iron_ingot
1 iron_ingot = 9 iron_nugget
9 gold_ingot = 1 gold_block
1 gold_block = 9 gold_ingot
9 gold_nugget = 1 gold_ingot
1 gold_ingot = 9 gold_nugget
9 copper_ingot = 1 copper_block
1 copper_block = 9 copper_ingot
9 diamond = 1 diamond_block
1 diamond_block = 9 diamond
9 coal = 1 coal_block
1 coal_block = 9 coal
9 redstone = 1 redstone_block
1 redstone_block = 9 redstone
9 lapis_lazuli = 1 lapis_block
1 lapis_block = 9 lapis_lazuli
9 slime_ball = 1 slime_block
1 slime_block = 9 slime_ball
9 wheat = 1 hay_block
1 hay_block = 9 wheat
9 bone_meal = 1 bone_block
1 bone_block = 9 bone_meal
3 bone_meal = 1 bone
1 iron_ingot = 1 raw_iron
1 gold_ingot = 1 raw_gold
1 copper_ingot = 1 raw_copper
1 cobblestone = 1 stone
1 stone = 1 cobblestone
1 cobbled_deepslate = 1 deepslate
1 deepslate = 1 cobbled_deepslate
1 bricks = 4 brick
1 brick = 1 clay_ball
4 clay_ball = 1 clay
1 glass = 1 sand
16 glass_pane = 6 glass
3 glass_bottle = 3 glass
1 quartz_block = 4 quartz
2 diorite = 2 cobblestone + 2 quartz
2 andesite = 1 diorite + 1 cobblestone
1 granite = 1 diorite + 1 quartz
1 glowstone = 4 glowstone_dust
4 glowstone_dust = 1 glowstone
3 paper = 3 sugar_cane
1 name_tag = 1 paper + 1 iron_nugget
1 name_tag = 1 paper + 1 gold_nugget
1 sugar = 1 sugar_cane
1 book = 3 paper + 1 leather
1 writable_book = 1 book + 1 ink_sac + 1 feather
1 leather = 4 rabbit_hide
1 white_wool = 4 string
1 white_dye = 1 bone_meal
1 blue_dye = 1 lapis_lazuli
2 light_blue_dye = 1 blue_dye + 1 white_dye
1 black_dye = 1 ink_sac
1 green_dye = 1 cactus
1 red_dye = 1 beetroot
2 pink_dye = 1 red_dye + 1 white_dye
2 purple_dye = 1 blue_dye + 1 red_dye
2 lime_dye = 1 green_dye + 1 white_dye
2 cyan_dye = 1 blue_dye + 1 green_dye
2 gray_dye = 1 black_dye + 1 white_dye
4 pumpkin_seeds = 1 pumpkin
1 melon = 9 melon_slice
1 bread = 3 wheat
1 golden_carrot = 1 carrot + 8 gold_nugget
2 blaze_powder = 1 blaze_rod
1 baked_potato = 1 potato
1 fermented_spider_eye = 1 spider_eye + 1 sugar + 1 brown_mushroom
4 oak_planks = 1 oak_log
4 stick = 2 oak_planks
1 oak_boat = 5 oak_planks
4 spruce_planks = 1 spruce_log
4 stick = 2 spruce_planks
1 spruce_boat = 5 spruce_planks
4 birch_planks = 1 birch_log
4 stick = 2 birch_planks
4 jungle_planks = 1 jungle_log
4 stick = 2 jungle_planks
1 jungle_boat = 5 jungle_planks
4 acacia_planks = 1 acacia_log
4 stick = 2 acacia_planks
1 acacia_boat = 5 acacia_planks
4 dark_oak_planks = 1 dark_oak_log
4 stick = 2 dark_oak_planks
1 dark_oak_boat = 5 dark_oak_planks
4 mangrove_planks = 1 mangrove_log
4 stick = 2 mangrove_planks
4 cherry_planks = 1 cherry_log
4 stick = 2 cherry_planks
2 tripwire_hook = 1 iron_ingot
1 compass = 4 iron_ingot + 1 redstone
1 bucket = 3 iron_ingot
1 water_bucket = 1 bucket
1 lava_bucket = 1 bucket
1 milk_bucket = 1 bucket
'@

# What villagers and wandering traders pay at base price: "emeralds = count item".
$VillagerBuysText = @'
1 = 4 iron_ingot
1 = 3 gold_ingot
1 = 1 diamond
1 = 10 coal
1 = 20 stone
1 = 16 granite
1 = 16 andesite
1 = 16 diorite
1 = 12 quartz
1 = 10 clay_ball
1 = 11 glass_pane
1 = 9 glass_bottle
1 = 24 paper
1 = 4 book
1 = 2 writable_book
1 = 5 ink_sac
1 = 1 compass
1 = 6 leather
1 = 9 rabbit_hide
1 = 2 rabbit_foot
1 = 4 turtle_scute
1 = 24 flint
1 = 32 stick
1 = 14 string
1 = 24 feather
1 = 8 tripwire_hook
1 = 1 oak_boat
1 = 1 spruce_boat
1 = 1 jungle_boat
1 = 1 acacia_boat
1 = 1 dark_oak_boat
1 = 32 rotten_flesh
1 = 22 nether_wart
1 = 20 wheat
1 = 26 potato
1 = 22 carrot
1 = 15 beetroot
1 = 6 pumpkin
1 = 4 melon
1 = 10 sweet_berries
1 = 10 dried_kelp_block
1 = 14 chicken
1 = 7 porkchop
1 = 4 rabbit
1 = 10 beef
1 = 7 mutton
1 = 15 cod
1 = 13 salmon
1 = 6 tropical_fish
1 = 4 pufferfish
1 = 18 white_wool
1 = 18 black_wool
1 = 18 gray_wool
1 = 18 brown_wool
1 = 12 white_dye
1 = 12 black_dye
1 = 12 gray_dye
1 = 12 light_gray_dye
1 = 12 light_blue_dye
1 = 12 blue_dye
1 = 12 lime_dye
1 = 12 green_dye
1 = 12 cyan_dye
1 = 12 red_dye
1 = 12 pink_dye
1 = 12 orange_dye
1 = 12 yellow_dye
1 = 12 purple_dye
1 = 12 magenta_dye
1 = 12 brown_dye
1 = 1 lava_bucket
2 = 1 water_bucket
2 = 1 milk_bucket
3 = 1 fermented_spider_eye
1 = 4 baked_potato
1 = 1 hay_block
'@
# Left out on purpose: wandering traders pay 1 emerald for a water bottle. See the README.

# What villagers and wandering traders charge: "emeralds = count item" (cheapest known offer).
$VillagerSellsText = @'
1 = 2 redstone
1 = 1 lapis_lazuli
2 = 1 glowstone
5 = 1 ender_pearl
1 = 10 brick
1 = 1 quartz_block
1 = 4 glass
1 = 6 bread
1 = 1 white_wool
1 = 1 pumpkin
1 = 1 sugar_cane
3 = 1 cactus
4 = 1 slime_ball
1 = 1 name_tag
1 = 4 gunpowder
1 = 8 sand
1 = 8 oak_log
'@

# --- Helpers ----------------------------------------------------------------
$script:Problems = $null
function Add-Problem([string]$Text) { [void]$script:Problems.Add($Text) }

function Get-RelName([string]$Root, [string]$Full) { $Full.Substring($Root.Length).TrimStart('\', '/').Replace('\', '/') }

# Returns the expanded line. A key that is not supplied is a problem.
function Expand-Macro([string]$Line, [hashtable]$Values, [string]$Where) {
    $out = $Line.Substring(1)
    foreach ($m in [regex]::Matches($Line, '\$\(([^)]*)\)')) {
        $k = $m.Groups[1].Value
        if ($Values.ContainsKey($k)) { $out = $out.Replace('$(' + $k + ')', [string]$Values[$k]) }
        else { Add-Problem "${Where}: macro value '$k' is never supplied" }
    }
    $out
}

# Same arithmetic as dispatch.mcfunction and trade/split.mcfunction.
function Get-TriggerAction([int]$V, [hashtable]$Buy, [hashtable]$Sell, [hashtable]$Cats) {
    if ($V -eq 1) { return 'home' }
    if ($V -ge 101 -and $V -le 109 -and $Cats.ContainsKey($V - 100)) { return "buylist $($V - 100)" }
    if ($V -ge 201 -and $V -le 209 -and $Cats.ContainsKey($V - 200)) { return "selllist $($V - 200)" }
    if ($V -ge 11001 -and $V -le 19999) {
        $r = $V - 10000; $q = $r % 10; $n = [int][math]::Floor($r / 10)
        if ($q -ge 1 -and $q -le 2 -and $Buy.ContainsKey($n)) { return "buy $n $q" }
    }
    if ($V -ge 21001 -and $V -le 29999) {
        $r = $V - 20000; $q = $r % 10; $n = [int][math]::Floor($r / 10)
        if ($q -ge 1 -and $q -le 3 -and $Sell.ContainsKey($n)) { return "sell $n $q" }
    }
    'invalid'
}

# Expands a ui file, parses its tellraw JSON and compares its buttons with the expected actions.
function Test-UiFile([string]$File, [string]$Where, [hashtable]$Values, [string[]]$Expected, [bool]$Modern, [hashtable]$Buy, [hashtable]$Sell, [hashtable]$Cats) {
    $found = @()
    foreach ($raw in [IO.File]::ReadAllLines($File)) {
        $line = $raw.Trim()
        if ($line -eq '' -or $line.StartsWith('#')) { continue }
        if ($line.StartsWith('$')) { $line = Expand-Macro $line $Values $Where }
        if (-not $line.StartsWith('tellraw @s ')) { Add-Problem "${Where}: only 'tellraw @s' is expected in ui files"; continue }
        try { $json = ConvertFrom-Json $line.Substring(11) } catch { Add-Problem "${Where}: tellraw text is not valid JSON"; continue }
        foreach ($part in @($json)) {
            $names = @($part.PSObject.Properties | ForEach-Object { $_.Name })
            $evName = 'clickEvent'; $cmdName = 'value'
            if ($Modern) { $evName = 'click_event'; $cmdName = 'command' }
            if ($names -contains $evName) {
                $ev = $part.$evName
                $cmd = $null
                if (@($ev.PSObject.Properties | ForEach-Object { $_.Name }) -contains $cmdName) { $cmd = [string]$ev.$cmdName }
                if ($ev.action -cne 'run_command' -or $cmd -cnotmatch '^/trigger shop set (\d+)$') { Add-Problem "${Where}: button does not run '/trigger shop set <value>': $cmd"; continue }
                $found += Get-TriggerAction ([int]$Matches[1]) $Buy $Sell $Cats
            }
        }
    }
    if (($found -join '|') -cne ($Expected -join '|')) { Add-Problem "${Where}: buttons lead to [$($found -join ', ')] but should lead to [$($Expected -join ', ')]" }
}

function ConvertTo-PriceTable([string]$Text) {
    foreach ($l in $Text -split "`r?`n") {
        if ($l -match '^(\d+) = (\d+) (\w+)$') { [pscustomobject]@{ Item = $Matches[3]; Each = [double]$Matches[1] / [double]$Matches[2] } }
        elseif ($l.Trim()) { throw "Bad price table line: $l" }
    }
}

# Cheapest cost of every item reachable from the starting prices through the recipe table.
function Get-CheapestCost([hashtable]$Start) {
    $cost = @{}; foreach ($k in $Start.Keys) { $cost[$k] = $Start[$k] }
    $recipes = foreach ($l in $RecipeText -split "`r?`n") {
        if (-not $l.Trim()) { continue }
        $side = $l -split ' = '
        $o = $side[0] -split ' '
        $in = @(foreach ($p in $side[1] -split ' \+ ') { $x = $p -split ' '; [pscustomobject]@{ N = [int]$x[0]; Item = $x[1] } })
        [pscustomobject]@{ N = [int]$o[0]; Item = $o[1]; In = $in }
    }
    for ($pass = 0; $pass -lt 50; $pass++) {
        $changed = $false
        foreach ($r in $recipes) {
            $sum = 0.0; $ok = $true
            foreach ($i in $r.In) { if ($cost.ContainsKey($i.Item)) { $sum += $i.N * $cost[$i.Item] } else { $ok = $false; break } }
            if (-not $ok) { continue }
            $each = $sum / $r.N
            if (-not $cost.ContainsKey($r.Item) -or $each -lt $cost[$r.Item] - 1e-9) { $cost[$r.Item] = $each; $changed = $true }
        }
        if (-not $changed) { break }
    }
    $cost
}

# --- The checks -------------------------------------------------------------
function Test-Pack([string]$Root) {
    $script:Problems = New-Object System.Collections.ArrayList
    $Root = (Resolve-Path $Root).Path
    $files = @(Get-ChildItem -LiteralPath $Root -Recurse -File)

    # 1. Encoding and JSON
    foreach ($f in $files) {
        $rel = Get-RelName $Root $f.FullName
        $b = [IO.File]::ReadAllBytes($f.FullName)
        if ($b.Length -ge 3 -and $b[0] -eq 0xEF -and $b[1] -eq 0xBB -and $b[2] -eq 0xBF) { Add-Problem "${rel}: file starts with a BOM. Save it as UTF-8 without BOM" }
        if ($f.Extension -in '.json', '.mcmeta') { try { [void](ConvertFrom-Json ([IO.File]::ReadAllText($f.FullName))) } catch { Add-Problem "${rel}: not valid JSON" } }
    }
    $metaFile = Join-Path $Root 'pack.mcmeta'
    if (-not (Test-Path -LiteralPath $metaFile)) { Add-Problem 'pack.mcmeta is missing'; return }
    try { $meta = ConvertFrom-Json ([IO.File]::ReadAllText($metaFile)) } catch { return }

    # 2. Pack and overlay ranges
    $p = $meta.pack
    if ($p.pack_format -ne $MinFormat -or $p.min_format -ne $MinFormat -or $p.max_format -ne $MaxFormat -or (@($p.supported_formats) -join ',') -ne "$MinFormat,$MaxFormat") { Add-Problem "pack.mcmeta: pack range is not $MinFormat to $MaxFormat" }
    $next = $MinFormat
    foreach ($e in @($meta.overlays.entries) | Sort-Object { $_.min_format }) {
        if ((@($e.formats) -join ',') -ne "$($e.min_format),$($e.max_format)") { Add-Problem "pack.mcmeta: overlay $($e.directory) has 'formats' that differ from min_format/max_format" }
        if ($e.min_format -ne $next) { Add-Problem "pack.mcmeta: gap or overlap before overlay $($e.directory)" }
        $next = $e.max_format + 1
    }
    if ($next -ne $MaxFormat + 1) { Add-Problem "pack.mcmeta: overlays do not reach format $MaxFormat" }

    $releases = @(foreach ($l in $ReleaseText -split "`r?`n") {
        if ($l -match '^(\S+) = (\d+) (\w+)$') { [pscustomobject]@{ Name = $Matches[1]; Format = [int]$Matches[2]; Overlay = $Matches[3] } }
        elseif ($l.Trim()) { throw "Bad release table line: $l" }
    })
    foreach ($rel in $releases) {
        if ($rel.Format -lt $p.min_format -or $rel.Format -gt $p.max_format) { Add-Problem "release $($rel.Name) (format $($rel.Format)) is outside the pack range" }
        $hit = @($meta.overlays.entries | Where-Object { $rel.Format -ge $_.min_format -and $rel.Format -le $_.max_format } | ForEach-Object { $_.directory })
        if ($hit.Count -ne 1 -or $hit[0] -cne $rel.Overlay) { Add-Problem "release $($rel.Name) (format $($rel.Format)) uses overlay [$($hit -join ', ')] but should use $($rel.Overlay)" }
    }
    $script:ReleaseSummary = "$($releases.Count) releases covered: $($releases[0].Name) to $($releases[-1].Name)"

    # 3. Which functions exist where
    $have = @{ base = @{}; legacy = @{}; modern = @{} }
    foreach ($f in $files) {
        $rel = Get-RelName $Root $f.FullName
        if ($rel -match '(^|/)(functions|tags/functions)/') { Add-Problem "${rel}: folder must be singular 'function' since 1.21" }
        if ($rel -cmatch '^(?:(legacy|modern)/)?data/smpshop/function/(.+)\.mcfunction$') {
            $where = 'base'; if ($Matches.ContainsKey(1) -and $Matches[1]) { $where = $Matches[1] }
            $have[$where]["smpshop:$($Matches[2])"] = $f.FullName
        }
    }
    foreach ($k in $have.legacy.Keys) { if (-not $have.modern.ContainsKey($k)) { Add-Problem "$k exists in legacy but not in modern" } }
    foreach ($k in $have.modern.Keys) { if (-not $have.legacy.ContainsKey($k)) { Add-Problem "$k exists in modern but not in legacy" } }
    $exists = { param($n) $have.base.ContainsKey($n) -or ($have.legacy.ContainsKey($n) -and $have.modern.ContainsKey($n)) }
    foreach ($t in 'load', 'tick') {
        $tf = Join-Path $Root "data/minecraft/tags/function/$t.json"
        if (-not (Test-Path -LiteralPath $tf)) { Add-Problem "tag $t.json is missing"; continue }
        try { $vals = @((ConvertFrom-Json ([IO.File]::ReadAllText($tf))).values) } catch { continue }
        if ($vals -cnotcontains "smpshop:$t") { Add-Problem "tag $t.json does not run smpshop:$t" }
        foreach ($v in $vals) { if (-not (& $exists $v)) { Add-Problem "tag $t.json lists missing function $v" } }
    }

    # 4. Line rules
    $lineCount = 0
    foreach ($where in 'base', 'legacy', 'modern') {
        foreach ($name in $have[$where].Keys) {
            $no = 0; $isUi = $name.StartsWith('smpshop:ui/')
            if ($isUi -ne ($where -ne 'base')) { Add-Problem "${name}: ui files belong only in the overlays, everything else only in the base" }
            foreach ($raw in [IO.File]::ReadAllLines($have[$where][$name])) {
                $no++; $line = $raw.Trim()
                if ($line -eq '' -or $line.StartsWith('#')) { continue }
                $lineCount++; $at = "$where $name line $no"
                if ($line.StartsWith('/')) { Add-Problem "${at}: commands in functions have no leading slash" }
                if ($line.StartsWith('$')) { if (-not $line.Contains('$(')) { Add-Problem "${at}: starts with `$ but uses no macro value" } }
                elseif ($line.Contains('$(')) { Add-Problem "${at}: uses a macro value but does not start with `$" }
                foreach ($m in [regex]::Matches($line, '(?<![\w:])function ([#a-z0-9_.:/-]+)')) { if (-not (& $exists $m.Groups[1].Value)) { Add-Problem "${at}: missing function $($m.Groups[1].Value)" } }
                $old = $line -cmatch 'clickEvent|hoverEvent'; $new = $line -cmatch 'click_event|hover_event'
                if (($old -and $where -ne 'legacy') -or ($new -and $where -ne 'modern')) { Add-Problem "${at}: wrong click/hover syntax for this folder" }
                if ($name -eq 'smpshop:config') { continue }
                if ($line -match '(?<!\w)(schedule|gamerule)(?!\w)') { Add-Problem "${at}: schedule and gamerule must not be used" }
                foreach ($m in [regex]::Matches($line, '(?:^\$?|run )(give|clear) (\S+) (\S+)')) {
                    if ($m.Groups[2].Value -cne '@s') { Add-Problem "${at}: trades may only target @s" }
                    if ($m.Groups[1].Value -eq 'clear' -and -not $m.Groups[3].Value.EndsWith($Predicate)) { Add-Problem "${at}: clear without the plain-item test" }
                }
            }
        }
    }

    # 5. Catalogue
    $cfg = $have.base['smpshop:config']
    if (-not $cfg) { Add-Problem 'config.mcfunction is missing'; return }
    $cats = @{}; $buy = @{}; $sell = @{}; $no = 0
    $resets = @{}
    foreach ($raw in [IO.File]::ReadAllLines($cfg)) {
        $no++; $line = $raw.Trim(); $at = "config line $no"
        if ($line -eq '' -or $line.StartsWith('#')) { continue }
        if ($line -cmatch '^data modify storage smpshop:catalog (categories|buy|sell) set value \[\]$') { $resets[$Matches[1]] = 1; continue }
        if ($line -cnotmatch '^data modify storage smpshop:catalog (categories|buy|sell) append value \{(.*)\}$') { Add-Problem "${at}: not a valid category or item line"; continue }
        $list = $Matches[1]; $body = $Matches[2]
        $pair = '\s*[a-z]+\s*:\s*(?:"[^"\\$]*"|-?\d{1,9})\s*'
        if ($body -cnotmatch "^$pair(,$pair)*$") { Add-Problem "${at}: fields must look like key:number or key:`"text`", separated by commas"; continue }
        $row = @{}
        foreach ($m in [regex]::Matches($body, '([a-z]+)\s*:\s*(?:"([^"]*)"|(-?\d+))')) {
            $k = $m.Groups[1].Value
            if ($row.ContainsKey($k)) { Add-Problem "${at}: field $k appears twice" }
            if ($m.Groups[3].Success) { $row[$k] = [int]$m.Groups[3].Value } else { $row[$k] = $m.Groups[2].Value }
        }
        $need = switch ($list) { 'categories' { 'c', 'name' } 'buy' { 'n', 'cat', 'id', 'name', 'count', 'price', 'stack' } 'sell' { 'n', 'cat', 'id', 'name', 'count', 'price' } }
        $bad = $false
        foreach ($k in $need) {
            $wantText = $k -in 'id', 'name'
            if (-not $row.ContainsKey($k)) { Add-Problem "${at}: field $k is missing"; $bad = $true }
            elseif (($row[$k] -is [string]) -ne $wantText) { Add-Problem "${at}: field $k has the wrong type"; $bad = $true }
        }
        foreach ($k in $row.Keys) { if ($need -cnotcontains $k) { Add-Problem "${at}: unknown field $k" } }
        if ($bad) { continue }
        if (-not $resets.ContainsKey($list)) { Add-Problem "${at}: the $list list is not emptied before this line" }
        if ($row.name.Trim() -eq '') { Add-Problem "${at}: name is empty" }
        if ($list -eq 'categories') {
            if ($row.c -lt 1 -or $row.c -gt 9) { Add-Problem "${at}: category number must be 1 to 9" }
            if ($cats.ContainsKey($row.c)) { Add-Problem "${at}: category $($row.c) is used twice" }
            $cats[$row.c] = $row; continue
        }
        if ($row.n -lt 100 -or $row.n -gt 999) { Add-Problem "${at}: n must be 100 to 999" }
        if ($buy.ContainsKey($row.n) -or $sell.ContainsKey($row.n)) { Add-Problem "${at}: item number $($row.n) is used twice" }
        if ($row.id -cnotmatch '^[a-z0-9_.-]+:[a-z0-9_./-]+$') { Add-Problem "${at}: '$($row.id)' is not a plain item ID such as minecraft:stone" }
        if ($row.id -in 'minecraft:emerald', 'minecraft:emerald_block', 'minecraft:emerald_ore', 'minecraft:deepslate_emerald_ore') { Add-Problem "${at}: emerald items may not be traded" }
        if ($row.count -lt 1 -or $row.count -gt 2304) { Add-Problem "${at}: count must be 1 to 2304"; continue }
        if ($row.price -lt 1 -or $row.price -gt 1280) { Add-Problem "${at}: price must be 1 to 1280, so that 5 lots stay within the 6400 emerald limit"; continue }
        if ($list -eq 'buy') {
            if ($row.stack -lt 1 -or $row.stack -gt 99) { Add-Problem "${at}: stack must be 1 to 99"; continue }
            if ([math]::Ceiling(5 * $row.count / $row.stack) -gt 36) { Add-Problem "${at}: 5 lots do not fit in 36 slots" }
            $buy[$row.n] = $row
        } else {
            if ([math]::Floor(2304 / $row.count) * $row.price -gt 6400) { Add-Problem "${at}: selling a full inventory would pay more than 6400 emeralds" }
            if (5 * $row.count -gt 2304) { Add-Problem "${at}: 5 lots do not fit in a full inventory" }
            $sell[$row.n] = $row
        }
    }
    foreach ($r in @($buy.Values) + @($sell.Values)) { if (-not $cats.ContainsKey($r.cat)) { Add-Problem "config item $($r.n): category $($r.cat) does not exist" } }
    if ($cats.Count -eq 0 -or ($buy.Count + $sell.Count) -eq 0) { Add-Problem 'config: the shop is empty' }

    # 6. Expand every menu line for every catalogue row, in both syntaxes
    $expanded = 0
    foreach ($ov in 'legacy', 'modern') {
        $mod = $ov -eq 'modern'
        $jobs = New-Object System.Collections.ArrayList
        $catIds = @($cats.Keys | Sort-Object)
        [void]$jobs.Add(@('home', @{}, @()))
        [void]$jobs.Add(@('error', @{}, @('home')))
        foreach ($c in $catIds) {
            [void]$jobs.Add(@('category_button', $cats[$c], @("buylist $c", "selllist $c")))
            foreach ($mode in @('Buy', 'Sell', 2, 'selllist'), @('Sell', 'Buy', 1, 'buylist')) {
                $v = $cats[$c].Clone(); $v['this'] = $mode[0]; $v['other'] = $mode[1]; $v['o'] = $mode[2]
                [void]$jobs.Add(@('header', $v, @()))
                [void]$jobs.Add(@('footer', $v, @('home', "$($mode[3]) $c")))
            }
        }
        foreach ($mode in @('buy', $buy, 10000, 2, 'bought'), @('sell', $sell, 20000, 3, 'sold')) {
            foreach ($r in $mode[1].Values) {
                $v = $r.Clone(); $v['count5'] = 5 * $r.count; $v['price5'] = 5 * $r.price
                $v['unit'] = 'emeralds'; if ($r.price -eq 1) { $v['unit'] = 'emerald' }
                [void]$jobs.Add(@("row_$($mode[0])", $v, @(1..$mode[3] | ForEach-Object { "$($mode[0]) $($r.n) $_" })))
                foreach ($q in 1..$mode[3]) {
                    $lots = switch ($q) { 1 { 1 } 2 { 5 } 3 { [math]::Floor(2304 / $r.count) } }
                    $t = @{ id = $r.id; name = $r.name; cat = $r.cat; total = $lots * $r.count; pay = $lots * $r.price; unit = 'emeralds'; v = $mode[2] + 10 * $r.n + $q }
                    [void]$jobs.Add(@($mode[4], $t, @("$($mode[0]) $($r.n) $q", "$($mode[0])list $($r.cat)")))
                    if ($mod) {
                        $base = 'count', 'take', 'payout'; if ($mode[0] -eq 'buy') { $base = 'give', 'charge' }
                        foreach ($fn in $base) { [void]$jobs.Add(@("trade/$fn", $t, $null)) }
                    }
                }
                if ($mod) { [void]$jobs.Add(@('trade/lookup', @{ n = $r.n }, $null)) }
            }
        }
        if ($mod) { foreach ($c in $catIds) { foreach ($fn in 'find_category', 'list') { [void]$jobs.Add(@("menu/$fn", @{ c = $c }, $null)) } } }
        $used = @{}
        foreach ($j in $jobs) {
            $expanded++
            if ($null -ne $j[2]) {
                $fn = "smpshop:ui/$($j[0])"; $used[$fn] = 1
                if (-not $have[$ov].ContainsKey($fn)) { Add-Problem "$ov has no $fn"; continue }
                Test-UiFile $have[$ov][$fn] "$ov $fn" $j[1] $j[2] $mod $buy $sell $cats
            } else {
                $fn = "smpshop:$($j[0])"; $used[$fn] = 1
                if (-not $have.base.ContainsKey($fn)) { Add-Problem "base has no $fn"; continue }
                foreach ($raw in [IO.File]::ReadAllLines($have.base[$fn])) {
                    if (-not $raw.Trim().StartsWith('$')) { continue }
                    $x = Expand-Macro $raw.Trim() $j[1] "base $fn"
                    if ($j[0] -like 'trade/*' -and $x -match '(give|clear) @s' -and $x -cnotmatch "(give|clear) @s [a-z0-9_.-]+:[a-z0-9_./-]+($([regex]::Escape($Predicate)))? \d+$") { Add-Problem "base ${fn}: expands to a malformed command: $x" }
                }
            }
        }
        # Every macro file must be covered above, so a new one cannot slip through unchecked.
        foreach ($set in $ov, 'base') {
            if ($set -eq 'base' -and -not $mod) { continue }
            foreach ($fn in $have[$set].Keys) { if (-not $used.ContainsKey($fn) -and [IO.File]::ReadAllText($have[$set][$fn]) -match '(?m)^\s*\$') { Add-Problem "$set ${fn}: macro file is not covered by this checker" } }
        }
    }

    # 7. Price loops
    $value = @{}; $shop = @{}
    foreach ($r in $sell.Values) { $i = $r.id -replace '^minecraft:', ''; $e = $r.price / $r.count; if (-not $shop.ContainsKey($i) -or $e -gt $shop[$i]) { $shop[$i] = $e } }
    foreach ($t in ConvertTo-PriceTable $VillagerBuysText) { if (-not $value.ContainsKey($t.Item) -or $t.Each -gt $value[$t.Item]) { $value[$t.Item] = $t.Each } }
    $start = @{}
    foreach ($r in $buy.Values) { $i = $r.id -replace '^minecraft:', ''; $e = $r.price / $r.count; if (-not $start.ContainsKey($i) -or $e -lt $start[$i]) { $start[$i] = $e } }
    $cost = Get-CheapestCost $start
    foreach ($i in $cost.Keys) {
        if ($shop.ContainsKey($i) -and $shop[$i] -ge $cost[$i] - 1e-9) { Add-Problem ('price loop: {0} can be bought or crafted from shop goods for {1:0.####} each and sold back for {2:0.####}' -f $i, $cost[$i], $shop[$i]) }
        if ($value.ContainsKey($i) -and $value[$i] -gt $cost[$i] + 1e-9) { Add-Problem ('price loop: {0} can be bought or crafted from shop goods for {1:0.####} each and sold to villagers for {2:0.####}' -f $i, $cost[$i], $value[$i]) }
    }
    $start = @{}; foreach ($t in ConvertTo-PriceTable $VillagerSellsText) { $start[$t.Item] = $t.Each }
    $cost = Get-CheapestCost $start
    foreach ($i in $cost.Keys) { if ($shop.ContainsKey($i) -and $shop[$i] -ge $cost[$i] - 1e-9) { Add-Problem ('price loop: {0} costs {1:0.####} each from villagers and sells to the shop for {2:0.####}' -f $i, $cost[$i], $shop[$i]) } }

    $script:Summary = "$($files.Count) files, $lineCount commands, $($cats.Count) categories, $($buy.Count) buy items, $($sell.Count) sell items, $expanded macro expansions"
}

# --- Run --------------------------------------------------------------------
$script:Summary = ''
$script:ReleaseSummary = ''
Write-Output "Checking $PackPath"
Test-Pack $PackPath
$real = @($script:Problems)
$realSummary = $script:Summary
$realReleases = $script:ReleaseSummary
if ($real.Count) { $real | Select-Object -Unique | ForEach-Object { Write-Output "  FAIL  $_" } }
else { Write-Output "  PASS  $realSummary"; Write-Output "  PASS  $realReleases" }

$selfOk = $true
if (-not $SkipSelfTest -and $real.Count -eq 0) {
    Write-Output 'Self-test: each deliberate mistake below must be caught'
    $enc = New-Object Text.UTF8Encoding $false
    $cases = @(
        @{ Name = 'direct price loop (stone sells above its buy price)'; File = 'data/smpshop/function/config.mcfunction'; Add = 'data modify storage smpshop:catalog sell append value {n:990,cat:1,id:"minecraft:stone",name:"Stone",count:8,price:1}'; Expect = 'price loop: stone ' }
        @{ Name = 'crafting price loop (iron blocks)'; File = 'data/smpshop/function/config.mcfunction'; Add = 'data modify storage smpshop:catalog sell append value {n:991,cat:3,id:"minecraft:iron_block",name:"Block of Iron",count:1,price:7}'; Expect = 'price loop: iron_block ' }
        @{ Name = 'villager price loop (cheap logs)'; File = 'data/smpshop/function/config.mcfunction'; Add = 'data modify storage smpshop:catalog buy append value {n:992,cat:1,id:"minecraft:oak_log",name:"Oak Log",count:16,price:1,stack:64}'; Expect = 'sold to villagers' }
        @{ Name = 'missing function reference'; File = 'data/smpshop/function/tick.mcfunction'; Add = 'function smpshop:does_not_exist'; Expect = 'missing function smpshop:does_not_exist' }
        @{ Name = 'duplicate item number'; File = 'data/smpshop/function/config.mcfunction'; Add = 'data modify storage smpshop:catalog sell append value {n:101,cat:1,id:"minecraft:dirt",name:"Dirt",count:64,price:1}'; Expect = 'item number 101 is used twice' }
        @{ Name = 'button pointing at the wrong action'; File = 'modern/data/smpshop/function/ui/row_buy.mcfunction'; Find = 'set 1$(n)2'; Replace = 'set 1$(n)1'; Expect = 'but should lead to' }
        @{ Name = 'old click syntax in the modern overlay'; File = 'modern/data/smpshop/function/ui/error.mcfunction'; Find = 'click_event'; Replace = 'clickEvent'; Expect = 'wrong click/hover syntax' }
        @{ Name = 'modern overlay ends at 1.21.11'; File = 'pack.mcmeta'; Find = '"formats": [71, 129], "min_format": 71, "max_format": 129'; Replace = '"formats": [71, 94], "min_format": 71, "max_format": 94'; Expect = 'release 26.1 (format 101) uses overlay []' }
    )
    foreach ($c in $cases) {
        $tmp = Join-Path ([IO.Path]::GetTempPath()) ('smpshop-check-' + [guid]::NewGuid().ToString('N'))
        try {
            Copy-Item -LiteralPath $PackPath -Destination $tmp -Recurse
            $file = Join-Path $tmp $c.File
            $text = [IO.File]::ReadAllText($file)
            if ($c.ContainsKey('Add')) { $new = $text.TrimEnd() + "`n" + $c.Add + "`n" } else { $new = $text.Replace($c.Find, $c.Replace) }
            if ($new -ceq $text) { throw "self-test '$($c.Name)' changed nothing" }
            [IO.File]::WriteAllText($file, $new, $enc)
            Test-Pack $tmp
            $hit = @($script:Problems | Where-Object { $_.Contains($c.Expect) })
            if ($hit.Count) { Write-Output "  CAUGHT  $($c.Name): $($hit[0])" } else { Write-Output "  MISSED  $($c.Name)"; $selfOk = $false }
        } finally { if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Recurse -Force -Confirm:$false } }
    }
}

if ($real.Count -or -not $selfOk) { Write-Output 'RESULT: FAILED'; exit 1 }
Write-Output 'RESULT: PASSED (static checks only, the game itself was not run)'
exit 0
