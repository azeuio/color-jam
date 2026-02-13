extends SubViewport
class_name ScalingViewPort

@onready var root = $root
@export var keep_aspect = true

func recalculate_scale():
	var rect: Rect2i
	var first: bool = true
	for c in root.get_children():
		if first:
			rect = c.visible_bbox()
			first = false
		else:
			var rect2 = c.visible_bbox()
			rect = rect.merge(rect2)
	if first:
		push_warning("No children!")
		return
	
	var scale_x = (size.x as float) / rect.size.x
	var scale_y = (size.y as float) / rect.size.y
	if keep_aspect:
		var scale = min(scale_x, scale_y)
		root.scale = Vector2(scale, scale)
	else:
		root.scale = Vector2(scale_x, scale_y)
	root.position = -Vector2(rect.get_center())*root.scale + Vector2(size)/2.
