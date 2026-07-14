# 🩸 Red Radius - Sharing Guide

## Share the App with Others - Easy Steps

### **Step 1: Start the Server**

**Option A - Using Batch File (Easiest):**
1. Go to: `c:\Users\kanmaniraja\Desktop\redrange\`
2. Double-click: `start-server.bat`
3. Your IP address will appear on screen
4. Leave this window open

**Option B - Using PowerShell:**
```powershell
cd c:\Users\kanmaniraja\Desktop\redrange
powershell -ExecutionPolicy Bypass -File server.ps1
```

---

### **Step 2: Share the Link**

Once server is running, share this with others:

**Replace `YOUR_IP` with your actual IP address:**
```
http://YOUR_IP:8000
```

**Example:**
```
http://192.168.1.100:8000
```

**To find your IP:**
1. Open PowerShell
2. Type: `ipconfig`
3. Look for "IPv4 Address" (usually starts with 192.168)

---

### **Step 3: Others Access the App**

#### **On Same WiFi Network:**

**Desktop Computer:**
1. Open browser
2. Go to: `http://YOUR_IP:8000/main`
3. Login with any email/password
4. Use the app

**Mobile Phone (Android):**
1. Open Chrome browser
2. Go to: `http://YOUR_IP:8000/main`
3. Look for "📱 Install App" button
4. Tap **Install**
5. App appears on home screen

**Mobile Phone (iPhone/iPad):**
1. Open Safari browser
2. Go to: `http://YOUR_IP:8000/main`
3. Tap **Share** button (⬆️ at bottom)
4. Select **"Add to Home Screen"**
5. Name it "Red Radius"
6. Tap **Add**
7. App appears on home screen

---

### **Step 4: Using the Home Page**

Better way to share - use the landing page with QR code!

**Send this link to others:**
```
http://YOUR_IP:8000/index.html
```

This page has:
- ✅ QR code to scan with phone
- ✅ Direct link to app
- ✅ Setup instructions
- ✅ Feature list

---

## 🔗 Quick Sharing Methods

### **Method 1: QR Code (Easiest)**
1. Open: `http://YOUR_IP:8000/index.html`
2. Others scan the QR code with their phone camera
3. Tap the link that appears
4. Click "Install App"

### **Method 2: SMS/WhatsApp/Email**
Send this message:
```
Check out Red Radius - Blood Connect app!
Download here: http://YOUR_IP:8000/main

Or scan QR at: http://YOUR_IP:8000/index.html
```

### **Method 3: Share Link on Social Media**
```
🩸 Red Radius - Blood Connect App
Save lives by connecting donors & patients in real-time!
Visit: http://YOUR_IP:8000
#BloodDonation #RedRadius
```

---

## 📋 What Others Need to Know

### **Requirements:**
- ✅ Same WiFi network as your computer
- ✅ Your computer must be on and running server
- ✅ Modern browser (Chrome, Safari, Firefox, Edge)
- ✅ Port 8000 not blocked by firewall

### **App Features Available:**
- 🔴 View live blood requests
- 💚 Find nearby donors
- 🏥 Search blood banks
- 💝 Register as donor
- 🆘 Submit blood requests
- 📅 View blood drives
- 📱 Works offline with cached data
- 🌙 Dark mode support

---

## 🌐 For Internet Access (Optional)

### **To share with people outside your network:**

#### **Option 1: Use Ngrok (Easiest)**
```bash
# Download from: ngrok.com
ngrok http 8000

# Share the URL it generates
```

#### **Option 2: Deploy to Vercel/Netlify**
See `SETUP_AND_DEPLOYMENT.md` for details

#### **Option 3: Port Forwarding**
1. Login to your router
2. Forward port 8000 to your computer
3. Share your public IP (from whatsmyip.com)

---

## ⚠️ Troubleshooting

### **"Server not found" Error**
- ❌ Server not running
- ❌ Wrong IP address
- ❌ Different WiFi network
- ✅ Check start-server.bat output for correct IP

