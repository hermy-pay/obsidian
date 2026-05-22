NoMethodError : when you try to access private method
ArgumentError : too little or too many arguments
NameError : no constant know in the current Name Scope


*Exceptions are based of previous exceptions*


# Methods

 ```ruby 
def test_exceptions_inherit_from_Exception
    assert_equal RuntimeError, MySpecialError.ancestors[1]
    assert_equal StandardError, MySpecialError.ancestors[2]
    assert_equal Exception, MySpecialError.ancestors[3]
    assert_equal Object, MySpecialError.ancestors[4]
  end
```
 