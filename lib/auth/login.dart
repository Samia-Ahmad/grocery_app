import 'package:flutter/material.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false,
      leading:  Container(
        margin: EdgeInsets.only(left: 18),
                decoration: BoxDecoration(
                  //color: Colors.white60,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, size: 18),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
      
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              //mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 32),
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromRGBO(35, 130, 170, 0.1),
                    image: DecorationImage(
                      image: AssetImage('assets/images/png/logo.png'),
                    ),
                  ),
                ),

                SizedBox(height: 42),

                Text(
                  'Enter your mobile\n number',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text(
                  'We will send you a verification code',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 42),
Center(
    child: SizedBox(
      width: 350, // or MediaQuery.of(context).size.width * 0.9
      child: TextField(
        keyboardType: TextInputType.phone,
        decoration: InputDecoration(
          //filled: true,
          //fillColor: Colors.white,
          hintText: "(000) 000-00-00",
          hintStyle: TextStyle(
            fontSize: 28,
            color: Colors.grey
          ),
          prefix: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Text(
              '+213 |',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    ),
  ),

                SizedBox(height: 32),
                ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(
                      Color.fromRGBO(35, 130, 170, 1),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pushNamed('items');
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 120,
                    ),
                    child: Text(
                      'Continue',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 28),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            'By clicking on “Continue” you are agreeing\n to our ',
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      TextSpan(
                        text: 'terms of use',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center, // to center it
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
