import 'package:flutter/material.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class AboutPageInfo extends StatelessWidget {
  const AboutPageInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            Msg.appInfoName,
            style: context.theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            '${Msg.appVersionText} ${Msg.appVersion}',
            style: context.theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Text(
            Msg.aboutUs,
            style: context.theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            Msg.aboutUsText,
            style: context.theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Text(
            Msg.contact.split('\n').first,
            style: context.theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            Msg.contact.split('\n').last,
            style: context.theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 32),
          Center(
            child: Text(
              Msg.copyright,
              style: context.theme.textTheme.bodyMedium?.copyWith(
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
