# Search algorithms
## Binary Search O(log(n))

Search in a sorted list
Example : guess number

only work with sorted item

## Breadth-First Search O(nodes+branches)
![[Pasted image 20241001110938.png]]
Neighbours to visit array(queue)
Visited array
Used for chess algorithm

## Depth-First Search O(nodes+branches)
![[Pasted image 20241001110803.png]]
Going down each branch
Visited array

Used for solving a maze

# Sorting Algorithms

## Insertion Sort O(n) -> O(n²)
![[Pasted image 20241001111232.png]]
Check second element to first and swap if needed
For remaining of items, check with all previous and swap if needed. Stop if no swap is needed

**Best for when lists are already sorted or small**

## Merge Sort O(n log(n))
Divide and conquer
Divide into pairs, sort then merge, sort and merge

![[Pasted image 20241001111556.png]]

![[Pasted image 20241001112658.png]]

## Quick Sort
complicated and heavy on load
Divide and conquer
![[Pasted image 20241001112923.png]]

## Greedy algorithms

Choose the best value for each choice
traveling salesman