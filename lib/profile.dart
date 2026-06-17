import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Image Paths (can be assets or URLs)
  String _bgImage = 'assets/images/David.jpg';
  String _avatarImage = 'assets/images/image.jpg';

  // Profile Information
  String _name = 'Pukkapon Kaewkum';
  String _alias = 'D-RUNNER';
  String _bio = 'นักศึกษาสาขาวิทยาการคอมพิวเตอร์ | Netrunner Specialist';
  String _occupation = 'Netrunner';
  int _streetCred = 42;

  // Attributes / Stats
  double _body = 12.0;
  double _reflexes = 18.0;
  double _techAbility = 20.0;
  double _intelligence = 16.0;
  double _cool = 14.0;

  // Cyberware Status
  bool _hasSandevistan = true;
  bool _hasMantisBlades = false;
  bool _hasCyberdeck = true;

  // RAM Capacity
  final int _maxRam = 16;
  int _currentRam = 12;

  // Pre-configured options for quick changes
  final List<String> _bgPresets = [
    'assets/images/David.jpg',
    'https://images.unsplash.com/photo-1542838132-92c53300491e?w=800', // Neon City Alley
    'https://images.unsplash.com/photo-1515621061946-eff1c2a352bd?w=800', // Abstract Cyber Red
    'https://images.unsplash.com/photo-1601042879364-f3947d3f9c16?w=800', // Tokyo Neon
  ];

  final List<String> _avatarPresets = [
    'https://images.unsplash.com/photo-1578632767115-351597cf2477?w=500', // Anime Cyber
    'https://api.dicebear.com/7.x/bottts/svg?seed=cyber1', // Cyber Robot 1
    'https://api.dicebear.com/7.x/bottts/svg?seed=cyber2', // Cyber Robot 2
    'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=500', // Abstract Neon Wave
  ];

  ImageProvider _getImageProvider(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return NetworkImage(path);
    } else {
      return AssetImage(path);
    }
  }

  void _showImageSelectorDialog({
    required String title,
    required List<String> presets,
    required String currentValue,
    required Function(String) onSelected,
  }) {
    final TextEditingController urlController = TextEditingController(
      text: currentValue.startsWith('http') ? currentValue : '',
    );

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0C0C0F),
          shape: Border.all(color: const Color(0xFFFFE600), width: 2),
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFFFFE600),
              fontFamily: 'monospace',
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PASTE IMAGE URL / วาง URL รูปภาพ:',
                  style: TextStyle(
                    color: Color(0xFF00FF9C),
                    fontSize: 12,
                    fontFamily: 'monospace',
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: urlController,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'monospace',
                  ),
                  decoration: const InputDecoration(
                    hintText: 'https://...',
                    hintStyle: TextStyle(color: Colors.grey),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFF00FF9C)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xFFFFE600)),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'SELECT PRESET / เลือกจากระบบ:',
                  style: TextStyle(
                    color: Color(0xFF00FF9C),
                    fontSize: 12,
                    fontFamily: 'monospace',
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 80,
                  width: 300,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: presets.length,
                    itemBuilder: (context, index) {
                      final preset = presets[index];
                      return GestureDetector(
                        onTap: () {
                          onSelected(preset);
                          Navigator.pop(context);
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          width: 80,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: currentValue == preset
                                  ? const Color(0xFFFFE600)
                                  : Colors.transparent,
                              width: 2,
                            ),
                            image: DecorationImage(
                              image: _getImageProvider(preset),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'CANCEL',
                style: TextStyle(
                  color: Color(0xFFFF0055),
                  fontFamily: 'monospace',
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFE600),
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                if (urlController.text.isNotEmpty) {
                  onSelected(urlController.text);
                }
                Navigator.pop(context);
              },
              child: const Text(
                'APPLY',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showEditProfileDialog() {
    final TextEditingController nameCtrl = TextEditingController(text: _name);
    final TextEditingController aliasCtrl = TextEditingController(text: _alias);
    final TextEditingController bioCtrl = TextEditingController(text: _bio);
    String selectedOcc = _occupation;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF0C0C0F),
              shape: Border.all(color: const Color(0xFFFFE600), width: 2),
              title: const Text(
                'UPDATE USER DATA // แก้ไขข้อมูล',
                style: TextStyle(
                  color: Color(0xFFFFE600),
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameCtrl,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'NAME / ชื่อ',
                        labelStyle: TextStyle(color: Color(0xFF00FF9C)),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFFFE600)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: aliasCtrl,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'ALIAS / ฉายา',
                        labelStyle: TextStyle(color: Color(0xFF00FF9C)),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFFFE600)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedOcc,
                      dropdownColor: const Color(0xFF0C0C0F),
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'ROLE / บทบาท',
                        labelStyle: TextStyle(color: Color(0xFF00FF9C)),
                      ),
                      items:
                          ['Netrunner', 'Solo', 'Techie', 'Nomad', 'Street Kid']
                              .map(
                                (role) => DropdownMenuItem(
                                  value: role,
                                  child: Text(role),
                                ),
                              )
                              .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() {
                            selectedOcc = val;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: bioCtrl,
                      maxLines: 3,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'BIO / ประวัติย่อ',
                        labelStyle: TextStyle(color: Color(0xFF00FF9C)),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFFFE600)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'CANCEL',
                    style: TextStyle(
                      color: Color(0xFFFF0055),
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFE600),
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    setState(() {
                      _name = nameCtrl.text;
                      _alias = aliasCtrl.text;
                      _bio = bioCtrl.text;
                      _occupation = selectedOcc;
                    });
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'SAVE',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ============================================
            // Header Banner / Background Image Container
            // ============================================
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 240,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: const Border(
                      bottom: BorderSide(color: Color(0xFFFFE600), width: 3),
                    ),
                    image: DecorationImage(
                      image: _getImageProvider(_bgImage),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withValues(alpha: 0.2),
                          Colors.black.withValues(alpha: 0.7),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ),
                // Button to change background
                Positioned(
                  top: 40,
                  right: 16,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black.withValues(alpha: 0.7),
                      foregroundColor: const Color(0xFFFFE600),
                      side: const BorderSide(
                        color: Color(0xFFFFE600),
                        width: 1,
                      ),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    icon: const Icon(Icons.edit, size: 14),
                    label: const Text(
                      'EDIT BG',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                    onPressed: () {
                      _showImageSelectorDialog(
                        title: 'CHANGE BACKGROUND // พื้นหลัง',
                        presets: _bgPresets,
                        currentValue: _bgImage,
                        onSelected: (newPath) {
                          setState(() {
                            _bgImage = newPath;
                          });
                        },
                      );
                    },
                  ),
                ),
                // Avatar (Overlap bottom of banner)
                Positioned(
                  bottom: -60,
                  left: screenWidth / 2 - 60,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Glow outer shape (Hexagon feel using Container border)
                      Container(
                        width: 124,
                        height: 124,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF00FF9C),
                            width: 3,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0xFF00FF9C),
                              blurRadius: 15,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                      ),
                      // Main Avatar
                      GestureDetector(
                        onTap: () {
                          _showImageSelectorDialog(
                            title: 'CHANGE AVATAR // รูปโปรไฟล์',
                            presets: _avatarPresets,
                            currentValue: _avatarImage,
                            onSelected: (newPath) {
                              setState(() {
                                _avatarImage = newPath;
                              });
                            },
                          );
                        },
                        child: CircleAvatar(
                          radius: 58,
                          backgroundColor: Colors.black,
                          backgroundImage: _getImageProvider(_avatarImage),
                        ),
                      ),
                      // Small Edit Icon overlay on avatar
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFE600),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 70),

            // ============================================
            // Cyberpunk Identity Panel
            // ============================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Alias Glow
                  Text(
                    '// ${_alias.toUpperCase()}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF00FF9C),
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                      letterSpacing: 2,
                      shadows: [
                        Shadow(color: Color(0xFF00FF9C), blurRadius: 10),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Name
                  Text(
                    _name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFE600),
                      shadows: [
                        Shadow(
                          color: Color(0xFFFFE600),
                          blurRadius: 15,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Occupation Tag
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF00FF9C).withValues(alpha: 0.1),
                      border: Border.all(
                        color: const Color(0xFF00FF9C),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      _occupation.toUpperCase(),
                      style: const TextStyle(
                        color: Color(0xFF00FF9C),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Bio
                  Text(
                    _bio,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Interactive Quick Edit Button
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFFE600),
                      side: const BorderSide(
                        color: Color(0xFFFFE600),
                        width: 1.5,
                      ),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                    ),
                    icon: const Icon(Icons.tune),
                    label: const Text(
                      'EDIT PROFILE DETAILS // แก้ไขข้อมูล',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'monospace',
                      ),
                    ),
                    onPressed: _showEditProfileDialog,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // ============================================
            // Cyber HUD Stats & Level Systems
            // ============================================
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0A0A0D),
                border: Border.all(color: const Color(0xFF00FF9C), width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'STREET CRED // ชื่อเสียง',
                        style: TextStyle(
                          color: Color(0xFFFFE600),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.remove,
                              color: Color(0xFFFFE600),
                              size: 16,
                            ),
                            onPressed: () {
                              if (_streetCred > 1) {
                                setState(() {
                                  _streetCred--;
                                });
                              }
                            },
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'LEVEL $_streetCred',
                            style: const TextStyle(
                              color: Color(0xFFFFE600),
                              fontWeight: FontWeight.bold,
                              fontFamily: 'monospace',
                            ),
                          ),
                          const SizedBox(width: 4),
                          IconButton(
                            constraints: const BoxConstraints(),
                            padding: EdgeInsets.zero,
                            icon: const Icon(
                              Icons.add,
                              color: Color(0xFFFFE600),
                              size: 16,
                            ),
                            onPressed: () {
                              if (_streetCred < 50) {
                                setState(() {
                                  _streetCred++;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Street Cred Progress bar
                  Stack(
                    children: [
                      Container(
                        height: 12,
                        width: double.infinity,
                        color: Colors.grey.withValues(alpha: 0.2),
                      ),
                      FractionallySizedBox(
                        widthFactor: _streetCred / 50.0,
                        child: Container(
                          height: 12,
                          color: const Color(0xFFFFE600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'REP PROGRESS',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 8,
                          fontFamily: 'monospace',
                        ),
                      ),
                      Text(
                        '${(_streetCred / 50.0 * 100).toInt()}% TO NEXT LEVEL',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 8,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // RAM Deck Status
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'CYBERDECK RAM // หน่วยความจำ',
                        style: TextStyle(
                          color: Color(0xFF00FF9C),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                        ),
                      ),
                      Text(
                        '$_currentRam / $_maxRam GB',
                        style: const TextStyle(
                          color: Color(0xFF00FF9C),
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // RAM block indicators
                  Row(
                    children: List.generate(_maxRam, (index) {
                      final bool isActive = index < _currentRam;
                      return Expanded(
                        child: Container(
                          height: 16,
                          margin: const EdgeInsets.symmetric(horizontal: 1.5),
                          decoration: BoxDecoration(
                            color: isActive
                                ? const Color(0xFF00FF9C)
                                : Colors.grey.withValues(alpha: 0.1),
                            border: Border.all(
                              color: isActive
                                  ? Colors.transparent
                                  : Colors.grey.withValues(alpha: 0.3),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.remove_circle_outline,
                          color: Color(0xFFFF0055),
                        ),
                        onPressed: () {
                          if (_currentRam > 0) {
                            setState(() {
                              _currentRam--;
                            });
                          }
                        },
                      ),
                      const Text(
                        'USE RAM',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontFamily: 'monospace',
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.add_circle_outline,
                          color: Color(0xFF00FF9C),
                        ),
                        onPressed: () {
                          if (_currentRam < _maxRam) {
                            setState(() {
                              _currentRam++;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // ============================================
            // Attribute Sliders (Interactive Stats)
            // ============================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '// ATTRIBUTE MATRIX // สเตตัส',
                    style: TextStyle(
                      color: Color(0xFFFFE600),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const Divider(color: Color(0xFFFFE600), thickness: 1.5),
                  const SizedBox(height: 12),

                  _buildStatSlider('BODY / ร่างกาย', _body, 3, 20, (val) {
                    setState(() {
                      _body = val;
                    });
                  }),
                  _buildStatSlider('REFLEXES / ตอบสนอง', _reflexes, 3, 20, (
                    val,
                  ) {
                    setState(() {
                      _reflexes = val;
                    });
                  }),
                  _buildStatSlider(
                    'TECH ABILITY / ความคิดสร้างสรรค์',
                    _techAbility,
                    3,
                    20,
                    (val) {
                      setState(() {
                        _techAbility = val;
                      });
                    },
                  ),
                  _buildStatSlider(
                    'INTELLIGENCE / ความฉลาด',
                    _intelligence,
                    3,
                    20,
                    (val) {
                      setState(() {
                        _intelligence = val;
                      });
                    },
                  ),
                  _buildStatSlider('COOL / ควบคุมอารมณ์', _cool, 3, 20, (val) {
                    setState(() {
                      _cool = val;
                    });
                  }),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // ============================================
            // Cybernetic Implants / Toggles
            // ============================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '// IMPLANT SYSTEM STATUS // ไซเบอร์แวร์',
                    style: TextStyle(
                      color: Color(0xFF00FF9C),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const Divider(color: Color(0xFF00FF9C), thickness: 1.5),
                  const SizedBox(height: 12),

                  _buildImplantToggle(
                    title: 'SANDEVISTAN OS',
                    subtitle: 'Slows down time by 80% when activated.',
                    value: _hasSandevistan,
                    onChanged: (val) {
                      setState(() {
                        _hasSandevistan = val;
                      });
                    },
                  ),
                  _buildImplantToggle(
                    title: 'MANTIS BLADES',
                    subtitle: 'High-speed slice-and-dice arm cyberware.',
                    value: _hasMantisBlades,
                    onChanged: (val) {
                      setState(() {
                        _hasMantisBlades = val;
                      });
                    },
                  ),
                  _buildImplantToggle(
                    title: 'MILITECH CYBERDECK',
                    subtitle: 'High capacity buffer for netrunning quickhacks.',
                    value: _hasCyberdeck,
                    onChanged: (val) {
                      setState(() {
                        _hasCyberdeck = val;
                      });
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildStatSlider(
    String title,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '${value.toInt()} / ${max.toInt()}',
                style: const TextStyle(
                  color: Color(0xFFFFE600),
                  fontFamily: 'monospace',
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFFFFE600),
              inactiveTrackColor: Colors.grey.withValues(alpha: 0.2),
              thumbColor: const Color(0xFFFFE600),
              overlayColor: const Color(0xFFFFE600).withValues(alpha: 0.2),
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImplantToggle({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: value
            ? const Color(0xFF00FF9C).withValues(alpha: 0.05)
            : Colors.transparent,
        border: Border.all(
          color: value
              ? const Color(0xFF00FF9C)
              : Colors.grey.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: value ? const Color(0xFF00FF9C) : Colors.white,
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(color: Colors.grey[600], fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: const Color(0xFF00FF9C),
            inactiveThumbColor: Colors.grey,
            inactiveTrackColor: Colors.grey.withValues(alpha: 0.2),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
