hangman = {
    1:r'''
  +---+
  |   |
  O   |
      |
      |
      |
=========''',
    2:r'''
  +---+
  |   |
  O   |
  |   |
      |
      |
=========''',
    3:r'''
  +---+
  |   |
  O   |
 /|   |
      |
      |
=========''',
    4:r'''
  +---+
  |   |
  O   |
 /|\  |
      |
      |
=========''',
    5:r'''
  +---+
  |   |
  O   |
 /|\  |
 /    |
      |
=========''',
    6:r'''
  +---+
  |   |
  O   |
 /|\  |
 / \  |
      |
========='''}

# your code here
words = [
    "ice cream",
    "hot dog",
    "baby shark",
    "pop star",
    "happy dog",
    "good luck",
    "pink pig",
    "jelly bean",
    "pizza party",
    "best friend"
]
# ==============================================
# choose a word as answer
import random
answer_word = random.choice(words)
answer_word = answer_word.upper()

print(answer_word)
print("==============================================")
print("****HANGMAN****\n\n Welcome to the word guessing game!\n\n You have 6 attempts.\n\n \033[1mGood luck!\033[0m")
print("==============================================")
# ==============================================
# hiden word section
hidden_word = []

for letter in answer_word:
  if letter == " ":
    hidden_word.append(" ")
  else:
    hidden_word.append("_")

print(f"Guess the word: {" ".join(hidden_word)}")

# ==============================================
# pick up letter and compare with answer_word

number_of_wrong_answer = 6
collect_letters = []
hangman_counting = 1

while True:
  print("==============================================")
  picked_letter = input("Guess a letter: ").strip()

  if picked_letter == "":
    print("You didn't enter anything! Please try again.")
    continue

  if not picked_letter.isalpha():
    print("Please enter a valid letter!")
    continue

  picked_letter =  picked_letter.upper()

  if len(picked_letter ) > 1:
    print("Please enter only one letter!")
    continue

  if picked_letter in collect_letters:
    print("You've already guessed that letter! Try another one.")
    continue
  if picked_letter in answer_word:
    print(f"Correct! The word contains the letter {picked_letter}!")
  else:
    print(hangman[hangman_counting])
    number_of_wrong_answer -= 1
    hangman_counting += 1
    if number_of_wrong_answer>0:
     print(f"Incorrect! You have {number_of_wrong_answer} attempts left.")

  collect_letters.append(picked_letter)

  for index, letter in enumerate(answer_word):
    if picked_letter == letter:
      hidden_word[index] = letter

# ==============================================
# continue ... stope
  if number_of_wrong_answer > 0 and answer_word != "".join(hidden_word):
    print(f"Guess the word: {" ".join(hidden_word)}")
  elif number_of_wrong_answer <= 0:
    print(f"Game over! You couldn't guess the word:( The correct word was: ****{answer_word}****!")
    break
  elif answer_word == "".join(hidden_word):
    print(f"Congratulations! You guessed the word!**** {" ".join(hidden_word)} ****")
    break