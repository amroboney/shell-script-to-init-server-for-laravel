# 🚀 Laravel Deployment Scripts (Ubuntu Server)

This repository contains a collection of **modular Bash scripts** designed to streamline the deployment of Laravel applications on an Ubuntu server. They are flexible and dynamic, enabling the deployment and management of multiple Laravel projects on the same server with ease.

---

## 📂 Folder Structure

The folder is organized into modular scripts, each focusing on a specific aspect of server or application setup.

```
deploy-scripts/
├── server_setup.sh          # Base server setup (dependencies and services)
├── ssh_setup.sh             # SSH key setup for accessing repositories
├── app_setup.sh             # Laravel application deployment
├── nginx_config.sh          # Nginx configuration for the Laravel application
└── supervisor_config.sh     # Supervisor setup for queue management
```

---

## 🛠️ Script Descriptions

### 1. `server_setup.sh` — **Base Server Setup**
This script handles the initial server configurations and installations required to run Laravel applications.

#### 📌 Tasks Performed:
- Updates the server with the latest Ubuntu packages.
- Installs **PHP 8.2** along with required extensions for Laravel (e.g., curl, mbstring, xml, zip).
- Installs **Composer**, the dependency manager for PHP.
- Installs and configures **Nginx** to serve Laravel applications.
- Installs **Supervisor**, used to manage queue workers.
- Installs **Node.js (LTS)** for building and running frontend tools.
- Restarts all necessary services to ensure a smooth environment.

#### ▶️ Usage:
```bash
bash server_setup.sh
```

---

### 2. `ssh_setup.sh` — **SSH Key Setup**
This script configures SSH access for your server to securely pull code from private remote repositories (e.g., GitHub, GitLab).

#### 📌 Tasks Performed:
- Generates an SSH key pair on the server (if not already generated).
- Displays the public key so it can be added to your GitHub/GitLab repository.
- Tests SSH access to ensure that the server can successfully connect to the remote repository.

#### ▶️ Usage:
```bash
bash ssh_setup.sh
```

---

### 3. `app_setup.sh` — **Laravel Application Deployment**
This script is responsible for deploying a Laravel application on your server.

#### 📌 Tasks Performed:
- Clones the Laravel project repository from GitHub/GitLab.
- Sets the correct file permissions for Laravel (`storage` and `bootstrap/cache`).
- Installs project dependencies via **Composer**.
- Generates the `.env` file based on project-specific values.
- Runs Laravel-specific commands such as:
    - `php artisan key:generate`
    - `php artisan migrate --force`
    - `php artisan config:cache`
    - `php artisan route:cache`

#### ▶️ Usage:
```bash
bash app_setup.sh
```

---

### 4. `nginx_config.sh` — **Nginx Configuration**
This script configures **Nginx** to serve your Laravel application. It sets up virtual hosts dynamically based on the project name.

#### 📌 Tasks Performed:
- Creates a new Nginx configuration file for the Laravel project.
- Maps the `server_name` to your application domain.
- Sets the correct document root (`/var/www/<project-name>/public`).
- Enables the new configuration and reloads the Nginx service.

#### ▶️ Usage:
```bash
bash nginx_config.sh
```

---

### 5. `supervisor_config.sh` — **Supervisor Setup**
This script sets up **Supervisor** to manage Laravel's queue workers, ensuring they automatically run in the background and restart on failure.

#### 📌 Tasks Performed:
- Creates a Supervisor configuration file for the Laravel queue workers.
- Specifies the `php artisan queue:work` command and log file paths.
- Enables the configuration and restarts Supervisor.

#### ▶️ Usage:
```bash
bash supervisor_config.sh
```

---

## 🚀 Deployment Workflow
1. **Prepare the server**:
   Run the `server_setup.sh` script to set up the environment (PHP, Nginx, Redis, etc.).
   ```bash
   bash server_setup.sh
   ```

2. **Set up SSH keys**:
   Use the `ssh_setup.sh` script to configure SSH access and test the connection to your repository.
   ```bash
   bash ssh_setup.sh
   ```

3. **Deploy the Laravel application**:
   Run the `app_setup.sh` script to deploy the Laravel project, set up `.env`, and run database migrations.
   ```bash
   bash app_setup.sh
   ```

4. **Configure Nginx**:
   Use the `nginx_config.sh` script to create Nginx virtual host settings for the Laravel application.
   ```bash
   bash nginx_config.sh
   ```

5. **Set up queue workers**:
   Run the `supervisor_config.sh` script to configure queue management using Supervisor.
   ```bash
   bash supervisor_config.sh
   ```

---

## 🧑‍💻 System Requirements
- **Server OS**: Ubuntu 20.04 or later.
- **PHP Version**: 8.2.
- Sufficient permissions (scripts often require root access via `sudo`).

---

## ✨ Contributing
Feel free to submit issues or pull requests to improve these scripts. Contributions are always welcome!
```