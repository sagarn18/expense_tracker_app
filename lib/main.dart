// Replace this file with the improved version later.

import 'package:flutter/material.dart';

void main()=>runApp(const ExpenseTrackerApp());
class ExpenseTrackerApp extends StatelessWidget{
  const ExpenseTrackerApp({super.key});
  @override Widget build(BuildContext c)=>MaterialApp(debugShowCheckedModeBanner:false,title:"Expense Tracker Pro",theme:ThemeData(primarySwatch:Colors.green),home:const LoginScreen());
}
class LoginScreen extends StatefulWidget{const LoginScreen({super.key});@override State<LoginScreen> createState()=>_L();}
class _L extends State<LoginScreen>{
  final u=TextEditingController(),p=TextEditingController();
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text("Expense Tracker Pro"),centerTitle:true),body:Padding(padding:const EdgeInsets.all(20),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[const Icon(Icons.account_balance_wallet,size:90,color:Colors.green),const SizedBox(height:20),TextField(controller:u,decoration:const InputDecoration(labelText:"Username",border:OutlineInputBorder())),const SizedBox(height:15),TextField(controller:p,obscureText:true,decoration:const InputDecoration(labelText:"Password",border:OutlineInputBorder())),const SizedBox(height:20),SizedBox(width:double.infinity,child:ElevatedButton(onPressed:(){if(u.text.isNotEmpty&&p.text.isNotEmpty){Navigator.pushReplacement(c,MaterialPageRoute(builder:(_)=>const Home()));}},child:const Text("Login")))])));
}
class Home extends StatefulWidget{const Home({super.key});@override State<Home> createState()=>_H();}
class _H extends State<Home>{
  final a=TextEditingController(),d=TextEditingController();final items=<Map<String,dynamic>>[];double inc=0,exp=0;
  void add(bool i){if(a.text.isEmpty||d.text.isEmpty)return;final v=double.tryParse(a.text)??0;setState((){items.add({"t":d.text,"a":v,"i":i,"date":DateTime.now().toString().substring(0,16)});if(i)inc+=v;else exp+=v;a.clear();d.clear();});}
  @override Widget build(BuildContext c){final bal=inc-exp;return Scaffold(appBar:AppBar(title:const Text("Expense Tracker"),centerTitle:true),body:Padding(padding:const EdgeInsets.all(16),child:Column(children:[Card(color:Colors.blue.shade100,child:ListTile(leading:const Icon(Icons.account_balance_wallet,size:36),title:const Text("Current Balance"),subtitle:Text("₹ ${bal.toStringAsFixed(2)}",style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)))),Row(children:[Expanded(child:Card(color:Colors.green.shade100,child:Padding(padding:const EdgeInsets.all(12),child:Column(children:[const Icon(Icons.arrow_downward,color:Colors.green,size:32),const Text("Income"),Text("₹ ${inc.toStringAsFixed(2)}")])))),const SizedBox(width:8),Expanded(child:Card(color:Colors.red.shade100,child:Padding(padding:const EdgeInsets.all(12),child:Column(children:[const Icon(Icons.arrow_upward,color:Colors.red,size:32),const Text("Expense"),Text("₹ ${exp.toStringAsFixed(2)}")]))))]),TextField(controller:d,decoration:const InputDecoration(labelText:"Description")),TextField(controller:a,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:"Amount")),Row(children:[Expanded(child:ElevatedButton(onPressed:()=>add(true),child:const Text("Income"))),const SizedBox(width:8),Expanded(child:ElevatedButton(onPressed:()=>add(false),child:const Text("Expense")))]),const SizedBox(height:8),Expanded(child:ListView.builder(itemCount:items.length,itemBuilder:(c,i){final t=items[i];return Card(color:t["i"]?Colors.green.shade50:Colors.red.shade50,child:ListTile(leading:Icon(t["i"]?Icons.south:Icons.north,color:t["i"]?Colors.green:Colors.red),title:Text(t["t"]),subtitle:Text("${t["date"]}\n₹ ${t["a"]}"),trailing:IconButton(icon:const Icon(Icons.delete),onPressed:(){setState((){if(t["i"])inc-=t["a"];else exp-=t["a"];items.removeAt(i);});})));}))])));}
}
