# Contributing to Step Wake

Thank you for your interest in contributing to Step Wake! This document provides guidelines and information for contributors.

## 🤝 How to Contribute

### Reporting Bugs
- Use the GitHub issue tracker
- Include iOS version, device model, and steps to reproduce
- Provide screenshots or videos when possible
- Check existing issues before creating new ones

### Suggesting Features
- Open a GitHub issue with the "enhancement" label
- Describe the feature and its benefits
- Consider implementation complexity
- Check existing feature requests first

### Code Contributions
- Fork the repository
- Create a feature branch
- Make your changes
- Test thoroughly
- Submit a pull request

## 🛠️ Development Setup

### Prerequisites
- macOS 14.0+
- Xcode 15.0+
- iOS 17.0+ device for testing
- Apple Developer Account

### Getting Started
1. Fork and clone the repository
2. Open `Step Wake.xcodeproj` in Xcode
3. Configure your development team
4. Build and run on a device

### Project Structure
```
Step Wake/
├── Models/          # Data models
├── Services/        # Business logic
├── Views/           # SwiftUI views
├── Design/          # Design system
└── Assets.xcassets/ # App assets
```

## 📝 Code Style Guidelines

### Swift Style
- Follow Apple's Swift API Design Guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions focused and small

### SwiftUI Best Practices
- Use `@StateObject` for view models
- Prefer `@ObservedObject` for passed objects
- Use `@Environment` for system values
- Keep views simple and focused

### Architecture
- Follow MVVM pattern
- Separate concerns clearly
- Use dependency injection
- Keep business logic in services

## 🧪 Testing

### Unit Tests
- Test business logic in services
- Mock external dependencies
- Aim for high code coverage
- Test edge cases and error conditions

### UI Tests
- Test critical user flows
- Verify accessibility features
- Test on different device sizes
- Include HealthKit permission flows

### Manual Testing
- Test on real devices
- Verify HealthKit integration
- Test alarm functionality
- Check accessibility features

## 📋 Pull Request Process

### Before Submitting
- [ ] Code follows style guidelines
- [ ] Tests pass and coverage is maintained
- [ ] Documentation is updated
- [ ] No build warnings or errors
- [ ] Tested on real device

### PR Description
- Describe changes clearly
- Reference related issues
- Include screenshots for UI changes
- Explain testing performed

### Review Process
- Maintainers will review code
- Address feedback promptly
- Keep PRs focused and small
- Respond to comments professionally

## 🎨 Design Guidelines

### UI/UX
- Follow iOS Human Interface Guidelines
- Maintain consistency with existing design
- Ensure accessibility compliance
- Test on different screen sizes

### Design System
- Use existing color palette
- Follow typography hierarchy
- Use consistent spacing
- Maintain component library

## 🐛 Bug Reports

### Required Information
- iOS version
- Device model
- App version
- Steps to reproduce
- Expected vs actual behavior
- Screenshots or videos

### Bug Report Template
```markdown
**Bug Description**
Brief description of the bug

**Steps to Reproduce**
1. Step one
2. Step two
3. Step three

**Expected Behavior**
What should happen

**Actual Behavior**
What actually happens

**Environment**
- iOS Version: 
- Device: 
- App Version: 

**Additional Context**
Any other relevant information
```

## 💡 Feature Requests

### Feature Request Template
```markdown
**Feature Description**
Brief description of the feature

**Problem**
What problem does this solve?

**Proposed Solution**
How should this be implemented?

**Alternatives**
Other solutions considered

**Additional Context**
Any other relevant information
```

## 📚 Documentation

### Code Documentation
- Document public APIs
- Add inline comments for complex logic
- Update README for new features
- Keep architecture docs current

### User Documentation
- Update feature descriptions
- Add usage examples
- Include troubleshooting guides
- Maintain changelog

## 🏷️ Issue Labels

- `bug`: Something isn't working
- `enhancement`: New feature or request
- `documentation`: Improvements to documentation
- `good first issue`: Good for newcomers
- `help wanted`: Extra attention is needed
- `question`: Further information is requested

## 📞 Getting Help

- Check existing issues and discussions
- Join GitHub Discussions
- Review documentation
- Ask questions in issues

## 🎉 Recognition

Contributors will be recognized in:
- README acknowledgments
- Release notes
- GitHub contributors list

Thank you for contributing to Step Wake! 🚶‍♂️⏰

**Created by [AwesomeAK07](https://github.com/AwesomeAK07)**
