extends Object
class_name NodeUtils



static func get_child_of_type(node: Node, child_type, recursive := false):
	if !node: return null;
	for i in range(node.get_child_count()):
		var child = node.get_child(i)
		if is_instance_of(child, child_type):
			return child
		if recursive:
			var child_node = get_child_of_type(child, child_type, recursive)
			if child_node:
				return child_node
	return null


static func get_ancestor_of_type(node: Node, parent_type, recursive := false):
	while node:
		if is_instance_of(node, parent_type):
			return node;
		node = node.get_parent()
	return null;
		
static func get_ancestor_component_of_type(node: Node, component_type, recursive := false):
	if !node: return null;
	while node.parent:
		var found = get_sibling_of_type(node, component_type)
		if found: return found
		node = node.get_parent()
	return null;

static func get_children_of_type(node: Node, child_type, recursive := false):
	if !node: return [];
	var list = []
	for i in range(node.get_child_count()):
		var child = node.get_child(i)
		if is_instance_of(child, child_type):
			list.append(child)
		if recursive:
			list += get_children_of_type(child, child_type, recursive)
	return list

static func get_sibling_of_type(node: Node, child_type):
	if(!node || !node.get_parent()): return null;
	return get_child_of_type(node.get_parent(), child_type, false);
	
static func get_siblings_of_type(node: Node, child_type):
	if(!node || !node.get_parent()): return [];
	return get_children_of_type(node.get_parent(), child_type, false);
	
