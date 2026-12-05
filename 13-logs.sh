
#!/bin/bash

user_id=$(id -u)
logs_folder="/var/log/shell-practice"
logs_file="${logs_folder}/${0}.log"

if [ $user_id -ne 0 ]; then
    echo "add sudo and try"
    exit 1
else
    echo "you can proceed"
fi

mkdir -p $logs_folder

echo "script execution at $(date +"%F %T")" &>> $logs_file

validate(){
    if [ $1 -ne 0 ]; then
        echo "$2 fail" | tee -a $logs_file
        exit 1
    else
        echo "$2 success" | tee -a $logs_file
    fi
}

dnf install nginx -y &>> $logs_file
validate $? "nginx installation"

dnf install mysql -y &>> $logs_file
validate $? "mysql installation"

echo "Script execution completed at $(date +"%F %T")" &>> $logs_file
