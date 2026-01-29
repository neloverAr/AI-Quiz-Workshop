const Map<String,String> questionsList ={
  "data structures": '''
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

      ''',

  "java": '''
{
  "questions": [
    {
      "questionId": "JAVA-001",
      "question": "Which of the following is the correct signature for the main method in a standard Java application?",
      "options": [
        "public static void main(String args)",
        "public static void main(String[] args)",
        "public void static main(String[] args)",
        "static void main(String args[])"
      ],
      "correct_answer": 1,
      "explanation": "The standard main method must be public, static, return void, and accept an array of Strings as a parameter."
    },
    {
      "questionId": "JAVA-002",
      "question": "What is the default value of a boolean variable defined as a class member in Java?",
      "options": [
        "true",
        "null",
        "false",
        "0"
      ],
      "correct_answer": 2,
      "explanation": "In Java, instance and class-level boolean variables are initialized to 'false' by default."
    },
    {
      "questionId": "JAVA-003",
      "question": "Which keyword is used by a class to use an interface?",
      "options": [
        "extends",
        "inherits",
        "import",
        "implements"
      ],
      "correct_answer": 3,
      "explanation": "The 'implements' keyword is used by a class to adhere to the contract defined by an interface."
    },
    {
      "questionId": "JAVA-004",
      "question": "Which of these is a 'checked' exception in Java?",
      "options": [
        "NullPointerException",
        "ArithmeticException",
        "IOException",
        "ArrayIndexOutOfBoundsException"
      ],
      "correct_answer": 2,
      "explanation": "IOException is a checked exception, meaning it must be either caught or declared in the method signature. The others are Runtime (unchecked) exceptions."
    },
    {
      "questionId": "JAVA-005",
      "question": "What is the purpose of the 'final' keyword when applied to a class?",
      "options": [
        "It prevents the class from being instantiated.",
        "It prevents the class from being subclassed (inherited).",
        "It makes all methods in the class private.",
        "It allows the class to be used only within the same package."
      ],
      "correct_answer": 1,
      "explanation": "A 'final' class cannot be extended by any other class, effectively stopping inheritance for that specific class."
    },
    {
      "questionId": "JAVA-006",
      "question": "Which memory area in the JVM is responsible for storing local variables and partial results during method execution?",
      "options": [
        "Heap Memory",
        "Method Area",
        "JVM Stack",
        "Native Method Stack"
      ],
      "correct_answer": 2,
      "explanation": "The JVM Stack stores frames containing local variables and partial results. Each thread has its own private stack."
    },
    {
      "questionId": "JAVA-007",
      "question": "How does Java handle the 'Multiple Inheritance' problem?",
      "options": [
        "It allows a class to extend multiple classes.",
        "It uses interfaces to allow a class to implement multiple behaviors.",
        "It does not support multiple behaviors at all.",
        "It uses the 'super' keyword to merge multiple parents."
      ],
      "correct_answer": 1,
      "explanation": "Java does not support multiple inheritance of classes to avoid ambiguity (the Diamond Problem) but allows a class to implement multiple interfaces."
    },
    {
      "questionId": "JAVA-008",
      "question": "In Java 8 and later, what is a 'Functional Interface'?",
      "options": [
        "An interface with no methods.",
        "An interface with only default methods.",
        "An interface with exactly one abstract method.",
        "An interface that extends the Function class."
      ],
      "correct_answer": 2,
      "explanation": "A functional interface has exactly one abstract method and can be represented by a lambda expression."
    },
    {
      "questionId": "JAVA-009",
      "question": "What happens when you call the 'start()' method on a Thread object?",
      "options": [
        "The thread moves directly to the Running state.",
        "The run() method is called synchronously in the current thread.",
        "A new thread is created, and the run() method is executed in that new thread.",
        "The thread is added to the wait set."
      ],
      "correct_answer": 2,
      "explanation": "Calling start() notifies the JVM to create a new call stack and then invoke the run() method asynchronously."
    },
    {
      "questionId": "JAVA-010",
      "question": "Which of the following statements about the 'String' class is true?",
      "options": [
        "String objects are mutable.",
        "String objects are stored in the Stack memory only.",
        "Strings are immutable and stored in the String Constant Pool.",
        "Strings cannot be compared using the .equals() method."
      ],
      "correct_answer": 2,
      "explanation": "Strings in Java are immutable. Once created, their value cannot be changed. They are stored in a special area of the heap called the String Constant Pool."
    },
    {
      "questionId": "JAVA-011",
      "question": "What is 'Type Erasure' in Java Generics?",
      "options": [
        "Deleting the code that uses generics at runtime.",
        "Replacing type parameters with their bounds or 'Object' during compilation.",
        "A runtime error when the wrong type is inserted into a Collection.",
        "The process of converting primitives to Wrapper classes."
      ],
      "correct_answer": 1,
      "explanation": "To ensure backward compatibility, Java compilers use type erasure to remove all generic type information during compilation and replace it with raw types (Object or bounds)."
    },
    {
      "questionId": "JAVA-012",
      "question": "Which of these is a characteristic of a 'Daemon' thread?",
      "options": [
        "It has a higher priority than user threads.",
        "The JVM will exit only if all daemon threads have finished.",
        "It provides services to user threads and the JVM exits even if it is still running.",
        "It cannot be created by the user."
      ],
      "correct_answer": 2,
      "explanation": "Daemon threads are background service providers. The JVM does not wait for daemon threads to finish before terminating."
    },
    {
      "questionId": "JAVA-013",
      "question": "If two objects are equal according to the equals(Object) method, what must be true about their hashCode() values?",
      "options": [
        "Their hash codes must be different.",
        "Their hash codes must be the same.",
        "The hash codes can be different or the same.",
        "The hashCode() method must return a negative value."
      ],
      "correct_answer": 1,
      "explanation": "According to the Java contract, if two objects are equal, they must produce the same hash code. However, the reverse is not necessarily true."
    },
    {
      "questionId": "JAVA-014",
      "question": "What is the difference between 'fail-fast' and 'fail-safe' iterators?",
      "options": [
        "Fail-fast iterators work on a copy of the collection.",
        "Fail-safe iterators throw ConcurrentModificationException.",
        "Fail-fast iterators throw ConcurrentModificationException if the collection is modified during iteration.",
        "There is no difference between them."
      ],
      "correct_answer": 2,
      "explanation": "Fail-fast iterators (like those for ArrayList) immediately throw an exception if the structure of the collection changes during iteration. Fail-safe iterators (like for CopyOnWriteArrayList) work on a clone."
    },
    {
      "questionId": "JAVA-015",
      "question": "Which class-loading mechanism is used by Java by default?",
      "options": [
        "Delegation Model",
        "Linear Model",
        "Priority Model",
        "Random Access Model"
      ],
      "correct_answer": 0,
      "explanation": "Java uses the Delegation Model where a class loader delegates the request for a class to its parent before attempting to find it itself."
    }
  ]
}
      ''',
  "flutter": '''
{
  "questions": [
    {
      "questionId": "FLUT-001",
      "question": "Which programming language is used to develop Flutter applications?",
      "options": ["Kotlin", "Dart", "Swift", "JavaScript"],
      "correct_answer": 1,
      "explanation": "Flutter uses Dart, a language developed by Google, which supports both Just-In-Time (JIT) and Ahead-Of-Time (AOT) compilation."
    },
    {
      "questionId": "FLUT-002",
      "question": "What is the primary difference between a StatelessWidget and a StatefulWidget?",
      "options": [
        "StatelessWidgets are faster to compile.",
        "StatefulWidgets can change their appearance in response to events or data changes.",
        "StatelessWidgets cannot contain other widgets.",
        "StatefulWidgets do not have a build method."
      ],
      "correct_answer": 1,
      "explanation": "A StatefulWidget has mutable state that can change over time, triggering a rebuild, whereas a StatelessWidget is immutable once built."
    },
    {
      "questionId": "FLUT-003",
      "question": "Which file is used to manage dependencies, assets, and environment versions in a Flutter project?",
      "options": [
        "index.html",
        "config.xml",
        "pubspec.yaml",
        "main.dart"
      ],
      "correct_answer": 2,
      "explanation": "The pubspec.yaml file is the configuration file for Flutter where you define packages, fonts, and assets."
    },
    {
      "questionId": "FLUT-004",
      "question": "In Flutter, what does the 'Hot Reload' feature do?",
      "options": [
        "It restarts the entire application from scratch.",
        "It clears the app cache and re-downloads dependencies.",
        "It injects updated source code into the running Dart VM without losing app state.",
        "It compiles the app into a native binary for release."
      ],
      "correct_answer": 2,
      "explanation": "Hot Reload allows developers to see changes in code immediately on the device/emulator while maintaining the current state of the app."
    },
    {
      "questionId": "FLUT-005",
      "question": "Which widget is commonly used to create a scrollable, linear list of widgets?",
      "options": [
        "Column",
        "ListView",
        "Stack",
        "Container"
      ],
      "correct_answer": 1,
      "explanation": "ListView is the most commonly used scrolling widget. It displays its children one after another in the scroll direction."
    },
    {
      "questionId": "FLUT-006",
      "question": "What is the purpose of the 'BuildContext' parameter in the build method?",
      "options": [
        "It stores the global state of the application.",
        "It provides a handle to the location of a widget in the widget tree.",
        "It is used to compile the Dart code into machine code.",
        "It manages the hardware sensors of the device."
      ],
      "correct_answer": 1,
      "explanation": "BuildContext represents a handle to the location of a widget in the widget tree and is used to look up inherited widgets like Themes or MediaQueries."
    },
    {
      "questionId": "FLUT-007",
      "question": "Which lifecycle method is called exactly once when a StatefulWidget is first inserted into the tree?",
      "options": [
        "build()",
        "didUpdateWidget()",
        "initState()",
        "dispose()"
      ],
      "correct_answer": 2,
      "explanation": "initState() is called only once when the State object is created and is used for one-time initializations."
    },
    {
      "questionId": "FLUT-008",
      "question": "What is the function of 'MainAxisAlignment.center' in a Column widget?",
      "options": [
        "It centers children horizontally.",
        "It centers children vertically.",
        "It expands children to fill the screen.",
        "It aligns children to the top-left corner."
      ],
      "correct_answer": 1,
      "explanation": "In a Column, the 'main axis' is vertical. Therefore, MainAxisAlignment.center aligns the children in the middle of the vertical space."
    },
    {
      "questionId": "FLUT-009",
      "question": "What are the three trees that Flutter manages internally?",
      "options": [
        "Widget, Element, and RenderObject trees",
        "State, Layout, and Paint trees",
        "Logic, UI, and Data trees",
        "Material, Cupertino, and Basic trees"
      ],
      "correct_answer": 0,
      "explanation": "Flutter uses the Widget tree (configurations), the Element tree (lifecycle/context), and the RenderObject tree (actual layout and painting)."
    },
    {
      "questionId": "FLUT-010",
      "question": "How do you run code on a separate thread in Flutter/Dart to avoid blocking the UI?",
      "options": [
        "By using the 'AsyncThread' class.",
        "By using 'Isolates'.",
        "By wrapping the code in a 'Future'.",
        "By using 'setState()'."
      ],
      "correct_answer": 1,
      "explanation": "Isolates are Dart's way of doing multithreading. Unlike standard threads, they do not share memory, which prevents race conditions."
    },
    {
      "questionId": "FLUT-011",
      "question": "Which widget would you use to efficiently pass data down the widget tree without manually passing it through every constructor?",
      "options": [
        "StatefulWidget",
        "InheritedWidget",
        "ScopedWidget",
        "DataWidget"
      ],
      "correct_answer": 1,
      "explanation": "InheritedWidget is the base class for widgets that efficiently propagate information down the tree."
    },
    {
      "questionId": "FLUT-012",
      "question": "What is the purpose of a 'GlobalKey' in Flutter?",
      "options": [
        "To make a widget accessible from any other class.",
        "To translate the app into multiple languages.",
        "To uniquely identify a widget across the entire app and preserve its state when it moves in the tree.",
        "To store sensitive user information."
      ],
      "correct_answer": 2,
      "explanation": "GlobalKeys allow widgets to change parents anywhere in the app without losing state, and they provide access to the State object of a widget."
    },
    {
      "questionId": "FLUT-013",
      "question": "Which mechanism is used to communicate between Flutter (Dart) and the host platform (Android/iOS)?",
      "options": [
        "Platform Messages",
        "Method Channels",
        "Bridge API",
        "Native Connect"
      ],
      "correct_answer": 1,
      "explanation": "MethodChannels allow Flutter to send messages to the native host (Java/Kotlin or Objective-C/Swift) and receive results back."
    },
    {
      "questionId": "FLUT-014",
      "question": "In the context of animations, what does a 'Ticker' do?",
      "options": [
        "It counts the number of times a widget is rebuilt.",
        "It sends a signal at a regular interval (usually 60 times per second) to trigger frame updates.",
        "It measures the performance of the app in milliseconds.",
        "It manages the navigation stack."
      ],
      "correct_answer": 1,
      "explanation": "A Ticker is a class that calls a callback for every frame, which is essential for driving smooth animations."
    },
    {
      "questionId": "FLUT-015",
      "question": "Which class should you extend if you want to draw custom shapes and graphics directly on a canvas?",
      "options": [
        "CustomPainter",
        "CanvasGraphic",
        "ShapeWidget",
        "DrawBox"
      ],
      "correct_answer": 0,
      "explanation": "To create custom graphics, you extend CustomPainter and override the paint() and shouldRepaint() methods."
    }
  ]
}
      ''',
};