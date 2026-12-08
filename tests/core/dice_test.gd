extends GdUnitTestSuite
## Teste de exemplo: valida a regra de dados com RNG de seed fixa.

const SEED := 12345


func _rng(seed_value: int = SEED) -> RandomNumberGenerator:
	var rng := RandomNumberGenerator.new()
	rng.seed = seed_value
	return rng


func test_roll_stays_within_die_faces() -> void:
	var dice := Dice.new(_rng())
	for i in 500:
		assert_int(dice.roll(20)).is_between(1, 20)


func test_same_seed_produces_same_sequence() -> void:
	var a := Dice.new(_rng())
	var b := Dice.new(_rng())
	for i in 50:
		assert_int(a.roll(6)).is_equal(b.roll(6))


func test_roll_many_applies_modifier_and_bounds() -> void:
	var dice := Dice.new(_rng())
	for i in 200:
		# 2d6+1 vai de 3 a 13
		assert_int(dice.roll_many(2, 6, 1)).is_between(3, 13)
