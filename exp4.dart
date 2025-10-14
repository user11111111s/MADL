import &#39;package:flutter/material.dart&#39;;
void main() =&gt; runApp(const MyApp());
class MyApp extends StatelessWidget {
const MyApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
theme: ThemeData(
primarySwatch: Colors.deepPurple,
inputDecorationTheme: const
InputDecorationTheme(
border: OutlineInputBorder(),

),
),
home: const MultiStepFormScreen(),
);
}
}

class MultiStepFormScreen extends StatefulWidget
{
const MultiStepFormScreen({super.key});
@override
State&lt;MultiStepFormScreen&gt; createState() =&gt;
_MultiStepFormScreenState();
}

class _MultiStepFormScreenState extends
State&lt;MultiStepFormScreen&gt; {
final _formKey = GlobalKey&lt;FormState&gt;();
int _currentStep = 0;
final _emailController = TextEditingController();
final _passwordController =
TextEditingController();
final _nameController = TextEditingController();
final _phoneController = TextEditingController();
@override
void dispose() {
_emailController.dispose();
_passwordController.dispose();
_nameController.dispose();
_phoneController.dispose();
super.dispose();
}
void _nextStep() {
if (_formKey.currentState!.validate()) {
if (_currentStep &lt; 1) {
setState(() =&gt; _currentStep++);
}
}
}
void _previousStep() {
if (_currentStep &gt; 0) {
setState(() =&gt; _currentStep--);
}

}

void _submitForm() {
if (_formKey.currentState!.validate()) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(&#39;Submission Successful!&#39;),
backgroundColor: Colors.green,
),
);
}
}
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text(&#39;Multi-Step Registration
Form&#39;),
),
body: Form(
key: _formKey,
child: Stepper(
type: StepperType.vertical,
currentStep: _currentStep,
onStepContinue: () {
if (_currentStep &lt; 1) {
_nextStep();
} else {

_submitForm();
}
},
onStepCancel: _currentStep &gt; 0 ?
_previousStep : null,
steps: [
Step(
title: const Text(&#39;Account&#39;),
isActive: _currentStep &gt;= 0,
state: _currentStep &gt; 0 ?
StepState.complete: StepState.indexed,
content: Column(
children: [
TextFormField(
controller: _emailController,
decoration: const
InputDecoration(labelText: &#39;Email&#39;),
keyboardType:
TextInputType.emailAddress,
validator: (value) {
if (_currentStep != 0) return null;
if (value == null ||
!RegExp(r&#39;\S+@\S+\.\S+&#39;).hasMatch(value)) {
return &#39;Please enter a valid email
address.&#39;;
}
return null;
},
),
const SizedBox(height: 16),

TextFormField(
controller: _passwordController,
decoration: const
InputDecoration(labelText: &#39;Password&#39;),
obscureText: true,
validator: (value) {
if (_currentStep != 0) return null;
if (value == null || value.length &lt; 8) {
return &#39;Password must be at least 8
characters long.&#39;;
}
return null;
},
),
],
),
),
Step(
title: const Text(&#39;Personal Details&#39;),
isActive: _currentStep &gt;= 1,
state: _currentStep &gt; 1 ?
StepState.complete : StepState.indexed,
content: Column(
children: [
TextFormField(
controller: _nameController,
decoration: const
InputDecoration(labelText: &#39;Full Name&#39;),
validator: (value) {

if (_currentStep != 1) return null;
if (value == null || value.isEmpty) {
return &#39;Please enter your name.&#39;;
}
return null;
},
),
const SizedBox(height: 16),
TextFormField(
controller: _phoneController,
decoration: const
InputDecoration(labelText: &#39;Phone Number&#39;),
keyboardType: TextInputType.phone,
validator: (value) {
if (_currentStep != 1) return null;
if (value == null || value.length &lt; 10) {
return &#39;Please enter a valid phone
number.&#39;;
}
return null;
},
),
],
),
),
],
),
),