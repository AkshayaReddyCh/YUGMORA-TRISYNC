// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:yugmora_client/yugmora_client.dart';

import '../catalog/jagathi_demo_repository.dart';
import '../jagathi_theme.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({
    super.key,
    required this.api,
    required this.sessionReady,
    this.appState,
  });

  final Client api;
  final Future<bool> sessionReady;
  final JagathiPrototypeState? appState;

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  late Future<bool> _sessionReady = widget.sessionReady;
  bool _signingOut = false;

  Future<void> _signOut() async {
    setState(() => _signingOut = true);
    try {
      final success = await widget.api.auth.signOutDevice();
      if (!success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Couldn’t end the server session.')),
        );
      }
    } finally {
      if (mounted) setState(() => _signingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(JagathiSpace.xl),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  'Account',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),
              const SizedBox(height: JagathiSpace.xl),
              FutureBuilder<bool>(
                future: _sessionReady,
                builder: (context, snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(
                      child: CircularProgressIndicator(
                        semanticsLabel: 'Checking your session',
                      ),
                    );
                  }
                  if (snapshot.hasError) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Couldn’t read your saved session.'),
                        const SizedBox(height: JagathiSpace.lg),
                        FilledButton(
                          onPressed: () => setState(() {
                            _sessionReady = widget.api.auth.initialize();
                          }),
                          child: const Text('Retry'),
                        ),
                      ],
                    );
                  }
                  return SignInScreen(
                    api: widget.api,
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton.tonal(
                        onPressed: _signingOut ? null : _signOut,
                        child: Text(_signingOut ? 'Signing out…' : 'Sign out'),
                      ),
                    ),
                  );
                },
              ),
              if (widget.appState case final state?) ...[
                const SizedBox(height: JagathiSpace.xl),
                _ProfileAndRoleCard(api: widget.api, appState: state),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileAndRoleCard extends StatefulWidget {
  const _ProfileAndRoleCard({required this.api, required this.appState});

  final Client api;
  final JagathiPrototypeState appState;

  @override
  State<_ProfileAndRoleCard> createState() => _ProfileAndRoleCardState();
}

class _ProfileAndRoleCardState extends State<_ProfileAndRoleCard> {
  late final _bioController = TextEditingController(
    text: widget.appState.profileBio,
  );
  late String _language = widget.appState.preferredLanguage;
  bool _saving = false;

  @override
  void dispose() {
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    setState(() => _saving = true);
    try {
      widget.appState.updateLocalProfile(
        language: _language,
        bio: _bioController.text.trim(),
      );
      if (widget.api.auth.isAuthenticated) {
        await widget.api.userProfile.updateMyProfile(
          preferredLanguage: _language,
          bio: _bioController.text.trim(),
        );
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.api.auth.isAuthenticated
                  ? 'Profile saved to Serverpod.'
                  : 'Profile updated in local preview.',
            ),
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Couldn’t sync profile with the server.'),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.appState,
      builder: (context, _) {
        final activeRole = widget.appState.activeRole;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(JagathiSpace.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Profile & language preference',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    DropdownButtonFormField<String>(
                      initialValue: _language,
                      decoration: const InputDecoration(
                        labelText: 'Preferred language',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'en', child: Text('English (en)')),
                        DropdownMenuItem(value: 'te', child: Text('Telugu (te)')),
                        DropdownMenuItem(value: 'hi', child: Text('Hindi (hi)')),
                        DropdownMenuItem(value: 'mr', child: Text('Marathi (mr)')),
                        DropdownMenuItem(value: 'kn', child: Text('Kannada (kn)')),
                      ],
                      onChanged: (v) {
                        if (v != null) setState(() => _language = v);
                      },
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    TextField(
                      controller: _bioController,
                      minLines: 2,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Bio',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: FilledButton(
                        onPressed: _saving ? null : _saveProfile,
                        child: Text(_saving ? 'Saving…' : 'Save profile'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: JagathiSpace.lg),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(JagathiSpace.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Workspace role preview',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: JagathiSpace.xs),
                    Text(
                      'Switch preview workspace below. Server-side moderation '
                      'actions always enforce database-assigned roles.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.md),
                    RadioGroup<PrototypeRole>(
                      groupValue: activeRole,
                      onChanged: (value) {
                        if (value != null) {
                          widget.appState.setPreviewRole(value);
                        }
                      },
                      child: Column(
                        children: [
                          for (final role in PrototypeRole.values)
                            RadioListTile<PrototypeRole>(
                              contentPadding: EdgeInsets.zero,
                              value: role,
                              title: Text(role.label),
                              subtitle: Text(role.subtitle),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: JagathiSpace.sm),
                    Wrap(
                      spacing: JagathiSpace.sm,
                      runSpacing: JagathiSpace.sm,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(
                            context,
                          ).pushReplacementNamed('/contribute'),
                          icon: const Icon(Icons.mic_none),
                          label: const Text('Open Producer studio'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(
                            context,
                          ).pushReplacementNamed('/moderate'),
                          icon: const Icon(Icons.verified_user_outlined),
                          label: const Text('Open Moderator queue'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class SignInScreen extends StatefulWidget {
  final Client api;
  final Widget child;
  const SignInScreen({super.key, required this.api, required this.child});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _isSignedIn = false;

  @override
  void initState() {
    super.initState();
    widget.api.auth.authInfoListenable.addListener(_updateSignedInState);
    _isSignedIn = widget.api.auth.isAuthenticated;
  }

  @override
  void dispose() {
    widget.api.auth.authInfoListenable.removeListener(_updateSignedInState);
    super.dispose();
  }

  void _updateSignedInState() {
    setState(() {
      _isSignedIn = widget.api.auth.isAuthenticated;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return _isSignedIn
        ? widget.child
        : Center(
            child: SignInWidget(
              client: widget.api,
              onAuthenticated: () {
                if (!context.mounted) return;
                context.showSnackBar(
                  message: 'Signed in.',
                  backgroundColor: colors.primaryContainer,
                  foregroundColor: colors.onPrimaryContainer,
                );
              },
              onError: (_) {
                if (!context.mounted) return;
                context.showSnackBar(
                  message: 'Couldn’t sign in. Try again.',
                  backgroundColor: colors.errorContainer,
                  foregroundColor: colors.onErrorContainer,
                );
              },
            ),
          );
  }
}

extension on BuildContext {
  void showSnackBar({
    required String message,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: foregroundColor)),
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 5),
      ),
    );
  }
}
