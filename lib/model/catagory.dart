class Catagoryy {
  static String sportId = 'sport';
  static String musicId = 'music';
  static String moviesId = 'movies';
  String? titel;
  String? image;
  String?idCatagoy;

  Catagoryy({
    required this.titel, required this.image, required this.idCatagoy,
  });

  Catagoryy.idCatagory(this.idCatagoy){
    if (idCatagoy == sportId) {
      titel = 'Sport';
      image = 'assets/images/sports.png';
    }
    else if (idCatagoy == musicId) {
      titel = 'Music';
      image = 'assets/images/music.png';
    } else {
      titel = 'Movies';
      image = 'assets/images/movies.png';
    }
  }
   static List<Catagoryy>getCatagoryy(){
    return[
      Catagoryy.idCatagory(sportId),
      Catagoryy.idCatagory(musicId),
      Catagoryy.idCatagory(moviesId),
    ];
  }
}