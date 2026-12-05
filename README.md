## swift demos

``` shell
# sudo apt install fswatch   # ubuntu

# brew install fswatch       # mac

# monitor source file change and auto reload & run
fswatch -o 21_class.swift | xargs -n1 sh -c 'clear && swift 21_class.swift'


```
