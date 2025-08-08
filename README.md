# awesome_flutter_template

This is a private template for myself, DaviD4Chirino, if you stumble upon this, i will try to explain why i use these packages.

## Getting Started

This project is a starting point for a Flutter application.

### Folder structure

This project uses a features approach, so the folder structure is as follows:

### Commands
This part is controlled by [rename](https://pub.dev/packages/rename) package
* To rename the app name, run `dart pub global run rename setAppName --value [newAppName]`
* To change the id of the app, run `dart pub global run rename setBundleId --value [newAppId]`

* To create the splash screen run `dart run flutter_native_splash:create --path=flutter_native_splash.yaml`

* To make the launcher icon run `dart run flutter_launcher_icons:main`

* And this is convenient to run the build command, run `dart run build_runner build`