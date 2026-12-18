import '../models/candi.dart';

// Sesuaikan nama file gambar dengan file yang ada di folder lib/images/
// Kalau kamu sudah punya file data candi sendiri, pakai punyamu saja,
// asal setiap Candi punya field: name, location, description, type, imageAsset, imageUrls.
const List<Candi> candiList = [
  Candi(
    name: 'Candi Borobudur',
    location: 'Magelang, Jawa Tengah',
    description:
        'Candi Buddha terbesar di Indonesia yang berdiri di Kabupaten Magelang, Jawa Tengah.',
    type: 'Candi Buddha',
    imageAsset: 'lib/images/borobudur.jpg',
    imageUrls: [],
  ),
  Candi(
    name: 'Candi Prambanan',
    location: 'Sleman, Yogyakarta',
    description:
        'Kompleks candi Hindu yang terkenal dengan tiga candi utama untuk Trimurti.',
    type: 'Candi Hindu',
    imageAsset: 'lib/images/prambanan.jpg',
    imageUrls: [],
  ),
  Candi(
    name: 'Candi Mendut',
    location: 'Magelang, Jawa Tengah',
    description:
        'Candi Buddha yang terletak tidak jauh dari Candi Borobudur dan Candi Pawon.',
    type: 'Candi Buddha',
    imageAsset: 'lib/images/mendut.jpg',
    imageUrls: [],
  ),
  Candi(
    name: 'Candi Sewu',
    location: 'Klaten, Jawa Tengah',
    description:
        'Kompleks candi Buddha yang berada di dekat Candi Prambanan.',
    type: 'Candi Buddha',
    imageAsset: 'lib/images/sewu.jpg',
    imageUrls: [],
  ),
];
