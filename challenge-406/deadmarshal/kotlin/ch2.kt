fun main() {
  println(equalScore("aa"))
  println(equalScore("az"))
  println(equalScore("fcba"))
  println(equalScore("aaaa"))
  println(equalScore("abed"))
}

private fun equalScore(s:String):Boolean {
  val sum = s.sumOf{it - 'a' + 1}
  var left = 0
  for (i in 0 until s.lastIndex) {
    left += s[i] - 'a' + 1
    if(2 * left == sum) return true
  }
  return false
}

