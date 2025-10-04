# 🚶‍♂️ Step Wake

<div align="center">
  <img src="https://img.shields.io/badge/iOS-17.0+-blue.svg" alt="iOS Version">
  <img src="https://img.shields.io/badge/Swift-5.9-orange.svg" alt="Swift Version">
  <img src="https://img.shields.io/badge/SwiftUI-Yes-green.svg" alt="SwiftUI">
  <img src="https://img.shields.io/badge/License-MIT-yellow.svg" alt="License">
</div>

<div align="center">
  <h3>A revolutionary iOS alarm clock that forces you to physically wake up by walking steps</h3>
  <p><strong>No more oversleeping! Walk your way to better mornings with gamified wake-up challenges.</strong></p>
</div>

---

## ✨ Features

### 🎯 **Core Functionality**
- **Step-Based Dismissal**: Must walk verified steps to turn off alarm
- **Anti-Cheat Protection**: Motion detection prevents phone shaking
- **HealthKit Integration**: Real step tracking from Apple Health
- **Customizable Goals**: 50-1000+ steps with difficulty levels

### 🎮 **Gamification**
- **Experience System**: Earn XP and level up
- **Achievement Unlocks**: 20+ badges and milestones
- **Streak Tracking**: Build consistent wake-up habits
- **Weekly Statistics**: Track progress and improvement

### 🎨 **Premium Design**
- **Modern SwiftUI Interface**: Beautiful, intuitive design
- **Dark Mode Support**: Automatic theme adaptation
- **Smooth Animations**: Polished user experience
- **Accessibility Ready**: VoiceOver and accessibility features

### ⚙️ **Smart Features**
- **Multiple Alarms**: Different schedules for different days
- **Snooze Options**: Optional snooze with step requirements
- **Progress Dashboard**: Detailed statistics and insights
- **Onboarding Flow**: Guided first-time setup

---

## 📱 Screenshots

<div align="center">
  <img src="https://via.placeholder.com/200x400/007AFF/FFFFFF?text=Alarm+List" alt="Alarm List" width="200">
  <img src="https://via.placeholder.com/200x400/34C759/FFFFFF?text=Active+Alarm" alt="Active Alarm" width="200">
  <img src="https://via.placeholder.com/200x400/FF9500/FFFFFF?text=Progress" alt="Progress" width="200">
  <img src="https://via.placeholder.com/200x400/5856D6/FFFFFF?text=Settings" alt="Settings" width="200">
</div>

---

## 🚀 Quick Start

