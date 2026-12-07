import 'package:flutter/material.dart';

void main() => runApp(const HaircareApp());

// ---------- Data ----------

class Look {
  final String name, category, time, attachment, blurb;

  final List<String> steps;

  final Color color;

  const Look(
    this.name,
    this.category,
    this.time,
    this.attachment,
    this.blurb,

    this.steps,
    this.color,
  );
}

const looks = <Look>[
  Look(
    'Retro Waves',
    'WAVES',
    '20–25 min',
    'Airwrap curling barrel',

    'Create glamorous, defined retro waves with a polished, vintage-inspired finish.',

    [
      'Begin with clean, towel-dried hair and divide it into sections.',

      'Use a suitable Airwrap barrel and take a small section of hair.',

      'Allow the airflow to wrap the section around the barrel.',

      'Hold until the section is dry, then use the cold shot to set it.',

      'Let the curl cool before gently brushing or arranging it into soft retro waves.',
    ],

    Color(0xFFB5451B),
  ),

  Look(
    '90s Blow Out',
    'VOLUME',
    '20–25 min',
    'Round volumising brush',

    'Big, bouncy volume with a smooth, glossy finish.',
    [
      'Start with damp, towel-dried hair and divide it into sections.',

      'Place the round brush at the roots and lift.',

      'Rotate the brush down the length while the airflow dries the hair.',

      'Use the cold shot to set each section.',

      'Let the hair cool, then brush through gently.',
    ],
    Color(0xFF3A3F55),
  ),

  Look(
    'Short Sleek Bob',
    'SMOOTH',
    '12–18 min',
    'Smoothing brush',

    'A sleek, polished finish for short hair.',
    [
      'Start with damp hair and section it.',

      'Run the smoothing brush from root to tip.',

      'Repeat until the section is dry and smooth.',

      'Finish with the cold shot and the flyaway smoother.',
    ],
    Color(0xFF55555F),
  ),

  Look(
    'Beach Waves',
    'WAVES',
    '15–20 min',
    'Long curling barrel',

    'Loose, textured, natural-looking waves for a relaxed beach-inspired finish.',

    [
      'Pre-dry the hair until it is damp, not soaking wet.',

      'Divide the hair into sections and choose a suitable long barrel.',

      'Alternate the curl direction between sections for a relaxed result.',

      'Hold each section until dry, then use the cold shot to help set it.',

      'Once cool, loosen the waves gently with your fingers for a natural finish.',
    ],

    Color(0xFF8E8A99),
  ),
];

const attachments = [
  ['Conical barrel', 'Defined curls'],

  ['Long barrel', 'Waves and curls'],

  ['Smoothing brush', 'Sleek finish'],

  ['Round brush', 'Volume and body'],

  ['Fast dryer', 'Pre-styling'],

  ['Flyaway smoother', 'Finishing touches'],
];

const careTasks = [
  'Check the filter and clean it when needed',

  'Remove loose hair from attachments',

  'Wipe attachments with a soft cloth',

  'Allow the device to cool before storing',

  'Review the official user guide if an alert appears',
];

// ---------- State ----------

class AppState extends ChangeNotifier {
  int page = 0;

  String texture = 'Wavy',
      length = 'Short',
      goal = 'Soft curls',
      heat = 'Medium';

  final favs = <String>[];

  final sessions = <String>[];

  bool connected = false;

  double airflow = 1;

  final checks = List<bool>.filled(careTasks.length, false);

  void go(int p) {
    page = p;
    notifyListeners();
  }

  void update(VoidCallback f) {
    f();
    notifyListeners();
  }

  void toggleFav(String n) =>
      update(() => favs.contains(n) ? favs.remove(n) : favs.add(n));
}

final state = AppState();

// ---------- App ----------

class HaircareApp extends StatelessWidget {
  const HaircareApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Haircare Intelligence',

    debugShowCheckedModeBanner: false,

    theme: ThemeData(
      useMaterial3: true,

      brightness: Brightness.dark,

      colorSchemeSeed: const Color(0xFFB69DF8),

      scaffoldBackgroundColor: const Color(0xFF12111A),
    ),

