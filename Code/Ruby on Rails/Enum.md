#class #syntax-sugar #symbol

```ruby
#ruby
COUNTRIES = %i[fr es].freeze  #[:fr,:es]

enum :countries,COUNTRIES.index_by(&:itself),scopes:true
```
