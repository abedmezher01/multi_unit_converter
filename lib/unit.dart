double convertUnit(
  double value,
  String fromUnit,
  String toUnit,
  int category,
) {
  double fromFactor=1;
  double toFactor=1;
  if(category==1){
    if(fromUnit=='kilometer'){
      fromFactor=1000;
    }else if(fromUnit=='meter'){
      fromFactor=1;


    }else if(fromUnit=='centimeter'){
      fromFactor=0.01;
    }
    if(toUnit=='kilometer'){
      toFactor=1000;

    }else if(toUnit=='meter'){
      toFactor=1;
    }
    else if(toUnit=='centimeter'){
      toFactor=0.01;

    }
    return value * fromFactor/toFactor;
  } else if (category == 2) {

    if (fromUnit == 'kilogram') {
      fromFactor = 1000;
    } else if (fromUnit == 'gram') {
      fromFactor = 1;
    } else if (fromUnit == 'pound') {
      fromFactor = 453.592;
    }

    if (toUnit == 'kilogram') {
      toFactor = 1000;
    } else if (toUnit == 'gram') {
      toFactor = 1;
    } else if (toUnit == 'pound') {
      toFactor = 453.592;
    }

    return value * fromFactor / toFactor;
  }else if (category == 3) {

    if (fromUnit == 'liter') {
      fromFactor = 1;
    } else if (fromUnit == 'milliliter') {
      fromFactor = 0.001;
    }

    if (toUnit == 'liter') {
      toFactor = 1;
    } else if (toUnit == 'milliliter') {
      toFactor = 0.001;
    }

    return value * fromFactor / toFactor;
  } else if (category == 4) {

    double celsius = value;

    if (fromUnit == 'fahrenheit') {
      celsius = (value - 32) * 5 / 9;
    }

    if (toUnit == 'fahrenheit') {
      return (celsius * 9 / 5) + 32;
    }

    return celsius;
  }

  return value;
}


