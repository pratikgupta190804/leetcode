class Solution {
    public int[][] validArrangement(int[][] pairs) {
        Map<Integer, List<Integer>> graph = new HashMap<>();
        Map<Integer, Integer[]> degrees = new HashMap<>();
        int n = pairs.length;
        for(int[] pair: pairs){
            int u = pair[0];
            int v = pair[1];
            graph.computeIfAbsent(u, k -> new ArrayList<>()).add(v);
            degrees.putIfAbsent(u, new Integer[]{0, 0});
            degrees.putIfAbsent(v, new Integer[]{0, 0});
            degrees.get(u)[1]++;
            degrees.get(v)[0]++;
        }
        
        int sourceNode = pairs[0][0];
        for(Map.Entry<Integer, Integer[]> map: degrees.entrySet()){
            int inDegree = map.getValue()[0];
            int outDegree = map.getValue()[1];
            int degree = outDegree - inDegree;
            if(degree == 1){
                sourceNode = map.getKey();
                break;
            }
        }
        List<Integer> path = new ArrayList<>();
        dfs(sourceNode, graph, path);
        int len = path.size();
        int[][] result = new int[len - 1][2];
        int idx = 0;
        for(int i = len - 1; i > 0; i--){
            result[idx][0] = path.get(i);
            result[idx][1] = path.get(i-1);
            idx++;
        }
        return result;
    }
    private void dfs(int curr, Map<Integer, List<Integer>> graph, List<Integer> path){
        List<Integer> neighbours = graph.get(curr);
        while(neighbours != null && !neighbours.isEmpty()){
            int nextNode = neighbours.remove(neighbours.size() - 1);
            dfs(nextNode, graph, path);
        }
        path.add(curr);
    }
}