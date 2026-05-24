import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Gradient (Top pink part)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.55,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFFDFEA), // Lighter pink top
                    Color(0xFFFF96B6), // Deeper pink bottom of top section
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: CustomScrollView(
              slivers: [
                _buildAppBar(),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildDateStrip(),
                      const SizedBox(height: 32),
                      _buildMainStatusInfo(),
                      const SizedBox(height: 32),
                      
                      // White Sheet Section starting
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: AppColors.bottomBackground,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(32),
                            topRight: Radius.circular(32),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 24),
                            _buildDailyArticlesSection(),
                            const SizedBox(height: 32),
                            _buildSectionContainer(
                                'Pendant vos règles', _buildDuringPeriodDetails()),
                            const SizedBox(height: 16),
                            _buildSectionContainer(
                                'En fonction de votre cycle actuel', _buildCycleArticles()),
                            const SizedBox(height: 16),
                            _buildSectionContainer(
                                'Vérificateur de symptômes', _buildSymptomChecker(), showArrow: true),
                            const SizedBox(height: 16),
                            _buildSectionContainer(
                                'Mes cycles', _buildMyCycles()),
                            const SizedBox(height: 16),
                            _buildSectionContainer(
                                'Historique des cycles', _buildCycleHistory(), showArrow: true),
                            const SizedBox(height: 16),
                            _buildSectionContainer(
                                'Tendances des cycles', _buildCycleTrends(), infoIcon: true),
                            const SizedBox(height: 48),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- TOP SECTION ---

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      pinned: true,
      title: const Text('6 mai', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.normal)),
      leading: Padding(
        padding: const EdgeInsets.only(left: 16.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.iconPink,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: const Icon(Icons.pets, color: Colors.white, size: 20), // Placeholder bear icon
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.calendar_today_outlined, color: AppColors.textPrimary),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildDateStrip() {
    List<String> days = ['L', 'M', 'AUJ.', 'J', 'V', 'S', 'D'];
    List<int> dates = [4, 5, 6, 7, 8, 9, 10];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(7, (index) {
          bool isToday = index == 2;
          bool isFuture = index > 2;
          
          return Column(
            children: [
              Text(
                days[index],
                style: TextStyle(
                  color: isToday ? AppColors.textPrimary : AppColors.textSecondary,
                  fontSize: 10,
                  fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(height: 8),
              if (isToday)
                Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.primaryPink,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(color: AppColors.primaryPink.withOpacity(0.3), blurRadius: 8, spreadRadius: 2)
                        ]
                      ),
                      child: Center(
                        child: Text(dates[index].toString(), style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(width: 6, height: 6, decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle))
                  ],
                )
              else if (isFuture)
                 Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  // Using a dashed circle placeholder for future
                  child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.primaryPink, width: 2, style: BorderStyle.none),
                      ),
                      child: Center(child: Text(dates[index].toString(), style: TextStyle(color: AppColors.primaryPink, fontSize: 18, fontWeight: FontWeight.normal))),
                  ), // Not implementing the exact dashed layout to keep it simple, just styling
                )
              else
                 SizedBox(
                  width: 40,
                  height: 40,
                  child: Center(child: Text(dates[index].toString(), style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.normal))),
                )
            ],
          );
        }),
      ),
    );
  }

  Widget _buildMainStatusInfo() {
    return Column(
      children: [
        const Text('Règles :', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        const Text('jour 1', style: TextStyle(color: AppColors.textPrimary, fontSize: 44, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        const Text('Le cycle a duré 13 jours', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w400)),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.primaryPink,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text('Modifier les dates', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ),
      ],
    );
  }

  // --- WHITE SHEET SECTION ---

  Widget _buildSectionContainer(String title, Widget child, {bool showArrow = false, bool infoIcon = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
              if (showArrow)
                Row(
                  children: [
                    Text('Tout voir', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
                  ],
                ),
              if (infoIcon)
                const Icon(Icons.info_outline, size: 20, color: AppColors.textSecondary),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildDailyArticlesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Text('Mes articles quotidiens · Aujourd\'hui', style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _buildAddLogCard(),
              _buildGiftCard(),
              _buildArticleCard('Possibilité\nde grossesse\nactuelle', Icons.pregnant_woman, Colors.blue.shade100, Colors.blue.shade400, 'Mise à jour...'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAddLogCard() {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.purple.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.battery_4_bar, color: Colors.purple.shade300, size: 24),
            ),
          ),
          Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primaryPink,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGiftCard() {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Colors.pink.shade50, Colors.pink.shade100]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryPink, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('\$49.99/an', style: TextStyle(color: Colors.grey.shade600, fontSize: 10, decoration: TextDecoration.lineThrough)),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: Colors.purple.shade400, borderRadius: BorderRadius.circular(8)),
                child: const Text('\$0.00', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const SizedBox(height: 8),
          const Text('Votre\ncadeau !', style: TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold, height: 1.2)),
          const Spacer(),
          const Align(
            alignment: Alignment.bottomRight,
            child: Icon(Icons.card_giftcard, color: Colors.pink, size: 32),
          )
        ],
      ),
    );
  }

  Widget _buildArticleCard(String title, IconData icon, Color bg, Color border, String subtitle) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold, height: 1.2)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.blue.shade600, shape: BoxShape.circle)),
              const SizedBox(width: 4),
              Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.blue.shade600, shape: BoxShape.circle)),
              const SizedBox(width: 4),
              Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.blue.shade600, shape: BoxShape.circle)),
            ],
          ),
          const SizedBox(height: 12),
          Text(subtitle, style: const TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildDuringPeriodDetails() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildIconTextItem(Icons.water_drop_outlined, 'Gérer\nles crampes'),
        _buildIconTextItem(Icons.back_hand_outlined, 'L\'orgasme\net le plaisir'),
        _buildIconTextItem(Icons.waving_hand_outlined, 'La masturbat\nion'),
      ],
    );
  }

  Widget _buildIconTextItem(IconData icon, String text) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 40, color: AppColors.textPrimary),
          const SizedBox(height: 12),
          Text(text, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.bold, height: 1.3)),
        ],
      ),
    );
  }

  Widget _buildCycleArticles() {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildArticleCol('Couleurs pendant les...', Colors.green.shade100, '10 min'),
            const SizedBox(width: 12),
            _buildArticleCol('Ce que révèle la...', Colors.pink.shade100, '9 min'),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey.shade100,
              foregroundColor: AppColors.textPrimary,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            ),
            child: const Text('Voir plus', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ),
      ],
    );
  }

  Widget _buildArticleCol(String title, Color bgColor, String time) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(child: Icon(Icons.image_outlined, size: 40, color: Colors.white)),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold, height: 1.2)),
          const SizedBox(height: 4),
          Text(time, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildSymptomChecker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.warning, color: AppColors.warningOrange, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: const Text(
                'Nous avons détecté au moins un symptôme qui nécessite votre attention',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.bold, height: 1.3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Des dérèglements hormonaux sont parfois le signe de pathologies comme le syndrome des ovaires polykystiques (SOPK). Vérifiez vos symptômes en 5 minutes et non 2 ans.',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 14, height: 1.4),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.teal.shade50, shape: BoxShape.circle),
                    child: const Icon(Icons.assignment, color: Colors.teal, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Auto-évaluation SOPK', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: AppColors.textSecondary, size: 14),
                          const SizedBox(width: 4),
                          const Text('Environ 5 min', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        ],
                      )
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPink,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  ),
                  child: const Text('Vérifier mes symptômes', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text('REMARQUE : Flo n\'est pas un outil de diagnostic.', style: TextStyle(color: Colors.grey.shade400, fontSize: 10)),
      ],
    );
  }

  Widget _buildMyCycles() {
    return Column(
      children: [
        _buildCycleRow('Durée du cycle précédent', '13 jours', 'ANORMAL', AppColors.warningOrange, Icons.warning_amber),
        const Divider(height: 32, thickness: 1, color: Color(0xFFF0F0F0)),
        _buildCycleRow('Durée des règles précédentes', '5 jours', 'NORMAL', AppColors.successGreen, Icons.check_circle_outline),
        const Divider(height: 32, thickness: 1, color: Color(0xFFF0F0F0)),
        _buildCycleRow('Variations de la durée du cycle', '13-36 jours', 'IRRÉGULIER', AppColors.warningOrange, Icons.warning_amber),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Assistant Flo Health', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: AppColors.primaryPink, shape: BoxShape.circle),
                    child: const Icon(Icons.spa, color: Colors.white, size: 16),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Analysons les statistiques de votre dernier cycle et les symptômes, les événements ou l\'humeur que vous avez enregistrés.', style: TextStyle(color: AppColors.textPrimary, height: 1.4, fontSize: 15)),
                  )
                ],
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 200,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryPink,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    ),
                    child: const Text('Parlons-en !', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCycleRow(String label, String value, String status, Color statusColor, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                const SizedBox(width: 4),
                const Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
              ],
            ),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        Row(
          children: [
            Icon(icon, color: statusColor, size: 16),
            const SizedBox(width: 4),
            Text(status, style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.bold, fontSize: 11)),
          ],
        )
      ],
    );
  }

  Widget _buildCycleHistory() {
    return Column(
      children: [
        _buildHistoryRow('Cycle actuel : 1 jour', 'Démarré le 6 mai', 1, Colors.red, false),
        const Divider(height: 32, thickness: 1, color: Color(0xFFF0F0F0)),
        _buildHistoryRow('13 jours', '23 avr. - 5 mai', 13, Colors.red, true),
        const Divider(height: 32, thickness: 1, color: Color(0xFFF0F0F0)),
        _buildHistoryRow('36 jours', '18 mars - 22 avr.', 36, Colors.red, true, isLong: true),
      ],
    );
  }

  Widget _buildHistoryRow(String title, String subtitle, int dots, Color color, bool hasArrow, {bool isLong = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              const SizedBox(height: 12),
              Row(
                children: List.generate(isLong ? 20 : (dots > 10 ? 10 : dots), (index) {
                  Color dotColor = Colors.grey.shade300;
                  if (index < 5) dotColor = AppColors.iconPink; // Period
                  if (isLong && index >= 10 && index < 15) dotColor = Colors.teal.shade200; // Fertile window
                  
                  return Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
                  );
                }),
              )
            ],
          ),
        ),
        if (hasArrow) const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.textSecondary),
      ],
    );
  }

  Widget _buildCycleTrends() {
    return const Text(
      'Sur vos trois derniers cycles complets, un cycle était court et un cycle était long. Consultez le graphique ci-dessous pour voir les tendances relatives à vos cycles.',
      style: TextStyle(color: AppColors.textPrimary, fontSize: 14, height: 1.5),
    );
  }
}
