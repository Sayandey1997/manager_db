

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:sql_manager/common_all/commonwidget/commonelevatedbutton.dart';
import 'package:sql_manager/common_all/commonwidget/easyloding.dart';
import 'package:sql_manager/common_all/commonwidget/scrollConfigBehvior.dart';
import 'package:sql_manager/common_all/commonwidgetclass/NoDataFound.dart';
import 'package:sql_manager/common_all/custom_textfromfild.dart';
import 'package:sql_manager/common_all/flutter_tost.dart';
import 'package:sql_manager/common_all/helpers/responsive_layout%20copy.dart';
import 'package:sql_manager/modules/dashbord.dart';
import 'package:sql_manager/modules/project_dashboard/diagram_dashboard.dart';
import 'package:sql_manager/providers_all/common_functionality_providers.dart';
import 'package:sql_manager/providers_all/dashbord_change_provider.dart';
import 'package:sql_manager/util/constdata.dart';
import 'package:sql_manager/util/shared_prefernces_storedata.dart';

class LoginScreen extends StatefulHookConsumerWidget{
  const LoginScreen({super.key});
  _LoginScreenState createState() => _LoginScreenState();
}
class _LoginScreenState extends ConsumerState<LoginScreen>{
  FToast fToast=FToast();
  final userPreferenceService=UserPreferences();
  bool showPass=false;
  bool rebemberme=false;
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  TextEditingController userIdController=TextEditingController(/*text: "root"*/);
  TextEditingController passwordController=TextEditingController(/*text: "admin"*//*"hEIst!((&ReDoQ"*/);
  TextEditingController hostController=TextEditingController(/*text: "localhost"*/);
  @override
  void initState() {
    super.initState();
    _populateField();
  }
  void _populateField()async{
    final userDataGet=await userPreferenceService.getUserData();
    if(userDataGet.rememberMe){
    setState(() {
      hostController.text=userDataGet.localhost;
      userIdController.text=userDataGet.username;
      passwordController.text=userDataGet.password;
      rebemberme=userDataGet.rememberMe;
    });}
  }

  @override
  Widget build(BuildContext context) {
    fToast.init(context);
  return SafeArea(
    child: Scaffold(
        body: /*resetApp?RestartApp():*/ ResponsiveLayout(
            mobileBody: mobileBodyLogin(context),
          tabletBody: desktopBodyLogin(context),
          desktopBody:desktopBodyLogin(context) ,
        )

    ),
  );
  }

