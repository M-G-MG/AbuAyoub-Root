#!/system/bin/sh
# Restores apps that still exist on the system partition.
LOG="${0%/*}/removed.txt"
[ -s "$LOG" ] || { echo "لا يوجد شيء للاسترجاع"; exit 0; }
: > "$LOG.new"
while read -r pkg; do
  out=$(cmd package install-existing --user 0 "$pkg" </dev/null 2>&1)
  case "$out" in
    *"installed for user"*) echo "[✓] $pkg" ;;
    *) echo "[x] $pkg: $out"; echo "$pkg" >> "$LOG.new" ;;
  esac
done < "$LOG"
mv "$LOG.new" "$LOG"
