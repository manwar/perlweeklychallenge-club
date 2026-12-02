fun circularstringrotations(st: String, dir: List<List<Int>>): String {
    var roll = 0
    for (v in dir) {
        if (v[0] == 0) {
            roll += v[1]
        } else {
            roll -= v[1]
        }
    }
    roll %= st.length
    while (roll < 0) {
        roll += st.length
    }
    val s1 = st + st
    return s1.substring(roll, roll + st.length)
}

fun main() {

    if (circularstringrotations("hello", listOf(listOf(1, 3), listOf(0, 3))) == "hello") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (circularstringrotations("abcd", listOf(listOf(1, 6))) == "cdab") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (circularstringrotations("coding", listOf(listOf(0, 4), listOf(1, 2))) == "dingco") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (circularstringrotations("planet", listOf(listOf(0, 11), listOf(1, 4), listOf(0, 2))) == "netpla") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (circularstringrotations("z", listOf(listOf(0, 5), listOf(1, 9))) == "z") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (circularstringrotations("jubilee", listOf(listOf(0, 12), listOf(1, 3), listOf(0, 9))) == "leejubi") {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
