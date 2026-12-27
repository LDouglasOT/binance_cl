class OrderLevel {
  const OrderLevel(this.price, this.amount);
  final double price, amount;
}

const bids = [
  OrderLevel(50003.10, 0.69158),
  OrderLevel(50003.09, 0.00098),
  OrderLevel(50003.00, 0.02690),
  OrderLevel(50002.92, 0.00020),
  OrderLevel(50002.83, 0.28371),
];

const asks = [
  OrderLevel(50003.11, 6.82258),
  OrderLevel(50003.12, 0.00010),
  OrderLevel(50003.40, 0.00625),
  OrderLevel(50003.63, 0.03321),
  OrderLevel(50003.65, 0.00020),
];
