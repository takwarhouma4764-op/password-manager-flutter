import 'package:flutter/material.dart';
import 'add_platform_sheet.dart';

// ── Data model ─────────────────────────────────────────────────────────────
// A simple class to hold the info for one platform
class PlatformEntry {
  String name;
  String email;
  String password;
  Color avatarColor; // color of the icon circle

  PlatformEntry({
    required this.name,
    required this.email,
    required this.password,
    required this.avatarColor,
  });
}

// ── Page ───────────────────────────────────────────────────────────────────
class PlatformsPage extends StatefulWidget {
  const PlatformsPage({super.key});

  @override
  State<PlatformsPage> createState() => _PlatformsPageState();
}

class _PlatformsPageState extends State<PlatformsPage> {
  // The full list of platforms (hardcoded as starting data)
  final List<PlatformEntry> _allPlatforms = [
    PlatformEntry(
      name: 'Instagram',
      email: 'yourname@email.com',
      password: 'insta_pass_2024',
      avatarColor: const Color(0xFFE1306C),
    ),
    PlatformEntry(
      name: 'GitHub',
      email: 'yourname@email.com',
      password: 'gh_secure_789',
      avatarColor: const Color(0xFF24292E),
    ),
    PlatformEntry(
      name: 'Amazon',
      email: 'yourname@email.com',
      password: 'amzn_shop_456',
      avatarColor: const Color(0xFFFF9900),
    ),
    PlatformEntry(
      name: 'Netflix',
      email: 'yourname@email.com',
      password: 'nflx_stream_321',
      avatarColor: const Color(0xFFE50914),
    ),
    PlatformEntry(
      name: 'Spotify',
      email: 'yourname@email.com',
      password: 'spot_music_111',
      avatarColor: const Color(0xFF1DB954),
    ),
  ];

  // The filtered list shown on screen (changes when user types in search)
  List<PlatformEntry> _filteredPlatforms = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // At start, show all platforms
    _filteredPlatforms = List.from(_allPlatforms);

    // Every time the search text changes, call _filterList()
    _searchController.addListener(_filterList);
  }

  void _filterList() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredPlatforms = _allPlatforms
          .where((p) => p.name.toLowerCase().contains(query))
          .toList();
    });
  }

  // Opens the bottom sheet to add a new platform
  void _openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // allows sheet to grow when keyboard opens
      backgroundColor: Colors.transparent,
      builder: (context) => AddPlatformSheet(
        onSave: (name, email, password) {
          // When user taps Save, we add the new platform to our list
          setState(() {
            _allPlatforms.add(
              PlatformEntry(
                name: name,
                email: email,
                password: password,
                avatarColor: const Color(0xFF2D6A4F), // default green for new entries
              ),
            );
            _filterList(); // refresh the displayed list
          });
        },
      ),
    );
  }

  // Opens a detail dialog when the user taps a platform card
  void _showDetails(PlatformEntry platform) {
    showDialog(
      context: context,
      builder: (context) => _PlatformDetailDialog(platform: platform),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),

      // ── App bar ──
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F0),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false, // no back arrow (user is logged in)
        title: const Text(
          'My Vault',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1A1A1A),
            letterSpacing: -0.4,
          ),
        ),
        actions: [
          // Small lock icon in the top right corner
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE8E8E8)),
              ),
              child: const Icon(
                Icons.lock_outline_rounded,
                size: 18,
                color: Color(0xFF2D6A4F),
              ),
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            // ── Subtitle / count ──
            Text(
              '${_allPlatforms.length} platforms saved',
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF999999),
              ),
            ),

            const SizedBox(height: 16),

            // ── Search bar ──
            TextField(
              controller: _searchController,
              style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A1A)),
              decoration: InputDecoration(
                hintText: 'Search a platform...',
                hintStyle: const TextStyle(color: Color(0xFFBBBBBB), fontSize: 14),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: Color(0xFFAAAAAA),
                  size: 20,
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFE8E8E8)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFE8E8E8)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFF2D6A4F),
                    width: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ── Platform list ──
            Expanded(
              child: _filteredPlatforms.isEmpty
                  // Empty state message when nothing matches the search
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off_rounded,
                              size: 40, color: Color(0xFFCCCCCC)),
                          SizedBox(height: 12),
                          Text(
                            'No platforms found',
                            style: TextStyle(
                              color: Color(0xFFAAAAAA),
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      itemCount: _filteredPlatforms.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final platform = _filteredPlatforms[index];
                        return _PlatformCard(
                          platform: platform,
                          onTap: () => _showDetails(platform),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // ── Floating Action Button (the + button) ──
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddSheet,
        backgroundColor: const Color(0xFF2D6A4F),
        foregroundColor: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.add_rounded, size: 26),
      ),
    );
  }
}

// ── Platform Card Widget ───────────────────────────────────────────────────
// A separate widget for each card in the list
class _PlatformCard extends StatelessWidget {
  final PlatformEntry platform;
  final VoidCallback onTap;

  const _PlatformCard({required this.platform, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFF0F0F0)),
        ),
        child: Row(
          children: [
            // Colored circle with the first letter of the platform name
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: platform.avatarColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  platform.name[0].toUpperCase(), // first letter
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: platform.avatarColor,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 14),

            // Name and email
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    platform.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    platform.email,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF999999),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // Arrow icon on the right
            const Icon(
              Icons.chevron_right_rounded,
              color: Color(0xFFCCCCCC),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Platform Detail Dialog ─────────────────────────────────────────────────
// Shows when the user taps a platform card
class _PlatformDetailDialog extends StatefulWidget {
  final PlatformEntry platform;

  const _PlatformDetailDialog({required this.platform});

  @override
  State<_PlatformDetailDialog> createState() => _PlatformDetailDialogState();
}

class _PlatformDetailDialogState extends State<_PlatformDetailDialog> {
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: widget.platform.avatarColor.withOpacity(0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      widget.platform.name[0].toUpperCase(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: widget.platform.avatarColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.platform.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),
            const Divider(height: 1, color: Color(0xFFF0F0F0)),
            const SizedBox(height: 20),

            // Email row
            _DetailRow(label: 'Email / Username', value: widget.platform.email),

            const SizedBox(height: 16),

            // Password row with show/hide toggle
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Password',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF999999),
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        _showPassword
                            ? widget.platform.password
                            : '•' * widget.platform.password.length,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF1A1A1A),
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() => _showPassword = !_showPassword),
                      child: Text(
                        _showPassword ? 'Hide' : 'Show',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF2D6A4F),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 28),

            // Close button
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2D6A4F),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Close',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Small reusable widget to display one label + value pair
class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Color(0xFF999999),
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(fontSize: 15, color: Color(0xFF1A1A1A)),
        ),
      ],
    );
  }
}
