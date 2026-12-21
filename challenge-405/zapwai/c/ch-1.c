#include <stdio.h>
#include <string.h>
#include <time.h>
#include <stdlib.h>

#define TRIALS 1000000

char *same_length_change(char *s, char *t) {
  int slen = strlen(s);
  int cnt = 0;
  for (int i = 0; i < slen; i++)
    if (s[i] != t[i])
      cnt++;
  return (cnt < 2) ? "true" : "false";
}

char *del(char *s, char *t) {
  int slen = strlen(s);
  for (int i = 0; i < TRIALS; i++) {
    char *news = malloc(slen - 1);
    news[0] = '\0';
    char *pre = malloc(slen);
    char *post = malloc(slen);
    pre[0] = '\0';
    post[0] = '\0';
    int pos = rand() % slen;
    strncpy(pre, s, pos);
    strcpy(post, s + pos + 1);
    pre[pos] = '\0';
    strcat(news, pre);
    strcat(news, post);
    free(pre);free(post);
    if (strcmp(news,t) == 0)
      return "true";
    free(news);
  }
  return "false";
}

char *add(char *s, char *t) {
  int slen = strlen(s);
  char *alph = "abcdefghijklmnopqrstuvwxyz0123456789";
  for (int i = 1; i < 3*TRIALS; i++) {
    char *news = malloc(slen - 1);
    news[0] = '\0';
    int pos = rand() % (slen+1);
    int r = rand() % 36 + 1;
    char *pre = malloc(slen);
    char *post = malloc(slen);
    pre[0] = '\0';
    post[0] = '\0';
    strncpy(pre, s, pos);
    pre[pos] = '\0';
    strcpy(post, s + pos);
    post[slen - pos] = '\0';
    char *c = malloc(2);
    c[0] = '\0';
    strncpy(c, alph+r, 1);
    c[1] = '\0';
    strcat(news, pre);
    strcat(news, c);
    strcat(news, post);
    free(pre);free(c);free(post);
    if (strcmp(news,t) == 0)
      return "true";
    free(news);
  }
  return "false";
}

void proc(char *source, char *target) {
  printf("Input: source = %s, target = %s\n", source, target);
  char *o = malloc(6);
  o[0] = '\0';
  int slen = strlen(source);
  int tlen = strlen(target);
  if (strcmp(source,target) == 0)
    strcpy(o, "false");
  if (o[0] == '\0') {
    if (slen == tlen) {
      o = same_length_change(source, target);
    } else if (slen < tlen) {
      o = add(source, target);
    } else {
      o = del(source, target);
    }
  }
  printf("Output: %s\n", o);
}

int main() {
  srand((unsigned)time(NULL));
  char *source = "ab";
  char *target = "acb";
  proc(source, target);
  source = "1203";
  target = "1213";
  proc(source, target);
  source = "a";
  target = "";
  proc(source, target);
  source = "cab";
  target = "ad";
  proc(source, target);
  source = "abc";
  target = "abc";
  proc(source, target);
}
