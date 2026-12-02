fun lettersonlyhex(a0: String): String {
    var a = a0.toLong()
    var v = ArrayList<Char>()
    while (true) {
        val d = a % 16
        if (d >= 10) {
            v.add((55 + d).toInt().toChar())
        } else if (d == 0L) {
            v.add('O')
        } else if (d == 1L) {
            v.add('I')
        } else {
            return ""
        }
        a /= 16
        if (a == 0L) {
            break
        }
    }
    v.reverse()
    return v.joinToString("")
}

fun main() {

    if (lettersonlyhex("16") == "IO") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (lettersonlyhex("10") == "A") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (lettersonlyhex("2748") == "ABC") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (lettersonlyhex("4098") == "") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (lettersonlyhex("68719476735") == "FFFFFFFFF") {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
