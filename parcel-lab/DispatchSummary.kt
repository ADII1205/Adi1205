// Read one status per line from stdin; report counts deterministically.
fun summarize(statuses: Sequence<String>): Map<String, Int> =
    statuses.map { it.trim().lowercase(java.util.Locale.ROOT) }
        .filter { it.isNotEmpty() }
        .groupingBy { it }
        .eachCount()
        .toSortedMap()

fun main() {
    val counts = summarize(generateSequence { readlnOrNull() })
    counts.forEach { (status, count) -> println("$status\t$count") }
}
