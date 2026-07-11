# mysteria-ingenium.fr

Refonte du site **Mysteria Ingenium** — l'agence des affaires extraordinaires.
Site statique en HTML / CSS / JavaScript pur, **sans WordPress**, sans framework et sans CDN.

## Structure

```
.
├── index.html                # Page d'accueil
├── telecharger-assets.ps1    # Script de récupération des médias (à lancer une fois)
└── assets/
    ├── css/style.css         # Toutes les styles
    ├── js/main.js            # Menu mobile + journal flottant
    ├── fonts/                # Cinzel, Aboreto, Almarai (auto-hébergées)
    ├── img/                  # Images du site
    └── audio/                # paper.mp3
```

## Installation

Cloner le dépôt et ouvrir `index.html` dans un navigateur. Aucune dépendance, aucun build,
aucune requête externe : polices et médias sont auto-hébergés.

`telecharger-assets.ps1` sert uniquement à **re-télécharger les médias** depuis l'ancien
WordPress si besoin (rafraîchir une image, en récupérer une nouvelle).

## Design

| Élément | Valeur |
|---|---|
| Titres | Cinzel |
| Navigation | Aboreto |
| Corps de texte | Almarai |
| Accent | Bordeaux `#8c1c2b` / `#b02a3d` |
| Fond | Noir `#000` |

## À faire

- [ ] Pages : La structure, Affaires Classées, Nos Offres, Clients, Contact
- [ ] Mentions légales, Remerciements
- [ ] Déploiement (GitHub Pages / OVH)
