#include <bits/stdc++.h>
using namespace std;

typedef long long ll;

int main() {

	// Time complexity: O(N + N)
	// Space complexity: O(N)

	ios_base::sync_with_stdio(0);
	cin.tie(0);

	#ifndef ONLINE_JUDGE
		freopen("input.txt", "r", stdin);
	#endif

	unordered_map<ll, ll> hash;
	ll num = 0;

	while (cin >> num) {
		hash[num]++;
	}

	ll first = 0;
	ll ff = INT_MAX;
	ll second = 0;
	ll sf = INT_MAX;
	ll third = 0;
	ll tf = INT_MAX;

	for (auto &P : hash) {
		if (P.second < ff) {
			third = second;
			tf = sf;
			second = first;
			sf = ff;
			first = P.first;
			ff = P.second;
		}
		else if (P.second < sf) {
			third = second;
			tf = sf;
			second = P.first;
			sf = P.second;
		}
		else if (P.second < tf) {
			third = P.first;
			tf = P.second;
		}
	}

	cout << (first * second * third) << "\n";
}
