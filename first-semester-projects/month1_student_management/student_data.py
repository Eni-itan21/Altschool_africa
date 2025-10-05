students = []

### Function collecting student records

def add_student(student_name,age,grade):
    student_name = input("Input your name").capitalize()
    age = int(input("Enter your age"))
    grade = int(input("Enter your score"))
    students.append()

    student = {"Name": student_name,
                "Age": age,
                "Score" : grade
                }
    students.append(student)
    pass

## Function that view students info

def view_students():
    for s in students:
        print(f"Name: {s['Name']}, Age: {s['Age']}, Score: {s['Score']}")
    pass

###function that calculates average score of all the students 
def get_average_grade():
    scores = []
    for s in students:
        scores.append(students['score'])
        if len(scores) == 0: ### This if block helps avoid division by zero  
            return 0
        average_grade = sum(scores) / len(scores)
        return round(average_grade,2) ### This returns a round up figure of the avergae score
    pass