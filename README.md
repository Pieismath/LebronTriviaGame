# LeBron Trivia Game

LeBron Trivia Game is a small interactive trivia project where users answer questions about LeBron James’ career, achievements, and history.  
The app tests basketball knowledge through multiple-choice questions and tracks performance across the quiz.

## Features
- Multiple-choice trivia questions about LeBron James  
- Score tracking across all questions  
- Automatic progression through the quiz  
- End screen summarizing performance  
- Simple, clean UI for quick play  

## Tech Stack
- JavaScript (App Lab–style logic or equivalent JS environment)  
- HTML/CSS (if applicable)  
- Lightweight state tracking for score, question index, and quiz flow

## Core Logic Overview
- `questionrandomize()` selects a random question screen  
- `scoreandquesran()` increments score and moves to the next question  
- Wrong answers are recorded and displayed at the end  
- Final accuracy is calculated and shown on a dedicated results screen

## How to Run
- Open the project in any JavaScript-based environment (e.g., App Lab or a browser with the project files)  
- Start the quiz and answer each question as they appear  
- Review missed questions on the results page

## Project Structure
- **Main JS file:** Contains event handlers, scoring logic, and screen switching  
- **UI Screens:** Individual pages for each trivia question, home screen, and results screen  
