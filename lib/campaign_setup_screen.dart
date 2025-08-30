import 'package:flutter/material.dart';
import 'models.dart';

class CampaignSetupScreen extends StatefulWidget {
  final List<Offering> selectedOfferings;
  final List<Channel> selectedChannels;

  const CampaignSetupScreen({
    super.key,
    required this.selectedOfferings,
    required this.selectedChannels,
  });

  @override
  State<CampaignSetupScreen> createState() => _CampaignSetupScreenState();
}

class _CampaignSetupScreenState extends State<CampaignSetupScreen> {
  void _configureCampaign(Offering offering, Channel channel) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1A1B3A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => CampaignConfigurationModal(
        offering: offering,
        channel: channel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup Campaign'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: widget.selectedChannels.length,
        separatorBuilder: (context, index) => const Divider(height: 32),
        itemBuilder: (context, index) {
          final channel = widget.selectedChannels[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Channel: ${channel.name}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurpleAccent,
                ),
              ),
              const SizedBox(height: 12),
              ...widget.selectedOfferings.map((offering) {
                return Card(
                  color: const Color(0xFF0A0E27),
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(offering.name),
                    subtitle: const Text('Ready to configure'),
                    trailing: const Icon(Icons.settings),
                    onTap: () => _configureCampaign(offering, channel),
                  ),
                );
              }),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Implement payment logic
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Proceeding to payment...')),
          );
        },
        label: const Text('Proceed to Payment'),
        icon: const Icon(Icons.payment),
        backgroundColor: Colors.green,
      ),
    );
  }
}

class CampaignConfigurationModal extends StatefulWidget {
  final Offering offering;
  final Channel channel;

  const CampaignConfigurationModal({
    super.key,
    required this.offering,
    required this.channel,
  });

  @override
  State<CampaignConfigurationModal> createState() => _CampaignConfigurationModalState();
}

class _CampaignConfigurationModalState extends State<CampaignConfigurationModal> {
  CampaignType _selectedType = CampaignType.manual;
  DateTime? _startDate;
  DateTime? _endDate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Configure for ${widget.offering.name}',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'on ${widget.channel.name}',
            style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.7)),
          ),
          const Divider(height: 32),

          // Campaign Type Selection
          const Text('Campaign Type', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          SegmentedButton<CampaignType>(
            segments: const [
              ButtonSegment(value: CampaignType.manual, label: Text('Manual'), icon: Icon(Icons.play_arrow)),
              ButtonSegment(value: CampaignType.scheduled, label: Text('Schedule'), icon: Icon(Icons.calendar_today)),
              ButtonSegment(value: CampaignType.aiRecommended, label: Text('AI'), icon: Icon(Icons.auto_awesome)),
            ],
            selected: {_selectedType},
            onSelectionChanged: (newSelection) {
              setState(() {
                _selectedType = newSelection.first;
              });
            },
          ),

          // Conditional UI
          if(_selectedType == CampaignType.scheduled)
            _buildSchedulePicker(),

          if(_selectedType == CampaignType.aiRecommended)
            _buildAIChips(),

          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Confirm Campaign'),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSchedulePicker() {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Schedule Date & Time', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: ElevatedButton.icon(onPressed: () async {
                _startDate = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                setState(() {});
              }, icon: const Icon(Icons.date_range), label: Text(_startDate == null ? 'Start Date' : '${_startDate!.toLocal()}'.split(' ')[0]))),
              const SizedBox(width: 12),
              Expanded(child: ElevatedButton.icon(onPressed: () async {
                _endDate = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
                setState(() {});
              }, icon: const Icon(Icons.date_range), label: Text(_endDate == null ? 'End Date' : '${_endDate!.toLocal()}'.split(' ')[0]))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildAIChips() {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('AI Recommendations', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Chip(label: Text('Post at 8 PM'), avatar: Icon(Icons.check), backgroundColor: Colors.lightGreen),
              Chip(label: Text('Target Youth'), avatar: Icon(Icons.check), backgroundColor: Colors.lightGreen),
              Chip(label: Text('Use Video Collateral')),
              Chip(label: Text('Weekend Post')),
            ],
          ),
        ],
      ),
    );
  }
}