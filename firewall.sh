# Descomente os comandos para testar cada exercicio professor


# Parte 1: Verificação e Políticas Padrão (Exercícios 1-4) 

# 1
# ufw status verbose
# iptables -L -n -v

# 2
# ufw enable
# ufw disable
# iptables -F && iptables -X && iptables -P INPUT ACCEPT && iptables -P OUTPUT ACCEPT && iptables -P FORWARD ACCEPT

# 3
# ufw default deny incoming
# iptables -P INPUT DROP

# 4
# ufw default allow outgoing
# iptables -P OUTPUT ACCEPT

# Parte 2: Liberação Básica por Porta/Protocolo (Exercícios 5-9)

# 5
# ufw allow 22/tcp
# iptables -A INPUT -p tcp --dport 22 -j ACCEPT

# 6
# ufw allow 80/tcp
# iptables -A INPUT -p tcp --dport 80 -j ACCEPT

# 7
# ufw allow 8080/tcp
# iptables -A INPUT -p tcp --dport 8080 -j ACCEPT

# 8
# ufw allow 53/udp
# iptables -A INPUT -p udp --dport 53 -j ACCEPT

# 9
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Parte 3: Bloqueio e Rejeição (Exercícios 10-12)

# 10
# ufw deny 3306/tcp
# iptables -A INPUT -p tcp --dport 3306 -j DROP

# 11
# ufw reject 5432/tcp
# iptables -A INPUT -p tcp --dport 5432 -j REJECT

# 12
# ufw deny from 1.2.3.4
# iptables -A INPUT -s 1.2.3.4 -j DROP

# Parte 4: Regras Contextuais (IP, Interface) (Exercícios 13-15)

# 13
# ufw allow from 192.168.1.100 to any port 22 proto tcp
# iptables -A INPUT -p tcp -s 192.168.1.100 --dport 22 -j ACCEPT

# 14
# ufw allow in on eth1 to any port 3306
# iptables -A INPUT -i eth1 -p tcp --dport 3306 -j ACCEPT

# 15
# iptables -A INPUT -m conntrack --ctstate INVALID -j DROP

# Parte 5: Gerenciamento de Regras (Exercícios 16-18) [cite: 51]

# 16
# ufw status numbered
# iptables -L INPUT --line-numbers -n

# 17
# ufw delete 5
# iptables -D INPUT 5

# 18
# ufw reset
# iptables -F && iptables -X && iptables -Z && iptables -P INPUT ACCEPT && iptables -P OUTPUT ACCEPT && iptables -P FORWARD ACCEPT

# Parte 6: Nível Intermediário (Relevante para Devs) (Exercícios 19-21)

# 19
# ufw limit 22/tcp
# iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -m recent --set
# iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -m recent --update --seconds 60 --hitcount 4 -j DROP

# 20
# ufw deny log 5432/tcp
# iptables -A INPUT -p tcp --dport 5432 -j LOG --log-prefix "BLOCK_DB: "
# iptables -A INPUT -p tcp --dport 5432 -j DROP

# 21
# iptables -t nat -A PREROUTING -p tcp --dport 80 -j REDIRECT --to-port 8080