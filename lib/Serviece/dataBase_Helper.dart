import 'package:note_app/Models/Note.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class DataBaseHelper{
  Database? _DB;

  Future<Database> get database async{
    if(_DB!=null) return _DB!;
    String path = join( await getDatabasesPath(),"Notes.DB");
    _DB = await openDatabase(
        path,
      version: 1,
      onCreate: (DB,version) async{
          await DB.execute(
            '''CREATE TABLE Notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            content TEXT
            )'''
          );
      }
    );
    return _DB!;
  }
//insert Note
  Future<int> InsertNote(Note note)async{
    final DB = await database;
    return await DB.insert('Notes', note.toMap());
  }
//Up date Note
  Future<int> UpdateNote(Note note) async{
    final DB = await database;
    return await DB.update('Notes', note.toMap(),
    where: 'id =?', whereArgs: [note.id]
    );
  }
  //Delete Note
  Future<int> DeleteNote(int id)async{
    final DB = await database;
    return await DB.delete(
      'Notes',
      where: 'id =?',
      whereArgs:[id],
    );
  }

  Future<List<Note>> GetAllNOtes()async{
    final DB = await database;
    final result = await DB.query('Notes');
    return await result.map((e)=> Note.fromMap(e)).toList();
  }
}