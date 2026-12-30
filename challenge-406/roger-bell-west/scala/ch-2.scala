
object Equalscore {
  def equalscore(a0: String): Boolean = {
    val achar = 'a'.toInt- 1
    val a = a0.toList.map(c => c.toInt - achar)
    val t = a.sum
    if (t % 2 != 0) {
      false
    } else {
      val t2 = t / 2
      var ta = 0
      var ret = false
      for (c <- a) {
        ta += c
        if (ta == t2) {
          ret = true
        }
      }
      ret
    }
  }
  def main(args: Array[String]) {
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
}
