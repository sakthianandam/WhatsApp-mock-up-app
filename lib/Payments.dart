import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'constants/Colors.dart';
import 'router/route name,path.dart';

double h = 15;
double hh = 20;

class Payments extends StatefulWidget {
  const Payments({super.key});

  @override
  State<Payments> createState() => _PaymentsState();
}

class _PaymentsState extends State<Payments> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              Row(
                children: [
                  iconbutton(Icons.arrow_back_outlined, () {
                    context.pop();
                  }),
                  Text(
                    "Payments",
                    style: TextStyle(
                      color: colors.icon_color,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(child: SizedBox()),
                  iconbutton(Icons.more_vert, () {}),
                ],
              ),
              SvgPicture.asset(
                'assets/icons/Online transactions-amico.svg',
                height: 200,
                width: 100,
              ),
              SizedBox(height: h),
              Text(
                'Securely pay anyone \non UPI',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: colors.icon_color,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Text(
                "Add your bank account to pay\nanyone on Google Pay, Paytm,\nphonePe and more",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
              SizedBox(height: h),
              Padding(
                padding: const EdgeInsets.only(right: 30, left: 30),
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(
                      backgroundColor: WhatsAppColors.primaryGreen,
                      foregroundColor: colors.bg_color,
                    ),
                    child: Text(
                      'Add bank account',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              SizedBox(height: hh),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Send money",
                    style: TextStyle(color: colors.icon_color, fontSize: 15,fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: h),
              Row(
                spacing: 5,
                children: [
                  Expanded(child: payBlock(Icons.qr_code, "Scan UPI\nQR code")),
                  Expanded(
                    child: payBlock(
                      Icons.phonelink_ring_sharp,
                      "Pay\nmobile\nnumber",
                    ),
                  ),
                  Expanded(
                    child: payBlock(
                      Icons.account_balance,
                      "View\naccount\nbalance",
                    ),
                  ),
                ],
              ),
              SizedBox(height: hh),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Recharge",
                    style: TextStyle(color: colors.icon_color, fontSize: 15,fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              ListTile(
                leading: Icon(
                  Icons.phone_android_outlined,
                  color: WhatsAppColors.greyTextAndTicks,
                ),
                title: Text(
                  'Mobile recharge',
                  style: TextStyle(fontSize: 15,
                    color: colors.icon_color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  'Prepaid plans',
                  style: TextStyle(color: WhatsAppColors.greyTextAndTicks),
                ),
              ),
              SizedBox(height: hh),
              Row(
                children: [
                  Text(
                    "Bill payments",
                    style: TextStyle(color: colors.icon_color, fontSize: 15,fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: colors.form_color,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text(
                      "See all",
                      style: TextStyle(
                        color: colors.icon_color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  billpayment(Icons.propane_tank_outlined, "LPG"),
                  billpayment(Icons.bolt_sharp, "Electricity"),
                  billpayment(Icons.local_car_wash_outlined, "FASTag"),
                  billpayment(Icons.tv, "DTH"),
                ],
              ),
              SizedBox(height: hh),
              Row(
                children: [
                  Text(
                    "Book tickets",
                    style: TextStyle(color: colors.icon_color, fontSize: 15,fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  Container(
                    decoration: BoxDecoration(
                      color: colors.form_color,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: Text(
                      "See all",
                      style: TextStyle(
                        color: colors.icon_color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: h),
              Row(
                spacing: 10,
                children: [
                  ticketProfile(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgPRa1dvK_yip1tK06kLNL0i-AMdRbq7SrNjBjoD9U6g&s=10',
                    "Delhi Metro Rail Corporation",
                  ),
                  ticketProfile(
                    'https://managemylawsuits.com/wp-content/uploads/2022/08/namma-metro.png',
                    "Namma Metro BMRCL",
                  ),
                  ticketProfile(
                    'https://harrypottershop.co.uk/cdn/shop/products/Hogwarts_Express_Sign_pin_badge_scaled.png?v=1610095877',
                    "Hogwarts Express",
                  ),
                ],
              ),
              SizedBox(height: hh),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Manage payments",
                    style: TextStyle(color: colors.icon_color, fontSize: 15,fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              ListTile(
                leading: Icon(
                  Icons.account_circle_outlined,
                  color: WhatsAppColors.greyTextAndTicks,
                ),
                title: Text(
                  'Payment settings',
                  style: TextStyle(fontSize: 15,color: colors.icon_color),
                ),
                subtitle: Text(
                  'Review payment methods\nUPI number',
                  style: const TextStyle(
                    color: WhatsAppColors.greyTextAndTicks,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(
                  Icons.history,
                  color: WhatsAppColors.greyTextAndTicks,
                ),
                title: Text(
                  'History',
                  style: TextStyle(fontSize: 15,color: colors.icon_color),
                ),
                subtitle: Text(
                  'View recent payments',
                  style: const TextStyle(
                    color: WhatsAppColors.greyTextAndTicks,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(
                  Icons.contact_support,
                  color: WhatsAppColors.greyTextAndTicks,
                ),
                title: Text(
                  'Support',
                  style: TextStyle(fontSize: 15,color: colors.icon_color),
                ),
                subtitle: Text(
                  'Contact for help and\nguidance',
                  style: const TextStyle(
                    color: WhatsAppColors.greyTextAndTicks,
                  ),
                ),
              ),
              SizedBox(height: hh),
              Center(
                child: Column(
                  children: [
                    Text(
                      "POWERED BY",
                      style: TextStyle(
                        color: WhatsAppColors.greyTextAndTicks,
                        fontSize: 8,
                      ),
                    ),
                    Image(
                      height: 70,
                      width: 70,
                      image: NetworkImage(
                        'https://cdn.iconscout.com/icon/free/png-256/free-upi-logo-icon-svg-download-png-1747946.png',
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

  Widget payBlock(IconData icon, String text) {
    return Container(
      height: 130,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey, width: 0.7),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: WhatsAppColors.primaryGreen, size: 18),
          SizedBox(height: 5),
          Text(
            text,
            style: TextStyle(
              color: colors.icon_color,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget billpayment(IconData icon, String text) {
    return Container(
      child: Column(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: colors.form_color,
            child: Icon(icon, color: colors.icon_color, size: 24),
          ),
          Text(text, style: TextStyle(color: colors.icon_color)),
        ],
      ),
    );
  }

  Widget ticketProfile(String img, String text) {
    return GestureDetector(
      onTap: () {
        final Map<String, dynamic> contact = {
          'name': text,
          'profile': img,
          'messages': [],
          'status': 'organisation',
        };
        context.push(RoutePaths.IndividualChat, extra: contact);
      },
      child: Container(
        width: 75,
        child: Column(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(radius: 20, backgroundImage: NetworkImage(img)),
                Positioned(
                  bottom: -8,
                  right: -9,
                  child: CircleAvatar(
                    backgroundColor: colors.bg_color,
                    radius: 10,
                    child: Icon(
                      Icons.verified,
                      color: Colors.blue.shade700,
                      size: 19,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.icon_color),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
