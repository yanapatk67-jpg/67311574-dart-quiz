 final double vatRate = 0.007;

void main() {
  String shopName = "Dart Cafe";

  print("ร้าน: $shopName");
  print("อัตราภาษี (vatRate): $vatRate");
  print("--------");
  
  List<String> menu = ["เครื่องดื่ม", "ของคาว", "ของหวาน"];
  print("หมวดหมู่เมนู:$menu");
  Map<String, int> menuPrice = {
    "ลาเต้": 55,
    "มอคค่า": 60,
    "ข้าวผัด": 60,
    "ไอศกรีม": 20
  };
  print("จำนวนเมนูทั้งหมด: ${menuPrice.length}");
  print("ราคาลาเต้: ${menuPrice["ลาเต้"]}");
  print("--------");
  
  print("เมนูที่มีราคามากกว่า 50 บาท:");
  for (int i = 0; i < menuPrice.length; i++) {
    if (menuPrice.values.elementAt(i) > 50) {
      print("${menuPrice.keys.elementAt(i)} : ${menuPrice.values.elementAt(i)} บาท");
    }
  }
  print("--------");

  print("ยอดสุทธิ(ไม่มีส่วนลด) : ${calctotal(price: 55, quantity: 1, discount: 0)}");
  print("ยอดสุทธิ(ส่วนลด 10 บาท) : ${calctotal(price: 55, quantity: 1, discount: 10)}");

  print("-------");

  String? coupon;
  print("ความยาวคูปอง : ${coupon?.length ?? 0}");

  print("ความยาวคูปองหลังกำหนดค่า : ${coupon ?? 'NO-COUPON'}");


}
double defaultdiscount = 0.0;

double calctotal({
  required int price,
  required int quantity,
  double discount = 0.0,
}) {
  return (price * quantity - discount) * (1 + vatRate);
}

// Connecting to VM Service at ws://127.0.0.1:59338/Dzg3gnxywP8=/ws
// Connected to the VM Service.
// ร้าน: Dart Cafe
// อัตราภาษี (vatRate): 0.007
// --------
// หมวดหมู่เมนู:[เครื่องดื่ม, ของคาว, ของหวาน]
// จำนวนเมนูทั้งหมด: 4
// ราคาลาเต้: 55
// --------
// เมนูที่มีราคามากกว่า 50 บาท:
// ลาเต้ : 55 บาท
// มอคค่า : 60 บาท
// ข้าวผัด : 60 บาท
// --------
// ยอดสุทธิ(ไม่มีส่วนลด) : 55.38499999999999
// ยอดสุทธิ(ส่วนลด 10 บาท) : 45.315
// -------
// ความยาวคูปอง : 0
// ความยาวคูปองหลังกำหนดค่า : NO-COUPON

// Exited.
