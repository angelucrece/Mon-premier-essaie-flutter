import 'package:flutter/material.dart';



class TermScreens extends StatefulWidget {
  final Function(int) onChangedStep;
  TermScreens({
    super.key,
    required  this.onChangedStep,
  });

  @override
  State<TermScreens> createState() => _TermScreensState();
}

class _TermScreensState extends State<TermScreens> {
  // ScrollController _scrollController ;
  ScrollController _scrollController = ScrollController();
  bool _termsReader = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener((){
      if(_scrollController.offset >= _scrollController.position.maxScrollExtent && !_scrollController.position.outOfRange){
        setState(() {
          _termsReader = true ;
        });
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          appBar: AppBar(
            titleSpacing: 0.0,
            elevation: 0,
            title: Text(
                'Terms & conditions',
                 style: TextStyle(
                   color: Colors.black,
            ),
            ),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            // centerTitle: true,
            leading: IconButton(
               icon: Icon(Icons.arrow_back),
              color: Colors.black,
              onPressed: () {
                 widget.onChangedStep(0);
              },
            ),
          ),
          body: Padding(
            padding: EdgeInsets.only(
              left: 20.0,
              right: 20.0,
              bottom: 15.0,
            ),
            child: Column(
              crossAxisAlignment:   CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text("Ce Contrat de Licence Utilisateur Final (« CLUF ») est un accord juridique entre vous (soit un individu, soit une entité) et [Nom de votre Société/Développeur] pour l'application logicielle identifiée ci-dessus, qui inclut le logiciel et peut inclure des supports associés, des documents imprimés et de la documentation « en ligne » ou électronique (l'« Application »). EN UTILISANT L'APPLICATION, VOUS ACCEPTEZ D'ÊTRE LIÉ PAR LES TERMES DE CE CLUF. SI VOUS N'ACCEPTEZ PAS LES TERMES DE CE CLUF, N'UTILISEZ PAS L'APPLICATION. [Nom de votre Société/Développeur] vous accorde par la présente une licence révocable, non exclusive, non transférable et limitée pour télécharger, installer et utiliser l'Application uniquement pour votre usage personnel et non commercial, strictement conforme aux termes de ce CLUF. Vous acceptez de ne pas, et vous ne permettrez pas à d'autres de : modifier, décompiler, désassembler, inverser l'ingénierie ou tenter de dériver le code source de l'Application ; louer, prêter, vendre, revendre, distribuer ou sous-licencier l'Application ; reproduire, dupliquer, copier ou exploiter toute partie de l'Application sans l'autorisation écrite expresse de [Nom de votre Société/Développeur] ; utiliser l'Application à des fins illégales ou non autorisées ; supprimer ou masquer tout avis de propriété de l'Application. L'Application et toutes les copies, adaptations, traductions, œuvres dérivées et améliorations de celle-ci, ainsi que tous les droits d'auteur, brevets, marques déposées, secrets commerciaux et autres droits de propriété intellectuelle s'y rapportant, sont et resteront la propriété exclusive de [Nom de votre Société/Développeur] et/ou de ses concédants. Ce CLUF est effectif jusqu'à sa résiliation par vous ou par [Nom de votre Société/Développeur]. Vos droits en vertu de ce CLUF seront résiliés automatiquement sans préavis de [Nom de votre Société/Développeur] si vous ne respectez pas l'une des dispositions de ce CLUF. Dès la résiliation, vous devez cesser toute utilisation de l'Application et supprimer toutes les copies de l'Application de vos appareils. L'APPLICATION EST FOURNIE « EN L'ÉTAT », AVEC TOUS SES DÉFAUTS ET SANS GARANTIE D'AUCUNE SORTE. DANS LA MESURE MAXIMALE AUTORISÉE PAR LA LOI APPLICABLE, [NOM DE VOTRE SOCIÉTÉ/DÉVELOPPEUR] DÉCLINE TOUTES LES GARANTIES, EXPRESSES OU IMPLICITES, Y COMPRIS, MAIS SANS S'Y LIMITER, LES GARANTIES IMPLICITES DE QUALITÉ MARCHANDE, D'ADAPTATION À UN USAGE PARTICULIER ET DE NON-CONTREFAÇON. EN AUCUN CAS [NOM DE VOTRE SOCIÉTÉ/DÉVELOPPEUR] NE SERA RESPONSABLE DE TOUT DOMMAGE DIRECT, INDIRECT, ACCESSOIRE, SPÉCIAL, CONSÉCUTIF OU EXEMPLAIRE (Y COMPRIS, MAIS SANS S'Y LIMITER, LES DOMMAGES POUR PERTE DE PROFITS, PERTE DE DONNÉES OU AUTRES PERTES IMMATÉRIELLES) DÉCOULANT DE OU LIÉS À L'UTILISATION OU À L'INCAPACITÉ D'UTILISER L'APPLICATION, MÊME SI [NOM DE VOTRE SOCIÉTÉ/DÉVELOPPEUR] A ÉTÉ INFORMÉ DE LA POSSIBILITÉ DE TELS DOMMAGES. Si une disposition de ce CLUF est jugée invalide ou inapplicable, cette disposition sera interprétée de manière à refléter l'intention initiale des parties dans la mesure du possible, et les dispositions restantes resteront pleinement en vigueur. Ce CLUF sera régi et interprété conformément aux lois de [Votre Pays/Juridiction], sans égard à ses principes de conflit de lois. Ce CLUF constitue l'intégralité de l'accord entre vous et [Nom de votre Société/Développeur] concernant l'Application et remplace tous les accords ou ententes antérieurs ou contemporains, écrits ou oraux, concernant l'Application. [Nom de votre Société/Développeur], [Adresse de votre Société/Développeur], [Ville, Code Postal], [Pays], [Date de la dernière mise à jour]."),
                      ],
                    ),
                  ),
                ),
                // Text(" Ce Contrat de Licence Utilisateur Final (« CLUF ») est un accord juridique entre vous (soit un individu, soit une entité) et [Nom de votre Société/Développeur] pour l'application logicielle identifiée ci-dessus, qui inclut le logiciel et peut inclure des supports associés, des documents imprimés et de la documentation « en ligne » ou électronique (l'« Application »). EN UTILISANT L'APPLICATION, VOUS ACCEPTEZ D'ÊTRE LIÉ PAR LES TERMES DE CE CLUF. SI VOUS N'ACCEPTEZ PAS LES TERMES DE CE CLUF, N'UTILISEZ PAS L'APPLICATION. [Nom de votre Société/Développeur] vous accorde par la présente une licence révocable, non exclusive, non transférable et limitée pour télécharger, installer et utiliser l'Application uniquement pour votre usage personnel et non commercial, strictement conforme aux termes de ce CLUF. Vous acceptez de ne pas, et vous ne permettrez pas à d'autres de : modifier, décompiler, désassembler, inverser l'ingénierie ou tenter de dériver le code source de l'Application ; louer, prêter, vendre, revendre, distribuer ou sous-licencier l'Application ; reproduire, dupliquer, copier ou exploiter toute partie de l'Application sans l'autorisation écrite expresse de [Nom de votre Société/Développeur] ; utiliser l'Application à des fins illégales ou non autorisées ; supprimer ou masquer tout avis de propriété de l'Application. L'Application et toutes les copies, adaptations, traductions, œuvres dérivées et améliorations de celle-ci, ainsi que tous les droits d'auteur, brevets, marques déposées, secrets commerciaux et autres droits de propriété intellectuelle s'y rapportant, sont et resteront la propriété exclusive de [Nom de votre Société/Développeur] et/ou de ses concédants. Ce CLUF est effectif jusqu'à sa résiliation par vous ou par [Nom de votre Société/Développeur]. Vos droits en vertu de ce CLUF seront résiliés automatiquement sans préavis de [Nom de votre Société/Développeur] si vous ne respectez pas l'une des dispositions de ce CLUF. Dès la résiliation, vous devez cesser toute utilisation de l'Application et supprimer toutes les copies de l'Application de vos appareils. L'APPLICATION EST FOURNIE « EN L'ÉTAT », AVEC TOUS SES DÉFAUTS ET SANS GARANTIE D'AUCUNE SORTE. DANS LA MESURE MAXIMALE AUTORISÉE PAR LA LOI APPLICABLE, [NOM DE VOTRE SOCIÉTÉ/DÉVELOPPEUR] DÉCLINE TOUTES LES GARANTIES, EXPRESSES OU IMPLICITES, Y COMPRIS, MAIS SANS S'Y LIMITER, LES GARANTIES IMPLICITES DE QUALITÉ MARCHANDE, D'ADAPTATION À UN USAGE PARTICULIER ET DE NON-CONTREFAÇON. EN AUCUN CAS [NOM DE VOTRE SOCIÉTÉ/DÉVELOPPEUR] NE SERA RESPONSABLE DE TOUT DOMMAGE DIRECT, INDIRECT, ACCESSOIRE, SPÉCIAL, CONSÉCUTIF OU EXEMPLAIRE (Y COMPRIS, MAIS SANS S'Y LIMITER, LES DOMMAGES POUR PERTE DE PROFITS, PERTE DE DONNÉES OU AUTRES PERTES IMMATÉRIELLES) DÉCOULANT DE OU LIÉS À L'UTILISATION OU À L'INCAPACITÉ D'UTILISER L'APPLICATION, MÊME SI [NOM DE VOTRE SOCIÉTÉ/DÉVELOPPEUR] A ÉTÉ INFORMÉ DE LA POSSIBILITÉ DE TELS DOMMAGES. Si une disposition de ce CLUF est jugée invalide ou inapplicable, cette disposition sera interprétée de manière à refléter l'intention initiale des parties dans la mesure du possible, et les dispositions restantes resteront pleinement en vigueur. Ce CLUF sera régi et interprété conformément aux lois de [Votre Pays/Juridiction], sans égard à ses principes de conflit de lois. Ce CLUF constitue l'intégralité de l'accord entre vous et [Nom de votre Société/Développeur] concernant l'Application et remplace tous les accords ou ententes antérieurs ou contemporains, écrits ou oraux, concernant l'Application. [Nom de votre Société/Développeur], [Adresse de votre Société/Développeur], [Ville, Code Postal], [Pays], [Date de la dernière mise à jour]. "),
                SizedBox(
                  height: 15.0,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    elevation: 0.0, // Exemple de valeur
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(0.0),
                    ),
                      padding: EdgeInsets.symmetric(
                        vertical: 15.0,
                      ),
                    // Vous pouvez aussi définir d'autres styles ici, comme la couleur primaire, le style du texte, etc.

                  ),
                  onPressed: !_termsReader ? null : () => widget.onChangedStep(2),
                  child: Text(
                    'accept & continue'.toUpperCase(),
                    style: TextStyle(color: Colors.white),
                  ),

                )
              ],
            ),
          ),
        ),
    );
  }
}
