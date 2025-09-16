extends Object
class_name Helpers

## scans the entire tree attached to the passed in Node and locates all nodes
## matching the predicate condition.
## Helpers.FindNodeInTree(node:Node, predicate:Callable)
## NOTE: The predicate MUST return true or false. it will be passed a
## child node as input.
## EXAMPLE:
## 
## func myPredicate(n:Node)->bool:
## 	If n is Sprite2D:
##		return true
## else:
## 		Return false
##
## 

static func FindNodeInTree(node:Node, predicate:Callable)->Array[Variant]:
	var outNode:Array[Node] = []
	var children = node.get_children()
	if len(children)>0:
		for child in children:
			if predicate.call(child) == true:
				outNode.append(child)
			else:
				outNode.append_array(FindNodeInTree(child, predicate))
	return outNode
