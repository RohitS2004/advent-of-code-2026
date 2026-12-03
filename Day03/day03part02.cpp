#include <bits/stdc++.h>
using namespace std;

typedef long long ll;
typedef string str;

// Author: Rohit_08

int main() {

	ios_base::sync_with_stdio(0);
	cin.tie(0);

	freopen("input.txt", "r", stdin);

	vector<vector<char>> matrix;
	str S;

	while (getline(cin, S)) {
		vector<char> row;
		for (char ch : S) {
			row.push_back(ch);
		}

		matrix.push_back(row);
	}

	ll N = matrix.size();
	ll total = 0;

	for (ll i = 0; i < N; i++) {
		for (ll j = 0; j < N - 1; j++) {
			for (ll k = 2; k <= N - i; k++) {
				if (i + k - 1 >= N || j + k - 1 >= N) break;
				
				if (matrix[i][j] == '#' &&
					matrix[i + k - 1][j] == '#' &&
					matrix[i][j + k - 1] == '#' &&
					matrix[i + k - 1][j + k - 1] == '#') {
					total++;
				}

				ll rotations = k - 2;
				for (ll l = 1; l <= rotations; l++) {
					if (matrix[i][j + l] == '#' &&
						matrix[i + l][j + k - 1] == '#' &&
						matrix[i + k - 1 - l][j] == '#' &&
						matrix[i + k - 1][j + k - 1 - l] == '#') {
						total++;
					}
				}
			}
		}
	}

	cout << total << "\n";
}

