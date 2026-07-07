#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --no-align --tuples-only -c"

MAIN_MENU() {
  
  if [[ -z $1 ]]
  then 
    echo -e "~~~~~ MY SALON ~~~~~

Welcome to My Salon, how can I help you?"
  else 
    echo -e "\n$1"
  fi
  
  SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")
  NUM_SERVICES=$($PSQL "SELECT MAX(service_id) FROM services")

  echo -e "$SERVICES" | while IFS="|" read SERVICE_ID SERVICE_NAME
  do 
    echo "$SERVICE_ID) $SERVICE_NAME"
  done
  
  read USER_CHOICE
  if [[ ! $USER_CHOICE =~ ^[0-9]+$ ]] || [[ $USER_CHOICE -gt $NUM_SERVICES ]]
  then 
    MAIN_MENU "I could not find that service. What would you like today?"
  fi
}
MAIN_MENU
