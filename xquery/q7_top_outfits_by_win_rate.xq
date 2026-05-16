xquery version "3.1";

subsequence(
  (
    let $db := doc("../xml/fortnite.xml")/fortniteDatabase
    for $loadout in $db/playerLoadoutSnapshots/loadout
    let $mp := $db/matchParticipants/participant[
      @match_id = $loadout/@match_id
      and @player_id = $loadout/@player_id
    ]
    let $m := $db/matches/match[@match_id = $loadout/@match_id]
    let $s := $db/seasons/season[@season_id = $m/@season_id]
    let $p := $db/playlists/playlist[@playlist_id = $m/@playlist_id]
    let $variant := $db/cosmeticVariants/cosmeticVariant[@cosmetic_variant_id = $loadout/@outfit_variant_id]
    let $cosmetic := $db/cosmetics/cosmetic[@cosmetic_id = $variant/@cosmetic_id]
    where $cosmetic/cosmetic_type = "Outfit"
    group by
      $seasonId := string($s/@season_id),
      $seasonName := string($s/season_name),
      $playlistId := string($p/@playlist_id),
      $playlistName := string($p/playlist_name),
      $outfitVariantId := string($variant/@cosmetic_variant_id),
      $outfitName := string($cosmetic/cosmetic_name),
      $variantName := string($variant/variant_name),
      $rarity := string($cosmetic/rarity)
    let $appearances := count($loadout)
    where $appearances >= 2
    let $uniquePlayers := count(distinct-values($loadout/@player_id/string()))
    let $wins := count($mp[is_winner = "true"])
    let $winRate := $wins div $appearances
    let $avgPlacement := avg(for $row in $mp return xs:decimal($row/placement))
    let $avgEliminations := avg(for $row in $mp return xs:decimal($row/eliminations))
    let $avgDamage := avg(for $row in $mp return xs:decimal($row/damage_dealt))
    order by $winRate descending, $appearances descending, $avgPlacement ascending, $outfitName
    return
      <outfit>
        <season>{$seasonName}</season>
        <playlist>{$playlistName}</playlist>
        <outfit_name>{$outfitName}</outfit_name>
        <variant_name>{$variantName}</variant_name>
        <rarity>{$rarity}</rarity>
        <appearances>{$appearances}</appearances>
        <unique_players>{$uniquePlayers}</unique_players>
        <wins>{$wins}</wins>
        <win_rate>{format-number($winRate, "0.0000")}</win_rate>
        <average_placement>{format-number($avgPlacement, "0.00")}</average_placement>
        <average_eliminations>{format-number($avgEliminations, "0.00")}</average_eliminations>
        <average_damage_dealt>{format-number($avgDamage, "0.00")}</average_damage_dealt>
      </outfit>
  ),
  1,
  10
)
