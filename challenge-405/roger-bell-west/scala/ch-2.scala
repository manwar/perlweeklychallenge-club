
object Substringcounter {
  def substringcounter(a0: String): Int = {
    var t = 0
    val a = a0.toList
    var i = 0
    while (i < a0.size) {
      var j = a0.size
      while (j >= i + 1) {
        if (a.slice(i, j).forall(x => x == a(i))) {
          val tx = j - i
          t += tx * (tx + 1) / 2
          i = j
          j = i
        }
        j -= 1
      }
    }
    t
  }
  def main(args: Array[String]) {
    if (substringcounter("zzzz") == 10) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (substringcounter("abcd") == 4) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (substringcounter("xxyyxx") == 9) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (substringcounter("bbbabbb") == 13) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (substringcounter("m") == 1) {
      print("Pass")
    } else {
      print("Fail")
    }
    println("")

  }
}
