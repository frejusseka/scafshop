import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fournisseurs/panier_fournisseur.dart';
import '../modeles/produit.dart';

class DetailProduitEcran extends ConsumerStatefulWidget {
  final Produit produit;

  const DetailProduitEcran({
    super.key,
    required this.produit,
  });

  @override
  ConsumerState<DetailProduitEcran> createState() {
    return _DetailProduitEcranState();
  }
}

class _DetailProduitEcranState
    extends ConsumerState<DetailProduitEcran>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animationEchelle;

  bool _produitAjoute = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _animationEchelle = Tween<double>(
      begin: 1.0,
      end: 1.08,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _ajouterAuPanier() async {
    ref
        .read(panierFournisseur.notifier)
        .ajouterProduit(widget.produit);

    setState(() {
      _produitAjoute = true;
    });

    await _animationController.forward();
    await _animationController.reverse();

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.produit.nom} a été ajouté au panier.',
        ),
        duration: const Duration(seconds: 2),
      ),
    );

    await Future<void>.delayed(
      const Duration(milliseconds: 1200),
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _produitAjoute = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final produit = widget.produit;

    return Scaffold(
      appBar: AppBar(
        title: Text(produit.nom),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: double.infinity,
              height: 300,
              child: Image.asset(
                produit.image,
                fit: BoxFit.contain,
                errorBuilder: (context, erreur, trace) {
                  return const Center(
                    child: Icon(
                      Icons.image_not_supported_outlined,
                      size: 64,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            Text(
              produit.nom,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              produit.categorie,
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              '${produit.prix.toStringAsFixed(2)} €',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Description',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              produit.description,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 32),

            SizedBox(
              width: double.infinity,
              child: ScaleTransition(
                scale: _animationEchelle,
                child: FilledButton.icon(
                  onPressed: _produitAjoute
                      ? null
                      : _ajouterAuPanier,
                  icon: AnimatedSwitcher(
                    duration: const Duration(
                      milliseconds: 200,
                    ),
                    child: Icon(
                      _produitAjoute
                          ? Icons.check
                          : Icons.shopping_cart_outlined,
                      key: ValueKey<bool>(_produitAjoute),
                    ),
                  ),
                  label: AnimatedSwitcher(
                    duration: const Duration(
                      milliseconds: 200,
                    ),
                    child: Text(
                      _produitAjoute
                          ? 'Ajouté au panier'
                          : 'Ajouter au panier',
                      key: ValueKey<bool>(_produitAjoute),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}