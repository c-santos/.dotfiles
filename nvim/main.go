package main

import "fmt"

type Printer struct {
	name string
}

func printer() {
	fmt.Println("Funky stuff")

	printer := Printer{
		name: "thing",
	}

	fmt.Println(printer.name)
}

func main() {
	printer()
}
