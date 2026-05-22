
# Methods

```ruby
class Dog
end

fido=Dog.new
fido.instance_variables #returns Array
```

Instance variables are only created when first instanciated

```ruby
class Chihuahua < Dog
end

assert_equal true, Chihuahua.ancestors.include?(Dog)
```

