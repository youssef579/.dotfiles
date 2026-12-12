// #pragma once

// #include <bits/stdc++.h>
// using namespace std;

template <typename T> void _print(const T &);
template <typename T, typename U> void _print(const pair<T, U> &);
template <typename T> void _print(const vector<T> &);
template <typename T> void _print(const vector<vector<T>> &);
template <typename T> void _print(const deque<T> &);
template <typename T, size_t N> void _print(const array<T, N> &);
template <typename T> void _print(const set<T> &);
template <typename K, typename V> void _print(const map<K, V> &);

template <typename T> void _print(const T &x) { cerr << x; }

template <typename T, typename U> void _print(const pair<T, U> &p) {
  cerr << '{';
  _print(p.first);
  cerr << ", ";
  _print(p.second);
  cerr << '}';
}

template <typename T, size_t N> void _print(const array<T, N> &v) {
  cerr << '[';
  bool first = true;
  for (const auto &x : v) {
    if (!first)
      cerr << ", ";
    first = false;
    _print(x);
  }
  cerr << ']';
}

template <typename T> void _print(const vector<T> &v) {
  cerr << '[';
  bool first = true;
  for (const auto &x : v) {
    if (!first)
      cerr << ", ";
    first = false;
    _print(x);
  }
  cerr << ']';
}

template <typename T> void _print(const vector<vector<T>> &v) {
  cerr << '[' << endl;
  for (const auto &x : v) {
    _print(x);
    cerr << endl;
  }
  cerr << ']';
}

template <typename T> void _print(const deque<T> &v) {
  cerr << '[';
  bool first = true;
  for (const auto &x : v) {
    if (!first)
      cerr << ", ";
    first = false;
    _print(x);
  }
  cerr << ']';
}

template <typename T> void _print(const set<T> &s) {
  cerr << '{';
  bool first = true;
  for (const auto &x : s) {
    if (!first)
      cerr << ", ";
    first = false;
    _print(x);
  }
  cerr << '}';
}

template <typename K, typename V> void _print(const map<K, V> &m) {
  cerr << '{';
  bool first = true;
  for (const auto &[k, v] : m) {
    if (!first)
      cerr << ", ";
    first = false;
    _print(k);
    cerr << ": ";
    _print(v);
  }
  cerr << '}';
}

#define dbg(x) cerr << "[" << #x << "] = ", _print(x), cerr << '\n'

#define sep cerr << "----------------------------\n"

// #define dbg2(x, y) \
//   cerr << "[" << #x << "] = ", _print(x), \
//       cerr << " | [" << #y << "] = ", _print(y), cerr << '\n'
//
// #define ASSERT(cond) \
//   do { \
//     if (!(cond)) { \
//       cerr << "Assertion failed: " << #cond << '\n'; \
//       abort(); \
//     } \
//   } while (0)
