import 'package:flutter/material.dart';

class CodeTab extends StatelessWidget {
  const CodeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFFFD700),
        child: const Icon(Icons.play_arrow, color: Color(0xFF040D25), size: 36),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 6,
            child: Container(
              color: const Color(0xFF000000), // surface-container-lowest
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    color: const Color(0xFF0C1835), // surface-container
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.code, color: Color(0xFF4DA0FF), size: 16),
                            SizedBox(width: 8),
                            Text(
                              'INDEX.JS',
                              style: TextStyle(
                                color: Color(0xFFA1AAC9),
                                fontFamily: 'monospace',
                                fontSize: 12,
                                letterSpacing: 1.2,
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: const [
                            CircleAvatar(radius: 4, backgroundColor: Color(0xFFD53D18)), // error-dim
                            SizedBox(width: 8),
                            CircleAvatar(radius: 4, backgroundColor: Color(0xFFECCB00)), // primary-dim
                            SizedBox(width: 8),
                            CircleAvatar(radius: 4, backgroundColor: Color(0xFF4DA0FF)), // secondary-dim
                          ],
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 16,
                            right: 16,
                            child: Opacity(
                              opacity: 0.05,
                              child: Image.network(
                                'https://lh3.googleusercontent.com/aida-public/AB6AXuB-uZGz9jAg2YQHHDP0uRhWrcSSjaBFiIZuBNuk39gSNisK-mlhpBppF6G-dc9WI4TwCGBvxCH5FBYV5bXqBVF3y28nf7ELv7-N8bDrI5UcxcWjnsa2s1Miouu52-TJ_VfM9ioN6_vFVdLNPfvzcvo7AXhquw_rge5qdPqWz0ysbJBsvUfEvQRImfd8phxCjLNv4eeXDTJv75yKWWcOvUpnI0PyTGlLUD4GfrDQLR4PA8SOe0pufzLWbQL9w1a0hwaADYjL9o7BA64',
                                width: 128,
                                colorBlendMode: BlendMode.srcIn,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          ListView(
                            children: [
                              _buildCodeLine(1, 'const ', 'lab ', '= ', '"CompuInglés";'),
                              _buildCodeLine(2, '// Testing the interactive lab', '', '', '', isComment: true),
                              _buildCodeLine(3, 'function ', 'initLab', '() {', ''),
                              _buildCodeLine(4, '  console.', 'log', '(`Welcome to \${lab}!`);', ''),
                              _buildCodeLine(5, '}', '', '', ''),
                              _buildCodeLine(6, '', '', '', ''),
                              _buildCodeLine(7, 'initLab', '();', '', '', isFunctionCall: true),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 4,
            color: const Color(0xFF111E3E), // surface-container-high
            alignment: Alignment.center,
            child: Container(
              width: 48,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              color: const Color(0xFF040D25), // background
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    color: const Color(0xFF07122D).withOpacity(0.5), // surface-container-low/50
                    child: Row(
                      children: [
                        const Icon(Icons.terminal, color: Color(0xFFFFD700), size: 16),
                        const SizedBox(width: 8),
                        const Text(
                          'CONSOLE OUTPUT',
                          style: TextStyle(
                            color: Color(0xFFDEE5FF),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Color(0xFF4DA0FF),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'LIVE',
                          style: TextStyle(
                            color: Color(0xFFA1AAC9),
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                      child: ListView(
                        children: [
                          _buildLogLine('14:02:11', 'Initializing JavaScript Engine...', const Color(0xFF4DA0FF)),
                          const SizedBox(height: 12),
                          _buildLogLine('14:02:12', 'Welcome to CompuInglés!', const Color(0xFFFFD700), isBold: true),
                          const SizedBox(height: 12),
                          _buildLogLine('14:02:12', 'Process finished with exit code 0', const Color(0xFF6B7592), isItalic: true),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: 60,
                    decoration: BoxDecoration(
                      color: const Color(0xFF111E3E).withOpacity(0.8), // surface-container-high
                      border: Border(top: BorderSide(color: const Color(0xFF3E4762).withOpacity(0.1))),
                    ),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      children: [
                        '{}', '[]', '()', ';', '"', "'", '=', '=>', '&&'
                      ].map((symbol) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: _buildToolbarButton(symbol),
                      )).toList(),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCodeLine(int lineNum, String part1, String part2, String part3, String part4, {bool isComment = false, bool isFunctionCall = false}) {
    Color c1 = isComment ? const Color(0xFF6272A4) : const Color(0xFFFF79C6);
    Color c2 = isComment ? const Color(0xFF6272A4) : const Color(0xFFF8F8F2);
    Color c3 = isFunctionCall ? const Color(0xFF50FA7B) : const Color(0xFFF8F8F2); 
    Color c4 = const Color(0xFFF1FA8C);

    if (part1 == 'function ') { c1 = const Color(0xFFFF79C6); c2 = const Color(0xFF50FA7B); c3 = const Color(0xFFF8F8F2); }
    if (part1 == '  console.') { c1 = const Color(0xFFF8F8F2); c2 = const Color(0xFF50FA7B); c3 = const Color(0xFFF8F8F2); }
    if (isFunctionCall) { c1 = const Color(0xFF50FA7B); c2 = const Color(0xFFF8F8F2); }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 32,
            child: Text(
              lineNum.toString(),
              textAlign: TextAlign.right,
              style: const TextStyle(color: Color(0xFF6B7592), fontFamily: 'monospace', fontSize: 14),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontFamily: 'monospace', fontSize: 14, height: 1.5),
                children: [
                  TextSpan(text: part1, style: TextStyle(color: c1)),
                  TextSpan(text: part2, style: TextStyle(color: c2)),
                  TextSpan(text: part3, style: TextStyle(color: c3)),
                  TextSpan(text: part4, style: TextStyle(color: c4)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogLine(String time, String message, Color lineColor, {bool isBold = false, bool isItalic = false}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(left: BorderSide(color: lineColor, width: 2)),
      ),
      padding: const EdgeInsets.only(left: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            time,
            style: TextStyle(color: lineColor.withOpacity(0.5), fontSize: 12),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: isBold ? lineColor : const Color(0xFFDEE5FF),
                fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToolbarButton(String symbol) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF162447),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF3E4762).withOpacity(0.2)),
      ),
      child: Text(
        symbol,
        style: const TextStyle(
          color: Color(0xFF4DA0FF),
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }
}
