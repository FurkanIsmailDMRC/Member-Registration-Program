import 'package:flutter/material.dart';
import 'Uye.dart';

class SecondPage extends StatefulWidget {
  final List<Uye> uyeler;

  const SecondPage({super.key, required this.uyeler});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Üye Listesi (${widget.uyeler.length})',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: widget.uyeler.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 52,
                    color: Color(0xFF9CA3AF),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Henüz kayıtlı üye yok',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: widget.uyeler.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final uye = widget.uyeler[index];
                    final renk = uye.cinsiyet ?? const Color(0xFF216869);
                    final basHarf = (uye.ad != null && uye.ad!.isNotEmpty)
                        ? uye.ad![0].toUpperCase()
                        : '?';

                    return Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: const BorderSide(color: Color(0xFFE3E8EB)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: renk.withOpacity(0.14),
                          foregroundColor: renk,
                          child: Text(
                            basHarf,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        title: Text(
                          '${uye.ad ?? ''} ${uye.soyad ?? ''}'.trim(),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text('Yaş: ${uye.yas ?? '-'}'),
                        trailing: IconButton(
                          tooltip: 'Sil',
                          onPressed: () {
                            setState(() {
                              widget.uyeler.removeAt(index);
                            });
                          },
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Color(0xFF9CA3AF),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}
