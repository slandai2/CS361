(* Defining Functions *)
  (* Double Function - multiplies the input (int) by 2 *)
  fun double(x:int) = x*2;

  (* Max function - returns the greater number from three inputs (int) *)
  fun max(x:int,y:int, z:int) = 
  if (x>y) andalso (x>z) then x
    else (if(y>x) andalso (y>z) then y else z);

(* Recursive Functions *)
  (* Factorial Function - calculates the factorial of the input (int) *)
  fun factorial(x) = 
    if ( x = 0 ) then 1 
    else x * factorial(x-1);

  (* Greatest Common Denominator Function - determines the greatest common denominator from two inputs (int) *)
  fun gcd(x, y) = 
    if (x = y) then x
    else if (x > y) then gcd(x-y, y)
    else gcd(x, y-x);

(* List Functions *)
  (* Concatination Function - Combines/concatinates two lists (int list) *)
  fun concat(y,x:int list) =
    if (y = []) then x
    else hd(y)::concat(tl(y),x);

  (* Length Function - returns the length of a list ('a list) *)
  fun length(L) = 
    if (L = []) then 0
    else (1 + length(tl(L))); 

  (* Double All Function - multiples every value in a list (int list) by 2 *)
  fun doubleall(L) =
    if (L=nil) then []
    else (2*hd(L)::doubleall(tl(L)));

  (* Reverse Function - returns a list (int list) in reverse order *)
  fun reverse(L:int list) =
    if (L=[]) then []
    else (reverse(tl(L)) @ [hd(L)]);

(* Pattern functions *)
  (* Pattern Reverse Function *)
  fun reverse_alternate(nil) = nil
    | reverse_alternate(x::xs) = reverse(xs) @ [x];

  (* Pattern Factorial Function *)
  fun factorial_alternate(0)=1
    | factorial_alternate(n) = n * factorial_alternate(n-1);

  (* Pattern Length Function *)
  fun length_alternate(nil) = 0
    | length_alternate(h::t) = 1 + length_alternate(t);

  (* Pattern Concat Function *)
  fun concat_alternate([],L) = L
    |  concat_alternate(h::t, L) = [h]@ concat_alternate(t,L);

(* Higher-Order Functions *)
  (* Square functions *)
  fun square(x) = (x:int) * x;
  
  (* Apply Function *)
  fun apply(f, L) = 
    if (L = []) then []
    else ((f(hd(L))::(apply(f,tl(L)))));

(* Curried Fuctions *)
  (* Exponent Function - calculates x(int) to the power of y (int)*)
  fun exp(x,0) = 1
    | exp(x,y) = x * exp(x, y - 1);

  (* Curried Exponent Function *)
  fun exp_curried x 0 = 1
    | exp_curried x y = x * exp_curried x (y - 1);

(* Datatypes *)
  (* Datatype Nat *)
  datatype Nat = Zero | Suc of Nat;

  (* Addition Function - defines addition of two Nats*)
  fun plus n Zero  = n
    | plus n (Suc(p)) = Suc(plus n p);

  (* Multiplication Function - defines multipication of two Nats*)
  fun times n Zero  = n
    | times n (Suc(p)) = plus (times n p) n ;

  (* Nat to Integer Function - converts a Nat to an integer *)
  fun natint Zero = 0
    | natint (Suc(n)) = natint(n) + 1 ;

  (*Integer to Nat Function - converts an integer to a Nat *)
  fun intnat 0 = Zero
    | intnat n = Suc(intnat(n - 1));

(* Binary Trees *)
  (* Defining BinaryTree *)
  datatype 'a BinaryTree = btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

  (* Defining BinaryTrees *)
  val t1 = bt(1,btempty, btempty);
  val t2 = bt(2,bt(3, btempty, btempty), bt(4,btempty,btempty));
  val t3 = bt(5,bt(6, bt(7, btempty, btempty), bt(8, btempty, btempty)), bt(9, btempty, btempty));
  val t4 = bt("*",bt("+", bt("4", btempty, btempty), bt("5", btempty, btempty)), bt("6", btempty, btempty));

  (* Lookup Function - searches a binary tree to determine if the provided root its subtree is not empty *)
  fun lookup(btempty,_) = false
    | lookup(bt(root:int, left, right), x:int) = 
        if (x = root) then true
        else if (x <= root) then lookup(left,x)
        else (lookup(right,x));

(* Tree Traversal *)
  (* Inorder Function - returns the in inorder order *)
  fun inorder(btempty) = []
    | inorder(bt(root:'a, left, right)) = 
      inorder(left) @ (root:: inorder(right));

  (* Preorder Function - returns the in preorder order *)
  fun preorder(btempty) = []
    | preorder(bt(root:'a, left, right)) = 
      root::(preorder(left) @ preorder(right));

  (* Postorder function - returns the in postorder order *)
  fun postorder(btempty) = []
    | postorder(bt(root:'a, left, right)) = 
      (postorder(left) @ postorder(right)) @ (root::[]);

(* Binary Tree Processing*)
  (* Left Subtree Function - returns the left subtree for the given BinaryTree*)
  fun left_subtree btempty = btempty
    | left_subtree(bt(_,left,_)) = left;

  (* Right Subtree Function - returns the right subtree for the given BinaryTree*)
  fun right_subtree btempty = btempty
    | right_subtree(bt(_,_,right)) = right;

  (* Label Function - returns the root for the given BinaryTree*)
  
    (* Exception created for inputs with a nil root (i.e. empty trees) *)
    exception label_has_nil_argument;
    
  fun label btempty = raise label_has_nil_argument
    | label(bt(value,_,_)) = value;

(* Additional Problems (in class or from 'SML Exercises') *)
  (* Minimum Function - returns the minimum value from two inputs (int) *)
  fun min(x,y) = 
    if (x<y) then x
      else (if(y<x) then y else 0);
  (* Tests *)
  print("The min value is: ", min(5,3));
  min(55,87);
  min(4,9);

  (* Pattern Fibonacci Function - determines the fibonacci value of an input (int) *)
  fun fib(1) = 1
    | fib(0) = 0
    | fib(x) = fib(x-1)+fib(x-2);

  (* Tests *) 
  fib(25);
  fib(4);
  fib(0);

  (* Sum Function - recursively calculates the sum of the first n numbers *)
  fun sum(n) = 
    if (n = 0) then 0
    else sum(n-1) + n;

  (* Tests *)
  sum(46340);
  sum(5);
  sum(45);

  (* Filter Even Function  - function that keeps only the even numbers in a list *)
  fun filter_even(L) =
    if (L=[]) then []
    else (if (hd(L) mod  2 = 0) then hd(L)::filter_even(tl(L))
    else filter_even(tl(L)));
  
  (* Tests *)
  filter_even([2,4,5,6]);
  filter_even([5,41,9,60]);
  filter_even([2,4,7,63]);

  (* Sum List Function - function that sums the elements of a list*)
  fun sum_list(L)=
    if (L=[]) then 0
    else hd(L)+sum_list(tl(L));

  (* Tests *)
  sum_list([1,2,3]);
  sum_list([4,2,9]);
  sum_list([1,0]);

  (* Plus Five - adds 5 to all elements of a list without map and with map *)
    fun plus_five(nil) = nil
    | plus_five(h::tl) = h+5 :: plus_five(tl);
    plus_five([1,2]);
    plus_five([2,5,7]);
    plus_five([9,2,0,4]);

  (* Plus Five Mapped *)
  fun plus_five_mapped(L) = map plus_five [L];

  (* Tests *)
  plus_five_mapped([1,2]);
  plus_five_mapped([2,5,7]);
  plus_five_mapped([9,2,0,4]);

  (* Is Empty - checks if a list is empty*)
  fun is_empty nil = true
    | is_empty L = false;

  (* Tests *)
  is_empty([]);
  is_empty([2,4,5]);
  is_empty(["Not", "empty"]);