    home: const Shell(),
  );
}

const sections = [
  ['Home', Icons.home_outlined],

  ['My Hair Profile', Icons.face_retouching_natural],

  ['Styling Studio', Icons.auto_awesome],

  ['My Airwrap i.d.', Icons.bluetooth],

  ['Care & Maintenance', Icons.spa_outlined],

  ['My Style Journal', Icons.favorite_border],
];

void toast(BuildContext c, String m) => ScaffoldMessenger.of(c)
  ..hideCurrentSnackBar()
  ..showSnackBar(
    SnackBar(content: Text(m), duration: const Duration(seconds: 2)),
  );

class Shell extends StatelessWidget {
  const Shell({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: state,

    builder: (context, _) {
      final pages = [
        const HomePage(),
        const ProfilePage(),
        const StudioPage(),

        const DevicePage(),
        const CarePage(),
        const JournalPage(),
      ];

      return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF1E1D29),

          title: const Row(
            children: [
              Icon(Icons.auto_awesome, color: Color(0xFFB69DF8)),

              SizedBox(width: 8),

              Flexible(
                child: Text(
                  'HAIRCARE INTELLIGENCE',

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 2,

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          actions: const [
            Icon(Icons.notifications_none),

            SizedBox(width: 8),

            CircleAvatar(
              backgroundColor: Color(0xFFB69DF8),

              child: Icon(Icons.person, color: Colors.black),
            ),

            SizedBox(width: 12),
          ],
        ),

        drawer: NavigationDrawer(
          selectedIndex: state.page,

          onDestinationSelected: (i) {
            Navigator.pop(context);
            state.go(i);
          },

          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(28, 20, 16, 10),

              child: Text(
                'Explore sections',

                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ),

            for (final s in sections)
              NavigationDrawerDestination(
                icon: Icon(s[1] as IconData),
                label: Text(s[0] as String),
              ),
          ],
        ),

        body: Builder(
          builder: (ctx) => ListView(
            padding: const EdgeInsets.all(16),

            children: [
              TextButton.icon(
                onPressed: () => Scaffold.of(ctx).openDrawer(),

                icon: const Icon(Icons.menu),

                label: const Text('Explore sections'),

                style: TextButton.styleFrom(alignment: Alignment.centerLeft),
              ),

              pages[state.page],
            ],
          ),
        ),
      );
    },
  );
}

// ---------- Shared widgets ----------

class Heading extends StatelessWidget {
  final String title, sub;

  const Heading(this.title, this.sub, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),

    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 6),

        Text(sub, style: const TextStyle(color: Colors.white60, fontSize: 16)),
      ],
    ),
  );
}

class ChoiceRow extends StatelessWidget {
  final String label, value;

  final List<String> options;

  final ValueChanged<String> onChanged;

  const ChoiceRow(
    this.label,
    this.options,
    this.value,
    this.onChanged, {
    super.key,
  });

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 8),

        child: Text(
          label,

          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
      ),

      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final o in options)
            ChoiceChip(
              label: Text(o),
              selected: value == o,

              onSelected: (_) => onChanged(o),
            ),
        ],
      ),
    ],
  );
}

Widget deviceImage() => Container(
  height: 180,

  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(16),

    gradient: const LinearGradient(
      colors: [Color(0xFF2B2A3A), Color(0xFF55537A)],
    ),
  ),

  alignment: Alignment.center,

  child: const Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.air, size: 64, color: Color(0xFFFF8A5C)),

      SizedBox(height: 6),

      Text(
        'airwrap i.d.',

        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
      ),
    ],
  ),
);