### **"Can't connect" on Mobile**
- ✅ Both devices on same WiFi
- ✅ Server running on PC
- ✅ IP address correct (with http://)
- ✅ No firewall blocking port 8000

### **Install button not showing**
- ✅ Must be accessed via IP (not localhost)
- ✅ Use Chrome on Android, Safari on iPhone
- ✅ Or use "Add to Home Screen" from menu

### **App very slow**
- ✅ Check WiFi connection quality
- ✅ Close other apps using bandwidth
- ✅ Check if other devices are accessing app

---

## 🎯 Best Practices for Sharing

1. **Use the home page (index.html)**
   - Has QR code for easy access
   - Shows all instructions
   - Looks professional

2. **Keep server running**
   - Don't close start-server.bat window
   - Keep PC on during usage
   - Good WiFi connection helps

3. **Share complete URL**
   ```
   ❌ Don't use: localhost:8000
   ✅ Use: http://192.168.1.100:8000
   ```

4. **Test before sharing**
   - Check it works on your phone first
   - Install app and test features
   - Verify all links work

5. **For multiple users**
   - Stronger WiFi recommended
   - Good internet speed needed
   - Multiple simultaneous users supported

---

## 📱 Installation Methods

### **Android - Method 1 (Automatic)**
1. Visit app link in Chrome
2. Wait for "Install App" prompt
3. Tap Install
4. Done!

### **Android - Method 2 (Manual)**
1. Open Chrome menu (⋮)
2. Tap "Install app"
3. Follow prompts

### **iPhone - Safari Only**
1. Visit app link in Safari
2. Tap Share button (⬆️)
3. Scroll and tap "Add to Home Screen"
4. Tap "Add"
5. Done!

### **Desktop**
1. Visit: `http://YOUR_IP:8000/main`
2. Just use in browser
3. Or install via browser menu
4. (Chrome/Edge only)

---

## 🔐 Security Notes

- ✅ Only on private WiFi (not public networks)
- ✅ Share link only with trusted people
- ✅ Data syncs locally, not stored in cloud
- ✅ No user data sent outside your network
- ⚠️ Anyone on same WiFi can access app

---

## 📊 Monitoring Usage

Check who's using the app:
1. Server window shows connection logs
2. Each request appears in PowerShell output
3. IP addresses of connected devices shown

---

## 🚀 Next Steps

### **For Regular Use:**
1. Keep server running on dedicated PC
2. Share home page (with QR code)
3. Others install as apps

### **For Public Access:**
1. Setup with ngrok or VPN
2. Share publicly
3. Setup proper authentication

### **For Production:**
1. Deploy to Vercel/Netlify
2. Get domain name
3. Enable HTTPS
4. Setup real database
5. Add proper security

See `SETUP_AND_DEPLOYMENT.md` for details.

---

## 💡 Tips for Best Experience

1. **Fresh install each time**
   - App updates automatically
   - Service Worker manages caching

2. **Night mode**
   - Click 🌙 button for dark mode
   - Saves preference locally

3. **Share with groups**
   - Post QR code on team chat
   - Email the home page link
   - Easier than copying long URLs

4. **Test on your own phone first**
   - Verify everything works
   - Then share with confidence

---

## 📞 Emergency Hotline

In production, update hotline number:
- Default: 1800-XXX-XXXX
- Edit in `/main` file, search for "hotline-text"

---

## ✅ Sharing Checklist

- [ ] Server running (start-server.bat)
- [ ] IP address obtained from output
- [ ] Tested on your own mobile device
- [ ] Shared home page URL (with QR code)
- [ ] Others successfully installed app
- [ ] Verified all features work
- [ ] Documented IP for future reference

---

**Red Radius © 2026**
**Every Drop Saves a Life 🩸**

For more help, see:
- MOBILE_APP_GUIDE.md - User guide
- SETUP_AND_DEPLOYMENT.md - Advanced setup
