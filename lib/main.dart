import 'package:flutter/material.dart';

// Point d'entrée principal de l'application
void main() {
  runApp(MyApp());
}

// Classe représentant un produit avec toutes ses propriétés
class Product {
  int id; // Identifiant unique du produit
  String name; // Nom du produit
  String imageName; // Nom du fichier image (sans extension)
  String price; // Prix actuel du produit
  String originalPrice; // Prix original (avant réduction)
  String description; // Description détaillee du produit

  // Constructeur de la classe Product
  Product({
    required this.id,
    required this.name,
    required this.imageName,
    required this.price,
    required this.originalPrice,
    required this.description,
  });
}

// Classe representant un article dans le panier
class CartItem {
  Product product; // Le produit associe a cet article
  int quantity; // Quantité de ce produit dans le panier

  // Constructeur avec quantité par defaut à 1
  CartItem({required this.product, this.quantity = 1});
}

// VARIABLE GLOBALE : Liste contenant tous les articles du panier
List<CartItem> globalPanier = [];

// LISTE DES PRODUITS : Catalogue de tous les produits disponibles
List<Product> mesProduits = [
  Product(
      id: 1,
      name: 'Sac Chanel Classic',
      imageName: 'bag1',
      price: '42 000 DA',
      originalPrice: '65 000 DA',
      description: "Le grand classique indémodable. Cuir matelassé noir de haute qualité avec chaîne dorée. Idéal pour les soirées chic."
  ),
  Product(
      id: 2,
      name: 'Sac Noir Élégant',
      imageName: 'bag2',
      price: '38 000 DA',
      originalPrice: '50 000 DA',
      description: "Un sac à main noir parfait pour le travail. Spacieux, solide et très classe avec ses finitions argentées."
  ),
  Product(
      id: 3,
      name: 'Sac Cuir Premium',
      imageName: 'bag3',
      price: '45 000 DA',
      originalPrice: '70 000 DA',
      description: "Sac en cuir véritable marron. Fabriqué à la main, il offre une durabilité exceptionnelle et un style vintage."
  ),
  Product(
      id: 4,
      name: 'Sac Louis Vuitton',
      imageName: 'bag4',
      price: '55 000 DA',
      originalPrice: '85 000 DA',
      description: "Le célèbre motif monogrammé. Un accessoire de luxe indispensable pour compléter votre garde-robe."
  ),
  Product(
      id: 5,
      name: 'Sac Rose Tendance',
      imageName: 'bag5',
      price: '25 000 DA',
      originalPrice: '35 000 DA',
      description: "Petit sac rose poudré, très tendance cette saison. Léger et mignon pour les sorties d'été."
  ),
  Product(
      id: 6,
      name: 'Montre Luxe',
      imageName: 'watch',
      price: '120 000 DA',
      originalPrice: '150 000 DA',
      description: "Montre chronographe de précision. Bracelet en acier inoxydable et verre saphir inrayable."
  ),
];

// --- WIDGET PRINCIPAL DE L APPLICATION ---
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Masquer le bandeau "Debug"
      home: HomePage(), // Page d accueil
    );
  }
}

