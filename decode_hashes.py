import base64

def linhas():
    with open("passwords.base64", 'r') as passwords:
        lines = passwords.readlines()[1:]
        array = []
        for i in lines:
            a = i.strip('\n')
            array.append(a)

    return array


encode_str = linhas()
with open("passwords.decoded", 'w') as f:
    for i in encode_str:
        decoded_bytes = base64.b64decode(i.strip())
        f.write(decoded_bytes.decode('utf-8') + '\n')
