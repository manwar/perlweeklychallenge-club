fun vowelextractor(a: String): String {
    return a.toList().filter{it != 'a' && it != 'e' && it != 'i' && it != 'o' && it != 'u'}.joinToString("")
}

fun main() {

    if (vowelextractor("algorithm") == "lgrthm") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (vowelextractor("uoiea") == "") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (vowelextractor("rhythms") == "rhythms") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (vowelextractor("baaabaa") == "bb") {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (vowelextractor("z") == "z") {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
