import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:court/pages/booking_successful.dart';
import 'package:court/widgets/button.dart';

class QrisPayment extends StatelessWidget {
  const QrisPayment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Qris Payment",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 2,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Payment Amount",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              // SizedBox(height: 10,),
              Text(
                "Rp. 105.000",
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                height: 230,
                width: 230,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: Colors.grey.shade100,
                  image: DecorationImage(
                    image: AssetImage("images/qr_code.png"),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              Text(
                "Scan For Pay", 
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              SizedBox(height: 10,),
              Text("Please record this QR code to make your payment.", 
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 16),
              ),
              SizedBox(height: 20,),
              CustomButton(textButton: "I Have Paid", 
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BookingSuccessful()),
                );
              }),
              SizedBox(height: 5,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 160),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.share,
                      size: 15,
                      color: Colors.black,
                    ),
                    Text(
                      "Share",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                    Spacer(),
                    Icon(
                      Icons.save_alt_sharp,
                      size: 15,
                      color: Colors.black,
                    ),
                    Text(
                      "Save",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}