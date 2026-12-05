extends IdleEnemy

func Enter():
	print_debug("idle anubis")
	Transitioned.emit(self,"Shoot")

func Update(_delta):
	Transitioned.emit(self,"Shield")
