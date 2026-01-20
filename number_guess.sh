#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
Secret_number=$(($RANDOM % 1000 + 1))

Run_game() {
  
  read User_guess
  
if [[ ! "$User_guess" =~ ^[0-9]+$ ]]; then
  echo "That is not an integer, guess again:"
  Run_game
else
  ((Number_of_guesses++))
  if [[ "$User_guess" -lt "$Secret_number" ]]; then
    echo "It's higher than that, guess again:"
    Run_game

  elif [[ "$User_guess" -gt "$Secret_number" ]]; then
    echo "It's lower than that, guess again:"
    Run_game

  else
    Username_id=$($PSQL "SELECT username_id FROM usernames WHERE username = '$Username';")
    Insert_new_game_result=$($PSQL "INSERT INTO games(username_id, number_of_guesses) VALUES($Username_id, $Number_of_guesses);")
    echo "You guessed it in $Number_of_guesses tries. The secret number was $Secret_number. Nice job!"
  fi
fi

  
}


Init_game(){
 
  Number_of_guesses=0
  echo "Guess the secret number between 1 and 1000:"
  read User_guess
  
  if [[ ! "$User_guess" =~ ^[0-9]+$ ]]; then
  echo "That is not an integer, guess again:"
  Run_game
else
  ((Number_of_guesses++))
  if [[ "$User_guess" -lt "$Secret_number" ]]
    then
      echo "It's higher than that, guess again:"
      Run_game
    elif [[ "$User_guess" -gt "$Secret_number" ]]
      then 
        echo "It's higher than that, guess again:"
        Run_game
    else
    Username_id=$($PSQL "SELECT username_id FROM usernames WHERE username = '$Username';")
    Insert_new_game_result=$($PSQL "INSERT INTO games(username_id, number_of_guesses) VALUES($Username_id, $Number_of_guesses);")
    echo "You guessed it in $Number_of_guesses tries. The secret number was $Secret_number. Nice job!"
  fi    
fi
   
  
}

get_user_info(){
  User_games_played=$($PSQL "SELECT COUNT(*) FROM games LEFT JOIN usernames USING(username_id) WHERE username = '$Username'; ")
  User_lowest_guess=$($PSQL "SELECT MIN(number_of_guesses) FROM games LEFT JOIN usernames USING(username_id) WHERE username = '$Username';")
  echo "Welcome back, $Username_result! You have played $User_games_played games, and your best game took $User_lowest_guess guesses."
}

echo "Enter your username:"

read Username

Username_result=$($PSQL "SELECT username FROM usernames WHERE username= '$Username';")
if [[ -z "$Username_result" ]]
  then
    echo "Welcome, $Username! It looks like this is your first time here."
    Insert_new_user_result=$($PSQL "INSERT INTO usernames(username) VALUES('$Username');")
    Init_game
  else
    get_user_info
    Init_game
    
fi

#ELSE get user info
#print welcome back message with info
#print guess the secret number between 1 and 1000
# get input
#check if input is a number
#check if input is less than or greater then the number
#if less than Print its lower then that
#ELSE print its higher then that
