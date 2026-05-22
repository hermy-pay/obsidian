
| Composants            | Element standard de React (function retournant du markup)                                                                                                                    |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Information dynamique | html est statique                                                                                                                                                            |
| React fragement       | Composant vide                                                                                                                                                               |
| Props React           | Variable ou composants                                                                                                                                                       |
| Problème de rendering | Parfois React tente de refaire un rendu indéfiniment                                                                                                                         |
| DOM                   | Document Object Model (Model HTML)                                                                                                                                           |
| Rendu                 | 1. Mise à jour du domaine virtuel en cas de changement<br>2. React diff : comparaison entre le VDOM et le DOM<br>3. Reconciliation : synchronisation entre le VDOM et le dom |
| Event Handeling       | On click onchange onSubmit                                                                                                                                                   |
| State management      | Use state, use reducer                                                                                                                                                       |
| Purity                | pure components                                                                                                                                                              |
| Effects               |                                                                                                                                                                              |
### useState


The `useState` Hook lets you keep track of data in your components. Here's how you use it:

```js
import { useState } from 'react';

function MyComponent() {
  const [count, setCount] = useState(0); 
  
  return (
    <div>
      <p>You clicked {count} times</p>
      <button onClick={() => setCount(count + 1)}>Click me</button>
    </div>
  );
}
```

In this example, `useState(0)` starts the `count` at 0. The `setCount` function updates it. `useState` gives back an array with the current state and a function to change it, which is why we use array destructuring to get `count` and `setCount`.

### use Effect

The `useEffect` Hook lets you do things after your component renders. For example, you can fetch data, set up subscriptions, or manually change the DOM. Here's how you might fetch data:

```js
import { useState, useEffect } from 'react';

function MyComponent() {
  const [data, setData] = useState(null);

  useEffect(() => {
    fetch('/api/data')
      .then(res => res.json())
      .then(data => setData(data));
  }, []);

  // ...
}
```

`useEffect` needs two things: a function to run and an array of values it depends on. If the array is empty `[]`, it means the effect runs only once when the component is first shown and when it goes away.

### useContext

The `useContext` Hook lets you use context in your components. Context is a way to pass data through your component tree without having to pass props down manually at every level.

Here's a simple example:

```jsx
const ThemeContext = React.createContext('light');

function MyComponent() {
  const theme = useContext(ThemeContext); 
  return <p>The theme is {theme}</p>;
}
```

With `useContext`, `MyComponent` can use the theme value from context easily.

These three Hooks - `useState`, `useEffect`, and `useContext` - are key for managing state, side effects, and context in your function components. They make your code simpler and more straightforward.