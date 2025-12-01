set -e
PATH="/usr/sbin:/usr/bin:/sbin:/bin"

USER="kali"

current_time=$(date +%H%M)
#if you want you can keep the password of your choice.

newpass="${current_time}123"
printf "%s:%s\n" "$USER" "$newpass" | chpasswd #changes your password.

echo "$newpass" > /home/kali/Pass.txt  #this code is to create a file to store the password.

chmod 600 /home/kali/Pass.txt #this adds permission for someone to open the file.

echo "$(date '+%F %T') - Password changed for $USER to ${current_time}123" >> /var/log/timepass.log

echo "Password updated to: ${current_time}123"
