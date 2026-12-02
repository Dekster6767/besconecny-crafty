import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const CraftApp());

final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

class CraftApp extends StatelessWidget {
  const CraftApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        scaffoldMessengerKey: messengerKey,
        theme: ThemeData.dark(useMaterial3: true),
        home: const CraftPage(),
      );
}

// ───────────── РЕЦЕПТЫ: [A, B, результат, эмодзи] ─────────────
const List<List<String>> _recipes = [
  // Стихии
  ['Вода', 'Огонь', 'Пар', '♨️'],
  ['Земля', 'Вода', 'Грязь', '🟤'],
  ['Земля', 'Огонь', 'Лава', '🌋'],
  ['Воздух', 'Огонь', 'Дым', '🌫️'],
  ['Воздух', 'Вода', 'Облако', '☁️'],
  ['Воздух', 'Земля', 'Пыль', '🌪️'],
  ['Земля', 'Земля', 'Гора', '⛰️'],
  ['Вода', 'Вода', 'Озеро', '🏞️'],
  ['Огонь', 'Огонь', 'Пожар', '🧯'],
  ['Воздух', 'Воздух', 'Ветер', '🌬️'],
  ['Озеро', 'Озеро', 'Море', '🌊'],
  ['Море', 'Море', 'Океан', '🐋'],
  ['Лава', 'Вода', 'Камень', '🪨'],
  ['Гора', 'Огонь', 'Вулкан', '🌋'],
  ['Грязь', 'Огонь', 'Кирпич', '🧱'],
  ['Грязь', 'Вода', 'Болото', '🪷'],
  ['Пар', 'Пар', 'Облако', '☁️'],
  ['Дым', 'Дым', 'Смог', '🏭'],
  ['Облако', 'Вода', 'Дождь', '🌧️'],
  ['Облако', 'Воздух', 'Небо', '🌌'],
  ['Облако', 'Огонь', 'Молния', '⚡'],
  ['Дождь', 'Земля', 'Растение', '🌱'],
  ['Растение', 'Растение', 'Лес', '🌲'],
  ['Лес', 'Пожар', 'Пепел', '⚫'],
  // Жизнь
  ['Болото', 'Огонь', 'Жизнь', '🧬'],
  ['Жизнь', 'Вода', 'Рыба', '🐟'],
  ['Жизнь', 'Земля', 'Человек', '🧍'],
  ['Жизнь', 'Лес', 'Животное', '🐾'],
  ['Болото', 'Жизнь', 'Лягушка', '🐸'],
  ['Человек', 'Человек', 'Семья', '👨‍👩‍👧'],
  ['Человек', 'Огонь', 'Повар', '🧑‍🍳'],
  ['Повар', 'Рыба', 'Суши', '🍣'],
  ['Человек', 'Рыба', 'Рыбак', '🎣'],
  ['Человек', 'Гора', 'Альпинист', '🧗'],
  ['Человек', 'Молния', 'Зевс', '⚡'],
  ['Животное', 'Огонь', 'Дракон', '🐉'],
  ['Кирпич', 'Кирпич', 'Дом', '🏠'],
  ['Дом', 'Дом', 'Город', '🏙️'],
  ['Камень', 'Огонь', 'Металл', '🔩'],
  ['Металл', 'Огонь', 'Меч', '🗡️'],
  ['Металл', 'Человек', 'Робот', '🤖'],
  // Ад и всё такое
  ['Лава', 'Огонь', 'Ад', '🕳️'],
  ['Ад', 'Человек', 'Грешник', '😰'],
  ['Ад', 'Огонь', 'Демон', '👹'],
  ['Демон', 'Демон', 'Сатана', '😈'],
  ['Сатана', 'Человек', 'Договор', '📜'],
  ['Сатана', 'Ад', 'Пентаграмма', '⛧'],
  ['Пентаграмма', 'Человек', 'Культист', '🕯️'],
  ['Договор', 'Человек', 'Душа', '👻'],
  ['Душа', 'Огонь', 'Проклятие', '☠️'],
  ['Грешник', 'Огонь', 'Котёл', '🍲'],
  ['Металл', 'Сатана', 'Хэви-метал', '🤘'],
  ['Небо', 'Человек', 'Ангел', '😇'],
  ['Небо', 'Ангел', 'Рай', '☁️'],
  ['Ангел', 'Демон', 'Падший ангел', '🖤'],
  ['Ангел', 'Сатана', 'Люцифер', '👿'],
  ['Сатана', 'Рай', 'Война', '⚔️'],
  // Технологии и мемы
  ['Молния', 'Земля', 'Электричество', '🔌'],
  ['Электричество', 'Камень', 'Компьютер', '💻'],
  ['Компьютер', 'Компьютер', 'Интернет', '🌐'],
  ['Интернет', 'Человек', 'Мем', '🐸'],
  ['Мем', 'Мем', 'Тренд', '📈'],
  ['Мем', 'Человек', 'Блогер', '🤳'],
  ['Блогер', 'Интернет', 'Инфлюенсер', '💅'],
  ['Мем', 'Животное', 'Кот', '🐱'],
  ['Кот', 'Интернет', 'Нян-кэт', '🌈'],
  ['Лягушка', 'Интернет', 'Пепе', '🐸'],
  ['Мем', 'Пожар', 'Это нормально', '🐶'],
  ['Мем', 'Компьютер', 'Тикток', '📱'],
  ['Интернет', 'Демон', 'Тролль', '👺'],
  ['Сатана', 'Интернет', 'Спам', '📧'],
  ['Кот', 'Сатана', 'Адский кот', '😼'],
  ['Мем', 'Сатана', 'Скибиди-Сатана', '🚽'],
];

