import 'package:flutter/material.dart';
import 'SecondPage.dart';
import 'Uye.dart';

class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final _formKey = GlobalKey<FormState>();
  final _adController = TextEditingController();
  final _soyadController = TextEditingController();
  final _sifreController = TextEditingController();
  final _yasController = TextEditingController();

  int _seciliCinsiyet = 1; // 1: Erkek, 2: Kız
  bool _sifreGizli = true;
  final List<Uye> _uyeler = [];

  Color get _cinsiyetRengi =>
      _seciliCinsiyet == 1 ? Colors.blue : Colors.pink;

  @override
  void dispose() {
    _adController.dispose();
    _soyadController.dispose();
    _sifreController.dispose();
    _yasController.dispose();
    super.dispose();
  }

  void _uyeKaydet() {
    if (!_formKey.currentState!.validate()) return;

    final ad = _adController.text.trim();
    final soyad = _soyadController.text.trim();

    final ayniKullaniciVar = _uyeler.any(
      (uye) =>
          (uye.ad ?? '').trim().toLowerCase() == ad.toLowerCase() &&
          (uye.soyad ?? '').trim().toLowerCase() == soyad.toLowerCase(),
    );

    if (ayniKullaniciVar) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Bu kullanıcı zaten var!'),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      return;
    }

    final yeniUye = Uye(
      ad: ad,
      soyad: soyad,
      sifre: _sifreController.text.trim(),
      yas: int.tryParse(_yasController.text.trim()),
      cinsiyet: _cinsiyetRengi,
    );

    setState(() {
      _uyeler.add(yeniUye);
    });

    _adController.clear();
    _soyadController.clear();
    _sifreController.clear();
    _yasController.clear();
    FocusScope.of(context).unfocus();

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${yeniUye.ad} ${yeniUye.soyad} listeye eklendi.'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  Future<void> _listeyeGit() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondPage(uyeler: _uyeler),
      ),
    );
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Üye Kayıt',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: Color(0xFFE3E8EB)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Yeni Üye Bilgileri',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _adController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Ad',
                            prefixIcon: Icon(Icons.person_outline),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Ad boş bırakılamaz';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _soyadController,
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Soyad',
                            prefixIcon: Icon(Icons.badge_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Soyad boş bırakılamaz';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _sifreController,
                          obscureText: _sifreGizli,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: 'Şifre',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  _sifreGizli = !_sifreGizli;
                                });
                              },
                              icon: Icon(
                                _sifreGizli
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Şifre boş bırakılamaz';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _yasController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          decoration: const InputDecoration(
                            labelText: 'Yaş',
                            prefixIcon: Icon(Icons.cake_outlined),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Yaş boş bırakılamaz';
                            }
                            final yas = int.tryParse(value.trim());
                            if (yas == null || yas <= 0) {
                              return 'Geçerli bir yaş giriniz';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Cinsiyet',
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(color: const Color(0xFF4B5563)),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _CinsiyetSecimi(
                                label: 'Erkek',
                                secili: _seciliCinsiyet == 1,
                                renk: Colors.blue,
                                onTap: () {
                                  setState(() {
                                    _seciliCinsiyet = 1;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _CinsiyetSecimi(
                                label: 'Kız',
                                secili: _seciliCinsiyet == 2,
                                renk: Colors.pink,
                                onTap: () {
                                  setState(() {
                                    _seciliCinsiyet = 2;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 22),
                        FilledButton(
                          onPressed: _uyeKaydet,
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Kaydet'),
                        ),
                        const SizedBox(height: 10),
                        OutlinedButton(
                          onPressed: _listeyeGit,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text('Üyeleri Görüntüle (${_uyeler.length})'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CinsiyetSecimi extends StatelessWidget {
  final String label;
  final bool secili;
  final Color renk;
  final VoidCallback onTap;

  const _CinsiyetSecimi({
    required this.label,
    required this.secili,
    required this.renk,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: secili ? renk.withOpacity(0.10) : const Color(0xFFF8FAFB),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: secili ? renk : const Color(0xFFD5DCE0),
            width: secili ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              secili ? Icons.radio_button_checked : Icons.radio_button_off,
              size: 18,
              color: secili ? renk : const Color(0xFF6B7280),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontWeight: secili ? FontWeight.w600 : FontWeight.w500,
                color: secili ? renk : const Color(0xFF374151),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
