
object Balancednumber {
  def balancednumber(a: String): Boolean = {
    var tot = 0
    for (d <- a.toList) {
      tot = -tot + d.toInt - 48
    }
    tot == 0
  }
  def main(args: Array[String]) {
    if (balancednumber("11")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (balancednumber("4202")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (!balancednumber("25")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (!balancednumber("937186")) {
      print("Pass")
    } else {
      print("Fail")
    }
    print(" ")
    if (balancednumber("998877")) {
      print("Pass")
    } else {
      print("Fail")
    }
    println("")

  }
}
