fun substringcounter(a0: String): Int {
    var t = 0
    val a = a0.toList()
    var i = 0
    while (i < a0.length) {
        for (j in ((i + 1)..a0.length).reversed()) {
            if (a.slice(i..j-1).all{it == a[i]}) {
                val tx = j - i
                t += tx * (tx + 1) / 2
                i = j
                break
            }
        }
    }
    return t
}

fun main() {

    if (substringcounter("zzzz") == 10) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (substringcounter("abcd") == 4) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (substringcounter("xxyyxx") == 9) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (substringcounter("bbbabbb") == 13) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (substringcounter("m") == 1) {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
