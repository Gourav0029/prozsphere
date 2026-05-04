import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/theme.dart';
import '../constants/dummy_data.dart';
import '../widgets/professional_avatar_widget.dart';
import '../widgets/category_card_widget.dart';
import '../widgets/promo_banner_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  int _selectedSubTab = 0;
  String? _expandedSpecialty;

  final List<String> _categories = ["Healthcare", "Legal", "Finance", "Infrastructure"];

  List<String> get _subTabs {
    if (_selectedCategory == 2) {
      return ["Deliverables", "Consultation"];
    }
    return ["In Firm", "Video Consultation"];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // SECTION 1 - Custom App Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bengaluru',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark,
                            ),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.location_on, size: 14, color: AppTheme.primaryColor),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  'Cubbon Park, Vidhana Soudha',
                                  style: GoogleFonts.poppins(
                                    fontSize: 11,
                                    color: AppTheme.textGrey,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.notifications_outlined, color: AppTheme.primaryColor),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),

              // SECTION 2 - Search Bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: AppTheme.textGrey, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Search Specialty...',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppTheme.textGrey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // SECTION 3 - Category Tab Pills
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: List.generate(_categories.length, (index) {
                    final bool isSelected = _selectedCategory == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedCategory = index;
                          _selectedSubTab = 0;
                          _expandedSpecialty = null;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primaryColor : AppTheme.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected ? AppTheme.primaryColor : AppTheme.borderGrey,
                          ),
                        ),
                        child: Text(
                          _categories[index],
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: isSelected ? AppTheme.white : AppTheme.textGrey,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 16),

              // SECTION 4 - Sub-tabs
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: List.generate(_subTabs.length, (index) {
                    final bool isActive = _selectedSubTab == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedSubTab = index;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 24),
                        padding: const EdgeInsets.only(bottom: 6),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isActive ? AppTheme.primaryColor : AppTheme.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Text(
                          _subTabs[index],
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                            color: isActive ? AppTheme.textDark : AppTheme.textGrey,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 24),

              // SECTION 5 - Connected Professionals
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Professionals you have Connected',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 110,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: DummyData.professionals.length,
                  itemBuilder: (context, index) {
                    final prof = DummyData.professionals[index];
                    return Padding(
                      padding: const EdgeInsets.only(right: 16),
                      child: ProfessionalAvatarWidget(
                        name: prof.name,
                        specialty: prof.title,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // SECTION 6 - Category Grid Title
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  _selectedCategory == 0
                      ? 'Find a Doctor for your Health Problem'
                      : _selectedCategory == 2
                          ? 'Find an advisor for your financial problems'
                          : 'Find a professional for your needs',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // SECTION 7 - Category Icon Grid
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  crossAxisCount: 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 0.85,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: (_selectedCategory == 0 ? DummyData.healthcareCategories : DummyData.financeCategories).map((cat) {
                    return CategoryCardWidget(
                      label: cat['name'],
                      icon: cat['icon'],
                      onTap: () {
                        setState(() {
                          if (_expandedSpecialty == cat['name']) {
                            _expandedSpecialty = null;
                          } else {
                            _expandedSpecialty = cat['name'];
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),

              // SECTION 8 - Expanded Sub-category chips
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: _expandedSpecialty != null ? 56 : 0,
                child: _expandedSpecialty != null
                    ? SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          children: (_expandedSpecialty == 'Dermatology'
                                  ? ['Skin', 'Hair', 'Nails', 'Cosmetics', 'Allergy']
                                  : _selectedCategory == 2
                                      ? ['Financial Planning', 'Business Closure', 'Market Analysis', 'Consultation', 'Registration']
                                      : ['General Consult', 'Specialist', 'Follow-up'])
                              .map((chip) {
                            return Padding(
                              padding: const EdgeInsets.only(right: 12),
                              child: OutlinedButton(
                                onPressed: () {
                                  context.push('/home/book');
                                },
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppTheme.primaryColor),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                                ),
                                child: Text(
                                  chip,
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: AppTheme.primaryColor,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              const SizedBox(height: 24),

              // SECTION 9 - Popular Services Banner
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: PromoBannerWidget(),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}


