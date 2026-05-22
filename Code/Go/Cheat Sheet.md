- Strongly Typed 
- Statically Typed
- Compiled code
- Fast Compile time
- Built In concurrency (Go Routines)
- Simplicity

# Types

int >>> int16, int32..., uint16, uint32
float >>> float16

> Pas d'opérations possibles entre des nombres de types différent

```go
var result float32 = floatNum32 + float32(intNum16)
```

**Division for integer give an integer division**

## Strings

```go
var myString string = "Hello" + " "
len(myString) // Returns bytes

// use this for string length
utf8.RuneCountInString(myString) 
```

With single quote you get an other item called `rune`

## Boolean
true false

## Default values

```go
var intNum rune //default value here
```

```go
myVar := "text" //dynamic type
```

| Type           | default value |
| -------------- | ------------- |
| int,float,rune | 0             |
| string         | ""            |
| boolean        | false         |

## Const
can't be changed
must be initialized with a value (can't be default)


# Functions

```go

func nameFunc(nameOfParameter string){
}

func intDivision (numerator int, denominator int) int{
	var result int = numerator/denominator
	return result
}


func betterDivision (num int, denom int) (int,error){
	var err error
	if denominator==0{
		err=errors.New("Wrong")
		return 0,err
	}
	var result //etc
	return result, err
}

func main(){
	var result,err=intDivision(0,0)
	if err!=nil{
		fmt.Printf(err.Error())
	}
}
```


# Operators

- ==
- ||
- &&


# Switch 
```go
switch {
	case err!=nil:
		//something
	case result==0:
		//something
	default:
		//something
}

switch result{
case 0:
	//somethin
case 1,2:
	//something
default
}
```

# Arrays

Fixed Length, Same Type,Indexable,Contiguous in Memory

```go
func main(){
	var intArr [3]int32
	
}
```