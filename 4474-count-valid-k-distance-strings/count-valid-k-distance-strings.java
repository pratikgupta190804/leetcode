class Solution {
    public int countValidStrings(int n, int k) {
        long MOD = 1000000007;
    
        long part1 = power(26, k, MOD);
        long part2 = power(25, n - k, MOD);
        return (int) ((part1 * part2) % MOD);
    }
    private static long power(long base, long exp, long mod) {
        long res = 1;
        base = base % mod;
        while (exp > 0) {
            if ((exp & 1) == 1) {
                res = (res * base) % mod;
            }
            exp = exp >> 1;
            base = (base * base) % mod;
        }
        return res;
    }

}