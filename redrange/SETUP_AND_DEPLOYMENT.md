# Red Radius - Setup & Deployment Guide

This guide covers how to:
1. Run the app locally
2. Deploy to production
3. Convert to native apps (Android/iOS)

## Local Development

### Requirements
- Windows/Mac/Linux
- PowerShell (Windows) or Terminal (Mac/Linux)
- Node.js (optional, for advanced features)

### Running the Server

**Windows (PowerShell):**
```powershell
cd c:\Users\kanmaniraja\Desktop\redrange
powershell -ExecutionPolicy Bypass -File server.ps1
```

The server will start at: `http://localhost:8000`

**Access the app:**
- Desktop: `http://localhost:8000/main`
- Mobile on same network: `http://<YOUR_COMPUTER_IP>:8000/main`

### Mobile Access on Same Network

1. **Find your computer's IP address:**

   **Windows:**
   ```powershell
   ipconfig
   ```
   Look for "IPv4 Address" (usually 192.168.x.x)

   **Mac/Linux:**
   ```bash
   ifconfig
   ```

2. **On your mobile device:**
   - Open browser
   - Go to: `http://<YOUR_IP>:8000/main`
   - Example: `http://192.168.1.100:8000/main`

3. **Install as app:**
   - Click "Install App" button or use browser menu
   - App will be added to home screen

## Web Deployment

To deploy to the internet, you need:
1. A domain name
2. Web hosting (with HTTPS support)
3. SSL certificate

### Deploy to Vercel (Easy - Free Tier)

1. **Create a Vercel account:** vercel.com

2. **Install Vercel CLI:**
   ```
   npm install -g vercel
   ```

3. **Deploy your files:**
   ```
   vercel --prod
   ```

4. **Access from anywhere:**
   - Visit your Vercel domain
   - Share with mobile users worldwide

### Deploy to Netlify

1. **Create account:** netlify.com
2. **Drag & drop files into Netlify**
3. **Get instant HTTPS URL**

## Native Mobile Apps

To create real native apps (from app stores):

### Option 1: Use Apache Cordova

```bash
# Install Cordova
npm install -g cordova

# Create new project
cordova create RedRadius com.redradius.app RedRadius

# Add platforms
cd RedRadius
cordova platform add android
cordova platform add ios

# Copy web files to www folder
# Copy all HTML, JS, CSS files to www/

# Build
cordova build android
cordova build ios

# Test on emulator
cordova emulate android
cordova emulate ios
```

### Option 2: Use Flutter Web + Native Bridges

This allows sharing one codebase for web, Android, and iOS.

**Requirements:**
- Flutter SDK
- Android Studio (for Android)
- Xcode (for iOS, Mac only)

```bash
# Install Flutter from flutter.dev

# Create project
flutter create red_radius

# Add web support
flutter create --platforms=web,android,ios red_radius

# Run web version
cd red_radius
flutter run -d web

# Build Android APK
flutter build apk --release

# Build iOS app
flutter build ios --release
```

### Option 3: React Native

If you want to rebuild in React Native:

```bash
# Install React Native CLI
npm install -g react-native-cli

# Create project
npx react-native init RedRadius

# Run on Android
npx react-native run-android

# Run on iOS
npx react-native run-ios

# Build for release
cd android
./gradlew assembleRelease

# iOS build through Xcode
cd ios
open RedRadius.xcworkspace
```

## PWA to App Store Submission

For official app stores, consider:

### Android (Google Play Store)
- Build APK with Cordova/Flutter
- Sign with release key
- Upload to Google Play Console
- $25 one-time registration fee

### iOS (Apple App Store)
- Build IPA with Cordova/Flutter/React Native
- Sign with Apple Developer account
- Upload to App Store Connect
- $99/year developer fee

## Configuration Files

The app includes:

- **manifest.json** - PWA configuration
- **service-worker.js** - Offline functionality
- **main** - Main HTML file with all code

## Environment Variables

For production, update:

1. **manifest.json**
   - Change app name if needed
   - Update icons/colors

2. **main file**
   - Replace `YOUR_GOOGLE_MAPS_API_KEY` with real key
   - Update `1800-XXX-XXXX` with real hotline number

3. **service-worker.js**
   - Add your own caching strategy if needed

## Updating the App

### For PWA Users
- Updates happen automatically
- New version deploys instantly
- Users get notified

### For Native App Users
- Submit new build to app stores
- Users download update manually
- Release notes appear in store

## Performance Optimization

### Reduce Load Time
1. Minify CSS/JS
2. Optimize images
3. Use CDN for assets
4. Enable gzip compression

### Reduce App Size
- Remove unused code
- Compress images
- Use service worker caching

## Security Considerations

1. **Use HTTPS** - Never use HTTP in production
2. **Validate inputs** - Sanitize user data
3. **Secure APIs** - Use authentication tokens
4. **Privacy** - Comply with GDPR/privacy laws
5. **Data encryption** - Encrypt sensitive data

## Database Integration

Currently, the app uses in-memory data. For real deployment:

### Option 1: Firebase
```javascript
// Replace data storage with Firebase
import { initializeApp } from 'firebase/app';
import { getDatabase } from 'firebase/database';

const db = getDatabase(app);
```

### Option 2: MongoDB + Node.js Backend
```javascript
// Replace in-memory data with API calls
fetch('/api/blood-requests')
  .then(r => r.json())
  .then(data => renderRequests(data));
```

## Monitoring & Analytics

Add analytics to track usage:

### Google Analytics
```html
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_ID');
</script>
```

### Sentry (Error Tracking)
```javascript
import * as Sentry from "@sentry/browser";

Sentry.init({ dsn: "YOUR_SENTRY_DSN" });
```

## Support & Maintenance

1. **Monitor for errors**
2. **Update dependencies regularly**
3. **Fix reported bugs**
4. **Add new features**
5. **Maintain documentation**

## Emergency Contacts

Set real emergency numbers in production:
- Update hotline in manifest.json
- Update phone number in header
- Configure SMS alerts
- Setup push notifications

---

**Need Help?**
- Documentation: Check MOBILE_APP_GUIDE.md
- PWA: web.dev/progressive-web-apps
- Cordova: cordova.apache.org
- Flutter: flutter.dev
- React Native: reactnative.dev
