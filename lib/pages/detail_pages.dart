import 'package:flutter/material.dart';
import '../models/pokemon.dart';

class DetailPage extends StatelessWidget {
  final Pokemon pokemon;

  const DetailPage({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Custom App Bar with Hero Image
          SliverAppBar(
            expandedHeight: 350,
            floating: false,
            pinned: true,
            backgroundColor: _getTypeColor(pokemon.type)[0],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _getTypeColor(pokemon.type),
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Hero Image with local asset
                      Hero(
                        tag: 'pokemon_${pokemon.id}',
                        child: Container(
                          width: 180,
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.3),
                            shape: BoxShape.circle,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              pokemon.imagePath,
                              width: 180,
                              height: 180,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                // Fallback if image doesn't exist
                                return Center(
                                  child: Text(
                                    pokemon.typeIcon,
                                    style: const TextStyle(fontSize: 80),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        pokemon.name,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          pokemon.type,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          
          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Description Section
                  _buildInfoSection(
                    icon: Icons.description,
                    title: '🧠 Deskripsi',
                    content: pokemon.description,
                  ),
                  const SizedBox(height: 24),
                  
                  // Role Section
                  _buildInfoSection(
                    icon: Icons.bolt,
                    title: '⚔️ Role',
                    content: pokemon.role,
                  ),
                  const SizedBox(height: 24),
                  
                  // Partner Section
                  _buildInfoSection(
                    icon: Icons.people,
                    title: '🤝 Partner Cocok',
                    content: pokemon.partner,
                  ),
                  const SizedBox(height: 24),
                  
                  // Additional Info Card
                  if (pokemon.weakness.isNotEmpty || pokemon.evolution.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          if (pokemon.weakness.isNotEmpty) ...[
                            _buildDetailRow('Weakness', pokemon.weakness, Icons.warning),
                            const SizedBox(height: 12),
                          ],
                          if (pokemon.evolution.isNotEmpty)
                            _buildDetailRow('Evolution', pokemon.evolution, Icons.trending_up),
                        ],
                      ),
                    ),
                  
                  const SizedBox(height: 20),
                  
                  // ID Card
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: _getTypeColor(pokemon.type)[0].withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _getTypeColor(pokemon.type)[0].withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        '#${pokemon.id.toString().padLeft(3, '0')}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: _getTypeColor(pokemon.type)[0],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF6366F1), size: 24),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: Colors.grey.shade600),
        const SizedBox(width: 12),
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Color(0xFF475569)),
          ),
        ),
      ],
    );
  }

  List<Color> _getTypeColor(String type) {
    if (type.contains('Fire')) return [Colors.orange.shade700, Colors.red.shade600];
    if (type.contains('Water')) return [Colors.blue.shade500, Colors.cyan.shade600];
    if (type.contains('Grass')) return [Colors.green.shade500, Colors.lightGreen.shade600];
    if (type.contains('Electric')) return [Colors.amber.shade500, Colors.yellow.shade700];
    if (type.contains('Ghost')) return [Colors.purple.shade600, Colors.deepPurple.shade700];
    if (type.contains('Dragon')) return [Colors.indigo.shade500, Colors.blue.shade800];
    if (type.contains('Psychic')) return [Colors.pink.shade400, Colors.purple.shade500];
    if (type.contains('Fighting')) return [Colors.brown.shade600, Colors.orange.shade800];
    if (type.contains('Rock')) return [Colors.grey.shade600, Colors.brown.shade500];
    return [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
  }
}