// --- PAGE D ACCUEIL (Liste des produits) ---
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String query = ""; // Texte de recherche saisi par l utilisateur

  // Calcule le nombre total d articles dans le panier (toutes quantites comprises)
  int getTotalArticles() {
    int total = 0;
    for (var item in globalPanier) {
      total += item.quantity;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    // Filtrer les produits en fonction de la recherche
    List<Product> produitsFiltres = mesProduits.where((p) {
      return p.name.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: Text("Page Des Produits", style: TextStyle(color: Colors.white)),
        actions: [
          // Badge du panier avec compteur d articles
          Stack(
            children: [
              IconButton(
                icon: Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: () {
                  // Naviguer vers la page du panier
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartPage()),
                  ).then((value) {
                    setState(() {}); // Rafraichir l affichage au retour
                  });
                },
              ),
              // Badge rouge avec le nombre d articles
              if (globalPanier.isNotEmpty)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    child: Text(
                      '${getTotalArticles()}',
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
            ],
          )
        ],
      ),
      body: Column(
        children: [
          // Barre de recherche
          Container(
            margin: EdgeInsets.all(10),
            padding: EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            child: TextField(
              decoration: InputDecoration(
                icon: Icon(Icons.search),
                hintText: "Rechercher un produit...",
                border: InputBorder.none,
              ),
              onChanged: (val) {
                setState(() {
                  query = val; // Mettre a jour la recherche
                });
              },
            ),
          ),
          // Grille de produits
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 colonnes
                childAspectRatio: 0.75, // Ratio hauteur/largeur
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: produitsFiltres.length,
              itemBuilder: (context, index) {
                return itemProduct(produitsFiltres[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  // Widget representant une carte produit
  Widget itemProduct(Product product) {
    return GestureDetector(
      onTap: () {
        // Naviguer vers la page de details du produit
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(product: product)),
        ).then((value) => setState(() {})); // Rafraîchir au retour
      },
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du produit
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                  image: DecorationImage(
                    image: AssetImage("images/${product.imageName}.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            // Informations du produit (nom, prix, bouton)
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom du produit
                  Text(product.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1),
                  SizedBox(height: 5),
                  // Prix actuel et prix original barre
                  Row(
                    children: [
                      Text(product.price, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                      SizedBox(width: 5),
                      Text(product.originalPrice, style: TextStyle(decoration: TextDecoration.lineThrough, fontSize: 10, color: Colors.grey)),
                    ],
                  ),
                  SizedBox(height: 5),
                  // Bouton "Ajouter au panier"
                  SizedBox(
                    width: double.infinity,
                    height: 30,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      child: Text("Ajouter", style: TextStyle(fontSize: 12, color: Colors.white)),
                      onPressed: () {
                        setState(() {
                          bool trouve = false;
                          // Vérifier si le produit existe deja dans le panier
                          for (var item in globalPanier) {
                            if (item.product.id == product.id) {
                              item.quantity++; // Incrémenter la quantite
                              trouve = true;
                              break;
                            }
                          }
                          // Si pas trouve, ajouter un nouvel article
                          if (!trouve) {
                            globalPanier.add(CartItem(product: product));
                          }
                        });
                        // Afficher un message de confirmation
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Ajouté au panier !"), duration: Duration(seconds: 1)));
                      },
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PAGE DE DETAILS D UN PRODUIT ---
class DetailPage extends StatelessWidget {
  final Product product; // Produit a afficher

  DetailPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: Text(product.name, style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Retour a la page precedente
        ),
      ),
      body: SingleChildScrollView(
        // Permet le defilement si le contenu est trop long
        child: Column(
          children: [
            // Image du produit en grand format
            Container(
              height: 300,
              width: double.infinity,
              color: Colors.white,
              child: Image.asset("images/${product.imageName}.png", fit: BoxFit.contain),
            ),
            // Details du produit
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nom du produit
                  Text(product.name, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  // Prix du produit
                  Text(product.price, style: TextStyle(fontSize: 24, color: Colors.red, fontWeight: FontWeight.bold)),
                  SizedBox(height: 20),
                  // Titre de la section description
                  Text("Description :", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  // Description complète du produit
                  Text(
                    product.description,
                    style: TextStyle(fontSize: 16, color: Colors.grey[800], height: 1.5),
                  ),
                  SizedBox(height: 30),
                  // Bouton "Ajouter au panier"
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      child: Text("AJOUTER AU PANIER", style: TextStyle(fontSize: 18, color: Colors.white)),
                      onPressed: () {
                        bool trouve = false;
                        // Verifier si le produit existe deja dans le panier
                        for (var item in globalPanier) {
                          if (item.product.id == product.id) {
                            item.quantity++; // Incrémenter la quantite
                            trouve = true;
                            break;
                          }
                        }
                        // Si pas trouvé, ajouter un nouvel article
                        if (!trouve) {
                          globalPanier.add(CartItem(product: product));
                        }
                        // Afficher un message de confirmation
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Ajouté !")));
                      },
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- PAGE DU PANIER ---
class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Calcule le montant total du panier
  double calculerTotal() {
    double total = 0;
    for (var item in globalPanier) {
      // Nettoyer le prix
      String cleanPrice = item.product.price.replaceAll(' DA', '').replaceAll(' ', '');
      total += (double.parse(cleanPrice) * item.quantity);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[700],
        title: Text("Mon Panier", style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context), // Retour à la page précédente
        ),
      ),
      body: Column(
        children: [
          // Liste des articles du panier
          Expanded(
            child: globalPanier.isEmpty
                ? Center(child: Text("Votre panier est vide")) // Message si panier vide
                : ListView.builder(
              itemCount: globalPanier.length,
              itemBuilder: (context, index) {
                var item = globalPanier[index];
                return Card(
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    // Image du produit
                    leading: Image.asset("images/${item.product.imageName}.png", width: 50, height: 50),
                    // Nom du produit
                    title: Text(item.product.name),
                    // Prix et quantité
                    subtitle: Text("${item.product.price} x ${item.quantity}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Bouton pour diminuer la quantite
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: Colors.blue),
                          onPressed: () {
                            setState(() {
                              if (item.quantity > 1) {
                                item.quantity--; // Diminuer la quantite
                              } else {
                                globalPanier.removeAt(index); // Retirer du panier si quantite = 1
                              }
                            });
                          },
                        ),
                        // Bouton pour supprimer l article
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              globalPanier.removeAt(index); // Supprimer le panier
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Section du total et du bouton commander
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.white,
            child: Column(
              children: [
                // Affichage du montant total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text("${calculerTotal()} DA", style: TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
                  ],
                ),
                SizedBox(height: 10),
                // Bouton "Commander"
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    child: Text("COMMANDER", style: TextStyle(color: Colors.white)),
                    onPressed: () {
                      setState(() {
                        globalPanier.clear(); // Vider le panier
                      });
                      // Afficher un message de confirmation
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text("Succès"),
                          content: Text("Commande passée !"),
                          actions: [
                            TextButton(
                                onPressed: () {
                                  Navigator.pop(ctx); // Fermer le dialogue
                                  Navigator.pop(context); // Retourner à la page d accueil
                                },
                                child: Text("OK")
                            )
                          ],
                        ),
                      );
                    },
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}