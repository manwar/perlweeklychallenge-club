import scala.collection.mutable.ListBuffer

object Lettersonlyhex {
  def lettersonlyhex(a0: String): String = {
    var a = a0.toLong
    var v = new ListBuffer[Char]
    var ex = false
    do {
      val d = a % 16
      if (d >= 10) {
        v += ((55 + d).toInt.toChar)
      } else if (d == 0L) {
        v += ('O')
      } else if (d == 1L) {
        v += ('I')
      } else {
        a = 0
        ex = true
      }
      a /= 16
    } while (a > 0 && !ex)
    v.reverse.mkString("")
  }
  def main(args: Array[String]) {
    if (lettersonlyhex("16") == "IO") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (lettersonlyhex("10") == "A") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (lettersonlyhex("2748") == "ABC") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (lettersonlyhex("4098") == "") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (lettersonlyhex("68719476735") == "FFFFFFFFF") {
      print("Pass")
    } else {
      print("Fail")
    }
    println("")

  }
}
