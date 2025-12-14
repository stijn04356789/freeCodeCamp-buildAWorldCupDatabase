#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

cat games.csv | while IFS="," read YEAR ROUND TEAM_WINNER TEAM_OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $TEAM_WINNER != "winner" ]]
  then
  #checken of team winner bestaat & zoniet aanmaken
    TEAM_ID_WINNER=$($PSQL "SELECT team_id FROM teams WHERE name='$TEAM_WINNER';")
    if [[ -z $TEAM_ID_WINNER ]]
    then
    AANMAKEN_TEAM_WINNER=$($PSQL "INSERT INTO teams(name) VALUES('$TEAM_WINNER')";)
    TEAM_ID_WINNER=$($PSQL "SELECT team_id FROM teams WHERE name='$TEAM_WINNER';")
    fi
  
  
  
  
  
  #niets doen gezien foutieve waarde
  
  
  fi

  if [[ $TEAM_OPPONENT != "opponent" ]]
  then
  #checken of team opponent bestaat & zoniet aanmaken
    TEAM_ID_OPPONENT=$($PSQL "SELECT team_id FROM teams WHERE name='$TEAM_OPPONENT';")
    if [[ -z $TEAM_ID_OPPONENT ]]
    then
    AANMAKEN_TEAM_OPPONENT=$($PSQL "INSERT INTO teams(name) VALUES('$TEAM_OPPONENT')";)
    TEAM_ID_OPPONENT=$($PSQL "SELECT team_id FROM teams WHERE name='$TEAM_OPPONENT';")
    fi 
  #niets doen gezien foutieve waarde
  
  
   
  fi

  #Aanmaken van de game
  GAMES_RESULT=$($PSQL "INSERT INTO games(year,round,winner_goals,opponent_goals,winner_id,opponent_id) VALUES($YEAR, '$ROUND', $WINNER_GOALS, $OPPONENT_GOALS, $TEAM_ID_WINNER, $TEAM_ID_OPPONENT);")
done
