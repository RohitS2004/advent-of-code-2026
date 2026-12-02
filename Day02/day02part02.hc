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
  I64 i = 0;
  I64 j = 0;

  I64 rCount = 0;
  I64 vCount = 0;
  I64 bCount = 0;
  I64 gCount = 0;
  I64 yCount = 0;
  I64 oCount = 0;
 
  // Mutable buffer instead of a string literal
  U8 str[2048];
  StrCpy(str,
    "yggvgoyggrgovrgvvogyy"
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
    "gogvoyvyZ");
  
  
  while (str[i] != 'Z') {
    if (str[i] == 'r') rCount++;
    else if (str[i] == 'v') vCount++;
    else if (str[i] == 'b') bCount++;
    else if (str[i] == 'g') gCount++;
    else if (str[i] == 'y') yCount++;
    else oCount++;

    i++;
  }   

  i = 0;
  while (str[i] != 'Z') {
    if (rCount != 0) {
      str[i] = 'r';
      rCount--;
    }
    else if (vCount != 0) {
      str[i] = 'v';
      vCount--;
    }
    else if (bCount != 0) {
      str[i] = 'b';
      bCount--;
    }
    else if (gCount != 0) {
      str[i] = 'g';
      gCount--;
    }
    else if (yCount != 0) {
      str[i] = 'y';
      yCount--;
    }
    else if (oCount != 0) {
      str[i] = 'o';
      oCount--;
    }

    i++;
  }
 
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
