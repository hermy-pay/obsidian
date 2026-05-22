https://developer.android.com/codelabs/basic-android-kotlin-compose-first-app?hl=fr#4
Fonction `onCreate` qui est le point d'entrée dans l'application


# Components
Components are made of function with @Composable
``` kotlin
@Composable
fun Greeting(name: String) {
   Text(text = "Hello $name!")
}
```