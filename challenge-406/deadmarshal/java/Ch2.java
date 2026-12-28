public class Ch2 {
  public static void main(String[] args) {
    System.out.println(equalScore("aa"));
    System.out.println(equalScore("az"));
    System.out.println(equalScore("fcba"));
    System.out.println(equalScore("aaaa"));
    System.out.println(equalScore("abed"));
  }
  
  private static boolean equalScore(String s) {
    int n = s.length();
    int sum = 0;
    for(int i = 0; i < n; i++) sum += s.charAt(i) - 'a' + 1;
    int left = 0;
    for(int i = 0; i < n; i++) {
      left += s.charAt(i) - 'a' + 1;
      if(2 * left == sum) return true;
    }
    return false;
  }
}