String _key(String a, String b) {
  final l = [a, b]..sort();
  return l.join('|');
}

final Map<String, List<String>> _recipeMap = {
  for (final r in _recipes) _key(r[0], r[1]): [r[2], r[3]],
};

// ───────────── ГЕНЕРАТОР для комбинаций без рецепта ─────────────
int _hash(String s) {
  var h = 5381;
  for (final c in s.codeUnits) {
    h = ((h * 33) ^ c) & 0x7fffffff;
  }
  return h;
}

const _devilWords = [
  'Сатан', 'Демон', 'Дьявол', 'Люцифер', 'Пентаграмм', 'Проклят', 'Культист'
];
const _memeWords = ['Мем', 'Интернет', 'Тролль', 'Блогер', 'Пепе', 'Тикток'];

bool _isDevil(String n) => n == 'Ад' || _devilWords.any(n.contains);
bool _isMeme(String n) => _memeWords.any(n.contains);
String _short(String s) => s.length <= 12 ? s : s.split(' ').last;

const _generalTpl = [
  '{x}-{y}', 'Мини-{x}', 'Супер-{y}', 'Король {x}', 'Повелитель {y}',
  '{x} 2.0', '{x}-бот', 'Анти-{y}', '{x} и {y}', 'Бог {x}', 'Армия {y}',
  'Тайна {x}', 'Культ {y}', 'Хаос {x}', 'Фабрика {y}', 'Музей {x}',
  'Школа {y}', 'NFT {x}', '{x} × {y}', 'Месть {y}',
];
const _twinTpl = ['Двойной {x}', '{x}²', 'Мега-{x}', 'Гига-{x}', '{x} ×2'];
const _devilTpl = [
  'Сатана-{o}', 'Демон {o}', 'Проклятие {o}', 'Ритуал {o}', 'Культ {o}',
  '666 {o}', 'Ад {o}', 'Жертва {o}', 'Хэллоуин {o}', 'Тьма {o}',
];
const _memeTpl = [
  '{o}-мем', 'Мем про {o}', 'Тренд: {o}', 'Сигма {o}', 'Скибиди {o}',
  'Рофл: {o}', 'Бро {o}', '{o} в тиктоке', 'Вирусный {o}', 'Кринж {o}',
];
const _generalEmoji = [
  '✨', '🌀', '🧪', '🔮', '🎲', '🪄', '💫', '🧩', '🌈', '🍀',
  '⚙️', '🎭', '🛸', '🍕', '🎸', '🦄', '🐙', '🍄', '🌟', '🧿'
];
const _devilEmoji = ['😈', '👹', '👿', '💀', '🔥', '⛧', '🩸', '🕯️', '☠️', '🐐'];
const _memeEmoji = [
  '🐸', '😂', '🤡', '💀', '📈', '🗿', '🤳', '🧠', '👀', '🥶'
];

List<String> _generate(String a, String b) {
  final rnd = Random(_hash(_key(a, b)));
  String pick(List<String> l) => l[rnd.nextInt(l.length)];
  final x = _short(a), y = _short(b);
  final devil = _isDevil(a) || _isDevil(b);
  final meme = _isMeme(a) || _isMeme(b);

  String tpl;
  String emoji;
  if (a == b) {
    tpl = pick(_twinTpl);
    emoji = pick(devil ? _devilEmoji : (meme ? _memeEmoji : _generalEmoji));
  } else if (devil) {
    tpl = pick(_devilTpl);
    emoji = pick(_devilEmoji);
    final o = _isDevil(a) ? y : x;
    return [tpl.replaceAll('{o}', o), emoji];
  } else if (meme) {
    tpl = pick(_memeTpl);
    emoji = pick(_memeEmoji);
    final o = _isMeme(a) ? y : x;
    return [tpl.replaceAll('{o}', o), emoji];
  } else {
    tpl = pick(_generalTpl);
    emoji = pick(_generalEmoji);
  }
  return [tpl.replaceAll('{x}', x).replaceAll('{y}', y), emoji];
}

