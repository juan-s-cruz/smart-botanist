# Smart Botanist

A lightweight, dual-plant monitoring system designed for the Raspberry Pi 3 Model B (1GB RAM). This project tracks atmospheric conditions, soil moisture, and light levels, calculating **Vapor Pressure Deficit (VPD)** and offloading telemetry to **Google Sheets** for long-term analysis.

## 🌿 Project Features
- **Atmospheric Monitoring**: Temperature and Humidity via DHT22.
- **Soil Health**: Dual capacitive moisture sensors for two separate plants.
- **Light Intensity**: Ambient light tracking via LDR.
- **Secure Cloud Integration**: Data offloading via a secure Google Apps Script bridge.
- **Optimized for Lite OS**: Designed for low-memory footprint and SD card longevity.

## 🛠 Hardware Setup
The project utilizes a Raspberry Pi 3B with the following pin configuration:

| Component | Pi Pin | GPIO | Function |
| :--- | :--- | :--- | :--- |
| **DHT22 Data** | Pin 11 | GPIO 17 | Digital Signal |
| **I2C SDA** | Pin 3 | GPIO 2 | ADS1115 Data |
| **I2C SCL** | Pin 5 | GPIO 3 | ADS1115 Clock |
| **Power (VCC)** | Pin 1 | 3.3V | 3.3V Rail |
| **Ground** | Pin 9 | GND | Common Ground |

*Note: All sensors are powered via the 3.3V rail to protect Pi logic pins.*

## 🚀 Installation & Setup

### 1. System Requirements
The system requires `python3-dev` and `gcc` to compile digital sensor drivers:
```bash
sudo apt update
sudo apt install python3-dev gcc libc6-dev
```

### 2. Environment Setup

You can set up your environment using Python's built-in `venv` or with `uv`, a faster, modern alternative.

#### Using `venv` (Standard Library)
Clone this repository and set up the virtual environment:
```bash
git clone <your-repo-url>
cd smart-botanist
python3 -m venv env
source env/bin/activate
pip install -r requirements.txt
```
 
### 3. Security Configuration

Create a .env file in the root directory to store your credentials:

```Bash
# .env
GOOGLE_WEBAPP_URL="[https://script.google.com/macros/s/](https://script.google.com/macros/s/)..."
BOTANIST_TOKEN="your_secure_secret_token"
```

## 📊 Data Collection

Data collection is automated via cron. To log data hourly, add the following to your crontab (crontab -e):

```Bash
0 * * * * /home/pi/smart-botanist/env/bin/python /home/pi/smart-botanist/main.py
```

## 📂 Repository Structure

`main.py`: The primary collection and upload script.

`.env.example`: Template for security credentials.

`requirements.txt`: Python dependency list.

## 📈 Analysis

Data is pushed to a Google Sheet. Calculated metrics include:

- VPD (Vapor Pressure Deficit): Used to identify plant transpiration stress.
- Saturation Pressure: Derived from ambient temperature.

## 👷‍♂️ in progress...