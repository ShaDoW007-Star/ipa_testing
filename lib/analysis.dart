import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// HEADER
            Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.grey.shade200,
                  child: const Icon(Icons.arrow_back_ios_new, size: 18),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Analytics",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text("May 2026"),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_month),
                )
              ],
            ),

            const SizedBox(height: 20),

            /// FILTERS
            Row(
              children: [
                _filter("Week"),
                _filter("Month", selected: true),
                _filter("Year"),
                _filter("All"),
              ],
            ),

            const SizedBox(height: 20),

            /// CHART CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: _cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Spend trend · 12 mo",
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "₹2,47,150",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "↘ 12% vs last year",
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    height: size.height * .18,
                    color: Colors.green.withOpacity(.08),
                    child: const SpendTrendChart(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// PIE CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: _cardDecoration(),
              child: Row(
                children: [
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.green,
                        width: 12,
                      ),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "₹17,800",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("this month")
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    child: Column(
                      children: [
                        _legend("Shopping", "₹6,100"),
                        _legend("Food", "₹4,200"),
                        _legend("Bills", "₹3,500"),
                        _legend("Travel", "₹2,800"),
                        _legend("Health", "₹1,200"),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// HEATMAP
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: _cardDecoration(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Spend by day",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 20),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 35,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 7,
                      crossAxisSpacing: 6,
                      mainAxisSpacing: 6,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(
                            (index % 5 + 1) * .15,
                          ),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.grey.shade200),
    );
  }

  static Widget _filter(
      String title, {
        bool selected = false,
      }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? Colors.green.withOpacity(.15)
              : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: selected ? Colors.green : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  static Widget _legend(String title, String amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(title)),
          Text(amount),
        ],
      ),
    );
  }
}

class SpendTrendChart extends StatelessWidget {
  const SpendTrendChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 140,
      child: CustomPaint(
        painter: SpendTrendPainter(),
        size: Size.infinite,
      ),
    );
  }
}

class SpendTrendPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = const Color(0xff0B7A65)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();

    final points = [
      Offset(0, size.height * .85),
      Offset(size.width * .10, size.height * .60),
      Offset(size.width * .18, size.height * .72),
      Offset(size.width * .30, size.height * .42),
      Offset(size.width * .40, size.height * .28),
      Offset(size.width * .50, size.height * .55),
      Offset(size.width * .60, size.height * .18),
      Offset(size.width * .68, size.height * .48),
      Offset(size.width * .80, size.height * .65),
      Offset(size.width * .90, size.height * .35),
      Offset(size.width, size.height * .55),
    ];

    path.moveTo(points.first.dx, points.first.dy);

    for (final p in points.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }

    canvas.drawPath(path, paintLine);

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = const Color(0xff0B7A65).withOpacity(.08),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}