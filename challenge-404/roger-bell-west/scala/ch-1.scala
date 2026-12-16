
object Vowelextractor {
  def vowelextractor(a: String): String = {
    a.toList.filter(c => c != 'a' && c != 'e' && c != 'i' && c != 'o' && c != 'u').mkString("")
  }
  def main(args: Array[String]) {
    if (vowelextractor("algorithm") == "lgrthm") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (vowelextractor("uoiea") == "") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (vowelextractor("rhythms") == "rhythms") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (vowelextractor("baaabaa") == "bb") {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (vowelextractor("z") == "z") {
      print("Pass")
    } else {
      print("Fail")
    }
    println("")

  }
}
