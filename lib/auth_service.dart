import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService { 
  // بدل ماتكتب FirebaseAuth.instance.signInWithEmailAndPassword(...)
  final FirebaseAuth _auth = FirebaseAuth.instance; // يجيب نظام جاهز اللي التحقق من القاعدة الجاهز ويخزنه في متغير (auth_auth.signInWithEmailAndPasswor(طول تكتب))

  // LOGIN
  Future<UserCredential> login({ required String email, required String password,}) async {
    return await _auth.signInWithEmailAndPassword( //  تحقق المستخدم موجود
      email: email,
      password: password,
    );
  }
  // SIGNUP انشاء حساب
  Future<UserCredential> signUp({ required String name,required String email, required String password,}) async {

    UserCredential userCredential =
        await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    // SAVE USER NAME
    await userCredential.user!.updateDisplayName(name);

    return userCredential;
  }
  // GOOGLE SIGN IN
  Future<UserCredential?> googleSignIn() async { 
    final GoogleSignInAccount? googleUser =  // يفتح نافذة تسجيل دخول بجوجل
        await GoogleSignIn().signIn();    

    if (googleUser == null) return null; // لو المستخدم ضغط الغاء

    final GoogleSignInAuthentication googleAuth = // يجيب بيانات التحقق من جوجل
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential( // يحول بيانات قوقل لي كريدنتيال يفهمه الفايربيس
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await _auth.signInWithCredential(credential);
  }
}