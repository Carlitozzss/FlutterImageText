import 'package:flutter/material.dart';

/*The purpose of this syntax is to import the flutter material design library
widgets and tools for building a material design UI(google design system)

import - is a dart keyword to include external libraries
package:flutter/material.dart - refers to the material design package include w/ flutter,
containing widgets.

This is essential for building Flutter Apps with a standard UI
*/

void main(){
  runApp(const MyApp());
}
/*
The entry point of the flutter app
void main() - main function, starting point of any dart program.

runApp() - Is a flutter function that initialize the app and attach the root widget(MyApp) to the screen.

const MyApp() - Creates an Instance of the My App class, marked as a constant.

*/

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override // indicate this method override the "build" method from StatelessWidget.
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Activity 1',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget{
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              'https://m.media-amazon.com/images/I/71rTxqiMuVL._UF894,1000_QL80_.jpg',
              width: 1000,
              height: 500,
            ),
            const SizedBox(height: 20),
            const Text(
              'TITLE: Persona 5',
              style: TextStyle(fontSize: 24),
            ),

            const Text(
                '\nSYPNOSIS'
                '\nThe story follows Ren Amamiya, a high school student falsely accused of a crime and sent to Tokyo on probation. There, he discovers a mysterious app that transports him to the Metaverse, a supernatural realm shaped by human desires. Ren awakens his Persona, a manifestation of his inner psyche, and forms the Phantom Thieves of Hearts—a group of students who infiltrate the minds of corrupt adults to reform them by “stealing” their distorted desires.',

              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}



/*
Define as a root widget or the main container.

class MyApp - It declares a custom class that extends StatelessWidget.

StatelessWidget - Flutter base class for widgets that don't change state(static UI).

const Myapp({super.key}) - Constructor. with super.key passing an optional "key" parameter
to the parent StatelessWidget.

Keys are used to Identify the widgets uniquely.

const - ensure that the constructor creates a immutable instance.
----------------------------------
Widget build(BuildContext context) - Provide contextual information about the widgets
position in the widget tree.

MaterialApp - Flutter widget that sets up the apps core structure, include
navigation, theme, home screen.

title: 'Hello Flutter', - Sets the app title, that visible on the device task switcher.

ThemeData(primarySwatch: Colors.Blue), - Defines the apps visual theme with color blue as
the primary color.

home: const MyHomePage(), - This syntax sets the home screen to an instance of the
my HomePage Widget.
*/


