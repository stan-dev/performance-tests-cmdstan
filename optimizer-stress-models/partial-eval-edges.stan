functions {
  real half(int k) {
    return k / 2.0;
  }
  real half(real k) {
    return k;
  }
  real head_sum(vector y, int k) {
    return sum(y[1 : k]);
  }
}
data {
  int d;
  int N;
  matrix[2, 2] A;
  vector[3] w;
}
generated quantities {
  real q = (d * N + 1) %/% 2;
  real h = half(d * N + 1);

  matrix[2, 2] P = A * log(A);

  real hs = head_sum(w + 1, 0);
}