### Prerequisites
- **iOS 17.0+** device
- **Xcode 15.0+** (for development)
- **Apple Developer Account** (for device installation)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/AwesomeAK07/step-wake.git
   cd step-wake
   ```

2. **Open in Xcode**
   ```bash
   open "Step Wake.xcodeproj"
   ```

3. **Configure Signing**
   - Select your development team
   - Update bundle identifier if needed
   - Enable "Automatically manage signing"

4. **Build and Run**
   - Select your device
   - Press `Cmd + R` to build and install

### First Launch
1. **Grant HealthKit permissions** when prompted
2. **Complete onboarding** to learn the features
3. **Create your first alarm** with step goals
4. **Start your wake-up journey!**

---

## 🏗️ Architecture

### **Project Structure**
```
Step Wake/
├── 📁 Models/              # Data models and structures
│   ├── Alarm.swift
│   └── UserProgress.swift
├── 📁 Services/            # Business logic and managers
│   ├── AlarmManager.swift
│   ├── HealthKitManager.swift
│   └── ProgressManager.swift
├── 📁 Views/               # SwiftUI views and components
│   ├── AlarmActiveView.swift
│   ├── AlarmListView.swift
│   ├── ProgressView.swift
│   ├── SettingsView.swift
│   └── OnboardingView.swift
├── 📁 Design/              # Design system and components
│   ├── ColorScheme.swift
│   └── Components.swift
└── 📁 Assets.xcassets/     # App icons and images
```

### **Key Components**

| Component | Purpose |
|-----------|---------|
| `AlarmManager` | Handles alarm scheduling, notifications, and dismissal logic |
| `HealthKitManager` | Manages HealthKit integration and step tracking |
| `ProgressManager` | Tracks user progress, achievements, and gamification |
| `AlarmActiveView` | Main interface during active alarm with step progress |
| `ProgressDashboardView` | Statistics, achievements, and weekly reports |

### **Design System**
- **Premium Color Palette**: Sophisticated gradients and colors
- **Typography System**: Consistent font hierarchy with SF Pro Rounded
- **Component Library**: Reusable UI components with animations
- **Spacing System**: Consistent padding and margins throughout

---

## 🎮 How It Works

### **1. Set Your Alarm**
- Choose wake-up time and days
- Select step goal (50-1000+ steps)
- Pick difficulty level
- Enable/disable snooze

### **2. Alarm Goes Off**
- Walk the required number of steps
- Motion detection verifies real movement
- HealthKit confirms actual step count
- Complete to dismiss alarm

### **3. Track Progress**
- Earn experience points
- Unlock achievements
- Build wake-up streaks
- Level up over time

### **4. Stay Motivated**
- View weekly statistics
- Compete with yourself
- Maintain consistency
- Celebrate milestones

---

## 🔧 Development

### **Requirements**
- **Xcode 15.0+**
- **Swift 5.9+**
- **iOS 17.0+** deployment target
- **macOS 14.0+** for development

### **Dependencies**
- **SwiftUI**: Native iOS UI framework
- **HealthKit**: Step tracking and health data
- **Core Motion**: Motion detection and analysis
- **Combine**: Reactive programming
- **UserNotifications**: Local alarm notifications

### **Building**
```bash
# Debug build
xcodebuild -project "Step Wake.xcodeproj" -scheme "Step Wake" -configuration Debug build

# Release build
xcodebuild -project "Step Wake.xcodeproj" -scheme "Step Wake" -configuration Release build
```

### **Testing**
- **Unit Tests**: Business logic and managers
- **UI Tests**: User interface and interactions
- **Device Testing**: Real device step tracking
- **HealthKit Testing**: Permission and data flow

---

## 🤝 Contributing

We welcome contributions! Here's how you can help:

### **Ways to Contribute**
- 🐛 **Report bugs** and issues
- 💡 **Suggest features** and improvements
- 🔧 **Submit pull requests** with fixes
- 📖 **Improve documentation**
- 🎨 **Enhance UI/UX** design

### **Development Workflow**
1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Commit** your changes (`git commit -m 'Add amazing feature'`)
4. **Push** to the branch (`git push origin feature/amazing-feature`)
5. **Open** a Pull Request

### **Code Style**
- Follow Swift style guidelines
- Use meaningful variable names
- Add comments for complex logic
- Write unit tests for new features

---

## 📄 License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

```
MIT License

Copyright (c) 2025 Step Wake

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

---

## 🙏 Acknowledgments

- **Apple** for HealthKit and SwiftUI frameworks
- **iOS Community** for inspiration and feedback
- **Open Source Contributors** for their valuable input
- **Beta Testers** for helping improve the app

**Created with ❤️ by [AwesomeAK07](https://github.com/AwesomeAK07)**

---

## 📞 Support

- **Issues**: [GitHub Issues](https://github.com/AwesomeAK07/step-wake/issues)
- **Discussions**: [GitHub Discussions](https://github.com/AwesomeAK07/step-wake/discussions)
- **Contact**: [GitHub Profile](https://github.com/AwesomeAK07)

---

<div align="center">
  <h3>🌟 Star this repository if you find it helpful!</h3>
  <p><strong>Step Wake</strong> - Because waking up should be an achievement, not a struggle!</p>
  
  <img src="https://img.shields.io/github/stars/AwesomeAK07/step-wake?style=social" alt="GitHub stars">
  <img src="https://img.shields.io/github/forks/AwesomeAK07/step-wake?style=social" alt="GitHub forks">
  <img src="https://img.shields.io/github/watchers/AwesomeAK07/step-wake?style=social" alt="GitHub watchers">
</div>