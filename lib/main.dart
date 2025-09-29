import 'package:flutter/material.dart';

// The main function is the starting point for all Flutter apps.
void main() {
  runApp(MyPortfolioApp());
}

// This is the root widget of the application.
class MyPortfolioApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // MaterialApp is the base widget that sets up the app.
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Removes the debug banner
      title: 'Portfolio',
      // This line sets the home screen of the app.
      initialRoute: '/',
      // This section defines the navigation routes for the app.
      routes: {
        '/': (context) => HomePage(),
        '/about': (context) => AboutPage(),
        '/projects': (context) => ProjectsPage(),
      },
      // Define a new theme to apply styles across the app.
      theme: ThemeData(
        // CHANGED: Set brightness to light for a light theme
        brightness: Brightness.light,
        // Set a primary color swatch.
        primarySwatch: Colors.teal,
        // CHANGED: Set a consistent light green background color.
        scaffoldBackgroundColor: Colors.green[100],
        appBarTheme: AppBarTheme(
          // Adjusted app bar to match the new theme
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white, // Ensures title text is white
        ),
        // Style all ElevatedButtons to be teal.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal, // Button background color
            foregroundColor: Colors.white, // Button text color
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            textStyle: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

// --- 1. HomePage ---
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic visual layout structure for a screen.
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        elevation: 0, // Remove shadow for a flatter look
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Name displayed in a large, bold font.
            Text(
              'Jishnu',
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                // REMOVED: color property to use theme's default
              ),
            ),
            SizedBox(height: 10),
            // Welcome message below the name.
            Text(
              'This is a portfolio',
              style: TextStyle(
                fontSize: 22,
                // REMOVED: color property to use theme's default
              ),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/about');
                  },
                  child: Text('About Me'),
                ),
                SizedBox(width: 20), // Spacing between buttons
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/projects');
                  },
                  child: Text('My Projects'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// --- 2. AboutPage ---
class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('About Me')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'I\'m Jishnu. I\'m pursuing BTech CSE, and I code.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  height: 1.5,
                  // REMOVED: color property to use theme's default
                ),
              ),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      // Goes back to the previous screen (Home)
                      Navigator.pop(context);
                    },
                    child: Text('Go to Home'),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Replaces the About page with the Projects page
                      Navigator.pushReplacementNamed(context, '/projects');
                    },
                    child: Text('Go to Projects'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 3. ProjectsPage ---
class ProjectsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Projects')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Wrapped text in a Padding widget and centered it for better readability.
              Text(
                'Project 1: Virtual Try-on using diffusion transformer',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18), // REMOVED color property
              ),
              SizedBox(height: 20),
              Text(
                'Project 2:Portfolio app made with dart in Andriod Studio',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18), // REMOVED color property
              ),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   ElevatedButton(
                    onPressed: () {
                      // Goes back to the previous screen (Home)
                      Navigator.pop(context);
                    },
                    child: Text('Go to Home'),
                  ),
                  SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      // Replaces the Projects page with the About page
                      Navigator.pushReplacementNamed(context, '/about');
                    },
                    child: Text('Go to About Me'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}