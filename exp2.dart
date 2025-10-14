import &#39;package:flutter/material.dart&#39;;
void main() =&gt; runApp(const MyApp());
class MyApp extends StatelessWidget {
const MyApp({super.key});
@override
Widget build(BuildContext context) {

return const MaterialApp(
// Removes the debug banner.
debugShowCheckedModeBanner: false,
home: InstantDisplayScreen(),
);
}
}
// We use a StatefulWidget because the screen&#39;s content needs to change.
class InstantDisplayScreen extends StatefulWidget {
const InstantDisplayScreen({super.key});
@override
State&lt;InstantDisplayScreen&gt; createState() =&gt;
_InstantDisplayScreenState();
}
class _InstantDisplayScreenState extends State&lt;InstantDisplayScreen&gt; {
// This variable will store the text from the text box.
String _currentText = &#39;&#39;;
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text(&#39;Live Text Display&#39;),
backgroundColor: Colors.blueGrey,
),
body: Padding(
padding: const EdgeInsets.all(16.0),
child: Column(

mainAxisAlignment: MainAxisAlignment.center,
children: [
// The TextField for user input.
TextField(
decoration: const InputDecoration(
border: OutlineInputBorder(),
labelText: &#39;Type something...&#39;,
),
// This function runs every time the text changes.
onChanged: (newText) {
// setState tells Flutter to redraw the screen with new i/p
setState(() {
_currentText = newText;
});
},
),
const SizedBox(height: 20),
// This Text widget displays the stored text.
Text(
_currentText,
style: const TextStyle(fontSize: 24, fontWeight:
FontWeight.bold),
textAlign: TextAlign.center,
),
],
),
),

);
}
}