# La plateforme

Une application web pour téléphone et ordinateur, en Python avec Flask et MySQL. Chaque personne a sa propre interface. Le code complet reste privé, car l'atelier s'en sert. Voici des écrans, avec des données inventées.

### La boutique, avec une promotion calculée sur le prix de base

![La boutique, avec une promotion calculée sur le prix de base](boutique.png)

### La fiche d'un article et le stock par taille

![La fiche d'un article et le stock par taille](fiche.png)

### Le prix de la livraison s'ajoute au total

![Le prix de la livraison s'ajoute au total](commander.png)

### Le client suit son colis

![Le client suit son colis](suivi.png)

### L'employée voit son travail, du prévu au réel

![L'employée voit son travail, du prévu au réel](travail.png)

### La responsable suit l'équipe

![La responsable suit l'équipe](planning.png)

### Le stock par article

![Le stock par article](stock.png)

### Les ventes par semaine ou par mois

![Les ventes par semaine ou par mois](ventes.png)

## L'architecture

```mermaid
flowchart LR
  A[Téléphone ou ordinateur] -->|HTTPS| B[Application Flask]
  B --> C[(MySQL)]
  B --> D[Photos allégées]
  B -.->|message prêt à envoyer| E[WhatsApp]
```

## Les choix techniques

1. **Les règles importantes sont aussi dans la base.** Une erreur de l'application ne peut pas effacer une vente.
2. **Une action, une transaction.** Si une étape échoue, rien n'est enregistré.
3. **Des pages légères.** Les photos sont réduites avant l'envoi, puis converties en WebP.
4. **Des essais automatiques** suivent les parcours complets: commander, livrer, encaisser, coudre, acheter.
5. **WhatsApp reste entre les mains de l'équipe.** La plateforme écrit le message, une personne l'envoie.
