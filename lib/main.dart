  import 'package:flutter/material.dart';
	import 'database_helper.dart';


	// Here we are using a global variable. You can use something like
	// get_it in a production app.
	final dbHelper = DatabaseHelper();
	

	Future<void> main() async {
	  WidgetsFlutterBinding.ensureInitialized();
	  // initialize the database
	  await dbHelper.init();
	  runApp(const MyApp());
	}
	

	class MyApp extends StatelessWidget {
	  const MyApp({super.key});
	

	  @override
	  Widget build(BuildContext context) {
	    return MaterialApp(
	      title: 'SQFlite Demo',
	      theme: ThemeData(
	        primarySwatch: Colors.blue,
	      ),
	      home: MyHomePage(),
	    );
	  }
	}
	

	class MyHomePage extends StatelessWidget {
	   MyHomePage({super.key});
     int idnum = 1;
	  // homepage layout
	  @override
	  Widget build(BuildContext context) {
	    return Scaffold(
	      appBar: AppBar(
	        title: const Text('sqflite'),
	      ),
	      body: Center(
	        child: Column(
	          mainAxisAlignment: MainAxisAlignment.center,
	          children: <Widget>[
	            ElevatedButton(
                 style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  side: BorderSide(color: const Color.fromARGB(255, 0, 128, 255), width: 3.0), // Border color and width
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // Rounded corners
                    ),
                  ),
	              onPressed: _insert,
	              child: const Text('insert'),
	            ),
	            const SizedBox(height: 10),
	            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  side: BorderSide(color: const Color.fromARGB(255, 0, 128, 255), width: 3.0), // Border color and width
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // Rounded corners
                    ),
                  ),
	              onPressed: _query,
	              child: const Text('query'),
	            ),
              const SizedBox(height: 10),
              Row (
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Enter id to query:'),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 75,
                    child: TextField(
                      onChanged: (value) {
                        idnum = int.tryParse(value) ?? 1;
                      },
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'id',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  side: BorderSide(color: const Color.fromARGB(255, 0, 128, 255), width: 3.0), // Border color and width
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // Rounded corners
                    ),
                  ),
	              onPressed: _queryid,
	              child: const Text('query id'),
	            ),
                ],
              ),
	            const SizedBox(height: 10),
	            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  side: BorderSide(color: const Color.fromARGB(255, 0, 128, 255), width: 3.0), // Border color and width
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // Rounded corners
                    ),
                  ),
	              onPressed: _update,
	              child: const Text('update'),
	            ),
	            const SizedBox(height: 10),
	            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  side: BorderSide(color: const Color.fromARGB(255, 0, 128, 255), width: 3.0), // Border color and width
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // Rounded corners
                    ),
                  ),
	              onPressed: _delete,
	              child: const Text('delete'),
	            ),
              const SizedBox(height: 10),
	            ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  side: BorderSide(color: const Color.fromARGB(255, 0, 128, 255), width: 3.0), // Border color and width
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0), // Rounded corners
                    ),
                  ),
	              onPressed: _deleteall,
	              child: const Text('delete all'),
	            ),
	          ],
	        ),
	      ),
	    );
	  }
	

	  // Button onPressed methods
	

	  void _insert() async {
	    // row to insert
	    Map<String, dynamic> row = {
	      DatabaseHelper.columnName: 'Bob',
	      DatabaseHelper.columnAge: 23
	    };
	    final id = await dbHelper.insert(row);
	    debugPrint('inserted row id: $id');
	  }
	

	  void _query() async {
	    final allRows = await dbHelper.queryAllRows();
	    debugPrint('query all rows:');
	    for (final row in allRows) {
	      debugPrint(row.toString());
	    }
	  }

    void _queryid() async {
	    final idrow = await dbHelper.queryid(idnum);
	    debugPrint('query row id $idnum:');
      if (idrow != null) {
        debugPrint(idrow.toString());
      } else {
        debugPrint('No row found with id $idnum');
      }
	  }
	

	  void _update() async {
	    // row to update
	    Map<String, dynamic> row = {
	      DatabaseHelper.columnId: 1,
	      DatabaseHelper.columnName: 'Mary',
	      DatabaseHelper.columnAge: 32
	    };
	    final rowsAffected = await dbHelper.update(row);
	    debugPrint('updated $rowsAffected row(s)');
	  }
	

	  void _delete() async {
	    // Assuming that the number of rows is the id for the last row.
	    final id = await dbHelper.queryRowCount();
	    final rowsDeleted = await dbHelper.delete(id);
	    debugPrint('deleted $rowsDeleted row(s): row $id');
	  }

    void _deleteall() async {
	    // Assuming that the number of rows is the id for the last row.
	    final id = await dbHelper.queryRowCount();
	    final rowsDeleted = await dbHelper.deleteall(id);
	    debugPrint('deleted $rowsDeleted row(s)');
	  }
	}

