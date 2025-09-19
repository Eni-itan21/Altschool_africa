users = {}
next_id = 1


def register(email:str, name:str, password:str, is_admin=False) -> dict:  
    global next_id
  
    if '@' not in email:
        return {"Status": "Error", "Message": "Invalid email format"}
    
    if len(password) < 8:
       return {"status": "error","message":"Password must be atleast 8 characters long"}

    
    if not any(char.isdigit() for char in password):
        return {"status": "error","message":"Password must contain at least one digit"}
        
    
    for u in users.values():
        if u["email"] == email:
           return {"status": "error","message":"User email already taken"}
            
    # Create new user
    users[next_id] = {
        "email": email,
        "name": name,
        "password": password,
        "is_admin": is_admin
    }
    
    response = {"status": "success", "message": "User registered successfully", "user_id": next_id}
    next_id += 1
    return response


def login(email:str, password:str) -> dict:
    for uid, user in users.items():
        if user["email"] == email and user["password"] == password:
            return {"status": "success", "message": "Login successful", "user_id": uid}
        return {"status": "error", "message": "Invalid email or password"}


def remove_user(user_id:int)-> dict:

    if user_id in users:
        del users[user_id]
        return {"status": "success", "message": "User removed successfully"}
    else:
        print("User not found")


def list_users():
    users_list =  {"ID": {uid}, "Email": {user['email']}, "Name": {user['name']}}

    for uid, user in users.items():
        return {"status":"success", "users":users_list}

def update_password(user_id:int, old_password:str, new_password:str):
    if user_id not in users:
        return {"status": "error", "message": "User not found"}

    if users[user_id]["password"] != old_password:
        return {"status": "error", "message": "Old password is incorrect"}

    if len(new_password) < 8 or not any(ch.isdigit() for ch in new_password):
        return {"status": "error", "message": "New password must be at least 8 characters long and contain a digit"}

    users[user_id]["password"] = new_password
    return {"status": "success", "message": "Password updated successfully"}
    
    