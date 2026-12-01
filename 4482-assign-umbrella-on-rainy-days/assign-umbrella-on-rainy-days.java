class Solution {
    public String[] assignUmbrella(int[] rain) {
        int n = rain.length;
        int aliceCount = 0, bobCount = 0;
        String[] answer = new String[n];
        for(int i = 0; i < n - 1; i++){
            if(rain[i] == 1){
                boolean aliceNeeds = rain[i] == rain[i+1]? true : false;
                boolean bobNeeds = rain[i] == 1 ? true : false;
                if(aliceNeeds && bobNeeds){
                    if(aliceCount <= bobCount){
                        answer[i] = "Alice";
                        aliceCount++;
                    } else {
                        answer[i] = "Bob";
                        bobCount++;
                    }
                } else if(aliceNeeds) {
                    answer[i] = "Alice";
                    aliceCount++;
                } else {
                    answer[i]="Bob";
                    bobCount++;
                }
            } else {
                answer[i]="None";
            }
        }
        if(rain[n-1] == 1) answer[n-1] = "Bob";
        else answer[n-1] = "None";
        return answer;
    }
}