  Padding desktopBodyLogin(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.all(MediaQuery.of(context).size.width/15),
      child: Container(

        decoration: BoxDecoration(
            color: black12,
          borderRadius: BorderRadius.circular(cBorderRadius)
        ),
        
        padding: EdgeInsets.all(8),
        child: Card(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(cBorderRadius)),
          elevation: 0,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
               child: Container(decoration: BoxDecoration(image: DecorationImage(image: AssetImage('assets/login_pic.png'))),)),
                  Expanded(
                child: Container(
                  margin: EdgeInsets.only(left: 15),
                 height: 700, padding: const EdgeInsets.all(10),
                  child: Center(
                    child: Form(
                      key: _formkey,
                      child:  ScrollConfiguration(
                      behavior:customScrollConfigBeh(context),
                      child: ListView(
                    controller: ScrollController(),
                          physics: AlwaysScrollableScrollPhysics(),
                          children:[
                            Padding(
                              padding: const EdgeInsets.only(left: 8.0,top: 30),
                              child: const Text(
                                'Sign in to continue',
                                style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),
                              ),
                            ),
                            SizedBox(height: 25),
                            customTextFromFild(hinttext:"Hostname / IP Address",controller: hostController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please Fill This Field';
                                }
                                return null;
                              },),
                            customTextFromFild(
                              hinttext:'Username',controller: userIdController,
                              maxLength: 55,
                            validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please Fill This Field';
                                }
                                return null;
                              },),
                            customTextFromFild(
                              obscureText:showPass?false:true,
                              suffixIcon: IconButton(onPressed: (){
                                setState(() { showPass=!showPass; });
                              }, icon: Icon(showPass?Icons.visibility_sharp:Icons.visibility_off_sharp)),
                              hinttext:"Password",controller: passwordController,
                              maxLength: 55,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please Fill This Field';
                                }
                                return null;
                              },),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(2.0,2,0,0),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  InkWell(
                                    onTap: (){
                                      setState(() {
                                        rebemberme=!rebemberme;
                                      });
                                    },
                                    child: Row(
                                      children: [
                                      Checkbox(value: rebemberme, onChanged: (value){
                                        setState(() {
                                          rebemberme=!rebemberme;
                                        });
                                      },
                                       shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(2)),
                                      ),
                                      Text("Remember Me")
                                    ],),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                                height: 60,
                                width: MediaQuery.of(context).size.width/1,
                                padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                                child: CommonElevatedButton(
                                  backgroundColor: black,
                                  foregroundColor: white,

                                  child: const Text('Login',style: TextStyle(fontSize: 18,letterSpacing: 1.5),),
                                  onPressed: _login
                                 )
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
   mobileBodyLogin(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      height: MediaQuery.of(context).size.height,
      alignment: Alignment.center,
      child: Form(
        key: _formkey,
        child:  ScrollConfiguration(
            behavior:customScrollConfigBeh(context),
            child: ListView(
            controller: ScrollController(),
            physics: AlwaysScrollableScrollPhysics(),
            children:[
             SizedBox(height: 40),
              Image.asset('assets/login_pic.png',height: 150,fit: BoxFit.fitHeight),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0,top: 30),
                  child: const Text(
                    'Sign in to continue',
                    style: TextStyle(fontSize: 20,fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              SizedBox(height: 25),
              customTextFromFild(hinttext:"Hostname / IP Address",controller: hostController,
                maxLength: 55,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Fill This Field';
                  }
                  return null;
                },),
              customTextFromFild(
                hinttext:'Username',controller: userIdController,
                maxLength: 55,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Fill This Field';
                  }
                  return null;
                },),
              customTextFromFild(
                obscureText:showPass?false:true,
                suffixIcon: IconButton(onPressed: (){
                  setState(() { showPass=!showPass; });
                }, icon: Icon(showPass?Icons.visibility_sharp:Icons.visibility_off_sharp)),
                hinttext:"Password",controller: passwordController,
                maxLength: 55,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please Fill This Field';
                  }
                  return null;
                },),
              Padding(
                padding: const EdgeInsets.fromLTRB(2.0,2,0,0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: (){
                        setState(() {
                          rebemberme=!rebemberme;
                        });
                      },
                      child: Row(
                        children: [
                          Checkbox(value: rebemberme, onChanged: (value){
                            setState(() {
                              rebemberme=!rebemberme;
                            });
                          },
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(2)),
                          ),
                          Text("Remember Me")
                        ],),
                    ),
                  ],
                ),
              ),
              Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width/1,
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                  child: CommonElevatedButton(
                    backgroundColor: black,foregroundColor: white,

                      child: const Text('Login',style: TextStyle(fontSize: 18,letterSpacing: 1.5),),
                      onPressed: _login
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _login()async{
    if(_formkey.currentState!.validate()){
      showLoadingDialog(context);
          var hostname = hostController.text.trim();
          var username = userIdController.text.trim();
          var password = passwordController.text;
          var loginRsp = await ref.read(serviceProvider).Login(hostname, username, password);
          bool isloginsucess=loginRsp['status']=="error"?false:true;
          showCustomToast(fToast, isloginsucess, "${loginRsp['msg']}");
          if(loginRsp['status']=="success"){
             resetApp = false;
            hideLoding(context);
              final newUserdata = UserDetails(
                  localhost: hostname,
                  username: username,
                  password: password,
                  rememberMe: rebemberme);

              userPreferenceService.saveUserDetails(newUserdata);
              userPreferenceService.saveIsLogin(true);

            //Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> DashbordScreen()), (route) => false);
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> DiagramDashboard()), (route) => false);
             //Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=> NewDashboard()), (route) => false);
          }else{
            hideLoding(context);
          }
        }

  }
}
