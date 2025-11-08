import 'package:flutter/material.dart';

void main() {
  runApp(const CurrencyConverterApp());
}

class CurrencyConverterApp extends StatefulWidget {
  const CurrencyConverterApp({super.key});

  @override
  State<CurrencyConverterApp> createState() {
    return _CurrencyConverter();
  }
}
enum Currency{
  inr, usd, euro, pound
}

class _CurrencyConverter extends State<CurrencyConverterApp>{

  double result = 0;
  var textEditingController = TextEditingController();
  double get user_input => double.parse(textEditingController.text);
  Currency user_currency = Currency.inr;
  Currency result_currency = Currency.usd;
  double selectIconSize = 40;
  double deIconSize = 25;

  // FUNCTION THAT CONVERT CURRENCY
  void convert(){

    if(user_currency == Currency.inr){
      switch(result_currency){
        case Currency.usd : {
          result = user_input * 0.011;
        }
        case Currency.euro : {
          result = user_input * 0.0098;
        }
        case Currency.pound : {
          result = user_input * 0.0086;
        }
        case Currency.inr : {
          result = user_input * 1;
        }
      }
    }
    else if(user_currency == Currency.usd){
      switch(result_currency){
        case Currency.usd : {
          result = user_input * 1;
        }
        case Currency.euro : {
          result = user_input * 0.86;
        }
        case Currency.pound : {
          result = user_input * 0.76;
        }
        case Currency.inr : {
          result = user_input * 86.64;
        }
      }
    }
    else if(user_currency == Currency.euro){
      switch(result_currency){
        case Currency.usd : {
          result = user_input * 1.16;
        }
        case Currency.euro : {
          result = user_input * 1;
        }
        case Currency.pound : {
          result = user_input * 0.88;
        }
        case Currency.inr : {
          result = user_input * 103;
        }
      }
    }
    else if(user_currency == Currency.pound){
      switch(result_currency){
        case Currency.usd : {
          result = user_input * 1.32;
        }
        case Currency.euro : {
          result = user_input * 1.13;
        }
        case Currency.pound : {
          result = user_input * 1;
        }
        case Currency.inr : {
          result = user_input * 117;
        }
      }
    }
    else{
      user_currency = Currency.inr;
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext Context){

    final boder = OutlineInputBorder(
        borderSide: BorderSide(
            color: Colors.black54,
            width: 2.0,
            style: BorderStyle.solid
        ),
        borderRadius: BorderRadius.all(Radius.circular(20))
    );

    var text_style = TextStyle(
        fontSize: 30,
        fontWeight : FontWeight.bold,
        color: Colors.black87
    );

    return MaterialApp(
      debugShowCheckedModeBanner : false,
        home : Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white60,
            elevation: 25,
            title: Text('Convert Currency'),
            titleTextStyle: TextStyle(
              fontSize: 30,
              fontWeight : FontWeight.bold,
              color: Colors.black87
            ),
            titleSpacing: 15,
          ),

          backgroundColor: Colors.white,
          body: Center(
            child: Column(
                mainAxisAlignment : MainAxisAlignment.center,
                children : [

                  // BUTTON THAT CHOOSE CURRENCY TO CONVERT FROM
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[

                        // button to input INR
                        IconButton(onPressed: (){
                         setState(() {
                           user_currency = Currency.inr;
                         });
                        },
                            color: user_currency == Currency.inr ? Colors.teal : Colors.black87,
                            iconSize:user_currency == Currency.inr ? selectIconSize : deIconSize,
                            icon: Icon(Icons.currency_rupee_rounded)),

                        //button to input dollar
                        IconButton(onPressed: (){
                          setState(() {
                            user_currency = Currency.usd;
                          });
                        },
                            color: user_currency == Currency.usd ? Colors.teal : Colors.black87,
                            iconSize:user_currency == Currency.usd ? selectIconSize : deIconSize,
                            icon: Icon(Icons.monetization_on)),

                        // button to input euro
                        IconButton(onPressed: (){
                          setState(() {
                            user_currency = Currency.euro;
                          });
                        },
                            color: user_currency == Currency.euro ? Colors.teal : Colors.black87,
                            iconSize:user_currency == Currency.euro ? selectIconSize : deIconSize,
                            icon: Icon(Icons.euro_rounded)),

                        // button to input pound
                        IconButton(onPressed: (){
                          setState(() {
                            user_currency = Currency.pound;
                          });
                        },
                            color: user_currency == Currency.pound ? Colors.teal : Colors.black87,
                            iconSize:user_currency == Currency.pound ? selectIconSize : deIconSize,
                            icon: Icon(Icons.currency_pound_rounded))

                      ],
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(50,16,50,16),

                    child: TextField(
                      controller: textEditingController,
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.bold,
                      ),

                      decoration: InputDecoration(
                          hintText : 'ENTER THE AMOUNT',
                          hintStyle: TextStyle(
                            color: Colors.black38,

                          ),
                          prefixIcon : Icon(Icons.currency_rupee_rounded),
                          prefixIconColor: Colors.black38,
                          focusedBorder: boder,
                          enabledBorder: boder
                      ),

                      keyboardType: TextInputType.numberWithOptions(
                          decimal: true
                      ),
                    ),
                  ),

                  Text(result.toString(),
                      style: text_style
                  ),

                  // BUTTON THAT CHOOSE IN WHICH CURRENCY TO CONVERT
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[

                        // button to convert into INR
                        IconButton(onPressed: (){
                          setState(() {
                            result_currency = Currency.inr;
                          });
                        },
                            color: result_currency == Currency.inr ? Colors.teal : Colors.black87,
                            iconSize: result_currency == Currency.inr ? selectIconSize : deIconSize,
                            icon: Icon(Icons.currency_rupee_rounded)),

                        // button to convert into dollar
                        IconButton(onPressed: (){
                          setState(() {
                            result_currency = Currency.usd;
                          });
                        },
                            color: result_currency == Currency.usd ? Colors.teal : Colors.black87,
                            iconSize: result_currency == Currency.usd ? selectIconSize : deIconSize,
                            icon: Icon(Icons.monetization_on)),

                        // button to convert into euro
                        IconButton(onPressed: (){
                          setState(() {
                            result_currency = Currency.euro;
                          });
                        },
                            color: result_currency == Currency.euro ? Colors.teal : Colors.black87,
                            iconSize: result_currency == Currency.euro ? selectIconSize : deIconSize,
                            icon: Icon(Icons.euro_rounded)),

                        // button to convert into pounds
                        IconButton(onPressed: (){
                          setState(() {
                            result_currency = Currency.pound;
                          });
                        },
                            color: result_currency == Currency.pound ? Colors.teal : Colors.black87,
                            iconSize: result_currency == Currency.pound ? selectIconSize : deIconSize,
                            icon: Icon(Icons.currency_pound_rounded))

                      ],
                    ),
                  ),

                  TextButton(
                      onPressed: convert,
                      style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(Colors.black38),
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                          fixedSize: WidgetStatePropertyAll(
                            Size(200 ,45),
                          ),
                          shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)
                              )
                          )
                      ),
                      child: Text("CONVERT")
                  )
                ]
            ),
          ),
        )
    );
  }
}