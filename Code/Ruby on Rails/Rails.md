# Embedded Ruby

``` html
<h1>Articles</h1>

<ul>
  <% @articles.each do |article| %>
    <li>
      <%= article.title %>
    </li>
  <% end %>
</ul>

```

`<% %>` is used to insert logic inside  the html
`<%= %>` is used to retrieve the value

## Models

# Start server

To start the ruby server you can use

```shell
$ bin/rails server
```

On windows you need to pass the argument down to the ruby enterpreter

```powershell
ruby bin\rails sever
```
