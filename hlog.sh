#!/bin/bash
main()
{
    echo "hlog.sh has executed."
    cd /mnt/storage/projects/programming_2025/wow_classic_log_analyzer
    source_logfile=./logfiles/WoWCombatLog-072925_195829_suspect_a_AQ40.txt
    completed_flogfile=./flogfiles/formated_072925_195829_suspect_a_AQ40.txt
    if [[ -d ./logfiles && -d ./flogfiles ]]
    then
        echo "logfiles & flogfiles directory found"
    fi

    if [[ -d /tmp/hlog ]]
    then
        echo "/tmp/hlog directory found"
    else
        echo "/tmp/hlog directory NOT found. Creating..."
        mkdir /tmp/hlog
    fi
    cp $source_logfile /tmp/hlog/current_log
    logfile=/tmp/hlog/current_log
    flogfile=/tmp/hlog/fcurrent_log
    touch $flogfile
    unmanaged_events=/tmp/hlog/debug_unmanaged_events
    touch $unmanaged_events
    echo "" > $unmanaged_events

    log_length=$(wc -l < $logfile)
    echo "log_length: $log_length"
    for n in $(seq 1 $log_length)
    do
        #echo "printing line $n of $log_length"
        current_line_str=$(echo $(head -n $n $logfile | tail -1 ))
        date=$(echo "$current_line_str" | awk -F' ' '{print $1}')
        timestamp=$(echo "$current_line_str" | awk -F' ' '{print $2}')
        event_data=$(echo "$current_line_str" | awk -F' ' '{print $3}' | awk -F',' '{print $1}')

        #echo "Current event data is: $event_data"
        if [[ "$event_data" == "SPELL_AURA_APPLIED" ]]          
        then parse_SPELL_AURA_APPLIED $current_line_str $flogfile
        elif [[ "$event_data" == "COMBAT_LOG_VERSION" ]]        then parse_COMBAT_LOG_VERSION $current_line_str $flogfile
        elif [[ "$event_data" == "ZONE_CHANGE" ]]               then parse_ZONE_CHANGE $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_CAST_START" ]]          then parse_SPELL_CAST_START $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_CAST_SUCCESS" ]]        then parse_SPELL_CAST_SUCCESS $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_PERIODIC_ENERGIZE" ]]   then parse_SPELL_PERIODIC_ENERGIZE $current_line_str $flogfile
        elif [[ "$event_data" == "ENCHANT_APPLIED" ]]           then parse_ENCHANT_APPLIED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_HEAL" ]]                then parse_SPELL_HEAL $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_SUMMON" ]]              then parse_SPELL_SUMMON $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_AURA_REFRESH" ]]        then parse_SPELL_AURA_REFRESH $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_AURA_REMOVED" ]]        then parse_SPELL_AURA_REMOVED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_PERIODIC_HEAL" ]]       then parse_SPELL_PERIODIC_HEAL $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_INSTAKILL" ]]           then parse_SPELL_INSTAKILL $current_line_str $flogfile
        elif [[ "$event_data" == "UNIT_DIED" ]]                 then parse_UNIT_DIED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_ENERGIZE" ]]            then parse_SPELL_ENERGIZE $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_AURA_APPLIED_DOSE" ]]   then parse_SPELL_AURA_APPLIED_DOSE $current_line_str $flogfile
        elif [[ "$event_data" == "SWING_DAMAGE" ]]              then parse_SWING_DAMAGE $current_line_str $flogfile
        elif [[ "$event_data" == "SWING_DAMAGE_LANDED" ]]       then parse_SWING_DAMAGE_LANDED $current_line_str $flogfile
        elif [[ "$event_data" == "SWING_MISSED" ]]              then parse_SWING_MISSED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_CAST_FAILED" ]]         then parse_SPELL_CAST_FAILED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_AURA_REMOVED_DOSE" ]]   then parse_SPELL_AURA_REMOVED_DOSE $current_line_str $flogfile
        elif [[ "$event_data" == "RANGE_DAMAGE" ]]              then parse_RANGE_DAMAGE $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_DAMAGE" ]]              then parse_SPELL_DAMAGE $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_DRAIN" ]]               then parse_SPELL_DRAIN $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_PERIODIC_DRAIN" ]]      then parse_SPELL_PERIODIC_DRAIN $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_LEECH" ]]               then parse_SPELL_LEECH $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_MISSED" ]]              then parse_SPELL_MISSED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_PERIODIC_DAMAGE" ]]     then parse_SPELL_PERIODIC_DAMAGE $current_line_str $flogfile
        elif [[ "$event_data" == "DAMAGE_SHIELD" ]]             then parse_DAMAGE_SHIELD $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_EXTRA_ATTACKS" ]]       then parse_SPELL_EXTRA_ATTACKS $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_PERIODIC_LEECH" ]]      then parse_SPELL_PERIODIC_LEECH $current_line_str $flogfile
        elif [[ "$event_data" == "PARTY_KILL" ]]                then parse_PARTY_KILL $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_DISPEL" ]]              then parse_SPELL_DISPEL $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_ABSORBED" ]]            then parse_SPELL_ABSORBED $current_line_str $flogfile
        elif [[ "$event_data" == "DAMAGE_SHIELD_MISSED" ]]      then parse_DAMAGE_SHIELD_MISSED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_PERIODIC_MISSED" ]]     then parse_SPELL_PERIODIC_MISSED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_RESURRECT" ]]           then parse_SPELL_RESURRECT $current_line_str $flogfile
        elif [[ "$event_data" == "COMBATANT_INFO" ]]            then parse_COMBATANT_INFO $current_line_str $flogfile
        elif [[ "$event_data" == "ENCHANT_REMOVED" ]]           then parse_ENCHANT_REMOVED $current_line_str $flogfile
        elif [[ "$event_data" == "ENCOUNTER_END" ]]             then parse_ENCOUNTER_END $current_line_str $flogfile
        elif [[ "$event_data" == "ENCOUNTER_START" ]]           then parse_ENCOUNTER_START $current_line_str $flogfile
        elif [[ "$event_data" == "ENVIRONMENTAL_DAMAGE" ]]      then parse_ENVIRONMENTAL_DAMAGE $current_line_str $flogfile
        elif [[ "$event_data" == "RANGE_MISSED" ]]              then parse_RANGE_MISSED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_AURA_BROKEN" ]]         then parse_SPELL_AURA_BROKEN $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_AURA_BROKEN_SPELL" ]]   then parse_SPELL_AURA_BROKEN_SPELL $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_CREATE" ]]              then parse_SPELL_CREATE $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_DISPEL_FAILED" ]]       then parse_SPELL_DISPEL_FAILED $current_line_str $flogfile
        elif [[ "$event_data" == "SPELL_INTERRUPT" ]]           then parse_SPELL_INTERRUPT $current_line_str $flogfile

        else
            echo "$event_data" >>  $unmanaged_events
        fi

        echo "lines $n of $log_length parsed."
        #caster=$(echo "$current_line_str" | awk -F'"' '{print $2}' | awk -F'"' '{print $1}' | awk -F'-' '{print $1}')
        #target=$(echo "$current_line_str" | awk -F',' '{print $7}' | awk -F'"' '{print $1}')
        #echo "$date   $timestamp   $event_data   $caster   $target" >> $flogfile
    done
}