// ───────────── ИГРА ─────────────
class Piece {
  final int id;
  final String name;
  Offset pos;
  Piece(this.id, this.name, this.pos);
}

class CraftPage extends StatefulWidget {
  const CraftPage({super.key});
  @override
  State<CraftPage> createState() => _CraftPageState();
}

class _CraftPageState extends State<CraftPage> {
  static const _base = ['Земля', 'Вода', 'Огонь', 'Воздух'];
  final List<String> _found = [..._base];
  final Map<String, String> _emoji = {
    'Земля': '🌍',
    'Вода': '💧',
    'Огонь': '🔥',
    'Воздух': '💨',
  };
  final Map<String, List<String>> _cache = {};
  final List<Piece> _items = [];
  final Random _rnd = Random();
  Size _ws = const Size(360, 400);
  int _nextId = 0;

  void _spawn(String name) {
    final px = 16 + _rnd.nextDouble() * max(0.0, _ws.width - 150);
    final py = 16 + _rnd.nextDouble() * max(0.0, _ws.height - 80);
    setState(() => _items.add(Piece(_nextId++, name, Offset(px, py))));
  }

  void _drop(Piece it) {
    for (final o in _items) {
      if (o.id == it.id) continue;
      if ((o.pos.dx - it.pos.dx).abs() < 90 &&
          (o.pos.dy - it.pos.dy).abs() < 36) {
        _combine(it, o);
        return;
      }
    }
  }

  void _combine(Piece a, Piece b) {
    final k = _key(a.name, b.name);
    final res = _recipeMap[k] ?? (_cache[k] ??= _generate(a.name, b.name));
    final isNew = !_found.contains(res[0]);
    final mid = Offset((a.pos.dx + b.pos.dx) / 2, (a.pos.dy + b.pos.dy) / 2);
    setState(() {
      _items.removeWhere((e) => e.id == a.id || e.id == b.id);
      _emoji.putIfAbsent(res[0], () => res[1]);
      if (isNew) _found.add(res[0]);
      _items.add(Piece(_nextId++, res[0], mid));
    });
    if (isNew) {
      messengerKey.currentState
        ?..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text('✨ Новое открытие: ${_emoji[res[0]]} ${res[0]}'),
          duration: const Duration(milliseconds: 1400),
          behavior: SnackBarBehavior.floating,
        ));
    }
  }

  Widget _chip(String name) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF2A2A3D),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white24),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(_emoji[name] ?? '❔', style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 6),
          Text(name, style: const TextStyle(fontSize: 15)),
        ]),
      );

  Widget _piece(Piece it) {
    return Positioned(
      key: ValueKey(it.id),
      left: it.pos.dx,
      top: it.pos.dy,
      child: GestureDetector(
        onPanStart: (_) => setState(() {
          _items.remove(it);
          _items.add(it);
        }),
        onPanUpdate: (d) => setState(() {
          final nx = (it.pos.dx + d.delta.dx)
              .clamp(0.0, max(0.0, _ws.width - 110))
              .toDouble();
          final ny = (it.pos.dy + d.delta.dy)
              .clamp(0.0, max(0.0, _ws.height - 44))
              .toDouble();
          it.pos = Offset(nx, ny);
        }),
        onPanEnd: (_) => _drop(it),
        onDoubleTap: () => setState(() => _items.remove(it)),
        child: _chip(it.name),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('∞ Бесконечный крафт · ${_found.length}'),
        actions: [
          IconButton(
            tooltip: 'Очистить поле',
            icon: const Icon(Icons.delete_sweep),
            onPressed: () => setState(_items.clear),
          ),
          IconButton(
            tooltip: 'Начать заново',
            icon: const Icon(Icons.restart_alt),
            onPressed: () => setState(() {
              _items.clear();
              _found
                ..clear()
                ..addAll(_base);
            }),
          ),
        ],
      ),
      body: Column(children: [
        Expanded(
          flex: 5,
          child: LayoutBuilder(builder: (ctx, c) {
            _ws = Size(c.maxWidth, c.maxHeight);
            return ClipRect(
              child: Stack(fit: StackFit.expand, children: [
                if (_items.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Нажимай на элементы внизу,\nперетаскивай один на другой —\nи смотри, что получится 😈🐸\n\n(двойной тап — убрать с поля)',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white54, fontSize: 16),
                      ),
                    ),
                  ),
                for (final it in _items) _piece(it),
              ]),
            );
          }),
        ),
        const Divider(height: 1),
        Expanded(
          flex: 3,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(10),
            child: SizedBox(
              width: double.infinity,
              child: Wrap(spacing: 8, runSpacing: 8, children: [
                for (final n in _found)
                  GestureDetector(onTap: () => _spawn(n), child: _chip(n)),
              ]),
            ),
          ),
        ),
      ]),
    );
  }
}
