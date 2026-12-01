class Solution {
    public int findMirrorException(int[] nums) {
        HashSet<Integer> distnum = new HashSet<>();

        for(int num: nums) distnum.add(num);
        
        for(int i = 0; i < nums.length; i++){
            int temp = nums[i], new_num = 0;
            while(temp > 0){
                new_num = new_num * 10 + (temp % 10);
                temp /= 10;
            }
            if(!distnum.contains(new_num)) return nums[i];
        }
        return -1;
    }
}