
abstract class  CoffeeMachine {
   //Common Method
   addGroundCoffee();
}

abstract class  EspressoMachine extends CoffeeMachine {
   brewEspressoCoffee();
}

abstract class  FilterMachine  extends CoffeeMachine  {
   brewFilterCoffee();
}


class EspressoCoffeeMachine implements EspressoMachine {

   //CommonMethod
   @override
   addGroundCoffee() {
      print("Add Ground Coffee Beans");
   }

   @override
   brewEspressoCoffee() {
      print("Espresso Coffee is ready");
   }
}

//------------------------------------------------------------------------------------

class FilterCoffeeMachine implements FilterMachine {

   //CommonMethod
   @override
   addGroundCoffee() {
      print("Add Ground Coffee Beans");
   }

   @override
   brewFilterCoffee() {
      print("Filter Coffee is ready");
   }
}