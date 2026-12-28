public class Ch1 {
  public static void main(String[] args) {
    System.out.println(abbreviationMagic("dig"));
    System.out.println(abbreviationMagic("internationalization"));
    System.out.println(abbreviationMagic("weekly"));
    System.out.println(abbreviationMagic("perl"));
    System.out.println(abbreviationMagic("challenge"));
  }
  
  private static String abbreviationMagic(String s) {
    int n = s.length();
    if(n < 2) return s;
    return "" + s.charAt(0) + (n-2) + s.charAt(n-1);
  }
}

