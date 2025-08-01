import 'package:flutter/material.dart';
class AuthScreens extends StatefulWidget {
  final Function(int) onChangedStep;
   AuthScreens({super.key, required  this.onChangedStep,});

  @override
  State<AuthScreens> createState() => _AuthScreensState();
}

class _AuthScreensState extends State<AuthScreens> {
  final   GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final RegExp emailRegex = RegExp(r"[a-z0-9\._-]+@[a-z0-9\._-]+\.[a-z]+");
  String _email = '';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('ma barre de titre'),
          centerTitle: true,
          backgroundColor: Theme.of(context).primaryColor,
          elevation: 4.0,
        ),
        body: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 30.0,
              ),
              child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [

                RichText(
                  text: TextSpan(text: 'Everyone has \n'.toUpperCase(),
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 30.0
                    ),
                    children: [
                      TextSpan(
                        text: 'knowledge \n'.toUpperCase(),
                        style: TextStyle(color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextSpan(text: 'to share.'.toUpperCase())
                    ],
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                // Text('Everyone has \n  knowledge \n to share'),
                Text('It all starts here',
                  style: TextStyle(
                    fontStyle: FontStyle.italic, ),),
                SizedBox( height: 50.0,),

                Form(
                  key: _formkey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text('Enter your email'),
                        SizedBox(
                          height: 10.0,
                        ),
                        TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (value) => setState(() => _email = value),
                          validator: (value) =>
                          value == null || value.isEmpty || !emailRegex.hasMatch(value!) // Ajout d'une vérification de null pour la sécurité
                              ? 'Veuillez entrer une adresse e-mail valide' // Correction de la faute de frappe : 'e-mail'
                              : null,
                          onSaved: (value) {
                            _email = value!; // Assignez la valeur (non-null) à votre variable _email
                          },
                          decoration: InputDecoration(
                              hintText: 'Ex: john.doc@gmail.com',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(0.0),
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(0.0),
                                borderSide: BorderSide(
                                  color: Colors.grey,
                                ),
                              )),
                        ),
                        SizedBox( height: 10.0,),
                        ElevatedButton(
                          // Si vous vouliez contrôler l'ombre/élévation, utilisez la propriété 'elevation' :

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Theme.of(context).primaryColor,
                            elevation: 0.0, // Exemple de valeur
                            padding: EdgeInsets.symmetric(
                              vertical: 15.0,
                            ),
                            // Vous pouvez aussi définir d'autres styles ici, comme la couleur primaire, le style du texte, etc.

                          ),
                          onPressed: !emailRegex.hasMatch(_email) ? null :() {
                            // Ajoutez une vérification pour s'assurer que _formkey.currentState n'est pas nul avant d'appeler validate()
                            if (_formkey.currentState != null && _formkey.currentState!.validate()) {
                              _formkey.currentState!.save(); // Ceci déclenche les callbacks onSaved
                              print(_email); // Maintenant, _email devrait contenir la dernière valeur validée
                              // Vous pouvez maintenant utiliser _email pour d'autres actions, comme l'envoyer à une API
                              // sendEmailToAPI(_email);
                              widget.onChangedStep(1);
                            }
                          },
                          child: Text(
                            'continue'.toUpperCase(),
                            style: TextStyle(color: Colors.white),
                          ),
                        )
                      ],))
              ],
            ),),
        ),
      ),
    );
  }
}
