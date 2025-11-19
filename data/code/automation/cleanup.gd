extends Node
signal freeing_orphans

func free_orphaned_nodes():
	print("Requesting the removal of orphaned nodes.")
	emit_signal("freeing_orphans")
