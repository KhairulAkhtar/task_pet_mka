# Task Pet

Task Pet turns finishing a to-do into a small reward: earn a coin, use coins to buy food, and feed a virtual pet on one screen. Start with 3 unfinish todo list, each todo completion earn 1 coin, and a pet food require 2 coins to be bought. 1 food can be feed to the virtual pet. The app is entirely local data and reset on close app.

# Candidate

Mohd Khairul Akhtar  
01126354420  
khairulakhtar96@gmail.com  

# App Guide

The app is develop using Flutter & Dart. Clone this repository and follow the setup below to run. 

#### Setup Environment

Flutter SDK : **3.38.3**  
Dart SDK : **3.10.1**  
Android SDK : **36.1.0**  
Android Studio : **2024.2.1 Ladybug - Patch 3**  
Java/JDK: **17**  
VS Code : **1.145.3**  

# Business Logic

- User complete tasks to earn 1 coin.  
- Compeleted task will remain visible but not able to do again.  
- Earned coins are accumulated in the user's coin balance.  
- User can spend their coin to purchase food which cost 2 coins.  
- Attempt to purchase with insufficient coins will show failed in bottomsheet.  
- On success purchase will deduct from user's coin balance.  
- Purchased foods are accumulated in the user's food balance.  
- User can use the purchased food to feed virtual pet.  
- Attempt to feed with insufficient food quantity will show failed in bottomsheet.  
- On success fed the virtual pet will deduct quantity for user's food balance.  
- Task completion is handled in todo service while purchase food and feed pet are handled in pet service with provider state management to update the state.  

# Testing

- Testing done by run unit test and widget test to check if the result is as expected. The test files is in the test folder. The test can be run by run terminal command 'flutter test' to run all test or use 'flutter test test/{filename}' to run specific test file.  
- Testing also done by run on device and perform the action then see the result in device screen if as expected.  

#### Main Flow Testing

- Run terminal command 'flutter test' and see 'All tests passed!' in terminal as expected.  
- On initialize app, check the coin and food balance is display 0 with 3 task list todo display based on the mock data. The result is as expected.  
- On click the unfinish task -> loading indicator besides action title is shown and after 1 sec the loading indicator is hidden, action title become 'Completed' and task icon become green check indicate the task is completed. The behavior is as expected.  
- Coins value shown 1 as one task is completed as expected.  
- Proceed to complete all task and the task behavior same as previous then final coins shown 3 as expected.  
- Click buy food button -> the button icon become loading indicator and button disable, after 1 second bottom sheet pop up shows success and button loading change back to original icon and button enable again. The behavior is as expected.  
- Coins value shown 1 as 2 cons has been deducted to purchase food and food quantity become 1 as expected.  
- Click feed pet button -> the button icon become loading indicator and button disable, after 1 second bottom sheet pop up shows success and button loading change back to original icon and button enable again. The behavior is as expected.  
- The food quantity shown 0 and coins value not changed which shown 1 as expected.  

#### Edge Case Testing

- On click the finished task, coins value is not change and task card is not change as expected.  
- On food quantity shown 0, Click feed pet button -> the button icon become loading indicator and button disable, after 1 second bottom sheet pop up shows failed and button loading change back to original icon and button enable again. The behavior is as expected.  
- On coins value shown 1, click buy food button -> the button icon become loading indicator and button disable, after 1 second bottom sheet pop up shows failed and button loading change back to original icon and button enable again. The behavior is as expected.  
- On bottomsheet pop up, not click close button or click outside barrier the bottomsheet auto close after 3 seconds as expected.  

# AI Notes

- The project is assist by Copilot with Interactive Agent mode using Copilot Fusion (Auto) and effort level standard.  
- [Agent Task List](agent_tasklist.md) file is created which inside consist of project overview, task list and rules for AI agent context.  
- [Chat Session](aichat_session.md) file is the full conversation in the session to create this project.  

#### Manual Changes 

- Change in Object Model and Json Serialization, handle nullable value instead all required since some key might optional. Then extra handle for unexpected different data type return by api instead just use AS datatype since if different type will give runtime type error.  
- Refactor button to reusable widget with multi constructor for customization and handle button loading to prevent the action trigger rapidly.  
- Reject the show snackbar method on success or failed and replace with bottom sheet for enhance visibility and prevent other button to be clicked as previous message still showing to avoid confusion in message.  
- Change styling with text style extension to maintain the consistency of the theme/style accross the screen/widget.  

# Reference

- Video : Can view app flow video here [App Flow Video](assets/app_flow.mp4).  
- Android APK : Can download android apk here [Android APK](assets/task_pet_v1.0.0.apk)  
