fun levenshtein_distance(s: String, t: String): Int {
    // degenerate cases
    if (s == t)  return 0
    if (s == "") return t.length
    if (t == "") return s.length

    // create two integer arrays of distances and initialize the first one
    val v0 = IntArray(t.length + 1) { it }  // previous
    val v1 = IntArray(t.length + 1)         // current

    var cost: Int
    for (i in 0 until s.length) {
        // calculate v1 from v0
        v1[0] = i + 1
        for (j in 0 until t.length) {
            cost = if (s[i] == t[j]) 0 else 1
            v1[j + 1] = Math.min(v1[j] + 1, Math.min(v0[j + 1] + 1, v0[j] + cost))  
        }
        // copy v1 to v0 for next iteration
        for (j in 0 .. t.length) v0[j] = v1[j]
    }
    return v1[t.length]
}

fun singlecharacterdelta(a: String, b: String): Boolean {
    return levenshtein_distance(a, b) == 1
}

fun main() {

    if (singlecharacterdelta("ab", "acb")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (singlecharacterdelta("1203", "1213")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (singlecharacterdelta("a", "")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (!singlecharacterdelta("cab", "ad")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (!singlecharacterdelta("abc", "abc")) {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
