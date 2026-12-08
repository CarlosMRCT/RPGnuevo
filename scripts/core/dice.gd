class_name Dice
extends RefCounted
## Rolagem de dados. Regra pura: sem nodes, sem cenas, sem RNG global.
## O RandomNumberGenerator é sempre injetado, para que os testes usem seed fixa.

var _rng: RandomNumberGenerator


func _init(rng: RandomNumberGenerator) -> void:
	assert(rng != null, "Dice exige um RandomNumberGenerator injetado")
	_rng = rng


## Rola um dado de `sides` faces. Retorna um valor entre 1 e `sides`.
func roll(sides: int) -> int:
	assert(sides >= 2, "Um dado precisa de pelo menos 2 faces")
	return _rng.randi_range(1, sides)


## Rola `count` dados de `sides` faces e soma `modifier` (ex.: 2d6+1).
func roll_many(count: int, sides: int, modifier: int = 0) -> int:
	assert(count >= 1, "É preciso rolar pelo menos 1 dado")
	var total := modifier
	for i in count:
		total += roll(sides)
	return total
