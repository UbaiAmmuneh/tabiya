#!/bin/bash
# Resource guard for the owner's Mac, which other sessions share. It must never crash.
#   guard.sh check           print status; exit 0 when heavy work may start
#   guard.sh light <cmd...>  wait until OK, run niced, stop it if the machine nears its limits
#   guard.sh heavy <cmd...>  the same, holding the machine-wide lock for big jobs
# The lock is shared with Daytide's guard, so only one heavy job runs across both projects.
# A job that hangs is stopped after 40 minutes (GUARD_MAX_SEC), so it cannot keep the lock.
# Never prints process command lines.
LOCK=/tmp/daytide-heavy.lock
read_state() {
  LOAD=$(sysctl -n vm.loadavg | awk '{print int($2)}')
  FREE=$(memory_pressure -Q 2>/dev/null | awk -F': ' '/free percentage/{gsub("%","",$2);print $2}')
  SWAPFREE=$(sysctl -n vm.swapusage | sed -E 's/.*free = ([0-9]+).*/\1/')
  case "$(sysctl -n vm.swapusage)" in *"total = 0.00M"*) SWAPMADE=no ;; *) SWAPMADE=yes ;; esac
  DISK=$(df -g /System/Volumes/Data | awk 'NR==2{print $4}')
  : "${LOAD:=99}" "${FREE:=0}" "${SWAPFREE:=0}" "${DISK:=0}"
}
show() { echo "$(date +%H:%M:%S) load1=$LOAD memfree=${FREE}% swapfree=${SWAPFREE}MB disk=${DISK}GB"; }
# Start gate: swap may be short only while plenty of real memory is free.
# macOS makes swap when it first needs it, so after a restart there is none and the job would wait for
# ever. Then 45% of free memory is enough to start. The stop gate still counts it as no swap.
# Load alone does not endanger the machine, and indexing can hold it high for an hour. So small jobs,
# which run at low priority, may start at a higher load (LOADMAX) while 40% of the memory is free.
# macOS also makes swap bit by bit, so little free swap says nothing while 45% of the memory is free.
# Small jobs may start then. Big ones need 48% and 1000 MB of swap: over 14 builds and simulator runs that
# started at 50 to 55%, the largest drop was 13 points and the lowest reading 39%. The stop gate is at 28%.
LOADMAX=14; SWAPMATTERS=yes
ok_to_start() {
  { [ "$LOAD" -lt 14 ] || { [ "$LOAD" -lt "$LOADMAX" ] && [ "$FREE" -ge 40 ]; }; } && [ "$DISK" -ge 20 ] &&
    { { [ "$FREE" -ge 35 ] && [ "$SWAPFREE" -ge 1500 ]; } || [ "$FREE" -ge 55 ] ||
      { [ "$FREE" -ge 48 ] && [ "$SWAPFREE" -ge 1000 ]; } ||
      { [ "$FREE" -ge 45 ] && { [ "$SWAPMADE" = no ] || [ "$SWAPMATTERS" = no ]; }; }; }
}
# Stop gate: well before the machine is in trouble.
in_danger() { [ "$FREE" -lt 18 ] || [ "$DISK" -lt 10 ] || { [ "$FREE" -lt 28 ] && [ "$SWAPFREE" -lt 500 ]; }; }
kill_tree() { local c; for c in $(pgrep -P "$1"); do kill_tree "$c"; done; kill -TERM "$1" 2>/dev/null; }
# Runs a command niced and stops it if the machine gets close to its limits.
watch_job() {
  show; nice -n 10 "$@" & local PID=$! BAD=0 LOW=$FREE END=$((SECONDS + ${GUARD_MAX_SEC:-2400}))
  trap 'kill_tree $PID' INT TERM
  while kill -0 $PID 2>/dev/null; do
    sleep 1; read_state; [ "$FREE" -lt "$LOW" ] && LOW=$FREE
    if in_danger; then BAD=$((BAD+1)); else BAD=0; fi
    if [ $SECONDS -ge $END ]; then echo "guard: STOPPING job, over its time limit"; show; kill_tree $PID; wait $PID; return 76; fi
    if [ $BAD -ge 3 ]; then echo "guard: STOPPING job"; show; kill_tree $PID; wait $PID; return 75; fi
  done
  wait $PID; local RC=$?; echo "guard: done rc=$RC lowest memfree=${LOW}%"; return $RC
}
# Waits up to an hour and says what it is waiting for.
wait_for_room() {
  local said=""
  for _ in $(seq 1 1200); do
    read_state
    if ! ok_to_start; then why="machine busy"
    elif [ "$1" = lock ] && ! mkdir "$LOCK" 2>/dev/null; then why="another heavy job holds $LOCK"
    else return 0; fi
    [ "$said" = "$why" ] || { echo "guard: waiting, $why"; show; said="$why"; }
    sleep 3
  done
  echo "guard: gave up after an hour, $why"; show; return 1
}
case "$1" in
  check) read_state; show; ok_to_start ;;
  # Small jobs (about 4 threads, under 1 GB): engine checks, Dart tests.
  light) shift; LOADMAX=48; SWAPMATTERS=no; wait_for_room || exit 74; watch_job "$@"; exit $? ;;
  # Native builds, simulators, full app test runs: one at a time on this Mac.
  heavy) shift; wait_for_room lock || exit 74
    trap 'rmdir "$LOCK" 2>/dev/null' EXIT; watch_job "$@"; exit $? ;;
  *) echo "usage: guard.sh check|light <cmd>|heavy <cmd>"; exit 2 ;;
esac
