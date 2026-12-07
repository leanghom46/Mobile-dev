import 'package:flutter/material.dart';
import 'package:flutter_application_1/post.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

import 'screens/user_list_screen.dart';
void main() {
  runApp(const MyApp());
}


// Future<String> someFutureFunction(){
//   Future<String> data = Future.delayed(
//     Duration
//   )
// }
Future<String> someFutureFunction() {
    Future<String> data = Future.delayed(
       Duration(seconds: 2),() => "Latest News", );
    return data;
}


// Future<List<Post>> fetchPosts() async {
//   final response = await http.get(
//     Uri.parse('https://jsonplaceholder.typicode.com/posts'),
//   );

//   if (response.statusCode == 200) {
//     List<dynamic> body = jsonDecode(response.body);
//     return body.map((dynamic item) => Post.fromJson(item)).toList();
//   } else {
//     throw Exception('Failed to load posts');
//   }
// }



class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
      
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const UserListScreen(), //=========================//
    );
  }
}





class HomeScreen extends StatefulWidget{
  const new({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  late final Future<String> _newsFuture; 
  @override
  void initState(){
    super.initState();
    _newsFuture = someFutureFunction();
  }
  
  @override
  Widget build(BuildContext context){
    return FutureBuilder(future: _newsFuture,
      builder: ((context, snapshot){
      if(snapshot.connectionState != ConnectionState.done){
       return const CircularProgressIndicator();
      }
        if(snapshot.hasError) return Text('Error');
        return Text(snapshot.data!);
    }));
  }
}


class PostListScreen extends StatefulWidget {
  const PostListScreen({super.key});

  @override
  State<PostListScreen> createState() => _PostListScreenState();
}

class _PostListScreenState extends State<PostListScreen> {
  late Future<List<Post>> futurePosts;

  @override
  void initState() {
    super.initState();
    // Cache the fetch call in initState so it doesn't refetch on every rebuild
    // futurePosts = fetchPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('API List Example')),
      body: FutureBuilder<List<Post>>(
        future: futurePosts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No posts found.'));
          }

          final posts = snapshot.data!;
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${post.id}')),
                title: Text(post.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(post.body),
              );
            },
          );
        },
      ),
    );
  }
}



class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
    

      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
   

    return Scaffold(
      appBar: AppBar(
        

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        

        title: Text(widget.title),
      ),
      body: Center(
        

        child: Column(
        

          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}