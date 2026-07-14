// คลาสนามธรรม (Abstract Class) ทำหน้าที่เป็น Interface
abstract class PaymentMethod {
  // เมธอดนามธรรม (Abstract Method) ไม่มีเนื้อหาภายใน
  void pay(double amount);
}

// คลาส CreditCard นำ Interface ไปใช้งาน (Implementation)
class CreditCard implements PaymentMethod {
  String cardNumber;

  CreditCard(this.cardNumber);

  @override
  void pay(double amount) {
    print("ชำระเงินจำนวน $amount บาท ผ่าน [Credit Card] หมายเลข $cardNumber สำเร็จ");
  }
}

// คลาส PromptPay นำ Interface ไปใช้งาน (Implementation)
class PromptPay implements PaymentMethod {
  String phoneNumber;

  PromptPay(this.phoneNumber);

  @override
  void pay(double amount) {
    print("ชำระเงินจำนวน $amount บาท ผ่าน [PromptPay] เบอร์ $phoneNumber สำเร็จ (สร้าง QR Code แล้ว)");
  }
}

// คลาส CashOnDelivery นำ Interface ไปใช้งาน (Implementation)
class CashOnDelivery implements PaymentMethod {
  String address;

  CashOnDelivery(this.address);

  @override
  void pay(double amount) {
    print("เลือกชำระเงินจำนวน $amount บาท แบบ [เก็บเงินปลายทาง] จัดส่งที่: $address");
  }
}

void main() {
  // รวบรวมคลาสทั้งหมดไว้ใน List ของคลาสแม่ (Polymorphism)
  List<PaymentMethod> cartPayments = [
    CreditCard("4540-xxxx-xxxx-1234"),
    PromptPay("081-234-5678"),
    CashOnDelivery("99/1 ม.5 ต.ท่าโพธิ์ อ.เมือง จ.พิษณุโลก")
  ];

  print("=== ระบบประมวลผลการชำระเงิน ===");
  
  // วนลูปสั่งชำระเงิน 1,500 บาท ในทุกรูปแบบ
  for (PaymentMethod method in cartPayments) {
    method.pay(1500.0);
  }
}
/* 
แบบฝึกหัดที่ 4: คลาสนามธรรมและอินเทอร์เฟซ (Abstract & Interface)
ออกแบบคลาสนามธรรม PaymentMethod ที่มีเมธอดนามธรรม pay(double amount) แล้วสร้างคลาส CreditCard, PromptPay, และ CashOnDelivery ที่ implement วิธีชำระเงินของตนเอง 
ชื่อไฟล์: ex2_1_4_payment_method.dart 
คำแนะนำ: พิจารณาว่าควรใช้ extends หรือ implements และเพราะเหตุใด
*/

