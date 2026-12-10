# Project Overview

Task Pet turns finishing a to-do into a small reward: earn a coin, use coins to buy food, and feed a virtual pet. Build a version that lets someone complete that loop on one screen. Start with 3 todo list, each todo completion earn 1 coin, and a pet food require 2 coins to be bought. 1 food can be feed to the virtual pet. Since this just for mock, the app is entirely local data and reset on close app no need to store the data changes. 


# Task list

1. Create model and json serialization for as below, each object model create in different file inside model folder:
  1.1 - userData : id, name, coinBalance, foodBalance
  1.2 - todoList : id, title, description, actionTitle, actionUrl, isCompleted
  1.3 - pet : id, name, imageUrl, imagePreviewUrl
  1.4 - petItem : id, name, price

2. Create a home screen in screen folder, display the user coin balance and food balance, then display the pet image with a button to feed the pet also button to buy the food with price. for the logic, create file in service to seperate with ui and update the state using provider state management package on tap button. 

3. In the home screen below the pet detail, list the todo list, make the card reuseable so the todo list will map to the card. show title, desctioption, isComplete, the action title. on the action title tapped, will earn one coin. create the logic in service folder in different file then update the state using provider. 

# Rules

1. Refer project overview for better context and ask anything unclear before proceed
2. Suggest the better approch if any from the task given
3. do step by step and each list done stop for me review, test run and commit then continue on my command
4. Create unit test for each logic and comment with 3 slash ///
