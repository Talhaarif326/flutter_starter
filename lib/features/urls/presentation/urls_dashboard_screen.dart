import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_shortener_client/core/constants/app_constants.dart';
import 'package:url_shortener_client/core/theme/app_colors.dart';
import 'package:url_shortener_client/features/auth/presentation/auth_bloc.dart';
import 'package:url_shortener_client/features/urls/domain/url_entity.dart';
import 'package:url_shortener_client/features/urls/presentation/urls_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlsDashboardScreen extends StatefulWidget {
  const UrlsDashboardScreen({super.key});

  @override
  State<UrlsDashboardScreen> createState() => _UrlsDashboardScreenState();
}

class _UrlsDashboardScreenState extends State<UrlsDashboardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _urlController = TextEditingController();

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  void _shorten() {
    if (!_formKey.currentState!.validate()) return;
    context.read<UrlsBloc>().add(
      UrlShortenRequested(_urlController.text.trim()),
    );
  }

  String? _validateUrl(String? value) {
    final candidate = value?.trim() ?? '';
    final uri = Uri.tryParse(candidate);
    if (uri == null ||
        !uri.hasAuthority ||
        uri.host.isEmpty ||
        !const ['http', 'https'].contains(uri.scheme)) {
      return 'Enter a valid URL starting with http:// or https://';
    }
    return null;
  }

  Future<void> _copyLink(String shortCode) async {
    final link = AppConstants.redirectUrl(shortCode);
    await Clipboard.setData(ClipboardData(text: link));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Short link copied to clipboard.')),
    );
  }

  Future<void> _openLink(String shortCode) async {
    final link = AppConstants.redirectUrl(shortCode);
    final opened = await launchUrl(
      Uri.parse(link),
      mode: LaunchMode.externalApplication,
    );
    if (!mounted || opened) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open this short link.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated &&
            state.errorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        }
      },
      child: BlocListener<UrlsBloc, UrlsState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage ||
            previous.successMessage != current.successMessage,
        listener: (context, state) {
          final message = state.errorMessage ?? state.successMessage;
          if (message != null) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(message)));
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                const Icon(Icons.link_rounded, color: AppColors.primary),
                const SizedBox(width: 8),
                Text('Linkly', style: theme.textTheme.titleLarge),
              ],
            ),
            actions: [
              IconButton(
                tooltip: 'Sign out',
                onPressed: () =>
                    context.read<AuthBloc>().add(const AuthLogoutRequested()),
                icon: const Icon(Icons.logout_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: () async {
                context.read<UrlsBloc>().add(const UrlsLoadRequested());
                await context.read<UrlsBloc>().stream.firstWhere(
                  (state) => !state.isLoading,
                );
              },
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Make every link count.',
                            style: theme.textTheme.headlineLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Create a short link and keep your URLs organized.',
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),
                          _buildShortenCard(context, theme),
                          const SizedBox(height: 32),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Your links',
                                  style: theme.textTheme.titleLarge,
                                ),
                              ),
                              BlocBuilder<UrlsBloc, UrlsState>(
                                builder: (context, state) => Text(
                                  '${state.urls.length}',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              IconButton(
                                tooltip: 'Refresh links',
                                onPressed: () => context.read<UrlsBloc>().add(
                                  const UrlsLoadRequested(),
                                ),
                                icon: const Icon(Icons.refresh_rounded),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          BlocBuilder<UrlsBloc, UrlsState>(
                            builder: (context, state) {
                              if (state.isLoading && state.urls.isEmpty) {
                                return const Padding(
                                  padding: EdgeInsets.all(32),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }
                              if (state.urls.isEmpty) {
                                return _buildEmptyState(theme);
                              }
                              return Column(
                                children: state.urls
                                    .map(
                                      (url) => Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 12,
                                        ),
                                        child: _buildUrlCard(url, theme),
                                      ),
                                    )
                                    .toList(),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildShortenCard(BuildContext context, ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Shorten a URL', style: theme.textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Paste a long URL to create a shareable short link.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              TextFormField(
                controller: _urlController,
                keyboardType: TextInputType.url,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _shorten(),
                decoration: const InputDecoration(
                  hintText: 'https://example.com/your/long/link',
                  prefixIcon: Icon(Icons.link_rounded),
                  labelText: 'Destination URL',
                ),
                validator: _validateUrl,
              ),
              const SizedBox(height: 14),
              BlocBuilder<UrlsBloc, UrlsState>(
                builder: (context, state) => FilledButton.icon(
                  onPressed: state.isCreating ? null : _shorten,
                  icon: state.isCreating
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.bolt_rounded),
                  label: Text(
                    state.isCreating ? 'Creating link...' : 'Create short link',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 20),
        child: Column(
          children: [
            Icon(
              Icons.link_off_rounded,
              size: 38,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 12),
            Text('No links yet', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              'Your short links will appear here.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUrlCard(ShortUrlEntity url, ThemeData theme) {
    final shortLink = AppConstants.redirectUrl(url.shortCode);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => _openLink(url.shortCode),
              child: Text(
                shortLink,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              url.originalUrl,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => _copyLink(url.shortCode),
                icon: const Icon(Icons.copy_rounded, size: 18),
                label: const Text('Copy'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
