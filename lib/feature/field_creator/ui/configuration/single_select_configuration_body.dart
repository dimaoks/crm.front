import 'package:flutter/material.dart';
import 'package:platform_admin/domain/model/field_configuration.dart';
import 'package:platform_admin/feature/field_creator/ui/configuration/base_configuration_body.dart';

class SingleSelectConfigurationBody extends StatefulWidget {
  const SingleSelectConfigurationBody({super.key, required this.configuration});

  final SingleSelectFieldConfiguration configuration;

  @override
  State<SingleSelectConfigurationBody> createState() => _SingleSelectConfigurationBodyState();
}

class _SingleSelectConfigurationBodyState extends State<SingleSelectConfigurationBody> {
  late bool useGlobalPicklist;
  late TextEditingController _valuesController;

  @override
  void initState() {
    super.initState();

    useGlobalPicklist = false;
    _valuesController = TextEditingController(text: '');
  }

  @override
  void dispose() {
    _valuesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseConfigurationBody(
      configuration: widget.configuration,
      additionalFields: [
        const SizedBox(height: 16),
        Text('Values Source', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: useGlobalPicklist,
              onChanged: (value) {
                setState(() {
                  useGlobalPicklist = true;
                });
              },
            ),
            const Expanded(child: Text('Use global picklist value set')),
          ],
        ),
        Row(
          children: [
            Radio<bool>(
              value: false,
              groupValue: useGlobalPicklist,
              onChanged: (value) {
                setState(() {
                  useGlobalPicklist = false;
                });
              },
            ),
            const Expanded(child: Text('Enter values, with each value separated by a new line')),
          ],
        ),

        AnimatedCrossFade(
          firstChild: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Global Picklist', border: OutlineInputBorder()),
              value: null,
              items: const [
                DropdownMenuItem(value: 'priority', child: Text('Priority (High, Medium, Low)')),
                DropdownMenuItem(value: 'status', child: Text('Status (New, In Progress, Completed)')),
              ],
              onChanged: (value) {},
              hint: const Text('Select global picklist'),
            ),
          ),
          secondChild: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: TextField(
              controller: _valuesController,
              decoration: const InputDecoration(
                labelText: 'Values',
                hintText: 'Enter each value on a new line',
                alignLabelWithHint: true,
                border: OutlineInputBorder(),
              ),
              minLines: 4,
              maxLines: 8,
              onChanged: (value) {},
            ),
          ),
          crossFadeState: useGlobalPicklist ? CrossFadeState.showFirst : CrossFadeState.showSecond,
          duration: Durations.short4,
        ),
      ],
    );
  }
}
