#include <bits/stdc++.h>
using namespace std;

typedef long long ll;
typedef double dbl;
typedef string str;

//Author: Rohit_08

void solve() {
	str S;
	ll total = 0;

	auto findPattern = [&](str &s) {
		ll len = 0;
		ll N = s.size();
		
		for (len = 1; len <= N; len++) {
			bool flag = true;
			str pat = s.substr(0, len);

			ll i = len;
			while (i < N) {
				ll j = i;
				ll k = 0;
				ll l = len;

				while (j < N && l--) {
					if (pat[k] != '?' && s[j] != '?' && pat[k] != s[j]) {
						flag = false;
						break;
					}
					else {
						if (pat[k] == '?' && s[j] != '?') {
							pat[k] = s[j];
						}
					}

					j++;
					k++;
				}

				if (!flag) {
					break;
				}

				i = i + len;
			}

			if (flag) {
				break;
			}
		}

		return len;
	};
	
	while (cin >> S) {
		ll patternLength = findPattern(S);
		total = total + patternLength;
	}

	cout << total << "\n";
}

int main() {
	ios_base::sync_with_stdio(0);
	cin.tie(0);

	#ifndef ONLINE_JUDGE
		freopen("input.txt", "r", stdin);
	#endif

	solve();
	return 0;
}
