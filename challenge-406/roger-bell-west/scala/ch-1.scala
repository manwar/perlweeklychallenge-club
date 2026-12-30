
object Abbreviationmagic {
  def abbreviationmagic(a: String): String = {
    if (a.length <= 2) {
      a
    } else {
      val ac = a.toList
      var b = ""
      b += ac(0)
      b += (ac.size - 2).toString
      b += ac(ac.size - 1)
      b
    }
  }
  def main(args: Array[String]) {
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
}
