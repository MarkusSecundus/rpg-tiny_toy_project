extends Object
class_name DatastructUtils

const HASHSET_PLACEHOLDER_VALUE:bool = true;

static func add_to_list(list, value)->Array:
	if !list: 
		return [value]
	list.append(value)
	return list;
