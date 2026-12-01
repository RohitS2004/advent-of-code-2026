#include <bits/stdc++.h>
using namespace std;

typedef long long ll;
typedef double dbl;

int main() {

	ios_base::sync_with_stdio(0);
	cin.tie(0);

	freopen("input.txt", "r", stdin);

	// Goal is to get the three least frequently occuring numbers from the standard input
	// The approach is almost similar to the part one, the only thing that changed is the sorting logic, everything else remained the same

	unordered_map<ll, ll> hash;
	vector<pair<ll, ll>> arr;
	ll num;

	while (cin >> num) {
		hash[num]++;
	}

	for (auto &P : hash) {
		arr.push_back(P);
	}

	sort(arr.begin(), arr.end(), [&](auto &P1, auto &P2) {
		return P1.second <= P2.second;
	});

	ll product = 1;
	for (ll i = 0; i < 3; i++) {
		product = product * arr[i].first;
	}

	cout << product << "\n";
	return 0;
}
