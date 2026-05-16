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
      $outfitVariantId := string($variant/@cosmetic_variant_id),
      $outfitName := string($cosmetic/cosmetic_name),
      $variantName := string($variant/variant_name),
      $rarity := string($cosmetic/rarity)
    let $appearances := count($loadout)
    where $appearances > 2
    let $wins := count($mp[is_winner = "true"])
    let $winRate := $wins div $appearances
    let $distanceFromEven := abs($winRate - 0.5)
    let $avgPlacement := avg(for $row in $mp return xs:decimal($row/placement))
    let $avgEliminations := avg(for $row in $mp return xs:decimal($row/eliminations))
    let $playlistsSeen := string-join(
      for $playlistName in distinct-values($p/playlist_name/string())
      order by $playlistName
      return $playlistName,
      ", "
    )
    order by $distanceFromEven ascending, $appearances descending, $outfitName
    return
      <outfit>
        <season>{$seasonName}</season>
        <outfit_name>{$outfitName}</outfit_name>
        <variant_name>{$variantName}</variant_name>
        <rarity>{$rarity}</rarity>
        <playlists_seen>{$playlistsSeen}</playlists_seen>
        <appearances>{$appearances}</appearances>
        <wins>{$wins}</wins>
        <win_rate>{format-number($winRate, "0.0000")}</win_rate>
        <distance_from_even_rate>{format-number($distanceFromEven, "0.0000")}</distance_from_even_rate>
        <average_placement>{format-number($avgPlacement, "0.00")}</average_placement>
        <average_eliminations>{format-number($avgEliminations, "0.00")}</average_eliminations>
      </outfit>
  ),
  1,
  10
)
