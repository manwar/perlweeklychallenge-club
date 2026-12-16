fun totaldistance(a: String): Int {
    var kbd = mutableMapOf<Char, Int>()
    listOf(
              'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
              'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
              'z', 'x', 'c', 'v', 'b', 'n', 'm'
              ).forEachIndexed {i, c -> 
        kbd.set(c, i)
    }
    var tot = 0
    var cl = a.toList()
    cl = listOf('q') + cl
    for (c in cl.windowed(size = 2)) {
        tot += Math.abs(kbd.getValue(c[0]) - kbd.getValue(c[1]))
    }
    return tot
}

fun main() {

    if (totaldistance("top") == 9) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (totaldistance("reed") == 14) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (totaldistance("zap") == 29) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (totaldistance("qqq") == 0) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (totaldistance("wer") == 3) {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
