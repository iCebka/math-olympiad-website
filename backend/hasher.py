import hashlib

def hash_password(password: str) -> str:
    return hashlib.sha256(password.encode("utf-8")).hexdigest()

print("admin123 ->", hash_password("admin123"))
print("coord123 ->", hash_password("coord123"))
print("stud123 ->", hash_password("stud123"))