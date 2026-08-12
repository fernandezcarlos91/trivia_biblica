import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  runApp(const MyApp());
}

// ============================================
// ESTRUCTURA DE PREGUNTAS Y PUNTOS
// ============================================
class Question {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final int difficulty; // 1: Fácil, 2: Medio, 3: Difícil, 4: Experto

  const Question({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.difficulty,
  });
}

final List<String> scoreTree = [
  "100 Pts",
  "200 Pts",
  "300 Pts",
  "500 Pts",
  "1,000 Pts", // Zona Segura 1
  "2,000 Pts",
  "4,000 Pts",
  "8,000 Pts",
  "16,000 Pts",
  "32,000 Pts", // Zona Segura 2
  "64,000 Pts",
  "125,000 Pts",
  "250,000 Pts",
  "500,000 Pts",
  "750,000 Pts",
  "1,000,000 Pts",
  "2,500,000 Pts",
  "5,000,000 Pts",
  "7,500,000 Pts",
  "10,000,000 Pts", // Gran Premio Final
];

// BANCO DE PREGUNTAS AMPLIO
final List<Question> masterQuestionBank = [
  // ============================================
  // NIVEL 1: FÁCIL (Dificultad 1 - Preguntas 1 a 5)
  // ============================================
  const Question(question: '¿Quién construyó el arca?', options: ['Moisés', 'Noé', 'Abraham', 'David'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿En cuántos días creó Dios el mundo?', options: ['5 días', '6 días', '7 días', '8 días'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Quién fue el primer hombre?', options: ['Adán', 'Eva', 'Caín', 'Abel'], correctAnswerIndex: 0, difficulty: 1),
  const Question(question: '¿En qué ciudad nació Jesús?', options: ['Jerusalén', 'Belén', 'Nazaret', 'Cafarnaúm'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Quién fue tragado por un gran pez?', options: ['Moisés', 'David', 'Jonás', 'Daniel'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿Qué gigante fue derrotado por David?', options: ['Goliat', 'Sansón', 'Saúl', 'Absalón'], correctAnswerIndex: 0, difficulty: 1),
  const Question(question: '¿Cuántos mandamientos le dio Dios a Moisés?', options: ['5', '7', '10', '12'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿Quién era la esposa de Adán?', options: ['Sara', 'María', 'Eva', 'Rut'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿Cuál es el primer libro de la Biblia?', options: ['Éxodo', 'Génesis', 'Levítico', 'Mateo'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Quién traicionó a Jesús por 30 piezas de plata?', options: ['Pedro', 'Tomás', 'Judas Iscariote', 'Juan'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿En qué animal entró Jesús a Jerusalén?', options: ['Un caballo', 'Un asno', 'Un camello', 'Una mula'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Qué instrumento tocaba David para calmar al rey Saúl?', options: ['Flauta', 'Trompeta', 'Arpa', 'Tambor'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿Quién fue la madre terrenal de Jesús?', options: ['Marta', 'María', 'Isabel', 'Salomé'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Quién recibió los diez mandamientos en el monte Sinaí?', options: ['Moisés', 'Aarón', 'Josué', 'Samuel'], correctAnswerIndex: 0, difficulty: 1),
  const Question(question: '¿Cómo se llamaba el mar que Dios abrió para Israel?', options: ['Mar Muerto', 'Mar Rojo', 'Mar de Galilea', 'Mar Mediterráneo'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Quién fue resucitado por Jesús tras llevar cuatro días muerto?', options: ['Lázaro', 'Esteban', 'Zaqueo', 'Nicodemo'], correctAnswerIndex: 0, difficulty: 1),
  const Question(question: '¿Qué ave envió Noé primero fuera del arca?', options: ['Paloma', 'Cuervo', 'Águila', 'Gorrión'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Cuál es el último libro de la Biblia?', options: ['Daniel', 'Hechos', 'Apocalipsis', 'Malaquías'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿Quién sobrevivió en el foso de los leones?', options: ['Daniel', 'José', 'Sansón', 'Jeremías'], correctAnswerIndex: 0, difficulty: 1),
  const Question(question: '¿A qué se dedicaban Pedro y Andrés antes de seguir a Jesús?', options: ['Carpinteros', 'Pescadores', 'Cobradores de impuestos', 'Pastores'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Quién fue el hermano de Abel?', options: ['Seth', 'Caín', 'Enoc', 'Lamec'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Qué milagro realizó Jesús en las bodas de Caná?', options: ['Multiplicó panes', 'Caminó sobre el agua', 'Convertir agua en vino', 'Sanó a un ciego'], correctAnswerIndex: 2, difficulty: 1),
  const Question(question: '¿Quién tenía una túnica de muchos colores?', options: ['José', 'Benjamín', 'Jacob', 'Esaú'], correctAnswerIndex: 0, difficulty: 1),
  const Question(question: '¿En qué río fue bautizado Jesús por Juan el Bautista?', options: ['Río Nilo', 'Río Jordán', 'Río Éufrates', 'Río Tigris'], correctAnswerIndex: 1, difficulty: 1),
  const Question(question: '¿Qué mujer se convirtió en estatua de sal por mirar atrás?', options: ['La esposa de Lot', 'La esposa de Noé', 'Sara', 'Rebeca'], correctAnswerIndex: 0, difficulty: 1),

  // ============================================
  // NIVEL 2: MEDIO (Dificultad 2 - Preguntas 6 a 10)
  // ============================================
  const Question(question: '¿Quién escribió la mayoría de los Salmos?', options: ['Moisés', 'David', 'Salomón', 'Isaías'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Quién dividió el Mar Rojo con su vara?', options: ['Josué', 'Moisés', 'Elías', 'Eliseo'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Qué rey construyó el Primer Templo de Jerusalén?', options: ['David', 'Saúl', 'Salomón', 'Ezequías'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Cuántos discípulos eligió Jesús originalmente?', options: ['7', '10', '12', '14'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Cuál es el libro más largo de la Biblia?', options: ['Génesis', 'Salmos', 'Isaías', 'Jeremías'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Quién fue el primer rey de Israel?', options: ['David', 'Salomón', 'Saúl', 'Roboam'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿En qué monte recibió Moisés los diez mandamientos?', options: ['Monte Sinaí', 'Monte Carmelo', 'Monte Tabor', 'Monte Nebo'], correctAnswerIndex: 0, difficulty: 2),
  const Question(question: '¿Quién fue vendido por sus hermanos como esclavo a Egipto?', options: ['Benjamín', 'José', 'Judá', 'Rubén'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Cómo se llamaba el hombre más fuerte de la Biblia?', options: ['Goliat', 'Gedeón', 'Sansón', 'Saúl'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Qué reina arriesgó su vida para salvar al pueblo judío?', options: ['Vasti', 'Ester', 'Rut', 'Jezabel'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿En cuántos evangelios se divide el Nuevo Testamento?', options: ['3', '4', '5', '12'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Qué apóstol negó a Jesús tres veces antes de que cantara el gallo?', options: ['Juan', 'Santiago', 'Pedro', 'Andrés'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Quién escribió la mayoría de las epístolas del Nuevo Testamento?', options: ['Pedro', 'Pablo', 'Juan', 'Santiago'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Qué comida envió Dios del cielo al pueblo de Israel en el desierto?', options: ['Trigo', 'Cereales', 'Maná', 'Higos'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Quién sucedió a Moisés como líder de Israel para entrar a Canaán?', options: ['Caleb', 'Aarón', 'Josué', 'Gedeón'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Qué ciudad se cayó tras dar el pueblo siete vueltas y tocar las trompetas?', options: ['Jericó', 'Babilonia', 'Sodoma', 'Nínive'], correctAnswerIndex: 0, difficulty: 2),
  const Question(question: '¿Quién fue la suegra de Rut?', options: ['Sara', 'Ana', 'Noemí', 'Isabel'], correctAnswerIndex: 2, difficulty: 2),
  const Question(question: '¿Cómo se llamaba el hombre rico de baja estatura que subió a un árbol para ver a Jesús?', options: ['Nicodemo', 'Zaqueo', 'Bartimeo', 'Cornelio'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Qué profeta anunció el nacimiento del Mesías de una virgen?', options: ['Jeremías', 'Isaías', 'Ezequiel', 'Daniel'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Quién fue el primer mártir cristiano apedreado por su fe?', options: ['Esteban', 'Felipe', 'Santiago', 'Pablo'], correctAnswerIndex: 0, difficulty: 2),
  const Question(question: '¿Con qué alimento multiplicó Jesús para alimentar a más de 5,000 personas?', options: ['5 panes y 2 peces', '7 panes y 3 peces', '10 panes y 5 peces', '4 panes y 2 peces'], correctAnswerIndex: 0, difficulty: 2),
  const Question(question: '¿Cómo se llamaban las dos ciudades destruidas por fuego y azufre?', options: ['Sodoma y Gomorra', 'Tiro y Sidón', 'Jericó y Hai', 'Nínive y Babilonia'], correctAnswerIndex: 0, difficulty: 2),
  const Question(question: '¿Qué profeta desafió a los 450 profetas de Baal en el Monte Carmelo?', options: ['Eliseo', 'Elías', 'Samuel', 'Natán'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿Cuántas tribus componían la nación de Israel?', options: ['10', '12', '14', '7'], correctAnswerIndex: 1, difficulty: 2),
  const Question(question: '¿A qué ciudad huía Jonás cuando intentó escapar de Dios?', options: ['Nínive', 'Tarsis', 'Damasco', 'Jope'], correctAnswerIndex: 1, difficulty: 2),

  // ============================================
  // NIVEL 3: DIFÍCIL (Dificultad 3 - Preguntas 11 a 15)
  // ============================================
  const Question(question: '¿Cuántos años vivió Matusalén?', options: ['900 años', '930 años', '950 años', '969 años'], correctAnswerIndex: 3, difficulty: 3),
  const Question(question: '¿Quién vio la escritura en la pared durante un banquete?', options: ['Nabucodonosor', 'Belsasar', 'Darío', 'Ciro'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué apóstol dudó de la resurrección de Jesús hasta ver sus heridas?', options: ['Pedro', 'Juan', 'Tomás', 'Mateo'], correctAnswerIndex: 2, difficulty: 3),
  const Question(question: '¿Quién fue el padre de Juan el Bautista?', options: ['Zacarías', 'José', 'Simeón', 'Anás'], correctAnswerIndex: 0, difficulty: 3),
  const Question(question: '¿Quién escribió el libro de Apocalipsis?', options: ['Pedro', 'Pablo', 'Juan', 'Lucas'], correctAnswerIndex: 2, difficulty: 3),
  const Question(question: '¿En qué isla estaba exiliado Juan cuando escribió Apocalipsis?', options: ['Chipre', 'Creta', 'Patmos', 'Malta'], correctAnswerIndex: 2, difficulty: 3),
  const Question(question: '¿Quién fue el sabio rey conocido por proponer cortar un bebé a la mitad?', options: ['David', 'Salomón', 'Ezequías', 'Josías'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Cómo se llamaba la mujer que traicionó a Sansón cortándole el cabello?', options: ['Dalila', 'Jezabel', 'Salomé', 'Atalía'], correctAnswerIndex: 0, difficulty: 3),
  const Question(question: '¿Quién fue llevado al cielo en un carro de fuego?', options: ['Enoc', 'Elías', 'Moisés', 'Eliseo'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué juez gobernó sobre Israel bajo una palmera?', options: ['Débora', 'Gedeón', 'Jefté', 'Sansón'], correctAnswerIndex: 0, difficulty: 3),
  const Question(question: '¿Cómo se llamaba la esposa de Abraham y madre de Isaac?', options: ['Agar', 'Sara', 'Rebeca', 'Lea'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué rey de Babilonia destruyó el Primer Templo de Jerusalén?', options: ['Senaquerib', 'Nabucodonosor II', 'Ciro el Grande', 'Jerjes'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Cómo se llamaba el médico amado que escribió un evangelio y Hechos?', options: ['Marcos', 'Lucas', 'Mateo', 'Tito'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué rey judío mandó a buscar a Mefiboset, el hijo lisiado de Jonatán?', options: ['Saúl', 'David', 'Salomón', 'Asá'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿A qué monte llevó Moisés al pueblo para ver la Tierra Prometida antes de morir?', options: ['Monte Nebo', 'Monte Sinaí', 'Monte Ararat', 'Monte de los Olivos'], correctAnswerIndex: 0, difficulty: 3),
  const Question(question: '¿En qué idioma se escribió originalmente la mayor parte del Antiguo Testamento?', options: ['Griego', 'Hebreo', 'Arameo', 'Latín'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Quién fue el Sumo Sacerdote que juzgó a Jesús durante su juicio nocturno?', options: ['Anás', 'Caifás', 'Gamaliel', 'Nicodemo'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué oficial romano creyó en Dios y fue bautizado por Pedro en Cesarea?', options: ['Cornelio', 'Julio', 'Sergio Paulo', 'Claudio'], correctAnswerIndex: 0, difficulty: 3),
  const Question(question: '¿Quién era el joven discípulo y acompañante a quien Pablo escribió dos cartas?', options: ['Tito', 'Timoteo', 'Silas', 'Bernabé'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué plaga fue la última en caer sobre Egipto antes del Éxodo?', options: ['Granizo', 'Langostas', 'Muerte de los primogénitos', 'Tinieblas'], correctAnswerIndex: 2, difficulty: 3),
  const Question(question: '¿Qué hombre de la Biblia vivió exactamente 930 años?', options: ['Adán', 'Noé', 'Matusalén', 'Seth'], correctAnswerIndex: 0, difficulty: 3),
  const Question(question: '¿Cómo se llamaba el profeta que reprendió al rey David por su pecado con Betsabé?', options: ['Gad', 'Natán', 'Samuel', 'Ahías'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿En qué lugar Jesús oró sudando como grandes gotas de sangre?', options: ['Gólgota', 'Getsemaní', 'Betania', 'Nazaret'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Quién fue la primera persona en ver a Jesús resucitado?', options: ['Pedro', 'María Magdalena', 'Juan', 'Su madre María'], correctAnswerIndex: 1, difficulty: 3),
  const Question(question: '¿Qué libro de la Biblia contiene la frase "Todo tiene su tiempo"?', options: ['Proverbios', 'Eclesiastés', 'Cantares', 'Job'], correctAnswerIndex: 1, difficulty: 3),

  // ============================================
  // NIVEL 4: EXPERTO (Dificultad 4 - Preguntas 16 a 20)
  // ============================================
  const Question(question: '¿Cómo se llamaba el monte donde Abraham fue a sacrificar a Isaac?', options: ['Monte Sinaí', 'Monte Carmelo', 'Monte Moriah', 'Monte de los Olivos'], correctAnswerIndex: 2, difficulty: 4),
  const Question(question: '¿En qué idioma se escribió originalmente la mayor parte del Nuevo Testamento?', options: ['Hebreo', 'Arameo', 'Griego Koiné', 'Latín'], correctAnswerIndex: 2, difficulty: 4),
  const Question(question: '¿Qué juez de Israel usó vellones de lana para pedir una señal a Dios?', options: ['Sansón', 'Gedeón', 'Jefté', 'Barac'], correctAnswerIndex: 1, difficulty: 4),
  const Question(question: '¿Cuál era el verdadero nombre de Pablo de Tarso antes de su conversión?', options: ['Saulo', 'Silas', 'Simón', 'Samuel'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Quién fue el rey de Salem y sacerdote del Dios Altísimo que bendijo a Abram?', options: ['Melquisedec', 'Jetro', 'Balaam', 'Abimelec'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Qué rey judío vio su vida extendida 15 años tras orar fervientemente?', options: ['Ezequías', 'Josías', 'Manasés', 'Uzías'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cómo se llamaba la sierva que olvidó abrir la puerta a Pedro por la alegría cuando salió de la cárcel?', options: ['Rode', 'Tabita', 'Lidia', 'Priscila'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Quién fue el hombre que cayó de una ventana en Troas mientras Pablo predicaba un largo discurso?', options: ['Eutico', 'Filemón', 'Epafrodito', 'Onésimo'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cómo se llamaba el suegro de Moisés, sacerdote de Madián?', options: ['Jetro', 'Labán', 'Balaam', 'Melquisedec'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿En qué lugar de la crucifixión Jesús fue colocado, cuyo nombre significa "Lugar de la Calavera"?', options: ['Gólgota', 'Getsemaní', 'Cenáculo', 'Acéldama'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cuál era el nombre de la madre de Samuel que oró fervientemente en el tabernáculo?', options: ['Penina', 'Ana', 'Séfora', 'Miriam'], correctAnswerIndex: 1, difficulty: 4),
  const Question(question: '¿Qué rey mandó a quemar el rollo de las profecías escritas por Jeremías con un cortaplumas?', options: ['Joacim', 'Sedequías', 'Ezequías', 'Josías'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cómo se llamaba la mujer vendedora de púrpura que se convirtió al cristianismo en Filipos?', options: ['Lidia', 'Priscila', 'Febe', 'Evodia'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cuál fue el nombre del siervo del Sumo Sacerdote a quien Pedro le cortó la oreja?', options: ['Malco', 'Barabás', 'Cornelio', 'Ananías'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Quién fue el padre del rey Saúl?', options: ['Cis', 'Abner', 'Ner', 'Isboset'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Qué profeta menor se casó con una mujer infiel llamada Gomer por mandato divino?', options: ['Oseas', 'Amós', 'Miqueas', 'Hageo'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cómo se llamaba el lugar donde Jacob luchó con un ángel y recibió el nombre de Israel?', options: ['Peniel', 'Betel', 'Mahanaim', 'Siquem'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Qué rey reinó en el Reino del Norte (Israel) tras la división de la nación?', options: ['Jeroboam', 'Roboam', 'Ezequías', 'Josafat'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Qué libro de la Biblia está escrito completamente como un poema lírico de amor?', options: ['Cantares', 'Eclesiastés', 'Proverbios', 'Lamentaciones'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Quién ayudó a cargar la cruz de Jesús en el camino hacia el Calvario?', options: ['Simón de Cirene', 'José de Arimatea', 'Nicodemo', 'Cleofás'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Qué rey de Asiria sitió a Jerusalén en tiempos del rey Ezequías?', options: ['Senaquerib', 'Sargón II', 'Tiglart-pileser', 'Esarjadón'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cómo se llamaba la profetisa que reconoció al niño Jesús cuando fue presentado en el Templo?', options: ['Ana', 'Isabel', 'Miriam', 'Huldah'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿En qué lugar fue ungido David como rey en secreto por el profeta Samuel?', options: ['Belén', 'Hebrón', 'Jerusalén', 'Gabaón'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cómo se llamaba el esclavo por el cual Pablo escribió una carta a su amo Filemón?', options: ['Onésimo', 'Tíquico', 'Epafras', 'Arquipo'], correctAnswerIndex: 0, difficulty: 4),
  const Question(question: '¿Cuál es el único libro del Nuevo Testamento clasificado puramente como libro profético?', options: ['Apocalipsis', 'Hebreos', 'Hechos', 'Judas'], correctAnswerIndex: 0, difficulty: 4),
];

// ============================================
// APP PRINCIPAL
// ============================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trivia Bíblica',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF020212),
      ),
      home: const WelcomeScreen(),
    );
  }
}

class MillionaireBoxClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double cut = 15.0;
    Path path = Path();
    path.moveTo(cut, 0);
    path.lineTo(size.width - cut, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width - cut, size.height);
    path.lineTo(cut, size.height);
    path.lineTo(0, size.height / 2);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

// ============================================
// BANNER DE ANUNCIOS
// ============================================
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isAdLoaded = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    _bannerAd = BannerAd(
      adUnitId: "ca-app-pub-3940256099942544/6300978111",
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          if (mounted) {
            setState(() {
              _isAdLoaded = true;
            });
          }
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          if (mounted) {
            setState(() {
              _isAdLoaded = false;
            });
          }
        },
      ),
    );
    _bannerAd?.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isAdLoaded || _bannerAd == null) {
      return const SizedBox(height: 50);
    }
    return SizedBox(
      height: 50,
      child: AdWidget(ad: _bannerAd!),
    );
  }
}

// ============================================
// PANTALLA DE BIENVENIDA
// ============================================
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  late AudioPlayer _bgPlayer;

  @override
  void initState() {
    super.initState();
    _bgPlayer = AudioPlayer();
    _playWelcomeMusic();
  }

  void _playWelcomeMusic() async {
    try {
      await _bgPlayer.setReleaseMode(ReleaseMode.loop);
      await _bgPlayer.play(AssetSource('sounds/bg_music.mp3'));
    } catch (e) {
      debugPrint("Error reproduciendo música: $e");
    }
  }

  @override
  void dispose() {
    _bgPlayer.stop();
    _bgPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.8,
            colors: [Color(0xFF101B4B), Color(0xFF020212)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.amber, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withOpacity(0.3),
                        blurRadius: 30,
                        spreadRadius: 5,
                      )
                    ],
                    gradient: const RadialGradient(
                      colors: [Color(0xFF1E2A78), Color(0xFF080D2A)],
                    ),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    size: 85,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'DESAFÍO BÍBLICO',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    letterSpacing: 4,
                  ),
                ),
                const Text(
                  '20 PREGUNTAS',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                    letterSpacing: 3,
                  ),
                ),
                const Text(
                  'Demuestra tus conocimientos',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.lightBlueAccent,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    _bgPlayer.stop();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const QuizGameScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  child: const Text('JUGAR'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================
// PANTALLA PRINCIPAL DE JUEGO
// ============================================
enum AnswerState { normal, selected, correct, wrong }

class QuizGameScreen extends StatefulWidget {
  const QuizGameScreen({super.key});

  @override
  State<QuizGameScreen> createState() => _QuizGameScreenState();
}

class _QuizGameScreenState extends State<QuizGameScreen> with TickerProviderStateMixin {
  int currentQuestionIndex = 0;
  int? selectedOptionIndex;
  AnswerState answerState = AnswerState.normal;
  bool isLockingAnswer = false;

  List<Question> gameQuestions = [];

  bool isFiftyFiftyUsed = false;
  bool isAudienceUsed = false;
  List<int> hiddenOptions = [];

  late AnimationController _blinkController;
  late AudioPlayer _suspensePlayer;
  late AudioPlayer _sfxPlayer;

  @override
  void initState() {
    super.initState();
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );

    _suspensePlayer = AudioPlayer();
    _sfxPlayer = AudioPlayer();

    _generateRandomQuizList();
    _playSuspenseBackground();
  }

  void _generateRandomQuizList() {
    Random random = Random();
    List<Question> selected = [];

    for (int i = 0; i < 20; i++) {
      int difficulty;
      if (i < 5) {
        difficulty = 1;
      } else if (i < 10) {
        difficulty = 2;
      } else if (i < 15) {
        difficulty = 3;
      } else {
        difficulty = 4;
      }

      List<Question> available = masterQuestionBank
          .where((q) => q.difficulty == difficulty && !selected.contains(q))
          .toList();

      if (available.isNotEmpty) {
        selected.add(available[random.nextInt(available.length)]);
      } else {
        selected.add(masterQuestionBank[random.nextInt(masterQuestionBank.length)]);
      }
    }

    setState(() {
      gameQuestions = selected;
    });
  }

  void _playSuspenseBackground() async {
    try {
      await _suspensePlayer.stop();
      await _suspensePlayer.setReleaseMode(ReleaseMode.loop);
      await _suspensePlayer.setVolume(1.0);
      await _suspensePlayer.play(AssetSource('sounds/suspense.mp3'));
    } catch (e) {
      debugPrint("Error reproduciendo suspense: $e");
    }
  }

  void _playSFX(String filename) async {
    try {
      await _sfxPlayer.stop();
      await _sfxPlayer.setVolume(1.0);
      await _sfxPlayer.play(AssetSource('sounds/$filename'));
    } catch (e) {
      debugPrint("Error en efecto de sonido: $e");
    }
  }

  @override
  void dispose() {
    _blinkController.dispose();
    _suspensePlayer.stop();
    _suspensePlayer.dispose();
    _sfxPlayer.stop();
    _sfxPlayer.dispose();
    super.dispose();
  }

  void _useFiftyFifty() {
    if (isFiftyFiftyUsed || isLockingAnswer) return;

    Question currentQ = gameQuestions[currentQuestionIndex];
    List<int> incorrectIndexes = [];

    for (int i = 0; i < currentQ.options.length; i++) {
      if (i != currentQ.correctAnswerIndex) {
        incorrectIndexes.add(i);
      }
    }

    incorrectIndexes.shuffle();

    setState(() {
      hiddenOptions = [incorrectIndexes[0], incorrectIndexes[1]];
      isFiftyFiftyUsed = true;
    });
  }

  void _useAudience() {
    if (isAudienceUsed || isLockingAnswer) return;

    Question currentQ = gameQuestions[currentQuestionIndex];
    Random rand = Random();

    List<int> percentages = [0, 0, 0, 0];
    int correctPercent = rand.nextInt(26) + 55;
    int remaining = 100 - correctPercent;

    percentages[currentQ.correctAnswerIndex] = correctPercent;

    List<int> otherIndexes = [];
    for (int i = 0; i < 4; i++) {
      if (i != currentQ.correctAnswerIndex && !hiddenOptions.contains(i)) {
        otherIndexes.add(i);
      }
    }

    for (int i = 0; i < otherIndexes.length - 1; i++) {
      int p = rand.nextInt(remaining + 1);
      percentages[otherIndexes[i]] = p;
      remaining -= p;
    }
    if (otherIndexes.isNotEmpty) {
      percentages[otherIndexes.last] = remaining;
    }

    setState(() {
      isAudienceUsed = true;
    });

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF080D2A),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Colors.amber, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        title: const Text(
          'VOTACIÓN DEL PÚBLICO',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(4, (index) {
            String prefix = ['A', 'B', 'C', 'D'][index];
            bool isHidden = hiddenOptions.contains(index);

            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6.0),
              child: Row(
                children: [
                  Text('$prefix: ', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: isHidden ? 0 : percentages[index] / 100,
                      backgroundColor: Colors.white10,
                      color: Colors.amber,
                      minHeight: 12,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    isHidden ? '0%' : '${percentages[index]}%',
                    style: const TextStyle(color: Colors.white),
                  ),
                ],
              ),
            );
          }),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ENTENDIDO', style: TextStyle(color: Colors.amber)),
          ),
        ],
      ),
    );
  }

  void _confirmExitGame() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF080D2A),
        title: const Text('¿Salir de la partida?', style: TextStyle(color: Colors.amber)),
        content: const Text(
          'Si sales ahora perderás tu progreso actual en el desafío.',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CANCELAR', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WelcomeScreen()),
              );
            },
            child: const Text('SALIR', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  void _onOptionTap(int index) {
    if (isLockingAnswer || hiddenOptions.contains(index)) return;

    if (_suspensePlayer.state != PlayerState.playing) {
      _playSuspenseBackground();
    }

    setState(() {
      selectedOptionIndex = index;
      answerState = AnswerState.selected;
      isLockingAnswer = true;
    });

    _blinkController.repeat(reverse: true);

    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        _blinkController.stop();
        _checkAnswer();
      }
    });
  }

  void _checkAnswer() {
    Question currentQ = gameQuestions[currentQuestionIndex];
    bool isCorrect = (selectedOptionIndex == currentQ.correctAnswerIndex);

    setState(() {
      answerState = isCorrect ? AnswerState.correct : AnswerState.wrong;
    });

    _suspensePlayer.pause();

    if (isCorrect) {
      _playSFX('correct.mp3');
    } else {
      _playSFX('wrong.mp3');
    }

    _blinkController.repeat(reverse: true);

    Timer(const Duration(milliseconds: 2000), () {
      if (mounted) {
        _blinkController.stop();
        if (isCorrect) {
          if (currentQuestionIndex < gameQuestions.length - 1) {
            _showProgressTreeScreen();
          } else {
            _showGameOverDialog(win: true);
          }
        } else {
          _showGameOverDialog(win: false);
        }
      }
    });
  }

  void _showProgressTreeScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProgressTreeScreen(
          currentLevel: currentQuestionIndex,
        ),
      ),
    ).then((_) {
      if (mounted) {
        setState(() {
          currentQuestionIndex++;
          selectedOptionIndex = null;
          answerState = AnswerState.normal;
          isLockingAnswer = false;
          hiddenOptions.clear();
        });
        _playSuspenseBackground();
      }
    });
  }

  void _showGameOverDialog({required bool win}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF080D2A),
        shape: RoundedRectangleBorder(
          side: const BorderSide(color: Colors.amber, width: 2),
          borderRadius: BorderRadius.circular(15),
        ),
        title: Text(
          win ? '¡LOGRO COMPLETADO!' : 'FIN DE LA PARTIDA',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: win ? Colors.amber : Colors.redAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              win ? Icons.emoji_events : Icons.sentiment_very_dissatisfied,
              size: 60,
              color: win ? Colors.amber : Colors.redAccent,
            ),
            const SizedBox(height: 15),
            Text(
              win
                  ? '¡Felicidades! Lograste completar las 20 preguntas con ${scoreTree.last}.'
                  : 'Puntaje obtenido: ${_getSafeScore()}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WelcomeScreen()),
              );
            },
            child: const Text('VOLVER AL INICIO', style: TextStyle(color: Colors.amber)),
          ),
        ],
      ),
    );
  }

  String _getSafeScore() {
    if (currentQuestionIndex >= 9) return scoreTree[9];
    if (currentQuestionIndex >= 4) return scoreTree[4];
    return "0 Pts";
  }

  @override
  Widget build(BuildContext context) {
    if (gameQuestions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Colors.amber)),
      );
    }

    Question q = gameQuestions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF020212),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.exit_to_app, color: Colors.redAccent),
          tooltip: 'Salir de la partida',
          onPressed: _confirmExitGame,
        ),
        title: Text(
          'PREGUNTA ${currentQuestionIndex + 1}/20 • ${scoreTree[currentQuestionIndex]}',
          style: const TextStyle(color: Colors.amber, fontSize: 15, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.format_list_numbered, color: Colors.amber),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProgressTreeScreen(
                    currentLevel: currentQuestionIndex - 1,
                    interactiveMode: false,
                  ),
                ),
              );
            },
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.9,
            colors: [Color(0xFF101B4B), Color(0xFF020212)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLifelineButton(
                    label: '50:50',
                    isUsed: isFiftyFiftyUsed,
                    onTap: _useFiftyFifty,
                  ),
                  const SizedBox(width: 20),
                  _buildLifelineButton(
                    icon: Icons.groups_rounded,
                    isUsed: isAudienceUsed,
                    onTap: _useAudience,
                  ),
                ],
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipPath(
                  clipper: MillionaireBoxClipper(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                    width: double.infinity,
                    color: const Color(0xFF000836),
                    foregroundDecoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF4A68FF), width: 2),
                    ),
                    child: Text(
                      q.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: Column(
                  children: List.generate(4, (index) {
                    return _buildOptionButton(index, q);
                  }),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      bottomSheet: const BannerAdWidget(),
    );
  }

  Widget _buildLifelineButton({
    String? label,
    IconData? icon,
    required bool isUsed,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: isUsed ? null : onTap,
      child: Container(
        width: 60,
        height: 40,
        decoration: BoxDecoration(
          color: isUsed ? Colors.grey.shade900 : const Color(0xFF000836),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUsed ? Colors.grey.shade700 : Colors.amber,
            width: 2,
          ),
        ),
        child: Center(
          child: isUsed
              ? const Icon(Icons.close, color: Colors.red, size: 24)
              : label != null
                  ? Text(
                      label,
                      style: const TextStyle(
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    )
                  : Icon(icon, color: Colors.amber, size: 22),
        ),
      ),
    );
  }

  Widget _buildOptionButton(int index, Question q) {
    if (hiddenOptions.contains(index)) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Container(height: 50),
      );
    }

    String prefix = ['A:', 'B:', 'C:', 'D:'][index];
    bool isSelected = (selectedOptionIndex == index);
    bool isCorrectAnswer = (index == q.correctAnswerIndex);

    return AnimatedBuilder(
      animation: _blinkController,
      builder: (context, child) {
        Color fillColor = const Color(0xFF000836);
        Color borderAccentColor = const Color(0xFF4A68FF);
        Color textColor = Colors.white;

        if (answerState == AnswerState.selected && isSelected) {
          fillColor = _blinkController.value > 0.5 ? Colors.orange : const Color(0xFF8B5A00);
          borderAccentColor = Colors.orangeAccent;
        } else if (answerState == AnswerState.correct && isCorrectAnswer) {
          fillColor = _blinkController.value > 0.5 ? Colors.green : const Color(0xFF004D1A);
          borderAccentColor = Colors.greenAccent;
        } else if (answerState == AnswerState.wrong) {
          if (isSelected) {
            fillColor = Colors.red.shade900;
            borderAccentColor = Colors.red;
          } else if (isCorrectAnswer) {
            fillColor = _blinkController.value > 0.5 ? Colors.green : const Color(0xFF004D1A);
            borderAccentColor = Colors.greenAccent;
          }
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6.0),
          child: GestureDetector(
            onTap: () => _onOptionTap(index),
            child: ClipPath(
              clipper: MillionaireBoxClipper(),
              child: Container(
                height: 50,
                width: double.infinity,
                color: fillColor,
                foregroundDecoration: BoxDecoration(
                  border: Border.all(color: borderAccentColor, width: 1.5),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26.0),
                  child: Row(
                    children: [
                      Text(
                        prefix,
                        style: const TextStyle(
                          color: Colors.amber,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          q.options[index],
                          style: TextStyle(
                            color: textColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ============================================
// PANTALLA DE ÁRBOL DE PROGRESO DE PUNTOS
// ============================================
class ProgressTreeScreen extends StatelessWidget {
  final int currentLevel;
  final bool interactiveMode;

  const ProgressTreeScreen({
    super.key,
    required this.currentLevel,
    this.interactiveMode = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.9,
            colors: [Color(0xFF101B4B), Color(0xFF020212)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'ESCALA DE PUNTOS',
                style: TextStyle(
                  color: Colors.amber,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  reverse: true,
                  itemCount: scoreTree.length,
                  itemBuilder: (context, index) {
                    bool isCurrent = (index == currentLevel + 1);
                    bool isPassed = (index <= currentLevel);
                    bool isMilestone = (index == 4 || index == 9 || index == 19);

                    Color textColor = Colors.orange;
                    if (isMilestone) textColor = Colors.white;
                    if (isPassed) textColor = Colors.grey;
                    if (isCurrent) textColor = Colors.black;

                    Color backgroundColor = Colors.transparent;
                    if (isCurrent) backgroundColor = Colors.amber;

                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 2),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: isCurrent ? Colors.black : Colors.amber,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            scoreTree[index],
                            style: TextStyle(
                              color: textColor,
                              fontWeight: isMilestone || isCurrent
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              if (interactiveMode)
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                    ),
                    child: const Text(
                      'CONTINUAR',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              else
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                  onPressed: () => Navigator.pop(context),
                ),
            ],
          ),
        ),
      ),
    );
  }
}