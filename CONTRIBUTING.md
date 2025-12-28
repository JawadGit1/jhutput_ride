# Contributing to Jhutput Ride

Thank you for your interest in contributing to Jhutput Ride! We welcome contributions from the community.

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue on GitHub with:
- A clear, descriptive title
- Steps to reproduce the issue
- Expected behavior
- Actual behavior
- Screenshots (if applicable)
- Your environment (OS, Flutter version, etc.)

### Suggesting Features

We love feature suggestions! Please create an issue with:
- A clear description of the feature
- Why it would be useful
- How it should work
- Any relevant examples or mockups

### Pull Requests

1. **Fork the repository** and create your branch from `main`
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes**
   - Write clear, commented code
   - Follow the existing code style
   - Update documentation as needed

3. **Test your changes**
   - Ensure all tests pass: `flutter test`
   - Test on multiple platforms if possible
   - Add new tests for new features

4. **Commit your changes**
   - Use clear, descriptive commit messages
   - Follow conventional commits format (optional but recommended):
     - `feat:` for new features
     - `fix:` for bug fixes
     - `docs:` for documentation changes
     - `style:` for formatting changes
     - `refactor:` for code refactoring
     - `test:` for adding tests
     - `chore:` for maintenance tasks

5. **Push to your fork** and submit a pull request
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Wait for review**
   - Address any feedback from maintainers
   - Make requested changes in new commits

## Code Style

- Follow [Dart style guide](https://dart.dev/guides/language/effective-dart/style)
- Use meaningful variable and function names
- Comment complex logic
- Keep functions small and focused
- Run `dart format .` before committing

## Development Setup

1. Clone the repository
2. Install dependencies: `flutter pub get`
3. Set up Firebase (see FIREBASE_SETUP.md)
4. Run the app: `flutter run`

## Testing

- Write tests for new features
- Ensure existing tests pass
- Run tests with: `flutter test`
- Test on multiple platforms when possible

## Questions?

Feel free to ask questions by creating an issue or reaching out to the maintainers.

Thank you for contributing! 🎉
