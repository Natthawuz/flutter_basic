enum OrderStatus { pending, shipped, delivered, cancelled }

void main() {
  OrderStatus status = OrderStatus.shipped;

  // ใช้ร่วมกับ switch เพื่อจัดการแต่ละสถานะ
  switch (status) {
    case OrderStatus.pending:
      print("รอดำเนินการ");
      break;
    case OrderStatus.shipped:
      print("จัดส่งแล้ว");
      break;
    case OrderStatus.delivered:
      print("ได้รับสินค้าแล้ว");
      break;
    case OrderStatus.cancelled:
      print("ยกเลิกคำสั่งซื้อ");
      break;
  }

  // .name คืนชื่อเป็นสตริง, .index คืนลำดับ (เริ่มจาก 0)
  print("สถานะ: ${status.name}, ลำดับ: ${status.index}");
}