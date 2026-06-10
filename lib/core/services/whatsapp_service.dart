import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../domain/entities/party.dart';

class WhatsAppService {
  /// Send payment reminder via WhatsApp
  static Future<bool> sendPaymentReminder(Party party) async {
    if (party.contactNumber.isEmpty) {
      return false;
    }
    
    // Clean phone number (remove spaces, dashes, etc.)
    final cleanNumber = party.contactNumber.replaceAll(RegExp(r'\D'), '');
    
    // Ensure country code (default to India +91)
    final phoneNumber = cleanNumber.startsWith('91') 
        ? cleanNumber 
        : '91$cleanNumber';
    
    // Create message
    final message = '''Hello ${party.name},

Your outstanding balance is ₹${party.currentBalance.toStringAsFixed(2)}.

Please pay at your earliest convenience.

Thank you!''';
    
    // Encode message for URL
    final encodedMessage = Uri.encodeComponent(message);
    
    // Create WhatsApp URL
    final whatsappUrl = Uri.parse('https://wa.me/$phoneNumber?text=$encodedMessage');
    
    try {
      // Check if WhatsApp is available
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(
          whatsappUrl,
          mode: LaunchMode.externalApplication,
        );
        return true;
      } else {
        debugPrint('WhatsApp not available');
        return false;
      }
    } catch (e) {
      debugPrint('Error launching WhatsApp: $e');
      return false;
    }
  }
  
  /// Send custom message via WhatsApp
  static Future<bool> sendMessage(String phoneNumber, String message) async {
    final cleanNumber = phoneNumber.replaceAll(RegExp(r'\D'), '');
    final fullNumber = cleanNumber.startsWith('91') ? cleanNumber : '91$cleanNumber';
    final encodedMessage = Uri.encodeComponent(message);
    final whatsappUrl = Uri.parse('https://wa.me/$fullNumber?text=$encodedMessage');
    
    try {
      if (await canLaunchUrl(whatsappUrl)) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error sending WhatsApp message: $e');
      return false;
    }
  }
  
  /// Share invoice via WhatsApp
  static Future<bool> shareInvoice(String phoneNumber, String invoiceDetails) async {
    final message = '''Invoice Details:

$invoiceDetails

Thank you for your business!''';
    
    return sendMessage(phoneNumber, message);
  }
}
