const String questionsList = '''
{
  "questions": [
    {
      "questionId": "DS_001",
      "question": "What is the time complexity to access an element in a standard array if the index is known?",
      "options": [
        "O(1)",
        "O(n)",
        "O(log n)",
        "O(n^2)"
      ],
      "correct_answer": "0",
      "explanation": "Arrays provide constant time access, O(1), because the memory address can be calculated directly using the base address and the index."
    },
    {
      "questionId": "DS_002",
      "question": "Which data structure is primarily used to implement recursion and function calls in a computer system?",
      "options": [
        "Queue",
        "Stack",
        "Linked List",
        "Binary Tree"
      ],
      "correct_answer": "1",
      "explanation": "A Stack (Last-In-First-Out) is used by the system to manage function calls, local variables, and return addresses via the 'Call Stack'."
    },
    {
      "questionId": "DS_003",
      "question": "Which traversal of a Binary Search Tree (BST) will output the node values in non-descending (sorted) order?",
      "options": [
        "Pre-order traversal",
        "Post-order traversal",
        "In-order traversal",
        "Level-order traversal"
      ],
      "correct_answer": "2",
      "explanation": "In-order traversal visits the left child, then the root, then the right child. For a BST, this sequence always yields sorted values."
    },
    {
      "questionId": "DS_004",
      "question": "In a singly linked list, what is the time complexity to delete a node at the end of the list if you only have the 'head' pointer?",
      "options": [
        "O(1)",
        "O(n)",
        "O(log n)",
        "O(n log n)"
      ],
      "correct_answer": "1",
      "explanation": "To delete the last node, you must traverse from the head to the second-to-last node to update its 'next' pointer to null, which takes linear time O(n)."
    },
    {
      "questionId": "DS_005",
      "question": "What is the primary advantage of a Hash Table over a Binary Search Tree?",
      "options": [
        "It preserves the order of elements.",
        "It uses less memory.",
        "It provides O(1) average time complexity for search, insert, and delete.",
        "It handles range queries more efficiently."
      ],
      "correct_answer": "2",
      "explanation": "Hash Tables provide constant time complexity O(1) on average for basic operations, whereas BSTs (even balanced ones) take O(log n)."
    },
    {
      "questionId": "DS_006",
      "question": "Which data structure is most efficient for implementing a 'First-In-First-Out' (FIFO) buffer?",
      "options": [
        "Stack",
        "Binary Heap",
        "Queue",
        "Priority Queue"
      ],
      "correct_answer": "2",
      "explanation": "A Queue is specifically designed for FIFO operations, where elements are added at the rear and removed from the front."
    },
    {
      "questionId": "DS_007",
      "question": "What is the maximum balance factor allowed for any node in an AVL tree?",
      "options": [
        "0",
        "1",
        "2",
        "Unlimited"
      ],
      "correct_answer": "1",
      "explanation": "An AVL tree is a self-balancing BST where the difference in heights (balance factor) between the left and right subtrees of any node cannot exceed 1."
    },
    {
      "questionId": "DS_008",
      "question": "In a Max-Heap with 'n' elements, where is the smallest element likely to be found?",
      "options": [
        "At the root node",
        "At one of the leaf nodes",
        "In the middle of the array representation",
        "It is always the left child of the root"
      ],
      "correct_answer": "1",
      "explanation": "In a Max-Heap, the largest element is at the root. The smallest element must be one of the leaf nodes because child nodes are always smaller than or equal to their parents."
    },
    {
      "questionId": "DS_009",
      "question": "Which graph representation is more space-efficient for a sparse graph (a graph with few edges)?",
      "options": [
        "Adjacency Matrix",
        "Adjacency List",
        "Incidence Matrix",
        "Complete Graph"
      ],
      "correct_answer": "1",
      "explanation": "An Adjacency List only stores existing edges, making it O(V + E). An Adjacency Matrix always uses O(V^2) space regardless of the number of edges."
    },
    {
      "questionId": "DS_010",
      "question": "What is the purpose of the 'Union-Find' (Disjoint Set Union) data structure?",
      "options": [
        "To sort a list of elements.",
        "To find the shortest path in a weighted graph.",
        "To track elements partitioned into non-overlapping subsets and merge them.",
        "To implement a fast lookup dictionary."
      ],
      "correct_answer": "2",
      "explanation": "Union-Find is used to efficiently manage and merge disjoint sets, often used in Kruskal's algorithm to detect cycles in a graph."
    },
    {
      "questionId": "DS_011",
      "question": "Which of the following is NOT a property of a Red-Black Tree?",
      "options": [
        "The root is always black.",
        "A red node cannot have a red child.",
        "Every path from a node to its descendant leaves contains the same number of black nodes.",
        "All leaf nodes (null) are red."
      ],
      "correct_answer": "3",
      "explanation": "In a Red-Black Tree, all leaf nodes (the null pointers at the end) are considered black, not red."
    },
    {
      "questionId": "DS_012",
      "question": "What is the optimal data structure for performing prefix searches (like autocomplete) in a dictionary of strings?",
      "options": [
        "Hash Table",
        "Binary Search Tree",
        "Trie (Prefix Tree)",
        "Suffix Array"
      ],
      "correct_answer": "2",
      "explanation": "A Trie is optimized for prefix matching, as it stores strings in a path-like structure where each node represents a character."
    },
    {
      "questionId": "DS_013",
      "question": "What is the worst-case time complexity for searching an element in a balanced B-Tree of order 'm' containing 'n' elements?",
      "options": [
        "O(n)",
        "O(log m n)",
        "O(m log n)",
        "O(n log m)"
      ],
      "correct_answer": "1",
      "explanation": "B-Trees are balanced and have a high branching factor (order m), resulting in a search complexity of O(log base m of n)."
    },
    {
      "questionId": "DS_014",
      "question": "In the context of a Dynamic Array (like Java's ArrayList), what is the 'amortized' time complexity of an append operation?",
      "options": [
        "O(1)",
        "O(n)",
        "O(log n)",
        "O(n^2)"
      ],
      "correct_answer": "0",
      "explanation": "While a single append might take O(n) if the array needs to resize, the average (amortized) time over a series of appends is O(1)."
    },
    {
      "questionId": "DS_015",
      "question": "Which of the following data structures is typically used to implement Breadth-First Search (BFS) on a graph?",
      "options": [
        "Stack",
        "Queue",
        "Priority Queue",
        "Hash Set"
      ],
      "correct_answer": "1",
      "explanation": "BFS explores nodes level by level, requiring a Queue to maintain the order of discovery (FIFO)."
    }
  ]
}

      ''';