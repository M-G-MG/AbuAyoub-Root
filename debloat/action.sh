#!/system/bin/sh
MODDIR=${0%/*}
LOG="$MODDIR/removed.txt"
ok=0; missing=0; failed=0
installed=$(pm list packages --user 0 2>&1) || { echo "[x] تعذر قراءة التطبيقات: $installed"; exit 1; }
while IFS='|' read -r pkg name; do
  [ -n "$pkg" ] || continue
  if ! printf '%s\n' "$installed" | grep -Fqx "package:$pkg"; then
    missing=$((missing + 1)); continue
  fi
  out=$(pm uninstall -k --user 0 "$pkg" </dev/null 2>&1)
  case "$out" in
    *Success*) echo "[✓] $name"; ok=$((ok + 1))
      grep -Fqx "$pkg" "$LOG" 2>/dev/null || echo "$pkg" >> "$LOG" ;;
    *) echo "[x] $name: $out"; failed=$((failed + 1)) ;;
  esac
done < "$MODDIR/packages.txt"
echo "تم الحذف: $ok | غير موجود: $missing | فشل: $failed"
[ "$failed" -eq 0 ]
