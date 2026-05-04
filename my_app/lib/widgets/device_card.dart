import 'package:flutter/material.dart';
import '../models/device_model.dart';
import '../services/api_service.dart';

class DeviceCard extends StatefulWidget {
  final Device device;
  final bool enabled;

  const DeviceCard({
    super.key,
    required this.device,
    required this.enabled,
  });

  @override
  State<DeviceCard> createState() => _DeviceCardState();
}

class _DeviceCardState extends State<DeviceCard> {
  bool isOn = false;
  bool isLoading = false;

  Future<void> toggleDevice() async {
    if (!widget.enabled || isLoading) return;

    setState(() => isLoading = true);

    try {
      bool success = await ApiService.toggle();

      if (!mounted) return;

      if (success) {
        setState(() {
          isOn = !isOn;
        });
      } else {
        throw Exception("API failed");
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to connect to device")),
      );
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E293B),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),

        title: Text(
          widget.device.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
          widget.enabled ? "Connected" : "Disabled",
          style: TextStyle(
            color: widget.enabled ? Colors.green : Colors.grey,
          ),
        ),

        trailing: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : ElevatedButton(
                onPressed: widget.enabled ? toggleDevice : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isOn ? Colors.green : Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isOn ? "ON" : "OFF",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
      ),
    );
  }
}