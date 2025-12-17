import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:activitygen/provider/activityprovider.dart';
import 'package:activitygen/widgets/fields.dart';
import 'package:activitygen/widgets/display.dart';

class ActivityPage extends StatelessWidget {
  final TextEditingController keyController;
  final TextEditingController typeController;
  final TextEditingController participantController;

  const ActivityPage({
    super.key,
    required this.keyController,
    required this.typeController,
    required this.participantController,
  });

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ActivityState>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: const Text(
          'Activity Generator',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.replay),
            onPressed: state.isLoading
                ? null
                : () {
                    keyController.clear();
                    typeController.clear();
                    participantController.clear();
                  },
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView(
          children: [
            const SizedBox(height: 24),

            /// INPUT FIELDS
            Row(
              children: [
                Expanded(
                  child: Fields(
                    hintText: 'Key',
                    controller: keyController,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Fields(
                    hintText: 'Type',
                    controller: typeController,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Fields(
              hintText: 'Participants',
              controller: participantController,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            /// LOADING STATE
            if (state.isLoading)
              const Center(child: CircularProgressIndicator()),

            /// ERROR STATE
            if (state.error != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  state.error!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            /// DISPLAY DATA
            if (!state.isLoading && state.error == null)
              ...[
                DisplayField(
                    label: 'Activity', value: state.activity.activity),
                DisplayField(
                    label: 'Availability',
                    value: state.activity.availability.toString()),
                DisplayField(label: 'Type', value: state.activity.type),
                DisplayField(
                    label: 'Participants',
                    value: state.activity.participants.toString()),
                DisplayField(
                    label: 'Price', value: state.activity.price.toString()),
                DisplayField(
                    label: 'Accessibility',
                    value: state.activity.accessibility),
                DisplayField(
                    label: 'Duration', value: state.activity.duration),
                DisplayField(
                    label: 'Kid Friendly',
                    value: state.activity.kidFriendly ? 'Yes' : 'No'),
                DisplayField(label: 'Link', value: state.activity.link),
                DisplayField(label: 'Key', value: state.activity.key),
              ],

            const SizedBox(height: 20),

            /// REFRESH BUTTON
            ElevatedButton.icon(
              onPressed: state.isLoading
                  ? null
                  : () {
                      final key = keyController.text.trim();
                      final participants = participantController.text.trim();
                      final type = typeController.text.trim();

           
                        context.read<ActivityState>().fetchActivity( key: key.isEmpty ? null : key,
          type: type.isEmpty ? null : type,
          participants: participants.isEmpty
              ? null
              : int.tryParse(participants),);
                      
                    },
              icon: const Icon(Icons.refresh),
              label: const Text('Fetch Activity'),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
