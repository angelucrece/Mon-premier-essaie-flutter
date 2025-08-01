 import 'package:flutter/material.dart';

class PasswordScreens extends StatefulWidget {
  final Function(int) onChangedStep;
  PasswordScreens({
    super.key,
    required  this.onChangedStep,
  });
  @override
  State<PasswordScreens> createState() => _PasswordScreensState();
}

class _PasswordScreensState extends State<PasswordScreens> {

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  bool _isSecret = true;
  String _password = '';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            titleSpacing: 0.0,
            elevation: 0,

            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            // centerTitle: true,
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              color: Colors.black,
              onPressed: () {widget.onChangedStep(0);},
            ),
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 30.0,
              ),
              child: Column(
                children: [
                  Text(
                    'Password'.toUpperCase(),
                    style: TextStyle(
                      fontSize: 30.0,
                    ),
                  ),
                  SizedBox( height: 50.0,
                  ),
                  Form(
                      key: _formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text('Enter your password'),
                          SizedBox(
                            height: 10.0,
                          ),
                          TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (value) => setState(() => _password = value),
                            validator: (value) {
                              // 1. Vérifiez si la valeur est null ou vide
                              if (value == null || value.isEmpty) {
                                return 'Veuillez entrer un mot de passe.'; // Un message spécifique pour un champ vide
                              }
                              // 2. Maintenant que nous savons que 'value' n'est pas null, nous pouvons vérifier sa longueur en toute sécurité
                              if (value.length < 6) {
                                return 'Le mot de passe doit contenir au moins 6 caractères.';
                              }
                              // 3. Si toutes les vérifications passent, retournez null (pas d'erreur)
                              return null;
                            },
                            // onSaved: (value) {
                            //   _password = value!; // Assignez la valeur (non-null) à votre variable _email
                            // },
                            obscureText: _isSecret,
                            decoration: InputDecoration(
                              suffixIcon: InkWell(
                                onTap: () => setState(() => _isSecret = !_isSecret ),
                                child: Icon(
                                  !_isSecret
                                    ? Icons.visibility
                                    : Icons.visibility_off),
                          ),
                            hintText: 'Ex: gh!D4Yhd',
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
                        onPressed: _password.length <6 ? null :() {
                          if (_formkey.currentState != null && _formkey.currentState!.validate()) {
                            _formkey.currentState!.save(); // Ceci déclenche les callbacks onSaved
                            print(_password); // Maintenant, _email devrait contenir la dernière valeur validée
                            // Vous pouvez maintenant utiliser _email pour d'autres actions, comme l'envoyer à une API
                            // sendEmailToAPI(_email);
                          }
                        },
                        child: Text(
                          'continue'.toUpperCase(),
                          style: TextStyle(color: Colors.white),
                        ),
                      )
                    ],))
                ],),
            ),
          ),
        ),
    );
  }
}
