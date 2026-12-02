I64 detect(I64 current, I64 destination) {
  if (current == destination) return 6;
  else {
    if (destination > current) return (destination - current);
    else {
      return (6 - (current - destination));
    }
  }
}

U0 MyProgram()
{

  // Author: Rohit_08
  
  I64 total = 0;
  I64 current = 0;
  I64 distance = 0;
  I64 j = 0;

  U8 *str = "yggvgoyggrgovrgvvogyy"
             "vvryyggygvgvvogovyovo"
             "ggrrvvrovgyvyovyooggy"
             "vrgvgvrggggvrrvoggvoy"
             "ogvvgvygyvgvvgyvyrggg"
             "rvggovrgvogrvrovgroor"
             "govgggyyvoygrovyroygo"
             "gogryvvgrvrroyvovyoyv"
             "vovyyogyyogvgvogvvgvg"
             "yrgvooyryrgovyvygyyrr"
             "vvvyoygyoyovyvgoryyrg"
             "gvyooovgyvyoggvovyyvg"
             "ororrrygorgyogggvryyr"
             "yvgoorgvoyryyovgyvygo"
             "gogvyvrvygrryogryoygg"
             "ggryrgroorvvgrygovyvy"
             "yvgrrygvorgvooygygovr"
             "vvyoggvrgryvvvgvvgvgr"
             "grvoygogvvvyvgvrrygvo"
             "vvyyvgggvvorgoogvgygg"
             "yvvrovygyyorgvgvyoyvy"
             "vrorgryyvvogygggovggo"
             "vvvggyoggvvgvgvgvvoov"
             "vovryvvvovgovgrvgooyo"
             "vgoggyogvrgvgrygyyooo"
             "rgogoovvyovvvoygvygyg"
             "oygovgoyogvgogygovgvy"
             "ggvgvgooyrrvgvggrvvgy"
             "yyyygrggvovrvgoryooyr"
             "ggovvgvoogrygygorvrrr"
             "govvyvvvogygyvygrgrgo"
             "yrvgvvrygyyogvrrgoyry"
             "rvrvyoyggyrgggyvgorvg"
             "yoggvoyvrvvorygovvygo"
             "vvovvogyovvrvyogvyyro"
             "gyvvggvvygooyvggvgvvy"
             "vgoovvoggvgrvrgoyoyyo"
             "vyvyoyoyvyggorvogyogy"
             "vyyyyyoygvrgggyrvgvgo"
             "vyrvgogoorovgvvvgvryo"
             "vgyvyvyoryoyggogorygv"
             "yrgooyvvgryyyrvyvvrgv"
             "goorggvvgrvvgovoyvgyo"
             "gvoggovoovgvgygvrvovy"
             "yovogoyvrvvgoyyovgvyg"
             "vogyvvvgyyvrrrgryoyvo"
             "gvvgyovovygvgggvyrggr"
             "vvvovrrorvvrgovvooryg"
             "vvvrggvgrvrgogooryoog"
             "gogvoyvyZ";
 

  while (str[j] != 'Z') {
    distance = 0;

    if (str[j] == 'r') {
      distance = detect(current, 0);
      current = 0;
    }
    else if (str[j] == 'o') {
      distance = detect(current, 1);
      current = 1;
    }
    else if (str[j] == 'y') {
      distance = detect(current, 2);
      current = 2;
    }
    else if (str[j] == 'g') {
      distance = detect(current, 3);
      current = 3;
    }
    else if (str[j] == 'b') {
      distance = detect(current, 4);
      current = 4;
    }
    else if (str[j] == 'v') {
      distance = detect(current, 5);
      current = 5;
    }

    total += distance;
    j++;
  }


  "%d\n", total;
}

MyProgram;
