xquery version "3.1";

let $targetPlayerId := "1"
return
subsequence(
  (
    let $db := doc("../xml/fortnite.xml")/fortniteDatabase
    for $e in $db/eliminationEvents/elimination[
      is_full_elimination = "true"
      and string(@eliminator_player_id) != string(@eliminated_player_id)
    ]
    let $m := $db/matches/match[@match_id = $e/@match_id]
    let $s := $db/seasons/season[@season_id = $m/@season_id]
    let $low := min((xs:integer($e/@eliminator_player_id), xs:integer($e/@eliminated_player_id)))
    let $high := max((xs:integer($e/@eliminator_player_id), xs:integer($e/@eliminated_player_id)))
    where $targetPlayerId = string($low) or $targetPlayerId = string($high)
    group by
      $seasonId := string($s/@season_id),
      $seasonName := string($s/season_name),
      $playerLowId := $low,
      $playerHighId := $high
    let $rivalId := if ($targetPlayerId = string($playerLowId)) then string($playerHighId) else string($playerLowId)
    let $rivalName := string($db/players/player[@player_id = $rivalId]/display_name)
    let $encounters := count($e)
    let $targetElims := count($e[string(@eliminator_player_id) = $targetPlayerId])
    let $rivalElims := count($e[string(@eliminated_player_id) = $targetPlayerId])
    let $latestEvent := (
      for $event in $e
      let $latestMatch := $db/matches/match[@match_id = $event/@match_id]
      order by xs:dateTime(string($latestMatch/started_at)) descending,
        xs:integer(string($event/event_time_seconds)) descending
      return $event
    )[1]
    order by $encounters descending, $rivalName
    return
      <rival>
        <season>{$seasonName}</season>
        <target_player_id>{$targetPlayerId}</target_player_id>
        <rival_player_id>{$rivalId}</rival_player_id>
        <rival_name>{$rivalName}</rival_name>
        <target_eliminated_rival_count>{$targetElims}</target_eliminated_rival_count>
        <rival_eliminated_target_count>{$rivalElims}</rival_eliminated_target_count>
        <total_encounters>{$encounters}</total_encounters>
        <latest_match_id>{string($latestEvent/@match_id)}</latest_match_id>
        <latest_event_time_seconds>{string($latestEvent/event_time_seconds)}</latest_event_time_seconds>
        <latest_eliminator_id>{string($latestEvent/@eliminator_player_id)}</latest_eliminator_id>
        <latest_eliminated_id>{string($latestEvent/@eliminated_player_id)}</latest_eliminated_id>
      </rival>
  ),
  1,
  5
)
