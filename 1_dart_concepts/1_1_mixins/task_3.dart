/// Object equipable by a [Character].
abstract class Item {}

/// Mixin for weapons that can be equipped in hands.
mixin WeaponMixin on Item {
  int get damage;
}

/// Mixin for armor that can be equipped in various slots.
mixin ArmorMixin on Item {
  int get defense;
}

/// Entity equipping [Item]s.
class Character {
  Item? leftHand;
  Item? rightHand;
  Item? hat;
  Item? torso;
  Item? legs;
  Item? shoes;

  /// Returns all the [Item]s equipped by this [Character].
  Iterable<Item> get equipped =>
      [leftHand, rightHand, hat, torso, legs, shoes].whereType<Item>();

  /// Returns the total damage of this [Character].
  int get damage {
    int totalDamage = 0;
    for (Item item in equipped) {
      if (item is WeaponMixin) {
        totalDamage += item.damage;
      }
    }
    return totalDamage;
  }

  /// Returns the total defense of this [Character].
  int get defense {
    int totalDefense = 0;
    for (Item item in equipped) {
      if (item is ArmorMixin) {
        totalDefense += item.defense;
      }
    }
    return totalDefense;
  }

  /// Equips the provided [item], meaning putting it to the corresponding slot.
  ///
  /// If there's already a slot occupied, then throws a [OverflowException].
  void equip(Item item) {
    if (item is WeaponMixin) {
      if (leftHand == null) {
        leftHand = item;
      } else if (rightHand == null) {
        rightHand = item;
      } else {
        throw OverflowException();
      }
    } else if (item is ArmorMixin) {
      if (item is HatMixin && hat == null) {
        hat = item;
      } else if (item is TorsoMixin && torso == null) {
        torso = item;
      } else if (item is LegsMixin && legs == null) {
        legs = item;
      } else if (item is ShoesMixin && shoes == null) {
        shoes = item;
      } else {
        throw OverflowException();
      }
    } else {
      throw ArgumentError('Item must be either a weapon or armor');
    }
  }
}

/// [Exception] indicating there's no place left in the [Character]'s slot.
class OverflowException implements Exception {}

// Additional mixins for armor categorization
mixin HatMixin on ArmorMixin {}
mixin TorsoMixin on ArmorMixin {}
mixin LegsMixin on ArmorMixin {}
mixin ShoesMixin on ArmorMixin {}

// Example concrete item classes
class Sword extends Item with WeaponMixin {
  @override
  int get damage => 25;
}

class Helmet extends Item with ArmorMixin, HatMixin {
  @override
  int get defense => 15;
}

class ChestPlate extends Item with ArmorMixin, TorsoMixin {
  @override
  int get defense => 30;
}

class Boots extends Item with ArmorMixin, ShoesMixin {
  @override
  int get defense => 10;
}

void main() {
  // Example usage
  Character warrior = Character();
  
  // Equip some items
  warrior.equip(Sword());
  warrior.equip(Helmet());
  warrior.equip(ChestPlate());
  warrior.equip(Boots());
  
  print('Total damage: ${warrior.damage}');
  print('Total defense: ${warrior.defense}');
  print('Equipped items: ${warrior.equipped.length}');
}