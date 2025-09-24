import 'package:flutter/material.dart';
import 'package:note_app/Models/Note.dart';
import '../Serviece/dataBase_Helper.dart';

class NotPage extends StatefulWidget {
  const NotPage({super.key});

  @override
  State<NotPage> createState() => _NotPageState();
}

class _NotPageState extends State<NotPage> {
  final DB_Helper = DataBaseHelper();
  List<Note> notes =[];
  final TitleController = TextEditingController();
  final ContactController = TextEditingController();
  @override
  void initState(){
    super.initState();
    refrechNotes();
  }

  Future<void> refrechNotes()async{
    final data = await DB_Helper.GetAllNOtes();
    setState(() {
      notes = data;
    });
  }

  Future<void> addNote()async{
    final note = Note(
      title: TitleController.text,
      content: ContactController.text
    );
    await DB_Helper.InsertNote(note);
    TitleController.clear();//حتى تفضى بعد الاضافة لأعطي معلومات جديدة اي اكتب براحتي
    ContactController.clear();//حتى تفضى بعد الاضافة لأعطي معلومات جديدة اي اكتب براحتي
    refrechNotes();
  }
  
  Future<void> dleteNote(int id) async{
    DB_Helper.DeleteNote(id);
    refrechNotes();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Note Application",
        style: TextStyle(color: Colors.deepPurple),
        ),
        centerTitle: true,
      ),//App bar
      body: Center(child:
        Column(children: [
          SizedBox(height: 50,),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              controller: TitleController,
              decoration: InputDecoration(label: Text("العنوان"),
              border: OutlineInputBorder(

                  borderSide: BorderSide(
                    color: Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(40)
              ) ,
                  contentPadding: EdgeInsets.fromLTRB(240, 18, 20, 18)
              ),

            ),
          ),
          SizedBox(height: 20,),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.right,
              controller: ContactController,
              decoration: InputDecoration(label: Text("اكتب النص"),
              border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.grey,
                      ),
                  borderRadius: BorderRadius.circular(40)
                  ) ,
                  contentPadding: EdgeInsets.fromLTRB(230, 18, 20, 18)
              ),
            ),
          ),
          SizedBox(height: 20,),

          ElevatedButton(onPressed: addNote, child: Text("Add Note")),

          SizedBox(height: 20,),

          Expanded(
            child: ListView.builder(
                itemBuilder:(context,index){
                  final note = notes[index];
                  return Container(
                    margin: EdgeInsets.all(10),
                    width: 200,
                    height: 100,
                    decoration: BoxDecoration(color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      title: Text(note.title),
                      subtitle: Text(note.content),
                      trailing: IconButton(
                        icon: Icon(Icons.delete),
                      onPressed: () => dleteNote(note.id!),
                      ),
                    ),
                  );
                } ,
            itemCount: notes.length,//القائمة اللي انا عرفتها فوق
            ),
          )
        ],
        ),
      ),
    );
  }
}
