extends CanvasLayer

func level(num):
	$CurrentLevel.text = "Level: " + str(num)
	
func gems(num):
	$GemsLabel.text = "Gems: " + str(num)

func keys(num):
	$"../Door/Chave".text = "Chave: " + str(num)

func _physics_process(delta: float) -> void:
	$mortes.text = "mortes: " + str(Global.mortes)
