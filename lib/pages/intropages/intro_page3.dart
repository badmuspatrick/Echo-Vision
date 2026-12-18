import 'package:flutter/material.dart';

class IntroPage3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double textScaleFactor = MediaQuery.of(context).textScaleFactor;
    double fontSize = 16 * textScaleFactor;

    return Scaffold(
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Center(
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const CircularProgressIndicator(),
            
                      Text(
                        'While you wait...',
                        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                
                Text(
                  'Create a free account to share and save previous objects description and conversation to your app.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: fontSize),
                ),
                const SizedBox(height: 20),
               SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15)))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "Assets/images/google.png",
                        width: 22,
                        height: 22,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(flex: 1,
                      child:  Text("Sign up with Google",textAlign: TextAlign.center, style: TextStyle(fontSize: 20, 
                      fontWeight: FontWeight.bold))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height:16), 
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15))),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset('Assets/images/apple.png', height: 30, color: Colors.white,), 
                        const Expanded(
                          flex: 1,
                          child: Text('Sign up with Apple', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, 
                      fontWeight: FontWeight.bold ),)
                          ,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 16
                ),
                SizedBox(
                  height: 48, 
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.black,
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(15))),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset('Assets/images/facebook.png', height: 30), 
                        Expanded(
                          flex: 1,
                          child: Text('Sign up with Facebook', textAlign: TextAlign.center, style: TextStyle(
                            fontSize: 20, 
                      fontWeight: FontWeight.bold
                          )),
                        ),
                      ],
                    ),
                    
                  ),
                ),
                SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(onPressed: (){}, child: Text("Already a user? Sign in", style: TextStyle(
                    color: Colors.deepOrange, fontSize: 18
                  ))),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}