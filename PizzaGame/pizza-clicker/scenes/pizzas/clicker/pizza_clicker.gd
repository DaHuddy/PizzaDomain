class_name PizzaClicker
extends Control
## A clicker that creates pizzas.


## Reference to the label displaying the current amount of pizza created.
@export var label : Label
## Current amount of pizza created.
var pizza : int = 0


## Initialize the label at launch.
func  _ready() -> void:
	update_label_text()


## Create 1 pizza.
func create_pizza() -> void:
	pizza += 1
	update_label_text()
	
	
## Update the text of the label to reflect a change in pizza amount.	
func update_label_text() -> void:
		label.text = "Pizza : %s" %pizza

## Triggere when the create pizza button is pressed.
func _on_button_pressed() -> void:
	create_pizza()
