fun oddletters(a: Int): Int {
    val digits = listOf("zero",
                        "one",
                        "two",
                        "three",
                        "four",
                        "five",
                        "six",
                        "seven",
                        "eight",
                        "nine")
    var c = mutableMapOf<Char, Int>()
    for (d in a.toString().toList()) {
        for (cc in digits[d.code - 48].toList()) {
            if (c.containsKey(cc)) {
                c[cc] = c[cc]!! + 1
            } else {
                c[cc] = 1
                }
        }
    }
    return c.values.filter{it % 2 != 0}.size
}

fun main() {

    if (oddletters(5) == 4) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (oddletters(33) == 0) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (oddletters(12) == 4) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (oddletters(204) == 7) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (oddletters(123) == 5) {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