parse_SPELL_INTERRUPT()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_DISPEL_FAILED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_CREATE()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_AURA_BROKEN_SPELL()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_AURA_BROKEN()
{
    line_string=$1
    flogfile=$2
}

parse_RANGE_MISSED()
{
    line_string=$1
    flogfile=$2
}
parse_ENVIRONMENTAL_DAMAGE()
{
    line_string=$1
    flogfile=$2
}

parse_ENCOUNTER_START()
{
    line_string=$1
    flogfile=$2
}

parse_ENCOUNTER_END()
{
    line_string=$1
    flogfile=$2
}

parse_ENCHANT_REMOVED()
{
    line_string=$1
    flogfile=$2
}

parse_COMBATANT_INFO()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_RESURRECT()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_PERIODIC_MISSED()
{
    line_string=$1
    flogfile=$2
}


parse_DAMAGE_SHIELD_MISSED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_ABSORBED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_DISPEL()
{
    line_string=$1
    flogfile=$2
}

parse_PARTY_KILL()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_PERIODIC_LEECH()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_EXTRA_ATTACKS()
{
    line_string=$1
    flogfile=$2
}

parse_DAMAGE_SHIELD()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_PERIODIC_DAMAGE()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_MISSED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_LEECH()
{
    line_string=$1
    flogfile=$2
}


parse_SPELL_PERIODIC_DRAIN()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_DRAIN()
{
    line_string=$1
    flogfile=$2
}


parse_SPELL_DAMAGE()
{
    line_string=$1
    flogfile=$2
}

parse_RANGE_DAMAGE()
{
    line_string=$1
    flogfile=$2
}


parse_SPELL_AURA_REMOVED_DOSE()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_CAST_FAILED()
{
    line_string=$1
    flogfile=$2
}

parse_SWING_MISSED()
{
    line_string=$1
    flogfile=$2
}


parse_SWING_DAMAGE_LANDED()
{
    line_string=$1
    flogfile=$2
}

parse_SWING_DAMAGE()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_AURA_APPLIED_DOSE()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_ENERGIZE()
{
    line_string=$1
    flogfile=$2
}


parse_UNIT_DIED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_INSTAKILL()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_PERIODIC_HEAL()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_AURA_REMOVED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_AURA_REFRESH()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_SUMMON()
{
    line_string=$1
    flogfile=$2
}
parse_SPELL_HEAL()
{
    line_string=$1
    flogfile=$2
}

parse_ENCHANT_APPLIED()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_PERIODIC_ENERGIZE()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_CAST_SUCCESS()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_CAST_START()
{
    line_string=$1
    flogfile=$2
}

parse_SPELL_AURA_APPLIED()
{
    line_string=$1
    flogfile=$2
}

parse_COMBAT_LOG_VERSION()
{
    line_string=$1
    flogfile=$2
}

parse_ZONE_CHANGE()
{
    line_string=$1
    flogfile=$2

    echo "$line_string"
}

test()
{
    event_str=ZONE_CHANGE
    logfile=/tmp/hlog/current_log
    flogfile=/tmp/hlog/event_tests
    log_length=$(wc -l < $logfile)
    for n in $(seq 1 $log_length)
    do
        #   search for first event in log and exit with line number
        current_line_str=$(echo $(head -n $n $logfile | tail -1 ))
        event_data=$(echo "$current_line_str" | awk -F' ' '{print $3}' | awk -F',' '{print $1}')
        if [[ $event_data == $event_str ]]
        then
            echo "$event_data == $event_str on line $n."
            break
        fi
    done

    parse_ZONE_CHANGE "$current_line_str" $flogfile
}



if [[ $# == 0 ]]
then
    main
else
    test
fi