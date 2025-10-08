import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../data/models/user_profile.dart';
import '../../data/models/booking.dart';
import '../providers/profile_providers.dart';
import '../../../../app/theme/design_tokens.dart';
import 'package:tripavail_flutter/shared/widgets/buttons/ta_button.dart';
import '../../../partner/presentation/providers/partner_mode_provider.dart';

class TravelerProfilePage extends ConsumerStatefulWidget {
  const TravelerProfilePage({super.key});

  @override
  ConsumerState<TravelerProfilePage> createState() => _TravelerProfilePageState();
}

class _TravelerProfilePageState extends ConsumerState<TravelerProfilePage>
    with SingleTickerProviderStateMixin {
  bool isEditing = false;
  bool showPhotoOptions = false;
  bool _saving = false;

  late AnimationController _animationController;

  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _bioController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _toggleEdit() {
    setState(() {
      isEditing = !isEditing;
      if (isEditing) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildPhotoOptionsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    final bookingsAsync = ref.watch(bookingsProvider);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isEditing ? LucideIcons.x : LucideIcons.edit),
            onPressed: _toggleEdit,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(userProfileProvider);
          ref.invalidate(bookingsProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: profileAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (error, stack) => _buildErrorState(error),
            data: (profile) => _buildProfileContent(profile, bookingsAsync.value, theme, colorScheme),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState(Object error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.alertCircle, size: 64, color: Theme.of(context).colorScheme.error),
          const SizedBox(height: 16),
          Text('Failed to load profile', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(error.toString(), style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 16),
          TAButtons.traveler(
            onPressed: () => ref.invalidate(userProfileProvider),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileContent(UserProfile? profile, List<Booking>? bookings, ThemeData theme, ColorScheme colorScheme) {
    final displayName = profile?.name ?? 'Maria Rodriguez';
    final displayEmail = profile?.email ?? 'maria.rodriguez@gmail.com';
    final displayPhone = profile?.phoneNumber ?? '+92 300 1234567';
    final displayLocation = profile?.fullLocation ?? 'Lahore, Pakistan';
    final displayBio = profile?.bio.isNotEmpty == true
        ? profile!.bio
        : 'Travel enthusiast exploring the world, one destination at a time 🌍✈️';

    if (isEditing && _nameController.text.isEmpty) {
      _nameController.text = displayName;
      _emailController.text = displayEmail;
      _phoneController.text = displayPhone;
      _bioController.text = displayBio;
    }

    return Column(
      children: [
        _buildProfileHeader(displayName, displayBio, profile, theme, colorScheme),
        const SizedBox(height: 24),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
          child: isEditing
        ? _buildEditForm(displayName, displayEmail, displayPhone, displayBio, theme, colorScheme)
              : _buildProfileView(displayName, displayEmail, displayPhone, displayLocation, profile, theme, colorScheme),
        ),
        const SizedBox(height: 24),
        if (!isEditing) _buildPaymentMethods(theme, colorScheme),
        if (!isEditing) _buildAccountSecurity(theme),
      ],
    );
  }

  Widget _buildProfileHeader(String name, String bio, UserProfile? profile, ThemeData theme, ColorScheme colorScheme) {
    final isPartner = ref.read(partnerModeProvider);
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: TAGradients.linear(isPartner ? TAGradients.partner : TAGradients.rosePrimary),
        borderRadius: BorderRadius.circular(16),
        boxShadow: TAShadows.card2,
      ),
      child: Stack(
        children: [
          // Glass overlay for premium feel
          Container(
            decoration: Theme.of(context).brightness == Brightness.dark
                ? TAGradients.glassDark(radius: 16)
                : TAGradients.glassLight(radius: 16),
          ),
          // Bottom fade to blend into content
          Positioned.fill(
            child: IgnorePointer(
              ignoring: true,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.10),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  backgroundImage: profile?.avatar.isNotEmpty == true ? NetworkImage(profile!.avatar) : null,
                  child: profile?.avatar.isEmpty != false
                      ? Text(
                          name[0].toUpperCase(),
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onSurface,
                          ),
                        )
                      : null,
                ),
                Container(
                  decoration: BoxDecoration(color: colorScheme.onSurface.withValues(alpha: 0.6), shape: BoxShape.circle),
                  child: IconButton(
                    icon: Icon(LucideIcons.camera, color: colorScheme.surface, size: 16),
                    onPressed: _showPhotoOptions,
                    padding: const EdgeInsets.all(6),
                    constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(name,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center),
                const SizedBox(width: 6),
                const Icon(Icons.verified_rounded, color: Colors.white, size: 18),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              bio,
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 4),
            Text('Member since Jan 2024', style: theme.textTheme.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.8))),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Profile completion', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500, color: Colors.white)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(8)),
                  child: Text('85%', style: theme.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600, color: Colors.white)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: 0.85,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
              borderRadius: BorderRadius.circular(4),
              minHeight: 6,
            ),
          ],
        ),
      ),
      ],
      ),
    );
  }

  Widget _buildProfileView(String name, String email, String phone, String location, UserProfile? profile, ThemeData theme, ColorScheme colorScheme) {
    return Column(
      key: const ValueKey('profile_view'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            boxShadow: TAShadows.card2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Using theme defaults; styles inherit from Theme
              const Text('About Me', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
        Text(profile?.bio.isNotEmpty == true
          ? profile!.bio
                  : 'Travel enthusiast exploring the world one destination at a time ✈️',
                  style: const TextStyle(fontSize: 14, height: 1.4)),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Container(
          decoration: BoxDecoration(color: colorScheme.surface, borderRadius: BorderRadius.circular(12), boxShadow: TAShadows.card2),
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Contact Info', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                ),
              ),
              Divider(height: 1, color: colorScheme.outlineVariant, thickness: 0.5),
              _buildSimpleInfoTile(icon: LucideIcons.mail, value: email, label: 'Email', isVerified: true, showDivider: true),
              _buildSimpleInfoTile(icon: LucideIcons.phone, value: phone, label: 'Phone', isVerified: false, prefixTag: 'PK', showDivider: true),
              _buildSimpleInfoTile(icon: LucideIcons.mapPin, value: 'Lahore, Pakistan', label: 'City', isVerified: false, showDivider: true),
              _buildSimpleInfoTile(icon: LucideIcons.calendar, value: 'May 15, 1992', label: 'Date of Birth', isVerified: true, showDivider: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEditForm(String currentName, String currentEmail, String currentPhone, String currentBio, ThemeData theme, ColorScheme colorScheme) {
    return Form(
      key: _formKey,
      child: Column(
        key: const ValueKey('profile_edit'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Edit Profile', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          _buildInputField('Full Name', _nameController, LucideIcons.user),
          _buildInputField('Bio', _bioController, LucideIcons.fileText, maxLines: 2),
          _buildInputField('Email', _emailController, LucideIcons.mail),
          _buildInputField('Phone', _phoneController, LucideIcons.phone),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _saving ? null : _saveProfile,
                  icon: const Icon(LucideIcons.check),
                  label: _saving ? const Text('Saving...') : const Text('Save Changes'),
                  style: FilledButton.styleFrom(backgroundColor: Colors.pink, padding: EdgeInsets.symmetric(vertical: 16)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _saving ? null : _cancelEdit,
                  icon: const Icon(LucideIcons.x),
                  label: const Text('Cancel'),
                  style: OutlinedButton.styleFrom(padding: EdgeInsets.symmetric(vertical: 16)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, TextEditingController controller, IconData icon, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Theme.of(context).colorScheme.surface,
        ),
        validator: (value) {
          final v = value?.trim() ?? '';
          if (v.isEmpty) return '$label is required';
          if (label == 'Email') {
            final emailRe = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
            if (!emailRe.hasMatch(v)) return 'Please enter a valid email';
          }
          if (label == 'Phone') {
            final phoneRe = RegExp(r'^[+0-9][0-9\s\-]{6,}$');
            if (!phoneRe.hasMatch(v)) return 'Please enter a valid phone number';
          }
          return null;
        },
      ),
    );
  }

  Widget _buildSimpleInfoTile({
    required IconData icon,
    required String value,
    required String label,
    required bool isVerified,
    required bool showDivider,
    String? prefixTag,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, size: 20, color: Colors.grey[600]),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        if (prefixTag != null) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(6)),
                            child: Text(prefixTag, style: TextStyle(fontSize: 12, color: Colors.grey[700], fontWeight: FontWeight.w500)),
                          ),
                          const SizedBox(width: 6),
                        ],
                        Expanded(
                          child: Text(
                            value,
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _verificationChip(isVerified),
            ],
          ),
        ),
        if (showDivider)
          Divider(height: 1, color: Colors.grey[200], indent: 52),
      ],
    );
  }

  Widget _buildPaymentMethods(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment Methods', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600, color: colorScheme.onSurface)),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(color: colorScheme.surface, borderRadius: BorderRadius.circular(12), boxShadow: TAShadows.card2),
          child: Column(
            children: [
              _buildPaymentTile('Mobile Wallets', 'EasyPaisa, JazzCash & more', LucideIcons.smartphone, showDivider: true),
              _buildPaymentTile('Cards', 'Debit & Credit Cards', LucideIcons.creditCard, showDivider: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentTile(String title, String subtitle, IconData icon, {required bool showDivider}) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, color: Theme.of(context).colorScheme.onSurfaceVariant, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 2),
                    Text(subtitle, style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
              Icon(LucideIcons.chevronRight, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, color: Theme.of(context).colorScheme.outlineVariant, indent: 52),
      ],
    );
  }

  Widget _buildAccountSecurity(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        Container(
          decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(12), boxShadow: TAShadows.card2),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Text('Account Security', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              ),
              Divider(height: 1, color: Theme.of(context).colorScheme.outlineVariant, thickness: 0.5),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(LucideIcons.lock, color: Theme.of(context).colorScheme.primary),
                  title: const Text('Change Password'),
                  subtitle: Text('Update your account password', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
                  trailing: Icon(LucideIcons.chevronRight, color: Theme.of(context).colorScheme.onSurfaceVariant),
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _verificationChip(bool verified) {
    final cs = Theme.of(context).colorScheme;
    final bg = verified ? cs.successColor.withValues(alpha: 0.12) : cs.surfaceContainerHighest;
    final fg = verified ? cs.successColor : cs.onSurfaceVariant;
    final text = verified ? 'Verified' : 'Not verified';
    final icon = verified ? Icons.check_circle_rounded : Icons.info_outline_rounded;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 12, color: fg, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildPhotoOptionsSheet() {
    return Container(
      margin: const EdgeInsets.all(16),
  decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(20)),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(2)),
            ),
            ListTile(leading: const Icon(LucideIcons.camera), title: const Text('Take Photo'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(LucideIcons.image), title: const Text('Choose from Gallery'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(LucideIcons.trash2), title: const Text('Remove Photo'), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(LucideIcons.x), title: const Text('Cancel'), onTap: () => Navigator.pop(context)),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProfile() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final repo = ref.read(profileRepositoryProvider);
    // Build updated profile from current fetched value, falling back to defaults
    final current = ref.read(userProfileProvider).value ?? const UserProfile(
      id: 'u1',
      name: 'Maria Rodriguez',
      email: 'maria.rodriguez@gmail.com',
      phoneNumber: '+92 300 1234567',
      fullLocation: 'Lahore, Pakistan',
      avatar: '',
      bio: 'Travel enthusiast exploring the world, one destination at a time 🌍✈️',
    );
    final updated = current.copyWith(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      bio: _bioController.text.trim(),
    );
    setState(() => _saving = true);
    await repo.saveProfile(updated);
    ref.invalidate(userProfileProvider);
    setState(() => _saving = false);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated')),
      );
      _toggleEdit();
    }
  }

  void _cancelEdit() {
    final current = ref.read(userProfileProvider).value;
    if (current != null) {
      _nameController.text = current.name;
      _emailController.text = current.email;
      _phoneController.text = current.phoneNumber;
      _bioController.text = current.bio.isNotEmpty
          ? current.bio
          : 'Travel enthusiast exploring the world, one destination at a time 🌍✈️';
    }
    _toggleEdit();
  }
}
