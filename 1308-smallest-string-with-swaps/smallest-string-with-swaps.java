class Solution {
    public String smallestStringWithSwaps(String s, List<List<Integer>> pairs) {
        int n = s.length();
        List<Integer>[] graph = new ArrayList[n];
        for(int i = 0; i < n; i++){
            graph[i] = new ArrayList<>();
        }
        for(List<Integer> pair: pairs){
            int u = pair.get(0);
            int v = pair.get(1);
            graph[u].add(v);
            graph[v].add(u);
        }
        boolean[] visited = new boolean[n];
        char[] result = new char[n];

        for(int i = 0; i < n; i++){
            if(!visited[i]){
                List<Integer> indices = new ArrayList<>();
                findClubMembers(i, graph, visited, indices);
                List<Character> characters = new ArrayList<>();
                for(int index: indices){
                    characters.add(s.charAt(index));
                }
                Collections.sort(indices);
                Collections.sort(characters);
                for(int j = 0; j < indices.size(); j++){
                    result[indices.get(j)] = characters.get(j);
                }
            }
        }
        return new String(result);
    }
    private void findClubMembers(int node, List<Integer>[] graph, boolean[] visited, List<Integer> indices){
        visited[node] = true;
        indices.add(node);
        for(int member: graph[node]){
            if(!visited[member]){
                findClubMembers(member, graph, visited, indices);
            }
        }
    }
}