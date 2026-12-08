package main

import "fmt"

type FunStuff struct {
	name string
	id   int
}

func doingStuff() {
	f := FunStuff{
		id:   1,
		name: "hellow",
	}

	fmt.Println("stuff")
}

func main() {
	doingStuff()
}