// ---------- Pages ----------

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      const Heading(
        'Your hair, your ritual.',

        'A smarter space for styling, care and inspiration.',
      ),

      Card(
        color: const Color(0xFF2A2840),

        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),

        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'YOUR PERSONAL STYLING SPACE',

                style: TextStyle(
                  color: Color(0xFFB69DF8),
                  letterSpacing: 2,

                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Good hair days\nstart here.',

                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  height: 1.1,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Discover styles, build your hair profile and make more of your Airwrap i.d.',

                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  FilledButton.icon(
                    onPressed: () => state.go(2),

                    icon: const Icon(Icons.auto_awesome),

                    label: const Text('Explore styles'),
                  ),

                  OutlinedButton.icon(
                    onPressed: () => state.go(1),

                    icon: const Icon(Icons.face),

                    label: const Text('My hair profile'),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              deviceImage(),
            ],
          ),
        ),
      ),

      const SizedBox(height: 16),

      Row(
        children: [
          Expanded(child: _stat(Icons.face, state.texture, 'Hair profile')),

          const SizedBox(width: 12),

          Expanded(
            child: _stat(
              Icons.favorite_border,

              '${state.favs.length}',
              'Saved looks',
            ),
          ),
        ],
      ),
    ],
  );

  Widget _stat(IconData i, String big, String small) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(i, color: const Color(0xFFB69DF8)),

          const SizedBox(height: 24),

          Text(
            big,
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
          ),

          Text(small, style: const TextStyle(color: Colors.white60)),
        ],
      ),
    ),
  );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      const Heading(
        'My Hair Profile',

        'Tell us about your hair to personalise your demo suggestions.',
      ),

      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.face_retouching_natural,

                size: 44,
                color: Color(0xFFB69DF8),
              ),

              const SizedBox(height: 12),

              const Text(
                'Your hair, your way',

                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              ChoiceRow(
                'Hair texture',
                ['Straight', 'Wavy', 'Curly', 'Coily'],

                state.texture,
                (v) => state.update(() => state.texture = v),
              ),

              ChoiceRow(
                'Hair length',
                ['Short', 'Medium', 'Long'],

                state.length,
                (v) => state.update(() => state.length = v),
              ),

              ChoiceRow(
                'Your styling goal',

                ['Soft curls', 'Volume', 'Smooth', 'Waves'],

                state.goal,
                (v) => state.update(() => state.goal = v),
              ),

              ChoiceRow(
                'Preferred heat level',
                ['Low', 'Medium', 'High'],

                state.heat,
                (v) => state.update(() => state.heat = v),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,

                child: FilledButton.icon(
                  onPressed: () {
                    toast(context, 'Profile saved');

                    state.go(2);
                  },

                  icon: const Icon(Icons.check_circle_outline),

                  label: const Text('Save profile & explore styles'),
                ),
              ),
            ],
          ),
        ),
      ),

      const SizedBox(height: 16),

      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Text(
            'Your current profile: ${state.length} ${state.texture} hair • '
            '${state.goal} • ${state.heat} heat preference.\n\n'
            'This prototype uses your selections to personalise its display. '
            'It does not control device temperatures.',

            style: const TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.5,
            ),
          ),
        ),
      ),
    ],
  );
}

class StudioPage extends StatelessWidget {
  const StudioPage({super.key});

