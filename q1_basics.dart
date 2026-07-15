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
}
double defaultdiscount = 0.0;

double calctotal({
  required int price,
  required int quantity,
  double discount = 0.0,
}) {
  return (price * quantity - discount) * (1 + vatRate);
}
