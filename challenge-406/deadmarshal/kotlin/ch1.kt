fun main() {
  println(abbreviationMagic("dig"))
  println(abbreviationMagic("internationalization"))
  println(abbreviationMagic("weekly"))
  println(abbreviationMagic("perl"))
  println(abbreviationMagic("challenge"))
}

private fun abbreviationMagic(s:String):String {
  val n = s.length
  if(n < 2) return s
  return "${s.first()}${n-2}${s.last()}"
}

