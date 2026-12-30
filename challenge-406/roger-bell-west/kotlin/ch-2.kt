fun equalscore(a0: String): Boolean {
    val achar = 'a'.code- 1
    val a = a0.toList().map{it.code - achar}
    val t = a.sum()
    if (t % 2 != 0) {
        return false
    }
    val t2 = t / 2
    var ta = 0
    for (c in a) {
        ta += c
        if (ta == t2) {
            return true
        }
        if (ta > t2) {
            break
        }
    }
    return false
}

fun main() {

    if (equalscore("aa")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (!equalscore("az")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (equalscore("fcba")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (equalscore("aaaa")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (!equalscore("abed")) {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
