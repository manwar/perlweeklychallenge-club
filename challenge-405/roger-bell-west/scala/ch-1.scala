
object Singlecharacterdelta {
  def levenshtein_distance(s1: String, s2: String): Int = {
    val dist = Array.tabulate(s2.length + 1, s1.length + 1) { (j, i) => if (j == 0) i else if (i == 0) j else 0 }

    @inline
    def minimum(i: Int*): Int = i.min

    for {j <- dist.indices.tail
         i <- dist(0).indices.tail} dist(j)(i) =
        if (s2(j - 1) == s1(i - 1)) dist(j - 1)(i - 1)
        else minimum(dist(j - 1)(i) + 1, dist(j)(i - 1) + 1, dist(j - 1)(i - 1) + 1)

    dist(s2.length)(s1.length)
  }
  def singlecharacterdelta(a: String, b: String): Boolean = {
    levenshtein_distance(a, b) == 1
  }
  def main(args: Array[String]) {
    if (singlecharacterdelta("ab", "acb")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (singlecharacterdelta("1203", "1213")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (singlecharacterdelta("a", "")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (!singlecharacterdelta("cab", "ad")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (!singlecharacterdelta("abc", "abc")) {
      print("Pass")
    } else {
      print("Fail")
    }
    println("")

  }
}
