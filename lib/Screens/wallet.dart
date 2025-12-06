import 'package:flutter/material.dart';

// ==========================================
// 1. الصفحة الرئيسية: المحفظة (Wallet Screen)
// ==========================================
class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryBlue = const Color(0xFF00A8E8);
    final Color incomeBlue = const Color(0xFF007AFF);
    final Color outcomeOrange = const Color(0xFFFF9500);
    final Color bgColor = const Color(0xFFF8F9FA);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        title: const Text(
          "Wallet",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _buildStatusCard(
                    title: "Income",
                    amount: "\$778.35",
                    icon: Icons.arrow_upward,
                    iconBgColor: Colors.blue.shade50,
                    iconColor: incomeBlue,
                    textColor: incomeBlue,
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: _buildStatusCard(
                    title: "Outcome",
                    amount: "\$878.35",
                    icon: Icons.arrow_downward,
                    iconBgColor: Colors.orange.shade50,
                    iconColor: outcomeOrange,
                    textColor: outcomeOrange,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 25, bottom: 15),
                    child: Text(
                      "History",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  _buildTransactionItem(
                    name: "Ali Ahmed",
                    status: "Received",
                    amount: "+\$420",
                    date: "Today - 11:00 AM",
                    amountColor: incomeBlue,
                  ),
                  _buildTransactionItem(
                    name: "Sara Smith",
                    status: "Sent",
                    amount: "-\$100",
                    date: "Today - 2:00 PM",
                    amountColor: outcomeOrange,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: _buildActionButton(
                          text: "Withdraw Money",
                          color: primaryBlue,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WithdrawScreen(),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: _buildActionButton(
                          text: "Deposit Money",
                          color: primaryBlue,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DepositScreen(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard({
    required String title,
    required String amount,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              const SizedBox(height: 4),
              Text(
                amount,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem({
    required String name,
    required String status,
    required String amount,
    required String date,
    required Color amountColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=12'),
            backgroundColor: Colors.grey,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  status,
                  style: TextStyle(color: Colors.grey[600], fontSize: 14),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: amountColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 55,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 2. شاشة السحب (Withdraw)
// ==========================================
class WithdrawScreen extends StatefulWidget {
  const WithdrawScreen({super.key});
  @override
  State<WithdrawScreen> createState() => _WithdrawScreenState();
}

class _WithdrawScreenState extends State<WithdrawScreen> {
  int selectedIndex = 0;
  final List<String> denominations = [
    "\$50",
    "\$100",
    "\$200",
    "\$500",
    "\$1000",
    "\$2000",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildSimpleAppBar(context, "Withdraw"),
      body: _buildTransactionBody(
        context,
        title: "Withdraw to AVI Bank",
        denominations: denominations,
        selectedIndex: selectedIndex,
        onDenominationSelected: (index) =>
            setState(() => selectedIndex = index),
        // هنا اللوجيك لما نضغط على السهم
        onCardTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNewCardScreen()),
          );
        },
        onConfirm: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SuccessScreen(
              title: "Withdraw success",
              amount: "\$ 123.00",
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 3. شاشة الإيداع (Deposit)
// ==========================================
class DepositScreen extends StatefulWidget {
  const DepositScreen({super.key});
  @override
  State<DepositScreen> createState() => _DepositScreenState();
}

class _DepositScreenState extends State<DepositScreen> {
  int selectedIndex = 0;
  final List<String> denominations = [
    "\$50",
    "\$100",
    "\$200",
    "\$500",
    "\$1000",
    "\$2000",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildSimpleAppBar(context, "Deposit Money"),
      body: _buildTransactionBody(
        context,
        title: "Deposit Money to AVI Bank",
        denominations: denominations,
        selectedIndex: selectedIndex,
        onDenominationSelected: (index) =>
            setState(() => selectedIndex = index),
        // هنا اللوجيك لما نضغط على السهم
        onCardTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddNewCardScreen()),
          );
        },
        onConfirm: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SuccessScreen(
              title: "Deposit success",
              amount: "\$ 123.00",
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 4. شاشة إضافة بطاقة جديدة (Add New Card) - الجديدة!
// ==========================================
class AddNewCardScreen extends StatelessWidget {
  const AddNewCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryBlue = const Color(0xFF00A8E8);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildSimpleAppBar(context, "Add New Card"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // حقل Bank Account
              _buildLabel("Bank account"),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: "123 456 789 000",
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  suffixIcon: const Icon(
                    Icons.check_circle,
                    color: Color(0xFF00A8E8),
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: primaryBlue, width: 2),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: primaryBlue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // حقل Expired
              _buildLabel("Expired"),
              const SizedBox(height: 10),
              TextFormField(
                initialValue: "12 / 24",
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade200),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: primaryBlue),
                  ),
                ),
              ),
              const SizedBox(height: 25),

              // حقل Bank (Dropdown)
              _buildLabel("Bank"),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 0),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Color(0xFFEEEEEE))),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("AVI Bank", style: TextStyle(fontSize: 16)),
                    Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              _buildLabel("Result"),
              const SizedBox(height: 15),

              // الكارت الأصفر (الفيزا)
              Container(
                width: double.infinity,
                height: 200,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFFCA28), Color(0xFFFFC107)], // أصفر ذهبي
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "AVI BANK",
                          style: TextStyle(
                            color: Color(0xFF424242),
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Icon(
                          Icons.nfc,
                          color: Colors.black.withOpacity(0.5),
                        ), // أيقونة الـ Contactless
                      ],
                    ),
                    const Text(
                      "** ** ** 4200",
                      style: TextStyle(
                        color: Color(0xFF333333),
                        fontSize: 18,
                        letterSpacing: 2,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Card Name",
                              style: TextStyle(
                                color: Colors.black.withOpacity(0.4),
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              "Melvin Guerrero",
                              style: TextStyle(
                                color: Color(0xFF333333),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Exp",
                              style: TextStyle(
                                color: Colors.black.withOpacity(0.4),
                                fontSize: 10,
                              ),
                            ),
                            const SizedBox(height: 2),
                            const Text(
                              "01/25",
                              style: TextStyle(
                                color: Color(0xFF333333),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        // أيقونة شريحة الشعار (ماستركارد/فيزا) - تقريبية
                        Icon(
                          Icons.credit_card,
                          size: 30,
                          color: Colors.black.withOpacity(0.6),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),

              // زر إضافة البطاقة
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // يرجع للصفحة اللي فاتت
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "Add New card",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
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

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 16,
        color: Colors.black87,
      ),
    );
  }
}

// ==========================================
// 5. شاشة النجاح (Success Screen)
// ==========================================
class SuccessScreen extends StatelessWidget {
  final String title;
  final String amount;
  const SuccessScreen({super.key, required this.title, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00A8E8),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 40),
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Transfer has been successfully done",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[500], fontSize: 13),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "Total Transfer",
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      amount,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F9FA),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9500),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.account_balance_wallet,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: const TextSpan(
                                    children: [
                                      TextSpan(
                                        text: "AVI BANK • ",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                      TextSpan(
                                        text: "\$ 12,769.00",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "123 456 789 000",
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => Navigator.popUntil(
                          context,
                          (route) => route.isFirst,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00A8E8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Done",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF00A8E8),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00A8E8),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 35,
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
}

// ==========================================
// مكونات مشتركة + تعديل Navigation
// ==========================================
AppBar _buildSimpleAppBar(BuildContext context, String title) {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.black),
      onPressed: () => Navigator.pop(context),
    ),
    title: Text(
      title,
      style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
  );
}

Widget _buildTransactionBody(
  BuildContext context, {
  required String title,
  required List<String> denominations,
  required int selectedIndex,
  required Function(int) onDenominationSelected,
  required VoidCallback onConfirm,
  required VoidCallback onCardTap, // دالة جديدة للضغط على الكارت
}) {
  final Color primaryBlue = const Color(0xFF00A8E8);
  final Color lightBlueBg = const Color(0xFFE1F5FE);

  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ========================================================
        // هنا التعديل: غلفنا الكارت بـ GestureDetector
        // ========================================================
        GestureDetector(
          onTap: onCardTap, // استدعاء الدالة
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.grey.shade100),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.05),
                  spreadRadius: 2,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blueGrey,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "123 456 789 000",
                      style: TextStyle(color: Colors.grey[400], fontSize: 13),
                    ),
                  ],
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            ),
          ),
        ),
        const SizedBox(height: 30),
        const Text(
          "Denominations",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: Wrap(
            spacing: 15,
            runSpacing: 15,
            children: List.generate(denominations.length, (index) {
              final isSelected = selectedIndex == index;
              final buttonWidth = (MediaQuery.of(context).size.width - 55) / 2;
              return GestureDetector(
                onTap: () => onDenominationSelected(index),
                child: Container(
                  width: buttonWidth,
                  height: 60,
                  decoration: BoxDecoration(
                    color: isSelected ? lightBlueBg : const Color(0xFFF2F8FC),
                    borderRadius: BorderRadius.circular(15),
                    border: isSelected
                        ? Border.all(color: primaryBlue, width: 2)
                        : Border.all(color: Colors.transparent),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    denominations[index],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: onConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 0,
            ),
            child: const Text(
              "Confirm",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    ),
  );
}
