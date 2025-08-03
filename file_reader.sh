awk '
{
  for (i=1; i<=NF; i++) {
    w = tolower($i)
    gsub(/[^a-z]/, "", w)    # remove non-letters
    if (w == "error") errorCount++
    else if (w == "critical") criticalCount++
    else if (w == "fatal") fatalCount++
  }
}
END {
  print "error:", errorCount+0
  print "critical:", criticalCount+0
  print "fatal:", fatalCount+0
}' sys_log.txt
