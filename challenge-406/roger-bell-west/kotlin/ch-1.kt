fun abbreviationmagic(a: String): String {
    if (a.length <= 2) {
        return a
    } else {
        val ac = a.toList()
        var b = ""
        b += ac[0]
        b += (ac.size - 2).toString(10)
        b += ac[ac.size - 1]
        return b
    }
}

fun main() {

    if (abbreviationmagic("dig") == "d1g") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (abbreviationmagic("internationalization") == "i18n") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (abbreviationmagic("weekly") == "w4y") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (abbreviationmagic("perl") == "p2l") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (abbreviationmagic("challenge") == "c7e") {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
