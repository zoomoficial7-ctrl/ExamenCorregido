import 'package:flutter/material.dart';
import 'package:yes_no_app/presentation/widgets/chat/burbuja_mensaje.dart';
import 'package:yes_no_app/presentation/widgets/shared/mensaje.dart';
import 'package:yes_no_app/presentation/widgets/shared/message_field_box.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Row(
            children: [
              IconButton(onPressed: (){ mensajes.clear();
              setState(() {
                
              });}, icon: const Icon(Icons.refresh)),
              const CircleAvatar(
                backgroundImage: const NetworkImage(
                    'https://www.stylist.co.uk/images/app/uploads/2022/06/01105352/jennifer-aniston-crop-1654077521-1390x1390.jpg?w=256&h=256&fit=max&auto=format%2Ccompress'),
              ),
            ],
          ),
        ),
        title: const Text('Mi amor ♥️'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatefulWidget {
  @override
  State<_ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<_ChatView> {
  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    final focusNode = FocusNode();

    final outlineInputBorder = UnderlineInputBorder(
        borderSide: const BorderSide(color: Colors.transparent),
        borderRadius: BorderRadius.circular(40));

    final inputDecoration = InputDecoration(
      hintText: 'End your message with a "?"',
      enabledBorder: outlineInputBorder,
      focusedBorder: outlineInputBorder,
      filled: true,
      suffixIcon: IconButton(
        icon: const Icon(Icons.send_outlined),
        onPressed: () {
          final textValue = textController.value.text;
          mensajes.add(Mensaje(texto: textValue, esMio: true));
          setState(() {
            
          });
        },
      ),
    );
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
                child: mensajes.isEmpty? Center(child: Text('No hay mensajes'),) : ListView.builder(
                    itemCount: mensajes.length,
                    itemBuilder: (context, index) {  
                      return BurbujaMensaje(mensaje: mensajes[index],estilo: const TextStyle(fontFamily: 'Arial',fontSize: 16,fontWeight: FontWeight.bold),onLongPress: (){
                        mensajes.removeAt(index);
                        setState(() {
                          
                        });
                      } ,);
                    })),

            /// Caja de texto de mensajes
             TextFormField(
                onTapOutside: (event) {
                  focusNode.unfocus();
                },
                focusNode: focusNode,
                controller: textController,
                decoration: inputDecoration,
                onFieldSubmitted: (value) {
                  print('Submit value $value');
                  textController.clear();
                  focusNode.requestFocus();
                },
              ),
            
          ],
        ),
      ),
    );
  }
}
