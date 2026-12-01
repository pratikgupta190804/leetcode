class Solution {
    public int minRange(int a, int b, int c) {
        int max = Math.max(a, b);
        max = Math.max(max, c);
        
        int min = Math.min(a, b);
        min = Math.min(min, c);

        int mid;
        if((a == max && b == min) || (b == max && a == min)) mid = c;
        else if ((a == max && c == min) || (c == max && a == min)) mid = b;
        else mid = a;

        max = Math.min(max, mid + min);
        return max - min;
    }
}