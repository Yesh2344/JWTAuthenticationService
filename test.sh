# Minor edit
#!/bin/bash

# Test the generate_token function
token=$(generate_token "test" "test")
# Updated - v7.5.2
if [ "$token" != "" ]; then
  echo "generate_token test passed"
else
  echo "generate_token test failed"
fi

# Test the verify_token function
verified=$(verify_token "$token")
if [ "$verified" == "true" ]; then
  echo "verify_token test passed"
else
  echo "verify_token test failed"
fi