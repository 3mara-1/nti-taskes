class Doctor {
  final String name;
  final String speciality;
  final String desc;
  final String exper;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  bool isFavorite;

  Doctor({
    required this.name,
    required this.speciality,
    required this.desc,
    required this.exper,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    this.isFavorite = false,
  });
}

 List<Doctor> doctorList=
     [
      Doctor(
        name: 'Dr. Shruti Kedia',
        speciality: 'Upasak Clinic',
        desc:'Tooths Dentist',
        exper:'7 Years experience ',
        imageUrl: 'assets/images/image4.png',
        rating: 4.5,
        reviewCount: 1234,
        isFavorite: true,
      ),
      Doctor(
        name: 'Dr. Watamaniuk',

        speciality: 'Upasak Clinic',
                        desc:'Tooths Dentist',
                                exper:'5 Years experience ',


        imageUrl: 'assets/images/image3.png',
        rating: 4.2,
        reviewCount: 1234,
        isFavorite: false,
      ),
      Doctor(
        name: 'Dr. Crownover',
        speciality: 'Dallas Dentist',
        desc:'Tooths Dentist',
                exper:'4 Years experience ',

        imageUrl: 'assets/images/image2.png',
        rating: 4.8,
        reviewCount: 1834,
        isFavorite: true,
      ),
      Doctor(
        name: 'Dr. Balestra',
        speciality: 'Upasak Clinic',
                        desc:'Tooths Dentist',
        exper:'9 Years experience ',

        imageUrl: 'assets/images/image1.png',
        rating: 4.3,
        reviewCount: 1234,
        isFavorite: false,
      ),
    ];

