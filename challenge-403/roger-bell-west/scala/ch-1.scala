import scala.collection.mutable

object Oddletters {
  def oddletters(a: Int): Int = {
    val digits = List("zero",
      "one",
      "two",
      "three",
      "four",
      "five",
      "six",
      "seven",
      "eight",
      "nine")
    var c = mutable.Map.empty[Char, Int].withDefaultValue(0)
    for (d <- a.toString.toList) {
      for (cc <- digits(d.toInt - 48).toList) {
        c += (cc -> (c(cc) + 1))
      }
    }
    c.values.filter(x => x % 2 != 0).size
  }
  def main(args: Array[String]) {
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
}
