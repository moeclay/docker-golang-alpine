package main

import (
	"fmt"
	"net/http"
)

func main(){
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintf(w, "Hello, World!")
	})

	// Go binary akan berjalan sebagai user ID 1
    // Port di bawah 1024 (seperti 80) butuh root, 
    // jadi kita pakai port seperti 8080
	http.ListenAndServe(":8080", nil)
}