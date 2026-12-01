#include <bits/stdc++.h>
using namespace std;

typedef long long ll;
typedef double dbl;

int main() {

	ios_base::sync_with_stdio(0);
	cin.tie(0);

	freopen("input.txt", "r", stdin);

	// Goal is to get the three most frequently occuring elements from the standard input
	// Stored all the numbers in an unordered_map to store the number as well as keep track of the frequency of that number
	// Since an ordered_map stores the collection of pairs in ascending/descending order only based on the key of the pair, we can't really get the
	// 3 most highest frequencies from the map, so we put all that data inside an vector of pairs <element, frequency> and then sorted the vector using
	// a custom comparator which sorts the data depending on the second value of the pair which is the frequency of the pair

	// Here N is the size of the input
	// First to get the input from the standard input and storing that in the unordered_map
	// Then dumping all that data into a vector
	// Then using the sort function to sort the data
	// Then taking out the first 3 elements from the vector
	// Time complexity: O(N + N + NlogN)
	// Space complexity: O(N) + O(N)

	// {value, frequency}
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
		return P1.second >= P2.second;
	});

	ll product = 1;
	for (ll i = 0; i < 3; i++) {
		product = product * arr[i].first;
	}

	cout << product << "\n";
	return 0;
}


