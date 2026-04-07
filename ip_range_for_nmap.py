import subprocess


def ip_for_nmap():
    cmdline = "ip -br a|fgrep UP|awk -F' ' '{print $3}'"
    a = subprocess.run(cmdline, shell=True, capture_output=True, text=True )
    b = a.stdout.strip()
    ip, cidr = b.split('/')
    i = ip.split('.')
    endereco = []
    for j in range(3):
        endereco.append(i[j])

    endereco.append('1-254')
    for_nmap = '.'.join(endereco)
    return for_nmap


print(ip_for_nmap())
