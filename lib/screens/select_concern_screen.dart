import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';

class SelectConcernScreen extends StatefulWidget {
  static const routeName = '/select-concern';

  @override
  _SelectConcernScreenState createState() => _SelectConcernScreenState();
}

class _SelectConcernScreenState extends State<SelectConcernScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> topConcerns = [
    {
      'image': 'assets/images/noun-hypertension.png',
      'label': 'Diabetes',
    },
    {
      'image': 'assets/images/Group1.png',
      'label': 'Obesity',
    },
    {
      'image': 'assets/images/Group3.png',
      'label': 'Hypertension',
    },

    {
      'image': 'assets/images/Diabetes.png',
      'label': 'Diabetes',
    },
    {
      'image': 'assets/images/Group3.png',
      'label': 'Obesity',
    },
    {
      'image': 'assets/images/noun-hypertension.png',
      'label': 'Hypertension',
    },
    {
      'image': 'assets/images/Group4.png',
      'label': 'Rubella',
    },
    {
      'image': 'assets/images/Group.png',
      'label': 'Hypothermia',
    },
    {
      'image': 'assets/images/Group5.png',
      'label': 'Frostbite',
    },
    {
      'image': 'assets/images/Diabetes.png',
      'label': 'Concern 7',
    },
    {
      'image': 'assets/images/Group2.png',
      'label': 'Concern 8',
    },
    {
      'image': 'assets/images/Group6.png',
      'label': 'Concern 9',
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F8F6),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverAppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              title: Text(
                'Select Concern',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              ),
              centerTitle: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  width: 360,
                  height: 180,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/Frame.png'),
                      fit: BoxFit.cover,
                      onError: (exception, stackTrace) {
                        // Fallback gradient if image not found
                      },
                    ),
                  ),
                ),
              ),
              expandedHeight: 180,
            ),
            // Content
            SliverPadding(
              padding: EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  // Top Concerns Title
                  Text(
                    'Top Concerns',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),

                  // Top Concerns Grid
                  GridView.count(
                    crossAxisCount: 3,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    children: List.generate(topConcerns.length, (index) {
                      return _ConcernCard(concern: topConcerns[index]);
                    }),
                  ),
                  SizedBox(height: 24),

                  // All Concerns Title
                  Text(
                    'All Concerns',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 12),

                  SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        width: 360,
        height: 77,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _BottomNavItem(
              image: 'assets/images/home.png',
              label: 'Home',
              isSelected: _selectedIndex == 0,
              onTap: () {
                setState(() => _selectedIndex = 0);
              },
            ),
            _BottomNavItem(
              image: 'assets/images/Store.png',
              label: 'Shop',
              isSelected: _selectedIndex == 1,
              onTap: () {
                setState(() => _selectedIndex = 1);
              },
            ),
            _BottomNavItem(
              image: 'assets/images/Consult.png',
              label: 'Consult',
              isSelected: _selectedIndex == 2,
              onTap: () {
                setState(() => _selectedIndex = 2);
              },
            ),
            _BottomNavItem(
              image: 'assets/images/Forum.png',
              label: 'Forum',
              isSelected: _selectedIndex == 3,
              onTap: () {
                setState(() => _selectedIndex = 3);
              },
            ),
            _BottomNavItem(
              image: 'assets/images/Bulletin.png',
              label: 'Bulletin',
              isSelected: _selectedIndex == 4,
              onTap: () {
                setState(() => _selectedIndex = 4);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ConcernCard extends StatelessWidget {
  final Map<String, dynamic> concern;

  const _ConcernCard({required this.concern});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/home');
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Color(0xFF355E3B).withOpacity(0.08),
              shape: BoxShape.circle,
              border: Border.all(
                color: Color(0xFF355E3B).withOpacity(0.15),
                width: 1.5,
              ),
            ),
            child: Center(
              child: Image.asset(
                concern['image'] as String,
                width: 34,
                height: 34,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.image_not_supported,
                    color: Color(0xFF355E3B),
                    size: 34,
                  );
                },
              ),
            ),
          ),
          SizedBox(height: 12),
          Text(
            concern['label'] as String,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final String image;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.image,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            image,
            width: 25.8,
            height: 25.8,
            color: isSelected ? Color(0xFF355E3B) : Colors.grey,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.error,
                size: 25.8,
                color: isSelected ? Color(0xFF355E3B) : Colors.grey,
              );
            },
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: isSelected ? Color(0xFF355E3B) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
