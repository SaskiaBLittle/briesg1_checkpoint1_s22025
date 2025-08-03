awk '
{
  for (i = 1; i <= NF; i++) {
#Make it case insensative by making all words lowercase
    w = tolower($i)
#Dont count numbers
    gsub(/[^a-z]/, "", w)
    if (w != "") wordCount[w]++
  }
}
END {
  for (w in wordCount)
    print w, wordCount[w]
}
#sort so that the most frequesnt words are at the top of the list
' sys_log.txt | sort -k2,2nr | head -n 10 > top_critical.txt
#The last part (after the last |) writes the top 10 most frequent words to the file top_critical.txt

