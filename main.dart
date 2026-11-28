
import 'package:flutter/material.dart';
void main() => runApp(const TamtamApp());

const letters = [
 ['أ','أرنب','🐰'],['ب','بطة','🦆'],['ت','تفاحة','🍎'],['ث','ثعلب','🦊'],
 ['ج','جمل','🐪'],['ح','حصان','🐴'],['خ','خروف','🐑'],['د','دب','🐻'],
 ['ذ','ذرة','🌽'],['ر','رمان','🍎'],['ز','زهرة','🌸'],['س','سمكة','🐟'],
 ['ش','شمس','☀️'],['ص','صقر','🦅'],['ض','ضفدع','🐸'],['ط','طائرة','✈️'],
 ['ظ','ظرف','✉️'],['ع','عنب','🍇'],['غ','غيمة','☁️'],['ف','فراشة','🦋'],
 ['ق','قطة','🐱'],['ك','كتاب','📘'],['ل','ليمون','🍋'],['م','موز','🍌'],
 ['ن','نجمة','⭐'],['هـ','هلال','🌙'],['و','وردة','🌹'],['ي','يد','✋'],
];

class TamtamApp extends StatelessWidget {
 const TamtamApp({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(
  debugShowCheckedModeBanner:false,title:'عالم طمطم وفهد',
  theme:ThemeData(useMaterial3:true,colorScheme:ColorScheme.fromSeed(seedColor:Colors.pink),scaffoldBackgroundColor:const Color(0xfffff8e9)),
  home:const MainScreen());
}

class MainScreen extends StatefulWidget {
 const MainScreen({super.key});
 @override State<MainScreen> createState()=>_MainScreenState();
}
class _MainScreenState extends State<MainScreen>{
 int page=0,stars=0;
 @override Widget build(BuildContext context){
  final pages=[home(),LettersScreen(onEarn: () => setState(() => stars++)),const ColoringScreen(),const NumbersScreen(),const QuranScreen()];
  return Directionality(textDirection:TextDirection.rtl,child:Scaffold(
   appBar:AppBar(centerTitle:true,title:const Text('🍅 عالم طمطم وفهد 🐆',style:TextStyle(fontWeight:FontWeight.w900)),actions:[Padding(padding:const EdgeInsets.all(12),child:Text('⭐ $stars'))]),
   body:pages[page],
   bottomNavigationBar:NavigationBar(selectedIndex:page,onDestinationSelected:(v)=>setState(()=>page=v),destinations:const[
    NavigationDestination(icon:Icon(Icons.home),label:'الرئيسية'),
    NavigationDestination(icon:Icon(Icons.abc),label:'الحروف'),
    NavigationDestination(icon:Icon(Icons.palette),label:'التلوين'),
    NavigationDestination(icon:Icon(Icons.calculate),label:'الأرقام'),
    NavigationDestination(icon:Icon(Icons.menu_book),label:'القرآن'),
   ])));
 }
 Widget home()=>ListView(padding:const EdgeInsets.all(18),children:[
  Container(padding:const EdgeInsets.all(24),decoration:BoxDecoration(borderRadius:BorderRadius.circular(25),gradient:const LinearGradient(colors:[Color(0xffffc5e3),Color(0xffffe7a6)])),child:const Column(children:[Text('👧🏻 🎀       👦🏻',style:TextStyle(fontSize:58)),Text('أهلاً يا بطل!',style:TextStyle(fontSize:28,fontWeight:FontWeight.bold,color:Colors.deepPurple)),Text('يلا نتعلم ونلعب مع طمطم وفهد ❤️') ])),
  const SizedBox(height:20),const Text('اختار مغامرتك',style:TextStyle(fontSize:23,fontWeight:FontWeight.bold)),
  GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,childAspectRatio:1.3,children:[
   tile('🔤','الحروف العربية',1,Colors.pink),tile('🎨','التلوين والرسم',2,Colors.blue),tile('🔢','الأرقام والحساب',3,Colors.green),tile('📖','القرآن الكريم',4,Colors.deepPurple)
  ]),
  Card(color:const Color(0xffe6f7e8),child:Padding(padding:const EdgeInsets.all(16),child:Text('رصيدك: $stars نجمة ⭐',style:const TextStyle(fontWeight:FontWeight.bold,fontSize:18))))
 ]);
 Widget tile(String e,String t,int p,Color c)=>Card(color:c.withOpacity(.13),child:InkWell(onTap:()=>setState(()=>page=p),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Text(e,style:const TextStyle(fontSize:42)),Text(t,style:const TextStyle(fontSize:17,fontWeight:FontWeight.bold))])));
}

