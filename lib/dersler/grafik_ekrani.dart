import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'deneme.dart';
import 'db.dart';

class GrafikEkrani extends StatelessWidget {
  const GrafikEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Net Grafiği")),
      body: FutureBuilder<List<Deneme>>(
        future: RemoteDB.getDenemelerForCurrentUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Hata: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Kayıtlı deneme yok."));
          }

          final all = snapshot.data!..sort((a, b) => a.tarih.compareTo(b.tarih));
          final recent = all;
          final tytList = recent.where((d) => d.sinavTuru == 'TYT').toList();
          final aytList = recent.where((d) => d.sinavTuru == 'AYT').toList();

          List<FlSpot> generateSpots(List<Deneme> data, List<String> keys) {
            return data.asMap().entries.map((e) {
              final index = e.key;
              final d = e.value;
              final total = keys.fold<double>(0, (sum, key) {
                final value = {
                  'turkce': d.turkce,
                  'sosyal': d.sosyal,
                  'matematik': d.matematik,
                  'fen': d.fen,
                  'edebiyat': d.edebiyat,
                  'sosyal1': d.sosyal1,
                  'sosyal2': d.sosyal2,
                  'fizik': d.fizik,
                  'kimya': d.kimya,
                  'biyoloji': d.biyoloji,
                }[key];
                return sum + (value?.net() ?? 0.0);


              });
              return FlSpot((index + 1).toDouble(), total);
            }).toList();
          }

          Widget buildLineChart({
            required String title,
            required List<Deneme> dataList,
            required double maxY,
            required List<LineChartBarData> lines,
          }) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                SizedBox(
                  height: 250,
                  child: LineChart(
                    LineChartData(
                      minY: 0,
                      maxY: maxY,
                      gridData: FlGridData(show: true),
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 32,
                            interval: 20,
                            getTitlesWidget: (value, meta) => Padding(
                              padding: const EdgeInsets.only(left: 4),
                              child: Text(value.toInt().toString(), style: const TextStyle(fontSize: 12)),
                            ),
                          ),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 24,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              return value % 1 == 0
                                  ? Text(value.toInt().toString(), style: const TextStyle(fontSize: 10))
                                  : const SizedBox.shrink();
                            },
                          ),
                        ),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      borderData: FlBorderData(show: true),
                      lineBarsData: lines,
                      lineTouchData: LineTouchData(enabled: false),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                if (title.contains("AYT"))
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Sayısal', style: TextStyle(color: Colors.orange)),
                          SizedBox(width: 16),
                          Text('Eşit Ağırlık', style: TextStyle(color: Colors.blue)),
                          SizedBox(width: 16),
                          Text('Sözel', style: TextStyle(color: Colors.pink)),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 24),
              ],
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (tytList.isNotEmpty)
                  buildLineChart(
                    title: "TYT Net Grafiği",
                    dataList: tytList,
                    maxY: 120,
                    lines: [
                      LineChartBarData(
                        isCurved: true,
                        color: Colors.deepPurple,
                        dotData: FlDotData(show: true),
                        spots: generateSpots(tytList, ['turkce', 'sosyal', 'matematik', 'fen']),
                      )
                    ],
                  ),
                if (aytList.isNotEmpty)
                  buildLineChart(
                    title: "AYT Net Grafiği (Alana Göre)",
                    dataList: aytList,
                    maxY: 80,
                    lines: [
                      ...['Sayısal', 'Eşit Ağırlık', 'Sözel'].map((alan) {
                        final color = alan == 'Sayısal'
                            ? Colors.orange
                            : alan == 'Eşit Ağırlık'
                                ? Colors.blue
                                : Colors.pink;
                        final filtered = aytList.where((d) => d.alan?.toLowerCase() == alan.toLowerCase()).toList();
                        final keys = alan == 'Sayısal'
                            ? ['matematik', 'fizik', 'kimya', 'biyoloji']
                            : alan == 'Eşit Ağırlık'
                                ? ['edebiyat', 'sosyal1', 'matematik']
                                : ['edebiyat', 'sosyal1', 'sosyal2'];
                        return LineChartBarData(
                          isCurved: true,
                          color: color,
                          dotData: FlDotData(show: true),
                          spots: generateSpots(filtered, keys),
                        );
                      }),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
