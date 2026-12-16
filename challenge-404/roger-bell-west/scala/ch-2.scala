import scala.collection.mutable
import scala.collection.mutable.ListBuffer

object Totaldistance {
  def totaldistance(a: String): Int = {
    var kbd = mutable.Map.empty[Char, Int]
    for ((c, i) <- List(
      'q', 'w', 'e', 'r', 't', 'y', 'u', 'i', 'o', 'p',
      'a', 's', 'd', 'f', 'g', 'h', 'j', 'k', 'l',
      'z', 'x', 'c', 'v', 'b', 'n', 'm'
    ).zipWithIndex) {
      kbd += (c -> i)
    }
    var tot = 0
    var cl = a.toList
    cl = 'q' :: cl
    for (c <- cl.sliding(2)) {
      tot += (kbd(c(0)) - kbd(c(1))).abs
    }
    tot
  }
  def main(args: Array[String]) {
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
}
