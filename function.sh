#!/bin/bash

# 1. Store values in variables
first_name="Michael"
course_name="Bash Scripting"

# 2. Define a function (blueprint - nothing runs yet)
greet_student() {
  echo "Hello $1"
  echo "You are enrolled in $2"
  echo "today's class is $3"
  echo "how was the class today? $4"
  echo "Today is $(date)"
  echo "---"
}

# 3. Call the function - NOW it runs
# We pass $first_name and $course_name as arguments
greet_student "$first_name" "$course_name"
greet_student "Ahmed" "Linux Administration" "bash continuation" "it was great"
greet_student "Chike" "Cloud Computing" "cloud and bash" "it was amazing"
```
