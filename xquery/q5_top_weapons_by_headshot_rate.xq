xquery version "3.1";

subsequence(
  (
    let $db := doc("../xml/fortnite.xml")/fortniteDatabase
    for $e in $db/eliminationEvents/elimination[is_full_elimination = "true"]
    let $m := $db/matches/match[@match_id = $e/@match_id]
    let $s := $db/seasons/season[@season_id = $m/@season_id]
    let $p := $db/playlists/playlist[@playlist_id = $m/@playlist_id]
    let $iv := $db/itemVariants/itemVariant[@item_variant_id = $e/@item_variant_id]
    let $item := $db/items/item[@item_id = $iv/@item_id]
    where $item/item_category = "Weapon"
    group by
      $seasonId := string($s/@season_id),
      $seasonName := string($s/season_name),
      $playlistId := string($p/@playlist_id),
      $playlistName := string($p/playlist_name),
      $itemVariantId := string($iv/@item_variant_id),
      $weaponName := string($item/item_name),
      $variantName := string($iv/variant_name),
      $rarity := string($iv/rarity)
    let $total := count($e)
    where $total >= 2
    let $headshots := count($e[is_headshot = "true"])
    let $headshotRate := $headshots div $total
    let $averageDistance := avg(for $distance in $e/distance_meters return xs:decimal($distance))
    let $uniqueEliminators := count(distinct-values($e/@eliminator_player_id/string()))
    let $matchesSeen := count(distinct-values($e/@match_id/string()))
    order by $headshotRate descending, $total descending, $weaponName
    return
      <weapon>
        <season>{$seasonName}</season>
        <playlist>{$playlistName}</playlist>
        <weapon_name>{$weaponName}</weapon_name>
        <variant_name>{$variantName}</variant_name>
        <rarity>{$rarity}</rarity>
        <total_eliminations>{$total}</total_eliminations>
        <headshot_eliminations>{$headshots}</headshot_eliminations>
        <headshot_rate>{format-number($headshotRate, "0.0000")}</headshot_rate>
        <average_distance_m>{format-number($averageDistance, "0.00")}</average_distance_m>
        <unique_eliminators>{$uniqueEliminators}</unique_eliminators>
        <matches_seen>{$matchesSeen}</matches_seen>
      </weapon>
  ),
  1,
  10
)
