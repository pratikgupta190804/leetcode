class Solution {
    public String resultingString(String s) {
        Stack<Character> stack = new Stack<>();
        int i = 0;
        
        while (i < s.length()) {
            char current = s.charAt(i);
            
            if (stack.isEmpty()) { 
                stack.push(current);
            } else {
                char top = stack.peek();
                if (top == (char)(current + 1) || 
                    top == (char)(current - 1) || 
                    (top == 'a' && current == 'z') || 
                    (top == 'z' && current == 'a')) {
                    stack.pop(); 
                } else {
                    stack.push(current);
                }
            }
            i++;
        }
        StringBuilder sb = new StringBuilder();
        while (!stack.isEmpty()) {
            sb.append(stack.pop());
        }
        
        return sb.reverse().toString();
    }
}