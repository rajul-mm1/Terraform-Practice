sudo apt update
sudo apt install nginx -y
sudo apt systemctl start nginx
sudo systemctl enable nginx

echo "hello in tia's world of devops" | sudo tee /var/www/html/index.html