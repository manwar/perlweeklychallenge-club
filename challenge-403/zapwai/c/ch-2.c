#include <stdio.h>
#include <stdbool.h>
#include <string.h>

bool is_bal(char *num) {
  int len = strlen(num);
  int odd_sum = 0;
  int even_sum = 0;
  for (int i = 0; i < len; i++) {
    int n = num[i] - '0';
      if (i % 2 == 0) {
	even_sum += n;
      } else {
	odd_sum += n;
      }
    }
  return (odd_sum == even_sum);
}

void proc(char *num) {
  printf("Input: num = %s\n", num);
  printf("Output: %s\n", is_bal(num) ? "true" : "false");
}

int main() {
  char *num = "11";
  proc(num);
  num = "4202";
  proc(num);
  num = "25";
  proc(num);
  num = "937186";
  proc(num);
  num = "998877";
  proc(num);
}
