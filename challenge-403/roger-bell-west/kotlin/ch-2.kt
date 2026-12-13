fun balancednumber(a: String): Boolean {
    var tot = 0
    for (d in a.toList()) {
        tot = -tot + d.code - 48
    }
    return tot == 0
}

fun main() {

    if (balancednumber("11")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (balancednumber("4202")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (!balancednumber("25")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (!balancednumber("937186")) {
        print("Pass")
    } else {
        print("Fail")
    }
    print(" ")
    if (balancednumber("998877")) {
        print("Pass")
    } else {
        print("Fail")
    }
    println("")

}
