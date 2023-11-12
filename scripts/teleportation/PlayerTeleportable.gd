extends ITeleportable
class_name PlayerTeleportable


func prepare_for_teleport(teleport: Teleport)->void:
	print("Preparing the player for teleport");
	PlayerState._teleport_target_identifier = teleport.teleport_target;
