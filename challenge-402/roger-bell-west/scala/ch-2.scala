
object Circularstringrotations {
  def circularstringrotations(st: String, dir: List[List[Int]]): String = {
    var roll = 0
    for (v <- dir) {
      if (v(0) == 0) {
        roll += v(1)
      } else {
        roll -= v(1)
      }
    }
    roll %= st.size
    while (roll < 0) {
      roll += st.size
    }
    val s1 = st + st
    s1.substring(roll, roll + st.size)
  }
  def main(args: Array[String]) {
    if (circularstringrotations("hello", List(List(1, 3), List(0, 3))) == "hello") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (circularstringrotations("abcd", List(List(1, 6))) == "cdab") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (circularstringrotations("coding", List(List(0, 4), List(1, 2))) == "dingco") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (circularstringrotations("planet", List(List(0, 11), List(1, 4), List(0, 2))) == "netpla") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (circularstringrotations("z", List(List(0, 5), List(1, 9))) == "z") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (circularstringrotations("jubilee", List(List(0, 12), List(1, 3), List(0, 9))) == "leejubi") {
      print("Pass")
    } else {
      print("Fail")
    }
    println("")

  }
}
