xquery version "3.1";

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
    group by
      $seasonId := string($s/@season_id),
      $seasonName := string($s/season_name),
      $playerLowId := $low,
      $playerHighId := $high
    let $lowName := string($db/players/player[@player_id = string($playerLowId)]/display_name)
    let $highName := string($db/players/player[@player_id = string($playerHighId)]/display_name)
    let $lowEliminatedHigh := count($e[
      xs:integer(@eliminator_player_id) = $playerLowId
      and xs:integer(@eliminated_player_id) = $playerHighId
    ])
    let $highEliminatedLow := count($e[
      xs:integer(@eliminator_player_id) = $playerHighId
      and xs:integer(@eliminated_player_id) = $playerLowId
    ])
    let $encounters := count($e)
    let $balanceGap := abs($lowEliminatedHigh - $highEliminatedLow) div $encounters
    let $latestEvent := (
      for $event in $e
      let $latestMatch := $db/matches/match[@match_id = $event/@match_id]
      order by xs:dateTime(string($latestMatch/started_at)) descending,
        xs:integer(string($event/event_time_seconds)) descending
      return $event
    )[1]
    where $encounters >= 2
    order by $balanceGap ascending, $encounters descending, $lowName, $highName
    return
      <rivalry>
        <season>{$seasonName}</season>
        <player_low_name>{$lowName}</player_low_name>
        <player_high_name>{$highName}</player_high_name>
        <low_eliminated_high_count>{$lowEliminatedHigh}</low_eliminated_high_count>
        <high_eliminated_low_count>{$highEliminatedLow}</high_eliminated_low_count>
        <total_encounters>{$encounters}</total_encounters>
        <balance_gap>{format-number($balanceGap, "0.0000")}</balance_gap>
        <latest_match_id>{string($latestEvent/@match_id)}</latest_match_id>
        <latest_event_time_seconds>{string($latestEvent/event_time_seconds)}</latest_event_time_seconds>
        <latest_eliminator_id>{string($latestEvent/@eliminator_player_id)}</latest_eliminator_id>
        <latest_eliminated_id>{string($latestEvent/@eliminated_player_id)}</latest_eliminated_id>
      </rivalry>
  ),
  1,
  10
)
