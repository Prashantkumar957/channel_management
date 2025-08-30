import 'package:flutter/material.dart';
import 'models.dart';
import 'campaign_setup_screen.dart';

class ChannelSelectionScreen extends StatefulWidget {
  final List<Offering> selectedOfferings;
  const ChannelSelectionScreen({super.key, required this.selectedOfferings});

  @override
  State<ChannelSelectionScreen> createState() => _ChannelSelectionScreenState();
}

class _ChannelSelectionScreenState extends State<ChannelSelectionScreen> {
  final List<Channel> _selectedChannels = [];

  void _onChannelSelected(Channel channel) {
    setState(() {
      if (_selectedChannels.contains(channel)) {
        _selectedChannels.remove(channel);
      } else {
        _selectedChannels.add(channel);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Channels'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
            tooltip: 'Filter Channels',
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockChannels.length,
        itemBuilder: (context, index) {
          final channel = mockChannels[index];
          final isSelected = _selectedChannels.contains(channel);
          return ChannelCard(
            channel: channel,
            isSelected: isSelected,
            onTap: () => _onChannelSelected(channel),
          );
        },
      ),
      floatingActionButton: _selectedChannels.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CampaignSetupScreen(
                selectedOfferings: widget.selectedOfferings,
                selectedChannels: _selectedChannels,
              ),
            ),
          );
        },
        label: Text('Configure Campaign (${_selectedChannels.length})'),
        icon: const Icon(Icons.arrow_forward_ios),
      )
          : null,
    );
  }
}

class ChannelCard extends StatelessWidget {
  final Channel channel;
  final bool isSelected;
  final VoidCallback onTap;

  const ChannelCard({super.key, required this.channel, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isSelected ? Colors.deepPurpleAccent : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(channel.logoUrl),
              ),
              const SizedBox(width: 12),
              Expanded(child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(channel.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('${channel.platform} • ${channel.members} members', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13)),
                  const SizedBox(height: 4),
                  Row(children: [
                    if(channel.isVerified) const Icon(Icons.verified, color: Colors.blue, size: 16),
                    if(channel.isVerified) const SizedBox(width: 6),
                    Text('${channel.geography} • ${channel.demography}', style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 13))
                  ],)
                ],
              )),
              Text(channel.pricingType == PricingType.paid ? 'Paid' : 'Free', style: TextStyle(color: channel.pricingType == PricingType.paid ? Colors.green : Colors.grey, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}