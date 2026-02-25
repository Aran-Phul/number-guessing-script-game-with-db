#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
#generate a random number from 1 to 1000.
NUMBER=$(( RANDOM % 1000 + 1 ))
echo $NUMBER

#ask the user for their username
echo Enter your username:
read USERNAME
#get username from database
BEST_GAME=$($PSQL "SELECT MIN(num_of_guesses) FROM users INNER JOIN games USING (user_id) WHERE username = '$USERNAME'")
NUM_OF_GAMES=$($PSQL "SELECT COUNT(user_id) FROM users INNER JOIN games USING (user_id) WHERE username = '$USERNAME'")
USERNAME_FROM_DB=$($PSQL "SELECT username FROM Users WHERE username = '$USERNAME'")
if [[ -z $USERNAME_FROM_DB ]]
then 

$PSQL "INSERT INTO Users (username) VALUES ('$USERNAME')"
echo Welcome, $USERNAME! It looks like this is your first time here.
else
#get best game

#get all user information from the username provided from the database
echo Welcome back, $USERNAME_FROM_DB! You have played $NUM_OF_GAMES games, and your best game took $BEST_GAME guesses.
fi
#begin the guessing game while keeping track of the number of attempts
echo "Guess the secret number between 1 and 1000:"
read GUESS
ATTEMPTS=1
while [[ $GUESS != $NUMBER ]] 
do
if [[  ! $GUESS =~ ^[0-9]+$ ]];
then
echo That is not an integer, guess again:
read GUESS
continue
fi
    if [[ $GUESS -gt $NUMBER ]]
    then 
    echo "It's lower than that, guess again:" #This was Attempt \# $ATTEMPTS
    (( ATTEMPTS+= 1 ))
    read GUESS
    else
    echo "It's higher than that, guess again:" #This was Attempt \# $ATTEMPTS
    (( ATTEMPTS+= 1 ))
    read GUESS

    fi

done
# insert game id, secret number, user _id and attempts into games table
CURRENT_USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'" | xargs)

INSERT_RESULT=$($PSQL "INSERT INTO games (secret_number, user_id, num_of_guesses) VALUES ($NUMBER, $CURRENT_USER_ID, $ATTEMPTS)")
UPDATE_RESULT=$($PSQL "UPDATE users SET games_played = games_played + 1 WHERE user_id = $CURRENT_USER_ID")

echo "You guessed it in $ATTEMPTS tries. The secret number was $NUMBER. Nice job!"




