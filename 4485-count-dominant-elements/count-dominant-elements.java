class Solution {
    public int countDominantElements(int[] nums) {
        int n = nums.length, count = 0;
        if ( n == 1 ) return 1;
        for(int i = 0; i < n; i++){
            int avg = 0;
            if(i == 0) avg = nums[i+1];
            else if(i == n-1) avg = nums[i-1];
            else avg = (nums[i - 1] + nums[i + 1] + 1) / 2;
            count = nums[i] >= avg ? count + 1 : count;
        }
        return count;
    }
}