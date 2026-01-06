import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/theme/app_colors.dart';
import '../../services/api_service.dart';

class ChatMessage {
  final String text;
  final DateTime time;
  final bool isMe;

  ChatMessage({required this.text, required this.time, required this.isMe});
}

class ChatScreen extends StatefulWidget {
  final String name;
  final String? imageName;
  final int receiverId;

  const ChatScreen({super.key, required this.name, this.imageName, required this.receiverId});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> _messages = [];
  final TextEditingController _ctrl = TextEditingController();
  final ScrollController _scroll = ScrollController();

  int? _meId;
  Timer? _pollTimer;
  bool _loading = false;
  bool _sending = false;
  bool _otherTyping = false;
  Timer? _typingTimer; // debounce to clear our typing flag

  @override
  void initState() {
    super.initState();
    _loadInitial();
    _pollTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      await _fetchMessages();
      await _checkTyping();
    });
  }

  Future<void> _loadInitial() async {
    // get current user id from AuthProvider if available
    try {
      final id = await _getCurrentUserId();
      setState(() => _meId = id ?? 1);
      await _fetchMessages();
    } catch (_) {}
  }

  Future<int?> _getCurrentUserId() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString('user');
      if (stored != null) {
        final map = jsonDecode(stored) as Map<String, dynamic>;
        final raw = map['id'];
        return (raw is int) ? raw : int.tryParse(raw.toString());
      }
    } catch (_) {}
    return null;
  }

  Future<void> _checkTyping() async {
    if (_meId == null) return;
    try {
      final resp = await ApiService.getTyping(widget.receiverId, _meId!);
      if (resp['status'] == 'ok') {
        final isTyping = (resp['is_typing'].toString() == '1');
        if (mounted) setState(() => _otherTyping = isTyping);
      }
    } catch (_) {}
  }

  Future<void> _send() async {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(text: text, time: DateTime.now(), isMe: true));
      _sending = true;
    });
    _ctrl.clear();
    // send to backend if available
    if (_meId != null) {
      try {
        await ApiService.sendMessage(_meId!, widget.receiverId, text);
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gagal mengirim pesan')));
      } finally {
        if (mounted) setState(() => _sending = false);
      }
    } else {
      if (mounted) setState(() => _sending = false);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) _scroll.animateTo(_scroll.position.maxScrollExtent + 60, duration: const Duration(milliseconds: 200), curve: Curves.easeOut);
    });
  }

  Future<void> _setTyping(bool v) async {
    if (_meId == null) return;
    try {
      await ApiService.setTyping(_meId!, widget.receiverId, v);
    } catch (_) {}
  }

  Future<void> _fetchMessages() async {
    if (_meId == null) return;
    setState(() => _loading = true);
    try {
      final resp = await ApiService.getMessages(_meId!, widget.receiverId);
      if (resp['status'] == 'ok') {
        final rows = resp['messages'] as List<dynamic>;
        setState(() {
          _messages.clear();
          for (final r in rows) {
            final isMe = (r['sender_id'].toString() == _meId.toString());
            DateTime dt;
            try {
              dt = DateTime.parse(r['created_at']);
            } catch (_) {
              dt = DateTime.now();
            }
            _messages.add(ChatMessage(text: r['message'] ?? '', time: dt, isMe: isMe));
          }
        });
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scroll.hasClients) _scroll.jumpTo(_scroll.position.maxScrollExtent);
        });
      }
    } catch (_) {}
    if (mounted) setState(() => _loading = false);
  }

  

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    _pollTimer?.cancel();
    _typingTimer?.cancel();
    // clear typing flag on exit
    _setTyping(false);
    super.dispose();
  }

  Widget _buildBubble(ChatMessage msg) {
    final align = msg.isMe ? Alignment.centerRight : Alignment.centerLeft;
    final color = msg.isMe ? AppColors.primary : Colors.grey[200];
    final textColor = msg.isMe ? Colors.white : const Color(0xFF111827);
    return Align(
      alignment: align,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(msg.text, style: TextStyle(color: textColor)),
              const SizedBox(height: 6),
              Text(
                '${msg.time.hour.toString().padLeft(2, '0')}:${msg.time.minute.toString().padLeft(2, '0')}',
                // ignore: deprecated_member_use
                style: TextStyle(color: textColor.withOpacity(0.8), fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey[200],
              child: widget.imageName != null
                  ? ClipOval(child: Image.asset('assets/images/${widget.imageName}', width: 36, height: 36, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.person)))
                  : const Icon(Icons.person),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(widget.name, style: const TextStyle(color: Colors.black87))),
          ],
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: _loading ? const Center(child: SizedBox(width:20, height:20, child: CircularProgressIndicator(strokeWidth:2))) : IconButton(onPressed: () => _fetchMessages(), icon: const Icon(Icons.refresh, color: Colors.black87)),
          ),
          IconButton(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.close, color: Colors.black87)),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.only(top: 12, bottom: 12),
                itemCount: _messages.length,
                itemBuilder: (_, idx) => _buildBubble(_messages[idx]),
              ),
            ),
            if (_otherTyping)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text('${widget.name} sedang mengetik...', style: const TextStyle(color: Color(0xFF6B7280), fontStyle: FontStyle.italic)),
                ),
              ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              // ignore: deprecated_member_use
              decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 4)]),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      onChanged: (v) {
                        // notify backend that we're typing; debounce clearing
                        _typingTimer?.cancel();
                        _setTyping(true);
                        _typingTimer = Timer(const Duration(seconds: 2), () {
                          _setTyping(false);
                        });
                      },
                      decoration: const InputDecoration(hintText: 'Ketik pesan...', border: OutlineInputBorder(borderSide: BorderSide.none), filled: true, fillColor: Color(0xFFF3F4F6)),
                      minLines: 1,
                      maxLines: 4,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _sending ? null : _send,
                    icon: _sending ? const SizedBox(width:20, height:20, child: CircularProgressIndicator(strokeWidth:2, color: AppColors.primary)) : const Icon(Icons.send, color: AppColors.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