class LettersScreen extends StatefulWidget{final VoidCallback onEarn; const LettersScreen({super.key, required this.onEarn});@override State<LettersScreen> createState()=>_LettersScreenState();}
class _LettersScreenState extends State<LettersScreen>{
 int i=0;bool got=false;
 @override Widget build(BuildContext context){final l=letters[i];return ListView(padding:const EdgeInsets.all(18),children:[
  const Text('مغامرة الحروف العربية 🔤',textAlign:TextAlign.center,style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
  Card(child:Padding(padding:const EdgeInsets.all(22),child:Column(children:[
   Text(l[0],style:const TextStyle(fontSize:100,color:Colors.red,fontWeight:FontWeight.bold)),
   Text('${l[2]}  ${l[1]}',style:const TextStyle(fontSize:30,color:Colors.blue,fontWeight:FontWeight.bold)),
   const Text('بص على الحرف وقول اسمه بصوت عالي!'),
   const SizedBox(height:15),
   const Text('اختار الحرف الصحيح:',style:TextStyle(fontSize:18)),
   Wrap(spacing:12,children:[l[0],'م','س'].map((v)=>ChoiceChip(label:Text(v,style:const TextStyle(fontSize:24)),selected:got&&v==l[0],onSelected:(_){if(v==l[0]&&!got){setState(()=>got=true);widget.onEarn();ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('أحسنت! كسبت نجمة ⭐')));}else if(v!=l[0]){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('حاول تاني يا بطل ❤️')));}})).toList()),
   if(got)const Text('برافو عليك! ⭐',style:TextStyle(color:Colors.green,fontSize:22,fontWeight:FontWeight.bold)),
   const SizedBox(height:12),FilledButton(onPressed:()=>setState(() { i=(i+1)%letters.length; got=false; }),child:const Text('الحرف التالي'))
  ])))
 ]);}
}

class ColoringScreen extends StatefulWidget{const ColoringScreen({super.key});@override State<ColoringScreen> createState()=>_ColoringScreenState();}
class _ColoringScreenState extends State<ColoringScreen>{
 Color color=Colors.red;final colors=[Colors.red,Colors.pink,Colors.blue,Colors.green,Colors.orange,Colors.purple,Colors.brown,Colors.black];
 @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.all(20),child:Column(children:[
  const Text('ركن التلوين 🎨',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),
  const Text('اختار لون واضغط على الرسمة لتلوينها'),
  const Spacer(),GestureDetector(onTap:()=>setState(()=>color=colors[(colors.indexOf(color)+1)%colors.length]),child:Container(width:230,height:230,decoration:BoxDecoration(shape:BoxShape.circle,color:color.withOpacity(.25),border:Border.all(color:color,width:12)),child:const Center(child:Text('🍅',style:TextStyle(fontSize:110))))),
  const Spacer(),Wrap(spacing:12,children:colors.map((c)=>GestureDetector(onTap:()=>setState(()=>color=c),child:CircleAvatar(backgroundColor:c))).toList()),
  const SizedBox(height:20),const Text('نموذج أولي؛ سنضيف الرسم الحر وحفظ الرسومات لاحقًا.',textAlign:TextAlign.center)
 ]));
}

class NumbersScreen extends StatefulWidget{const NumbersScreen({super.key});@override State<NumbersScreen> createState()=>_NumbersScreenState();}
class _NumbersScreenState extends State<NumbersScreen>{
 int n=1;final names=['','واحد','اتنين','تلاتة','أربعة','خمسة','ستة','سبعة','تمانية','تسعة','عشرة'];
 @override Widget build(BuildContext context)=>Center(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
  const Text('نتعلم الأرقام 🔢',style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),
  Text('$n',style:const TextStyle(fontSize:110,color:Colors.blue,fontWeight:FontWeight.bold)),
  Text(names[n],style:const TextStyle(fontSize:30)),Text(List.filled(n,'⭐').join(' ')),
  Row(mainAxisAlignment:MainAxisAlignment.center,children:[IconButton.filled(onPressed:()=>setState(()=>n=n==1?10:n-1),icon:const Icon(Icons.remove)),const SizedBox(width:25),IconButton.filled(onPressed:()=>setState(()=>n=n==10?1:n+1),icon:const Icon(Icons.add))])
 ]));
}

class QuranScreen extends StatelessWidget{const QuranScreen({super.key});
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(18),children:[
  const Text('ركن القرآن الكريم 📖',textAlign:TextAlign.center,style:TextStyle(fontSize:25,fontWeight:FontWeight.bold)),
  const Card(child:Padding(padding:EdgeInsets.all(18),child:Column(children:[
   Text('سورة الفاتحة',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold,color:Colors.green)),
   SizedBox(height:12),
   Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',textAlign:TextAlign.center,style:TextStyle(fontSize:23,height:1.8)),
   Text('الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',textAlign:TextAlign.center,style:TextStyle(fontSize:23,height:1.8)),
   Text('الرَّحْمَٰنِ الرَّحِيمِ',textAlign:TextAlign.center,style:TextStyle(fontSize:23,height:1.8)),
   SizedBox(height:12),
   Text('قسم تجريبي. ستضاف التسجيلات الصوتية وباقي المحتوى بعد المراجعة من مصدر موثوق.',textAlign:TextAlign.center)
  ]))),
  const Text('يجب مراجعة النصوص والتسجيلات القرآنية قبل النشر.',textAlign:TextAlign.center,style:TextStyle(color:Colors.deepOrange,fontWeight:FontWeight.bold))
 ]);
}
