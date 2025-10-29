import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'LocalService.dart';
import 'Person.dart';

class Homepage extends StatelessWidget{
  const Homepage({super.key});
  Widget build(BuildContext context){
    return Scaffold(
      body:FutureBuilder<List<Person>>(
        future: localService().featcData() ,
        builder: (context,snapshot){
          if(snapshot.connectionState==ConnectionState.waiting){
            return const Center(child: CircularProgressIndicator(),);
          }
          else if(snapshot.hasError){
            return Center(child: Text("Error ${snapshot.error}"),);
          }
          else if(snapshot.hasData){
            final List<Person>person=snapshot.data!;

            if(person.isEmpty){
              return const Center(child: Text("No data Available"),);


            }
            return ListView.builder(itemCount:person.length,
            itemBuilder: (context,index){
              final persons=person[index];
              return ListTile(
                leading: Image.asset(persons.image),
                title: Text(persons.name),
                subtitle: Text("Age ${persons.age} , Country ${persons.country}"),

              );
            });
            
          }
          return Center(child: Text("no data Found"),);
        }

      )
    );
  }

}