  void openGuide(BuildContext context, Look l) {
    showDialog(
      context: context,

      builder: (ctx) => AlertDialog(
        title: Text(l.name),

        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 140,

                decoration: BoxDecoration(
                  color: l.color,
                  borderRadius: BorderRadius.circular(16),
                ),

                alignment: Alignment.center,

                child: const Icon(
                  Icons.auto_awesome,
                  size: 48,
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 12),

              Text(l.blurb),

              const SizedBox(height: 8),

              Text('Estimated time: ${l.time}'),

              const SizedBox(height: 12),

              const Text(
                'Recommended attachment',

                style: TextStyle(
                  color: Color(0xFFB69DF8),
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(l.attachment),

              const SizedBox(height: 12),

              const Text(
                'How to create this look',

                style: TextStyle(
                  color: Color(0xFFB69DF8),
                  fontWeight: FontWeight.bold,
                ),
              ),

              for (var i = 0; i < l.steps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(top: 6),

                  child: Text('${i + 1}. ${l.steps[i]}'),
                ),

              const SizedBox(height: 12),

              const Text(
                'Follow your device instructions and choose settings suitable for your hair.',

                style: TextStyle(color: Colors.white54, fontSize: 13),
              ),
            ],
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              if (!state.favs.contains(l.name)) state.toggleFav(l.name);

              Navigator.pop(ctx);

              toast(context, 'Added to favourites');
            },

            child: const Text('Save look'),
          ),

          FilledButton(
            onPressed: () {
              state.update(() => state.sessions.add(l.name));

              Navigator.pop(ctx);

              toast(context, 'Styling session added to your journal');
            },

            child: const Text('Start routine'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,

    children: [
      const Heading(
        'Styling Studio',

        'Find a look, follow the steps and save your favourites.',
      ),

      const Card(
        child: ListTile(
          leading: Icon(Icons.auto_awesome, color: Color(0xFFB69DF8), size: 36),

          title: Text(
            'A look for every mood.\nExplore curls, waves, volume and smooth finishes.',
          ),

          contentPadding: EdgeInsets.all(16),
        ),
      ),

      const SizedBox(height: 12),

      for (final l in looks)
        Card(
          clipBehavior: Clip.antiAlias,

          margin: const EdgeInsets.only(bottom: 16),

          child: InkWell(
            onTap: () => openGuide(context, l),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 190,
                      width: double.infinity,
                      color: l.color,

                      child: const Icon(
                        Icons.auto_awesome,

                        size: 56,
                        color: Colors.white54,
                      ),
                    ),

                    Positioned(
                      top: 12,
                      right: 12,

                      child: IconButton.filledTonal(
                        onPressed: () {
                          state.toggleFav(l.name);

                          toast(
                            context,
                            state.favs.contains(l.name)
                                ? 'Added to favourites'
                                : 'Removed from favourites',
                          );
                        },

                        icon: Icon(
                          state.favs.contains(l.name)
                              ? Icons.favorite
                              : Icons.favorite_border,

                          color: state.favs.contains(l.name)
                              ? Colors.pinkAccent
                              : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.category,

                        style: const TextStyle(
                          color: Color(0xFFB69DF8),

                          letterSpacing: 2,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        l.name,

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        '${l.time}  •  View guide →',

                        style: const TextStyle(color: Colors.white54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
    ],
  );
}

class DevicePage extends StatelessWidget {
  const DevicePage({super.key});

  @override
  Widget build(BuildContext context) {
    const levels = ['Low', 'Medium', 'High'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading(
          'My Airwrap i.d.',

          'Your product hub and interactive connection demonstration.',
        ),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [
                deviceImage(),

                const SizedBox(height: 20),

                const Text(
                  'Dyson Airwrap i.d.',

                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const Text(
                  'Multi-styler and dryer',

                  style: TextStyle(color: Colors.white60),
                ),

                const SizedBox(height: 16),

                Chip(
                  avatar: Icon(
                    Icons.bluetooth,

                    color: state.connected
                        ? Colors.greenAccent
                        : const Color(0xFFB69DF8),
                  ),

                  label: Text(
                    state.connected
                        ? 'Demo connected'
                        : 'Not connected to a physical device',
                  ),
                ),

                const SizedBox(height: 12),

                FilledButton.icon(
                  onPressed: () {
                    state.update(() => state.connected = !state.connected);

                    toast(
                      context,
                      state.connected
                          ? 'Demo connection enabled'
                          : 'Demo disconnected',
                    );
                  },

                  icon: Icon(
                    state.connected
                        ? Icons.link_off
                        : Icons.bluetooth_searching,
                  ),

                  label: Text(
                    state.connected ? 'Disconnect demo' : 'Simulate connection',
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Device controls — demo only',

                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Airflow preference',
                  style: TextStyle(color: Colors.white60),
                ),

                Slider(
                  value: state.airflow,
                  min: 0,
                  max: 2,
                  divisions: 2,

                  label: levels[state.airflow.round()],

                  onChanged: (v) => state.update(() => state.airflow = v),
                ),

                Text(
                  'Selected level: ${levels[state.airflow.round()]}',

                  style: const TextStyle(fontSize: 17),
                ),

                const SizedBox(height: 8),

                const Text(
                  'These controls only change the on-screen demo. Real Bluetooth pairing and machine control are not implemented.',

                  style: TextStyle(color: Colors.white54),
                ),
              ],
            ),
          ),
        ),

        const Heading('Explore the attachments', 'Choose a tool for your look'),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          mainAxisSpacing: 12,

          crossAxisSpacing: 12,
          childAspectRatio: 1.35,

          physics: const NeverScrollableScrollPhysics(),

          children: [
            for (final a in attachments)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.air, color: Color(0xFFB69DF8)),

                      const Spacer(),

                      Text(
                        a[0],
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(a[1], style: const TextStyle(color: Colors.white60)),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class CarePage extends StatelessWidget {
  const CarePage({super.key});

  @override
  Widget build(BuildContext context) {
    final done = state.checks.where((c) => c).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading(
          'Care & Maintenance',

          'A simple checklist to help look after your Airwrap.',
        ),

        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.spa_outlined,
                  size: 44,
                  color: Color(0xFFB69DF8),
                ),

                const SizedBox(height: 12),

                const Text(
                  'Your care checklist',

                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const Text(
                  'Mark each task as you complete it.',

                  style: TextStyle(color: Colors.white60),
                ),

                for (var i = 0; i < careTasks.length; i++)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,

                    title: Text(careTasks[i]),

                    value: state.checks[i],

                    onChanged: (v) =>
                        state.update(() => state.checks[i] = v ?? false),
                  ),

                const Divider(),

                Text(
                  '$done of ${careTasks.length} tasks completed',

                  style: const TextStyle(
                    color: Color(0xFFB69DF8),
                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 10),

                LinearProgressIndicator(
                  value: done / careTasks.length,
                  minHeight: 8,

                  borderRadius: BorderRadius.circular(8),
                ),

                const SizedBox(height: 16),

                OutlinedButton.icon(
                  onPressed: () => state.update(
                    () => state.checks.fillRange(0, state.checks.length, false),
                  ),

                  icon: const Icon(Icons.refresh),

                  label: const Text('Reset checklist'),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        const Card(
          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Maintenance tip',
                  style: TextStyle(color: Colors.white60),
                ),

                SizedBox(height: 12),

                Text(
                  'Follow the instructions for your specific model. Disconnect the device and allow it to cool before cleaning. Do not immerse the machine in water.',

                  style: TextStyle(fontSize: 17, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    Look find(String n) => looks.firstWhere((l) => l.name == n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Heading(
          'My Style Journal',

          'Your saved looks and recent demo styling sessions.',
        ),

        const Text(
          'Favourite looks',

          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const Text(
          'Styles you have saved',
          style: TextStyle(color: Colors.white60),
        ),

        const SizedBox(height: 12),

        if (state.favs.isEmpty)
          const Text(
            'No saved looks yet.',
            style: TextStyle(color: Colors.white54),
          ),

        for (final n in state.favs)
          Card(
            child: ListTile(
              leading: const Icon(Icons.favorite, color: Color(0xFFB69DF8)),

              title: Text(n),

              subtitle: Text(find(n).time),

              trailing: const Icon(Icons.chevron_right),

              onTap: () => const StudioPage().openGuide(context, find(n)),
            ),
          ),

        const SizedBox(height: 24),

        const Text(
          'Recent sessions',

          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const Text(
          'Your activity in this demo',
          style: TextStyle(color: Colors.white60),
        ),

        const SizedBox(height: 8),

        if (state.sessions.isEmpty)
          const Text(
            'No sessions yet.',
            style: TextStyle(color: Colors.white54),
          ),

        for (var i = state.sessions.length - 1; i >= 0; i--)
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0xFF2A2840),

              child: Icon(Icons.auto_awesome, color: Color(0xFFB69DF8)),
            ),

            title: Text(state.sessions[i]),

            subtitle: Text('Demo session ${i + 1}'),
          ),

        const SizedBox(height: 12),

        OutlinedButton.icon(
          onPressed: () => state.update(state.sessions.clear),

          icon: const Icon(Icons.delete_outline),

          label: const Text('Clear session history'),
        ),
      ],
    );
  }
}
