-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 11, 2026 at 04:03 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gurindam_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `adminID` int NOT NULL,
  `position` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `hireDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`adminID`, `position`, `hireDate`) VALUES
(17, 'System Administrator', '2023-01-01');

-- --------------------------------------------------------

--
-- Table structure for table `contributors`
--

CREATE TABLE `contributors` (
  `contributorID` int NOT NULL,
  `bio` text COLLATE utf8mb4_general_ci,
  `contributorSince` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contributors`
--

INSERT INTO `contributors` (`contributorID`, `bio`, `contributorSince`) VALUES
(1, 'Traditional poetry enthusiast with focus on historical themes', '2021-03-15'),
(2, 'Modern gurindam writer with spiritual themes', '2020-11-08'),
(3, 'Renowned gurindam scholar and historian', '2022-01-22'),
(4, 'Romantic gurindam specialist', '2019-07-30'),
(5, 'Emerging contributor focusing on ethical themes', '2022-06-10'),
(6, 'Spiritual and moral guidance through gurindam', '2023-02-14'),
(7, 'Philosophical and religious gurindam writer', '2021-09-05'),
(8, 'Nature-inspired gurindam creator', '2018-04-18');

-- --------------------------------------------------------

--
-- Table structure for table `gurindams`
--

CREATE TABLE `gurindams` (
  `gurindamID` int NOT NULL,
  `title` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `content` text COLLATE utf8mb4_general_ci NOT NULL,
  `submissionDate` date DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `themeID` int DEFAULT NULL,
  `authorID` int DEFAULT NULL,
  `adminID` int DEFAULT NULL,
  `isFeatured` tinyint(1) DEFAULT '0',
  `featuredDate` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gurindams`
--

INSERT INTO `gurindams` (`gurindamID`, `title`, `content`, `submissionDate`, `status`, `themeID`, `authorID`, `adminID`, `isFeatured`, `featuredDate`) VALUES
(1, 'Awal Bicara', 'Bunga melur di atas peti,\nHarum baunya menusuk jiwa.\n\nBudi bahasa hiasan diri,\nSifat mulia tiada kecewa.', '2024-07-05', 'Approved', 3, 1, 17, 0, NULL),
(2, 'Lautan Falsafah', 'Lautan luas jangan ditakuti,\nAsalkan ada kapal yang kuat.\n\nDunia ilmu perlu dimaliki,\nBarulah hidup mendapat berkat.\n\nBuku dibaca setiap masa,\nMinda luas cerdik sentosa.', '2024-07-12', 'Approved', 6, 3, 17, 0, NULL),
(3, 'Setia Rindu', 'Bulan purnama terbit tinggi,\nCahaya redup menyapa jiwa.\n\nSetia berjanji sehidup semati,\nKasih terjalin penuh wibawa.', '2024-08-10', 'Approved', 4, 4, 17, 0, NULL),
(4, 'Pahlawan Silam', 'Tersisip keris di pinggang tuan,\nLambang kuasa dan kedaulatan.\n\nJanganlah silap dalam perbuatan,\nKeris makan tuan jadi sebutan.', '2024-08-22', 'Approved', 1, 5, 17, 0, NULL),
(5, 'Sujud Malam', 'Fajar menyingsing di ufuk sana,\nSujud syukur kepada Tuhan.\n\nDunia ini hanya sementara,\nAkhirat juga tempat tujuan.', '2024-09-03', 'Approved', 2, 7, 17, 0, NULL),
(6, 'Rimba Hijau', 'Pepohon hijau tegak berdiri,\nOksigen bersih diberi percuma.\n\nJanganlah kita tamak diri,\nMusnah alam tanggung bersama.', '2024-09-18', 'Approved', 5, 8, 17, 0, NULL),
(7, 'Ukhuwah Sejati', 'Kawan ketawa ramai sekali,\nKawan menangis sukar dicari.\n\nJaga ukhuwah setulus hati,\nBiar kekal sampai ke mati.', '2024-10-01', 'Approved', 6, 2, 17, 0, NULL),
(8, 'Adab Berguru', 'Hormati guru setulus hati,\nBerkat ilmu mudah meresap.\n\nTuntutlah ilmu hingga ke mati,\nAgar hidup tidak tersilap.', '2024-10-15', 'Approved', 3, 6, 17, 0, NULL),
(9, 'Arus Zaman', 'Air sungai takkan berpatah,\nTerus mengalir ke muara.\n\nMasa berlalu janganlah gundah,\nGunakan ia sehabis daya.', '2024-11-09', 'Approved', 5, 3, 17, 0, NULL),
(10, 'Suluh Iman', 'Lampu menerang jalan yang gelap,\nIman menyuluh jalan yang benar.\n\nJangan biarkan mata tersilap,\nTerpesona dengan dunia yang samar.', '2024-11-20', 'Approved', 2, 1, 17, 0, NULL),
(11, 'Kasih Bonda', 'Sembilan bulan dikandung badan,\nNyawa sanggup jadi taruhan.\n\nKasih ibu tiada sempadan,\nSyurga di bawah tapak kaki tuan.', '2024-12-11', 'Approved', 4, 2, 17, 0, NULL),
(12, 'Tanah Air', 'Gagah berani di barisan depan,\nMenjaga kedaulatan tanah air.\n\nNyawa digadai demi harapan,\nSemangat juang takkan berakhir.', '2024-12-25', 'Approved', 1, 8, 17, 0, NULL),
(13, 'Sabar Ujian', 'Ujian datang bertalu-talu,\nJanganlah putus harapan diri.\n\nAwan hitam akan berlalu,\nPelangi indah menanti nanti.', '2025-01-04', 'Approved', 6, 5, 17, 0, NULL),
(14, 'Bersih Alam', 'Rumah bersih hati pun senang,\nKeluarga bahagia hidup ceria.\n\nSampah dikutip kuman pun hilang,\nBadan sihat bertenaga sentiasa.', '2025-01-19', 'Approved', 5, 6, 17, 0, NULL),
(15, 'Malu Terpuji', 'Sifat malu perisai iman,\nMenjaga maruah dari noda.\n\nHiasi diri setiap zaman,\nAgar akhlak sentiasa terjaga.', '2025-02-07', 'Approved', 3, 7, 17, 0, NULL),
(16, 'Selat Melaka', 'Melaka megah di selat sempit,\nPedagang datang dari serata.\n\nKeadilan raja jangan dihimpit,\nRakyat makmur kaya harta.', '2025-02-21', 'Approved', 1, 4, 17, 0, NULL),
(17, 'Tawakal Hati', 'Rezeki sikit jangan dikeluh,\nRezeki banyak janganlah megah.\n\nHati tenang jika berteduh,\nDi bawah naungan iman yang teguh.', '2025-03-03', 'Approved', 2, 2, 17, 0, NULL),
(18, 'Era Digital', 'Hujung jari dunia dicapai,\nMaklumat datang pantas sekali.\n\nFitnah tersebar janganlah lalai,\nSaring dahulu sebelum dibeli.', '2025-03-29', 'Approved', 6, 3, 17, 0, NULL),
(19, 'Budi Pekerti', 'Hendak pandai rajinlah belajar,\nJanganlah malas membuang waktu.\n\nHati yang lurus jiwa yang sabar,\nPasti kejayaan datang membantu.', '2025-04-12', 'Approved', 3, 5, 17, 0, NULL),
(20, 'Cinta Suci', 'Bunga mawar merah merona,\nTumbuh subur di taman hati.\n\nCinta murni sungguh bermakna,\nTanda syukur kepada Ilahi.', '2025-04-28', 'Approved', 4, 1, 17, 0, NULL),
(21, 'Flora Rimba', 'Hutan rimba paru-paru dunia,\nTempat berteduh segala nyawa.\n\nJagalah alam sebaiknya,\nAgar anak cucu tidak kecewa.', '2025-05-05', 'Approved', 5, 2, 17, 0, NULL),
(22, 'Zikir Pagi', 'Fajar menyingsing di ufuk sana,\nSujud syukur kepada Tuhan.\n\nDunia ini hanya sementara,\nAkhirat juga tempat tujuan.', '2025-05-22', 'Approved', 2, 6, 17, 0, NULL),
(23, 'Sejarah Bangsa', 'Matahari terbit di ufuk timur,\nSinar menerang lembah dan desa.\n\nSejarah lama jangan dikubur,\nJadi pedoman sepanjang masa.', '2025-06-10', 'Approved', 1, 3, 17, 0, NULL),
(24, 'Minda Tajam', 'Meniti senja biasan mentari,\nMerkah setitis menjelang kabut.\n\nDi rak-rak buku tersusun rapi,\nKhazanah ilmu tak pernah susut.', '2025-06-25', 'Approved', 6, 8, 17, 0, NULL),
(25, 'Adab Bertutur', 'Bicara biarlah dengan bijak,\nAgar tidak menyinggung rasa.\n\nSabar itu benteng diri,\nMenepis amarah di dalam hati.', '2025-07-08', 'Approved', 3, 4, 17, 0, NULL),
(26, 'Kasih Abadi', 'Bukan harta yang dicari,\nBukan rupa yang dipuja.\n\nCukup sekadar setia diri,\nHingga ke syurga kita bersama.', '2025-07-30', 'Approved', 4, 7, 17, 0, NULL),
(27, 'Lestari Alam', 'Tanam pokok hijaukan taman,\nUdara segar sepanjang zaman.\n\nFlora fauna khazanah bumi,\nLestarikan ia sepenuh hati.', '2025-08-14', 'Approved', 5, 1, 17, 0, NULL),
(28, 'Tiang Agama', 'Solat itu tiang agama,\nJangan ditinggal walau seketika.\n\nHati tenang hidup bermakna,\nTerhindar dari api neraka.', '2025-08-28', 'Approved', 2, 5, 17, 0, NULL),
(29, 'Hikmah Sabar', 'Ujian datang bertalu-talu,\nJanganlah putus harapan diri.\n\nAwan hitam akan berlalu,\nPelangi indah menanti nanti.', '2025-09-11', 'Approved', 6, 2, 17, 0, NULL),
(30, 'Adat Melayu', 'Sireh pinang dalam cerana,\nTanda jemputan penuh tertib.\n\nAdat dijunjung ilmu dibina,\nHidup mulia tiada aib.', '2025-09-27', 'Approved', 1, 6, 17, 0, NULL),
(31, 'Ikhlas Bekerja', 'Bangun pagi wajah ceria,\nMencari rezeki buat keluarga.\n\nHati ikhlas dalam bekerja,\nPasti Tuhan beri pahala.', '2025-10-05', 'Approved', 3, 4, 17, 0, NULL),
(32, 'Rindu Desa', 'Sawah terbentang saujana mata,\nBau lumpur harum dirasa.\n\nKini tinggal di celah kota,\nRindu kampung setiap masa.', '2025-10-22', 'Approved', 4, 8, 17, 0, NULL),
(33, 'Syukur Nikmat', 'Rintik hujan membasahi bumi,\nTumbuhan layu segar kembali.\n\nNikmat Tuhan kita fahami,\nTiada satu yang sia-sia di sini.', '2025-11-14', 'Approved', 5, 1, 17, 0, NULL),
(34, 'Waris Berakal', 'Bahasa menunjukkan bangsa kita,\nLembut tutur indah pekerti.\n\nJangan dikotori dengan nista,\nHilanglah seri hilanglah bakti.', '2025-11-29', 'Approved', 1, 2, 17, 0, NULL),
(35, 'Tujuan Hidup', 'Siapa kita di bumi ini,\nHanyalah musafir yang singgah sebentar.\n\nCari bekalan untuk ke sana,\nSebelum nyawa ditarik keluar.', '2025-12-05', 'Pending', 6, 5, 17, 0, NULL),
(36, 'Taubat Hamba', 'Selagi nyawa dikandung badan,\nPintu taubat terbuka luas.\n\nJangan tunggu esok lusa,\nNanti ajal datang menerjang puas.', '2025-12-15', 'Approved', 2, 3, 17, 0, NULL),
(37, 'Masa Emas', 'Masa berlalu tanpa menunggu,\nSetiap detik amat berharga.\n\nGunakan waktu sebaik mungkin,\nAgar hidup tidak sia-sia.', '2025-12-20', 'Approved', 6, 7, 17, 0, NULL),
(38, 'Jujur Kata', 'Kata dikota jangan dimungkir,\nBarulah orang percaya kita.\n\nIkhlas itu rahsia hati,\nHanya Tuhan yang mengerti.', '2025-12-25', 'Approved', 3, 8, 17, 0, NULL),
(39, 'Sinar Harapan', 'Semalam berlalu sebagai mimpi,\nEsok datang sebagai harapan.\n\nHari ini kita mendaki,\nMenuju puncak masa depan.', '2025-12-29', 'Pending', 6, 6, 17, 0, NULL),
(40, 'Penutup Kata', 'Meniti senja di ufuk barat,\nTanda hari akan berakhir.\n\nIstighfar hamba dengan syarat,\nDosa lama moga dipinggir.', '2025-12-31', 'Approved', 2, 1, 17, 0, NULL),
(41, 'Hikmah Alam', 'Gunung tinggi mencecah awan,\nUdara segar nyaman dirasa,\nLestarikan alam wahai kawan,\nTanda syukur pada Yang Esa.\n\nJangan biarkan hutan terbakar,\nNanti bumi menjadi gersang,\nHati manusia perlu sedar,\nSebelum semua menjadi arang.', '2024-07-20', 'Approved', 5, 2, 17, 0, NULL),
(42, 'Adab Bertamu', 'Datang bertamu penuh tertib,\nMemberi salam di pintu depan,\nJanganlah kita membuka aib,\nJaga maruah dalam ucapan.\n\nSireh pinang dalam cerana,\nLambang budi orang Melayu,\nBicara santun penuh makna,\nBiar harmoni sentiasa padu.', '2024-08-05', 'Approved', 1, 4, 17, 0, NULL),
(43, 'Cinta Hakiki', 'Bukan emas yang menjadi ukuran,\nBukan harta yang dipandang mata,\nKasih sejati penuh kesabaran,\nMembina hidup aman sejahtera.\n\nJika setia menjadi paksi,\nRibut melanda takkan goyah,\nSaling mengerti saling mengisi,\nHidup diberkati penuh rahmah.', '2024-08-15', 'Approved', 4, 6, 17, 0, NULL),
(44, 'Suluh Kehidupan', 'Al-Quran dibaca setiap hari,\nMenjadi ubat jiwa yang lara,\nPetunjuk jalan ke syurga abadi,\nTerhindar kita dari sengsara.\n\nZikirullah membasuh hati,\nDari debu dosa dunia,\nSentiasa ingat kita kan mati,\nSediakan bekal untuk ke sana.', '2024-09-10', 'Approved', 2, 8, 17, 0, NULL),
(45, 'Minda Bestari', 'Membaca itu jambatan ilmu,\nMeneroka dunia tanpa sempadan,\nJangan biarkan waktu berlalu,\nTanpa manfaat menjadi beban.\n\nMinda yang cerdas jiwa yang kuat,\nHasil dari tekun belajar,\nAmalkan ilmu beri manfaat,\nAgar hidup sentiasa bersinar.', '2024-09-25', 'Approved', 6, 1, 17, 0, NULL),
(46, 'Tanggungjawab Diri', 'Amanah dipikul janganlah culas,\nSetiap janji perlu dikota,\nJangan mengharap pujian balas,\nKerana Tuhan melihat kita.\n\nJujur dalam setiap perkara,\nWalau pahit untuk ditelan,\nBarulah hidup aman sentosa,\nMenjadi contoh sepanjang jalan.', '2024-10-05', 'Approved', 3, 3, 17, 0, NULL),
(47, 'Pusaka Rimba', 'Hutan tebal khazanah bangsa,\nTempat berteduh mergastua,\nJanganlah kita berbuat dosa,\nMerobek alam sesuka jiwa.\n\nSungai jernih mengalir tenang,\nIkan berenang riang sekali,\nAlam dijaga sentiasa menang,\nWarisan indah kekal abadi.', '2024-10-18', 'Approved', 5, 5, 17, 0, NULL),
(48, 'Sinar Merdeka', 'Kibar bendera di puncak tinggi,\nTanda negara sudah merdeka,\nJangan biarkan musuh menghampiri,\nMenghancurkan keamanan yang ada.\n\nSemangat wira dalam dada,\nTakkan luntur ditelan zaman,\nJaga kedaulatan yang sedia,\nAgar rakyat hidup aman.', '2024-11-02', 'Approved', 1, 7, 17, 0, NULL),
(49, 'Sabar Diuji', 'Bila ujian datang melanda,\nJanganlah cepat merasa putus,\nTunduk sujud pada Yang Esa,\nMohon petunjuk yang lurus.\n\nHati yang sabar kunci bahagia,\nMenempuh onak duri kehidupan,\nSetiap kesulitan ada hikmahnya,\nTuhan takkan beri beban berlebihan.', '2024-11-15', 'Approved', 6, 2, 17, 0, NULL),
(50, 'Ukhuwah Islamiah', 'Tangan dihulur tanda saudara,\nSaling membantu dalam susah,\nJangan biarkan hasad melanda,\nMemutus ikatan yang indah.\n\nSenyuman itu satu sedekah,\nMeringankan beban di dalam hati,\nHidup berjemaah penuh berkat,\nMencari redha Ilahi.', '2024-12-04', 'Approved', 2, 4, 17, 0, NULL),
(51, 'Indah Bahasa', 'Bahasa jiwa bangsa kita,\nTutur katanya penuh kiasan,\nJangan dikotori dengan nista,\nHilanglah seri jadi sanjungan.\n\nBudi bahasa cermin peribadi,\nMenunjukkan asal usul keturunan,\nHormat orang setulus hati,\nBarulah hidup penuh ketenangan.', '2024-12-20', 'Approved', 3, 6, 17, 0, NULL),
(52, 'Malam Syahdu', 'Bintang berkelip di langit luas,\nMalam gelap sunyi sepi,\nSyukur nikmat tak pernah puas,\nRahmat Tuhan memenuhi bumi.\n\nTidur lena dalam perlindungan,\nEsok bangun dengan azam baru,\nSegala usaha dalam harapan,\nMendapat berkat dari Yang Satu.', '2025-01-08', 'Approved', 6, 8, 17, 0, NULL),
(53, 'Kasih Terpatri', 'Rindu di hati tiada penghujung,\nMengenang kasih yang jauh di mata,\nDoa dikirim tanda menyanjung,\nSemoga bahagia sentiasa bertahta.\n\nKesetiaan itu bukan paksaan,\nIa lahir dari hati yang tulus,\nWalau jauh dalam kejauhan,\nIkatan kita takkan putus.', '2025-01-25', 'Approved', 4, 1, 17, 0, NULL),
(54, 'Air Khazanah', 'Air mengalir dari gunung,\nMemberi kehidupan pada bumi,\nJanganlah kita duduk termenung,\nMelihat sungai dicemar diri.\n\nKebersihan itu sebahagian iman,\nJagalah sumber air kita,\nAgar kekal sepanjang zaman,\nNikmat Tuhan untuk manusia.', '2025-02-10', 'Approved', 5, 3, 17, 0, NULL),
(55, 'Jejak Pahlawan', 'Melaka jatuh kerana khianat,\nBukan kerana kurangnya senjata,\nAmbil iktibar sebagai amanat,\nJaga perpaduan sesama kita.\n\nJangan biarkan sejarah berulang,\nMenang jadi arang kalah jadi abu,\nSemangat juang takkan hilang,\nSelagi bangsa bersatu padu.', '2025-02-28', 'Approved', 1, 5, 17, 0, NULL),
(56, 'Syukur Rezeki', 'Sikit atau banyak rezeki kita,\nSyukurlah dengan hati terbuka,\nJanganlah iri melihat harta,\nOrang lain yang kaya raya.\n\nKetenangan bukan pada benda,\nTapi pada hati yang merasa cukup,\nBerkat hidup pada doa,\nDan usaha yang tak pernah tutup.', '2025-03-12', 'Approved', 2, 7, 17, 0, NULL),
(57, 'Hati Emas', 'Wajah yang cantik akan pudar,\nDitelan usia yang semakin tua,\nHati yang baik perlu sedar,\nIa kekal abadi selamanya.\n\nBerbuat baik pada sesama,\nTanpa mengira pangkat dan darjat,\nItulah sifat paling utama,\nBekal kita di hari akhirat.', '2025-03-25', 'Approved', 3, 2, 17, 0, NULL),
(58, 'Dunia Digital', 'Ilmu di hujung jari sahaja,\nSegala maklumat pantas dicapai,\nJanganlah leka asyik bermanja,\nHingga tugas utama terabai.\n\nSaringlah berita sebelum percaya,\nFitnah akhir zaman sangat bahaya,\nGunakan teknologi sebaik daya,\nAgar hidup lebih berjaya.', '2025-04-05', 'Approved', 6, 4, 17, 0, NULL),
(59, 'Flora Dan Fauna', 'Burung berkicau di dahan pokok,\nMenyambut pagi dengan gembira,\nJanganlah kita menjadi perosak,\nMembunuh nyawa tanpa bicara.\n\nKeseimbangan alam perlu dijaga,\nSetiap makhluk ada peranannya,\nSayangi bumi rumah kita,\nAgar lestari selamanya.', '2025-04-20', 'Approved', 5, 6, 17, 0, NULL),
(60, 'Pesan Ayah', 'Ayah bekerja di bawah panas,\nMencari nafkah buat keluarga,\nJanganlah anak menjadi malas,\nBuanglah masa dengan sia-sia.\n\nBelajarlah tekun gapai impian,\nBalaslah jasa orang tua,\nJadilah insan penuh harapan,\nKebanggaan kami semua.', '2025-05-02', 'Approved', 3, 8, 17, 0, NULL),
(61, 'Nur Iman', 'Iman itu bagai mutiara,\nPerlu dijaga supaya bersinar,\nJangan biarkan nafsu membara,\nMenyesatkan kita dari yang benar.\n\nIstiqamah dalam ketaatan,\nWalau dunia penuh godaan,\nTuhan sentiasa beri kekuatan,\nKepada hamba yang ada iman.', '2025-05-18', 'Approved', 2, 1, 17, 0, NULL),
(62, 'Rindu Kampung', 'Sawah terbentang menghijau lagi,\nBau lumpur mengusik kenangan,\nRindu di hati tak terperi,\nMengenang desa dalam bayangan.\n\nIbu dan ayah setia menanti,\nKepulangan anak di hari raya,\nSuasana kampung tenang di hati,\nTiada ganti di mana jua.', '2025-06-07', 'Approved', 4, 3, 17, 0, NULL),
(63, 'Waris Berakal', 'Bahasa menunjukkan jati diri,\nLembut tutur indah pekerti,\nJanganlah sombong bangga diri,\nHingga adab dilupa mati.\n\nMerendah diri bukan bererti kalah,\nIa tanda orang berakal,\nSelesaikan masalah dengan tabah,\nAgar hubungan terus kekal.', '2025-06-22', 'Approved', 1, 5, 17, 0, NULL),
(64, 'Erti Sabar', 'Sabar itu separuh dari iman,\nMenahan amarah di dalam dada,\nJangan biarkan syaitan berkawan,\nMenghasut jiwa supaya membara.\n\nTenangkan hati dengan zikir,\nFikir dahulu sebelum bertindak,\nJanganlah kita menjadi mungkir,\nPada janji yang sudah diikat.', '2025-07-03', 'Approved', 6, 7, 17, 0, NULL),
(65, 'Alam Warisan', 'Gunung dan lembah anugerah Tuhan,\nPerlu dijaga dengan amanah,\nJangan biarkan ada kerosakan,\nNanti bumi menjadi punah.\n\nTanamlah pokok hijaukan dunia,\nBersihkan sungai dari sisa,\nBarulah hidup rasa bahagia,\nNikmat alam sepanjang masa.', '2025-07-15', 'Approved', 5, 2, 17, 0, NULL),
(66, 'Budi Pekerti', 'Orang berbudi kita berbahasa,\nOrang memberi kita merasa,\nJanganlah kita lupa jasa,\nKepada mereka yang berjasa.\n\nHidup bermasyarakat tolong-menolong,\nJanganlah hidup mementingkan diri,\nJanganlah kita menjadi sombong,\nHingga dibenci sana sini.', '2025-08-04', 'Approved', 3, 4, 17, 0, NULL),
(67, 'Solat Tiang Agama', 'Lima waktu jangan ditinggal,\nIa tiang yang mengukuhkan diri,\nJangan biarkan amal terpenggal,\nNanti menyesal di kemudian hari.\n\nSujudlah dengan penuh khusyuk,\nMengabdikan diri pada Yang Satu,\nHati yang keras akan melembut,\nBila solat dijaga waktu.', '2025-08-20', 'Approved', 2, 6, 17, 0, NULL),
(68, 'Sejarah Teladan', 'Hang Tuah dan Hang Jebat bersaudara,\nKesetiaan dan kebenaran menjadi taruhan,\nAmbil pengajaran buat semua,\nJangan biarkan ada perbalahan.\n\nNegara kuat bila bersatu,\nTanpa mengira warna kulit,\nJaga keamanan setiap waktu,\nAgar musuh tak dapat menyelit.', '2025-09-05', 'Approved', 1, 8, 17, 0, NULL),
(69, 'Cinta Halal', 'Cinta sejati selepas nikah,\nIkatan suci diredhai Allah,\nJanganlah kita melangkah salah,\nMengejar cinta yang membawa padah.\n\nMembina syurga di dalam rumah,\nSaling berkasih kerana Tuhan,\nHidup harmoni penuh rahmah,\nKekal bahagia dalam pelukan.', '2025-09-18', 'Approved', 4, 1, 17, 0, NULL),
(70, 'Masa Berlalu', 'Detik jam takkan berhenti,\nMasa berlalu pantas sekali,\nJanganlah leka membuang hari,\nTanpa ilmu di dalam diri.\n\nGunakan waktu sebaik mungkin,\nBeramal ibadat dan bekerja,\nJanganlah kita menjadi miskin,\nDi hari akhirat yang tiada belanja.', '2025-10-02', 'Approved', 6, 3, 17, 0, NULL),
(71, 'Hutan Tropika', 'Hujan turun membasahi bumi,\nHutan tropika segar kembali,\nKhazanah hijau perlu difahami,\nJangan sesekali kita mencuri.\n\nPembalakan haram bawa bencana,\nTanah runtuh banjir melanda,\nFikirkan nasib anak cucu kita,\nJika alam sudah tiada.', '2025-10-15', 'Approved', 5, 5, 17, 0, NULL),
(72, 'Amanah Pemimpin', 'Pangkat dan kuasa itu ujian,\nBukan untuk bermegah diri,\nJadilah pemimpin penuh ihsan,\nMenjaga rakyat sepenuh hati.\n\nKeadilan perlu diutamakan,\nJanganlah kita berat sebelah,\nSetiap perbuatan akan dipersoalkan,\nDi hadapan Tuhan Yang Maha Gagah.', '2025-11-01', 'Approved', 3, 7, 17, 0, NULL),
(73, 'Pesan Ibu', 'Ibu mengandung penuh derita,\nMelahirkan kita dengan nyawa,\nJanganlah derhaka pada mereka,\nNanti hidup penuh kecewa.\n\nSyurga itu di bawah kakinya,\nTaatilah selagi mereka ada,\nSentiasa doakan kesejahteraannya,\nAgar kita diredhai jua.', '2025-11-12', 'Rejected', 4, 2, 17, 0, NULL),
(74, 'Zikir Pagi', 'Bangun pagi mulakan hari,\nDengan zikir memuji Tuhan,\nMurahkan rezeki lapangkan hati,\nSegala urusan dalam bantuan.\n\nJanganlah malas mencari nafkah,\nBekerja kuat demi keluarga,\nHidup diberkati penuh barakah,\nJika niat kerana-Nya sahaja.', '2025-11-25', 'Approved', 2, 4, 17, 0, NULL),
(75, 'Jati Diri Melayu', 'Baju kurung dan baju melayu,\nWarisan bangsa sejak dahulu,\nJanganlah malu nampak layu,\nKekalkan identiti yang kita tahu.\n\nAdat resam perlu dijaga,\nBudaya murni jangan dilupa,\nBarulah bangsa rasa bangga,\nDi mata dunia kita ternama.', '2025-12-03', 'Approved', 1, 6, 17, 0, NULL),
(76, 'Hikmah Ujian', 'Awan hitam bawa hujan,\nSelepas itu pelangi muncul,\nBegitulah hidup dengan ujian,\nAgar jiwa tidak tumpul.\n\nBelajarlah dari setiap kegagalan,\nJangan cepat mengaku kalah,\nTuhan berikan kita kekuatan,\nJika kita sentiasa tabah.', '2025-12-10', 'Pending', 6, 8, 17, 0, NULL),
(77, 'Alam Bersih', 'Jangan buang sampah merata,\nJagalah kebersihan bandar kita,\nUdara bersih nikmat nyata,\nHidup sihat tanpa sengketa.\n\nGotong-royong amalan mulia,\nMerapatkan hubungan sesama jiran,\nLingkungan asri jiwa bahagia,\nMenjadi contoh masa depan.', '2025-12-15', 'Approved', 5, 1, 17, 0, NULL),
(78, 'Jujur Berniaga', 'Berniaga biarlah dengan jujur,\nJanganlah kita menipu timbangan,\nBarulah rezeki datang meluncur,\nBerkat hidup dalam ketenangan.\n\nPelanggan puas kita pun senang,\nKepercayaan orang sangat berharga,\nJanganlah tamak mahu menang,\nHingga menzalimi sesama warga.', '2025-12-18', 'Approved', 3, 3, 17, 0, NULL),
(79, 'Taqwa Penjaga', 'Taqwa itu pakaian jiwa,\nMelindungi kita dari maksiat,\nSentiasa ingat pada Yang Kuasa,\nDi mana jua kita berada.\n\nHati yang bersih cermin taqwa,\nSentiasa tenang dalam badai,\nHidup berkat penuh wibawa,\nJanji syurga akan dicapai.', '2025-12-21', 'Pending', 2, 5, 17, 0, NULL),
(80, 'Kasih Saudara', 'Darah mengalir dalam tubuh,\nMenghubungkan kita sebagai keluarga,\nJanganlah biarkan hubungan runtuh,\nDek kerana harta dunia.\n\nSaling memaafkan salah silap,\nJangan disimpan dendam di hati,\nUkhuwah sejati perlu tetap,\nHingga ke liang lahad nanti.', '2025-12-24', 'Approved', 4, 7, 17, 0, NULL),
(81, 'Masa Emas', 'Waktu itu ibarat pedang,\nJika tak dipotong ia memotong,\nJanganlah asyik duduk memandang,\nTanpa usaha kita kan rugi.\n\nSetiap saat sangat berharga,\nGunakan untuk perkara baik,\nBarulah kita rasa bangga,\nHidup bermakna terus menaik.', '2025-12-26', 'Approved', 6, 2, 17, 0, NULL),
(82, 'Warisan Keris', 'Hulu keris ukiran seni,\nBilahnya tajam berbisa sekali,\nWarisan bangsa perlu disenangi,\nJangan biarkan ia mati.\n\nSimbol kedaulatan dan maruah,\nPahlawan dahulu berjuang gagah,\nJati diri janganlah berubah,\nWalau zaman semakin berubah.', '2025-12-27', 'Pending', 1, 4, 17, 0, NULL),
(83, 'Budi Bahasa', 'Tutur kata biarlah lembut,\nJangan kasar menyakitkan hati,\nSifat sombong perlu dibuang,\nAgar orang senang menghampiri.\n\nMerendah diri bukan bererti rendah,\nIa tanda orang berilmu,\nHidup harmoni sangatlah indah,\nTanpa sengketa yang membelenggu.', '2025-12-28', 'Approved', 3, 6, 17, 0, NULL),
(84, 'Doa Harapan', 'Tangan ditadah memohon restu,\nKepada Tuhan Yang Maha Esa,\nSetiap doa ada waktu,\nUntuk dikabulkan sepanjang masa.\n\nJangan pernah putus berdoa,\nWalau jawapan belum menjelma,\nTuhan tahu apa yang ada,\nDi dalam hati hamba-Nya.', '2025-12-29', 'Approved', 2, 8, 17, 0, NULL),
(85, 'Laut Biru Gelap', 'Ombak memukul pantai putih,\r\nAngin bertiup sepoi bahasa,\r\nJangan biarkan laut merintih,\r\nAkibat sampah manusia berdosa.\r\n\r\nJagalah terumbu karang kita,\r\nTempat ikan membiak bebas,\r\nKeindahan laut nikmat nyata,\r\nPerlu dijaga dengan ikhlas.', '2025-12-30', 'Rejected', 5, 1, 17, 0, NULL),
(86, 'Erti Syukur', 'Bangun pagi nafas diberi,\nNikmat hidup yang tidak terperi,\nSyukurlah kita pada Ilahi,\nMasih bernyawa di hari ini.\n\nJanganlah asyik mengeluh nasib,\nLihatlah mereka yang lebih susah,\nHidup berkat jika tertib,\nDan hati yang selalu reda.', '2025-12-31', 'Approved', 6, 3, 17, 0, NULL),
(87, 'Adab Berjalan', 'Melangkah kaki dengan sopan,\nJangan angkuh memandang langit,\nSentiasa ingat pada kawan,\nJanganlah kita menjadi pelit.\n\nHormati mereka yang lebih tua,\nBeri jalan tanda hormat,\nBarulah hidup rasa mulia,\nDunia akhirat kita selamat.', '2024-07-25', 'Approved', 3, 5, 17, 0, NULL),
(88, 'Istiqamah Iman', 'Jalan kebenaran penuh rintangan,\nPerlu kekuatan untuk bertahan,\nIstiqamah dalam perjuangan,\nMencari redha Sang Tuhan.\n\nJangan biarkan iman goyah,\nDek kerana pujian manusia,\nHidup sederhana penuh rahmah,\nKekal bahagia selamanya.', '2024-08-28', 'Approved', 2, 7, 17, 0, NULL),
(89, 'Seni Ukiran', 'Kayu jati diukir halus,\nMotif bunga merambat indah,\nWarisan seni perlu terus,\nJangan biarkan ia punah.\n\nIdentiti bangsa dalam karya,\nMenunjukkan kreativiti yang tinggi,\nJagalah seni supaya jaya,\nKebanggaan kita di sini.', '2024-09-29', 'Approved', 1, 2, 17, 0, NULL),
(90, 'Pesan Guru', 'Ilmu itu pelita hati,\nMenerangi jalan yang gelap,\nTuntutlah ia hingga ke mati,\nAgar hidup tidak tersilap.\n\nJanganlah sombong bila dah pandai,\nHormati mereka yang mengajar,\nBarulah berkat akan dicapai,\nHidup tenang dan bersinar.', '2024-10-30', 'Approved', 6, 4, 17, 0, NULL),
(91, 'Tanda Kasih', 'Bunga mawar tanda cinta,\nHarum baunya memikat jiwa,\nSayangi pasangan seadanya,\nDalam duka mahupun tawa.\n\nSaling menghargai sesama kita,\nJangan biarkan ego beraja,\nBarulah kasih kekal bertahta,\nDalam rumah tangga yang bahagia.', '2024-11-25', 'Approved', 4, 6, 17, 0, NULL),
(92, 'Hutan Hujan', 'Rintik hujan di celah daun,\nSuasana hutan tenang sekali,\nKhazanah alam beribu tahun,\nPerlu dijaga sepenuh hati.\n\nJanganlah tamak menebang pokok,\nNanti bumi hilang pelindung,\nHati manusia janganlah pelupa,\nNikmat Tuhan perlu dijunjung.', '2024-12-15', 'Approved', 5, 8, 17, 0, NULL),
(93, 'Amanah Kerja', 'Bekerja biarlah dengan ikhlas,\nJangan sekadar melepas batuk,\nSetiap tugas perlu tuntas,\nAgar hasil tidaklah buruk.\n\nRezeki halal bawa barakah,\nMenenangkan hati dan jiwa,\nJanganlah kita melangkah salah,\nMenipu demi harta dunia.', '2025-01-20', 'Approved', 3, 1, 17, 0, NULL),
(94, 'Cahaya Solat', 'Terang kubur dengan solat,\nMenjadi peneman di alam sana,\nJangan biarkan diri sesat,\nMengejar dunia yang fana.\n\nSujudlah dengan hati yang rendah,\nMemohon ampun dari dosa,\nHidup berkat terasa indah,\nDalam naungan Yang Esa.', '2025-02-15', 'Approved', 2, 3, 17, 0, NULL),
(95, 'Sejarah Melayu', 'Hang Tuah pahlawan terbilang,\nTakkan Melayu hilang di dunia,\nSemangat juang tak pernah hilang,\nMenjadi inspirasi buat semua.\n\nJaga kedaulatan tanah pusaka,\nJangan biarkan dijajah lagi,\nRakyat bersatu tanpa sengketa,\nNegara makmur dan disegani.', '2025-03-20', 'Approved', 1, 5, 17, 0, NULL),
(96, 'Mencari Makna', 'Hidup ini satu perjalanan,\nMencari makna di sebalik ujian,\nJangan biarkan kekecewaan,\nMenghambat kita dari impian.\n\nSetiap langkah ada pengajaran,\nBelajarlah dari kesilapan,\nTeruskan usaha dengan harapan,\nTuhan berikan kejayaan.', '2025-04-25', 'Approved', 6, 7, 17, 0, NULL),
(97, 'Sayangi Haiwan', 'Kucing jalanan perlu dibantu,\nBeri makan tanda ihsan,\nJanganlah kita bersikap kaku,\nMenyakiti makhluk tanpa alasan.\n\nSetiap nyawa ada harganya,\nDi mata Tuhan Yang Maha Kuasa,\nSayangi haiwan seadanya,\nBarulah hidup rasa selesa.', '2025-05-30', 'Approved', 5, 2, 17, 0, NULL),
(98, 'Budi Pekerti', 'Bunga melati di dalam taman,\nHarum baunya sepanjang jalan,\nBudi bahasa jadi amalan,\nMenjadi sanjungan setiap insan.\n\nJika budi sudah tiada,\nHilanglah seri wajah kita,\nJadilah insan penuh rahmah,\nDicintai Tuhan dan manusia.', '2025-06-15', 'Approved', 3, 4, 17, 0, NULL),
(99, 'Taubat Nasuha', 'Pintu taubat sentiasa terbuka,\nBagi hamba yang mahu kembali,\nJanganlah kita terus berduka,\nMengenang dosa yang menghantui.\n\nMohon ampun dengan bersungguh,\nJanji takkan ulangi lagi,\nHati yang hancur akan teguh,\nBila Tuhan memaafkan diri.', '2025-07-20', 'Approved', 2, 6, 17, 0, NULL),
(100, 'Kasih Ayah', 'Ayah pendiam tapi penyayang,\nBekerja keras tanpa mengeluh,\nJasamu akan selalu dikenang,\nWalau raga semakin rapuh.\n\nTerima kasih wahai ayah,\nAtas segala pengorbananmu,\nSemoga Tuhan beri rahmah,\nDan syurga buat dirimu.', '2025-08-25', 'Approved', 4, 8, 17, 0, NULL),
(101, 'Adat Melayu', 'Makan beradab di atas tikar,\nTangan dibasuh sebelum mula,\nAdat resam perlu diajar,\nAgar anak cucu tak lupa.\n\nHormati orang yang lebih tua,\nBeri salam tanda sapa,\nBarulah hidup rasa mulia,\nBudaya kita kekal bertahta.', '2025-09-30', 'Approved', 1, 1, 17, 0, NULL),
(102, 'Erti Sabar', 'Sabar itu pahit rasanya,\nNamun manis di penghujungnya,\nJanganlah kita cepat marah,\nBila ujian datang melanda.\n\nHati yang tenang kunci segala,\nMenghadapi onak duri dunia,\nTuhan sentiasa bersama kita,\nJika kita sentiasa reda.', '2025-10-25', 'Approved', 6, 3, 17, 0, NULL),
(103, 'Kebersihan Bandar', 'Bandar bersih warga pun sihat,\nIndah mata memandang sekitar,\nJanganlah kita bersikap jahat,\nMembuang sampah di merata tempat.\n\nJagalah taman dan jalan kita,\nTanggungjawab bersama warga,\nBarulah hidup rasa ceria,\nDalam lingkungan yang terjaga.', '2025-11-20', 'Pending', 5, 5, 17, 0, NULL),
(104, 'Jujur Berkata', 'Berkata jujur walau pun pahit,\nJangan menipu demi kepentingan,\nBarulah hati rasa tak sakit,\nHidup tenang dalam ketenangan.\n\nKepercayaan orang sangat mahal,\nJanganlah kita mempermainkannya,\nJadilah insan yang berakal,\nMenjaga lidah seadanya.', '2025-12-05', 'Approved', 3, 7, 17, 0, NULL),
(105, 'Sinar Ramadhan', 'Bulan puasa penuh barakah,\nMenahan lapar dan juga dahaga,\nJanganlah kita melangkah salah,\nMengejar nafsu yang sia-sia.\n\nTingkatkan amal dan ibadah,\nZikir dan doa setiap masa,\nBarulah hidup rasa indah,\nMendapat redha Yang Esa.', '2024-07-30', 'Approved', 2, 2, 17, 0, NULL),
(106, 'Kasih Saudara', 'Abang dan adik saling membantu,\nJangan bergaduh pasal harta,\nIbu dan ayah rasa bermutu,\nMelihat anak hidup sejahtera.\n\nUkhuwah keluarga perlu dijaga,\nJangan biarkan hasad melanda,\nBarulah hidup rasa bangga,\nDalam keluarga yang bertahta.', '2024-08-31', 'Approved', 4, 4, 17, 0, NULL),
(107, 'Flora Lestari', 'Pokok bunga di tepi jalan,\nMenghias kota dengan warna,\nJanganlah kita buat gangguan,\nMemetik bunga sesuka mana.\n\nIndahnya alam nikmat Tuhan,\nPerlu dihargai setiap insan,\nJagalah flora dengan ihsan,\nDemi masa depan berpanjangan.', '2024-09-30', 'Approved', 5, 6, 17, 0, NULL),
(108, 'Waris Berilmu', 'Anak muda harapan bangsa,\nTuntutlah ilmu sungguh-sungguh,\nJanganlah leka membuang masa,\nAgar masa depan tidaklah rapuh.\n\nIlmu itu kekuatan kita,\nMenghadapi cabaran dunia,\nBarulah negara rasa bangga,\nMelihat generasi yang berjaya.', '2024-10-31', 'Approved', 6, 8, 17, 0, NULL),
(109, 'Pesan Moyang', 'Moyang berpesan jaga maruah,\nJangan sesekali menggadai diri,\nHidup sederhana penuh rahmah,\nBarulah hidup diberkati.\n\nJanganlah lupa asal usul kita,\nWalau sudah ke menara gading,\nJati diri perlu bertahta,\nAgar bangsa terus berdamping.', '2024-11-30', 'Approved', 1, 1, 17, 0, NULL),
(110, 'Penutup Doa', 'Meniti senja di akhir tahun,\nSyukur nikmat yang telah diberi,\nSegala silap mohon diampun,\nKepada Tuhan Yang Maha Suci.\n\nEsok lusa hari yang baru,\nAzam dipasang dalam dada,\nSemoga hidup penuh restu,\nDan diredhai Yang Esa.', '2025-12-31', 'Approved', 2, 3, 17, 0, NULL),
(111, 'Gurindam Hikayat Digital', 'Zaman berubah tradisi dibawa,\nIlmu dipahat di dalam jiwa.\n\nSejarah lama jangan dilupa,\nJadi pedoman anak dan bapa.', '2025-07-05', 'Approved', 1, 3, 17, 0, NULL),
(112, 'Gurindam Adab Siber', 'Adab dijaga di dalam maya,\nTutur bicara jangan terpedaya.\n\nJika lidah tidak dijaga,\nFitnah tersebar membawa duka.', '2025-07-10', 'Approved', 3, 1, 17, 0, NULL),
(113, 'Gurindam Sujud Kontemporari', 'Dunia terang dengan pelita,\nHati terang dengan ketaqwa.\n\nWalau sibuk mengejar harta,\nJangan dilupa Yang Maha Esa.', '2025-07-15', 'Approved', 2, 7, 17, 0, NULL),
(114, 'Gurindam Kasih Teknologi', 'Rindu dikirim melalui skrin,\nSetia dijaga bagai mukmin.\n\nJika kasih setulus hati,\nJarak yang jauh tidaklah sangsi.\n\nCinta murni rahsia Tuhan,\nKekal abadi dalam ingatan.', '2025-07-20', 'Approved', 4, 4, 17, 0, NULL),
(115, 'Gurindam Bumi Hijau', 'Hutan rimba paru-paru bumi,\nJangan dirusak tangan sendiri.\n\nJika pohon habis ditebang,\nBencana datang nyawa melayang.\n\nLestarikan alam warisan kita,\nAgar anak cucu tidak menderita.', '2025-07-25', 'Approved', 5, 8, 17, 0, NULL),
(116, 'Gurindam Minda Digital', 'Teknologi itu hanya alat,\nGunakan ia untuk mendapat berkat.\n\nJangan biarkan masa terbuang,\nMengejar mimpi yang tidak terang.', '2025-07-03', 'Approved', 6, 6, 17, 0, NULL),
(117, 'Gurindam Falsafah Maya', 'Hidup di dunia hanya sebentar,\nJanganlah kita bersikap nanar.\n\nBerbuat baik sesama insan,\nJadi bekalan hari kemudian.', '2025-07-07', 'Approved', 6, 7, 17, 0, NULL),
(118, 'Gurindam Juang Zaman Now', 'Pahlawan kini bukan bersenjata,\nTetapi bijak menyusun kata.\n\nBerjuang menentang kejahilan diri,\nAgar negara tegak berdiri.', '2025-07-12', 'Approved', 1, 3, 17, 0, NULL),
(119, 'Gurindam Iman Modern', 'Iman di dada pelindung jiwa,\nMenepis godaan dunia yang fana.\n\nZikirullah pembasuh dosa,\nMenenang hati setiap masa.', '2025-07-18', 'Approved', 2, 2, 17, 0, NULL),
(120, 'Gurindam Jalinan Virtual', 'Sekali klik ukhuwah bermula,\nJanganlah ada benci berkala.\n\nBerpijaklah pada bumi nyata,\nWalau terbang di alam maya.', '2025-07-22', 'Approved', 4, 4, 17, 0, NULL),
(121, 'Gurindam Rimba Data', 'Data disimpan di awan biru,\nIlmu dicari tanpa keliru.\n\nJagalah rahsia sebaik mungkin,\nAgar tidak menyesal di batin.', '2025-07-27', 'Approved', 5, 8, 17, 0, NULL),
(122, 'Gurindam Etika Netizen', 'Mencaci maki bukan budaya,\nOrang berilmu tidak terpedaya.\n\nSaring berita sebelum sebar,\nBarulah hidup aman dan sabar.', '2025-07-28', 'Approved', 3, 5, 17, 0, NULL),
(123, 'Gurindam Arkib Bangsa', 'Catatan lama menjadi saksi,\nPerjuangan bangsa penuh emosi.\n\nSimpanlah sejarah di dalam dada,\nSebagai obor pahlawan muda.', '2025-07-30', 'Approved', 1, 1, 17, 0, NULL),
(124, 'Gurindam Tasawuf Kalbu', 'Zuhud itu bukan miskin harta,\nTetapi hati tidak terleka.\n\nMencari Tuhan di dalam diri,\nTenang jiwa syurga menanti.', '2025-07-31', 'Approved', 2, 6, 17, 0, NULL),
(125, 'Gurindam Rindu Skrin', 'Wajah dilihat di balik kaca,\nRindu di hati sukar dibaca.\n\nSemoga doa menjadi penyambung,\nKasih yang murni terus melambung.', '2025-07-29', 'Approved', 4, 4, 17, 0, NULL),
(126, 'Gurindam Harmoni Digital', 'Berbilang bangsa satu negara,\nHidup harmoni aman sejahtera.\n\nJangan diusik sensitiviti,\nAgar negara tidak mati.', '2025-08-05', 'Approved', 3, 6, 17, 0, NULL),
(127, 'Gurindam Samudera Lestari', 'Laut membiru khazanah kita,\nIkan berenang riang bercerita.\n\nJangan dicemar dengan sisa,\nNanti manusia menanggung dosa.', '2025-08-10', 'Approved', 5, 8, 17, 0, NULL),
(128, 'Gurindam Detik Berharga', 'Masa berlalu bagai kilat,\nJanganlah leka asyik berehat.\n\nSetiap saat ada harganya,\nGunakan ia sebaik daya.', '2025-08-15', 'Approved', 6, 7, 17, 0, NULL),
(129, 'Gurindam Satria Siber', 'Berani kerana benar sifatnya,\nBijak menepis segala fitnahnya.\n\nSatria siber menjaga maruah,\nNegara aman mendapat berkat.', '2025-08-20', 'Approved', 1, 3, 17, 0, NULL),
(130, 'Gurindam Zikir Elektronik', 'Mendengar zikir di hujung jari,\nMenenang jiwa yang sedang lari.\n\nIngatlah Allah setiap waktu,\nHati yang keras akan membatu.', '2025-08-25', 'Approved', 2, 2, 17, 0, NULL),
(131, 'Gurindam Bonda Online', 'Doa ibu merentas sempadan,\nMenjadi pelindung segala badan.\n\nWalau jauh raga terpisah,\nKasih sayang tidak pernah berubah.', '2025-08-03', 'Approved', 4, 4, 17, 0, NULL),
(132, 'Gurindam Gunung Warisan', 'Gunung berdiri tegak mencabar,\nMendidik kita supaya sabar.\n\nJagalah puncak dari kerosakan,\nAgar alam terus berkekalan.', '2025-08-08', 'Approved', 5, 8, 17, 0, NULL),
(133, 'Gurindam Jujur Bicara', 'Berkata benar walau pun pahit,\nAmanah dijaga langit pun saksit.\n\nSekali menipu orang tak percaya,\nHidup merana menanggung duka.', '2025-08-13', 'Approved', 3, 5, 17, 0, NULL),
(134, 'Gurindam Takhta Ilmu', 'Raja adil negara makmur,\nIlmu dicari biar melumpur.\n\nJanganlah sombong bila berkuasa,\nIngatlah rakyat setiap masa.', '2025-08-18', 'Approved', 1, 1, 17, 0, NULL),
(135, 'Gurindam Sabar Menanti', 'Sabar itu separuh iman,\nMenghadapi dugaan zaman berzaman.\n\nJangan terburu mengambil tindakan,\nAgar tidak menyesal di kemudian.', '2025-08-22', 'Approved', 2, 6, 17, 0, NULL),
(136, 'Gurindam Cinta Pertama', 'Awal bermula janji diikat,\nSemoga kasih mendapat berkat.\n\nSetia menanti walau dilanda,\nBadai ujian yang tak terduga.', '2025-08-26', 'Approved', 4, 4, 17, 0, NULL),
(137, 'Gurindam Sungai Jernih', 'Air sungai mengalir tenang,\nMenjadi saksi masa yang menang.\n\nJangan dibuang sampah ke dalam,\nAgar hidupan tidak tenggelam.', '2025-08-28', 'Approved', 5, 8, 17, 0, NULL),
(138, 'Gurindam Pemimpin Bijak', 'Memimpin rakyat dengan hikmah,\nNegara aman penuh rahmah.\n\nJangan biarkan nafsu menguasai,\nAgar integriti tidak terperosok mati.', '2025-09-05', 'Approved', 3, 5, 17, 0, NULL),
(139, 'Gurindam Taman Bunga', 'Bunga melur harum mewangi,\nHiasan taman indah berseri.\n\nSayangi flora ciptaan Tuhan,\nAgar dunia penuh keindahan.', '2025-09-10', 'Approved', 5, 8, 17, 0, NULL),
(140, 'Gurindam Hakikat Diri', 'Siapakah kita di mata dunia,\nHanya hamba yang tiada daya.\n\nKembali pada jalan yang satu,\nBarulah hidup rasa bermutu.', '2025-09-15', 'Approved', 6, 7, 17, 0, NULL),
(141, 'Gurindam Benteng Negara', 'Sejarah perang menjadi iktibar,\nSupaya kita sentiasa sedar.\n\nJangan biarkan perpecahan melanda,\nAgar musuh tidak bermaharajalela.', '2025-09-20', 'Approved', 1, 3, 17, 0, NULL),
(142, 'Gurindam Tawakal Hamba', 'Setelah usaha doa dipanjat,\nTawakal pada Allah yang Maha Hebat.\n\nReda menerima segala ketentuan,\nHati yang tenang jadi peneman.', '2025-09-25', 'Approved', 2, 2, 17, 0, NULL),
(143, 'Gurindam Dendam Rindu', 'Rindu disimpan di dalam hati,\nJanganlah ia menjadi benci.\n\nMemaafkan itu sifat yang mulia,\nHidup tenang jiwa bahagia.', '2025-09-03', 'Approved', 4, 4, 17, 0, NULL),
(144, 'Gurindam Unggas Rimba', 'Burung berkicau menyambut fajar,\nSyukur pada-Nya kita belajar.\n\nJanganlah habitat mereka diganggu,\nAgar alam tidak menunggu.', '2025-09-08', 'Approved', 5, 8, 17, 0, NULL),
(145, 'Gurindam Tanggungjawab Kita', 'Amanah dipikul janganlah culas,\nBarulah kerja mendapat balas.\n\nBerkhidmatlah dengan penuh ikhlas,\nAgar hidup tidak terbiar ampas.', '2025-09-13', 'Approved', 3, 6, 17, 0, NULL),
(146, 'Gurindam Adat Warisan', 'Adat dijunjung budaya dipelihara,\nIdentiti bangsa kekal bersaudara.\n\nJanganlah hanyut dibawa arus,\nKekalkan tradisi dengan lurus.', '2025-09-18', 'Approved', 1, 1, 17, 0, NULL),
(147, 'Gurindam Syukur Selalu', 'Mendapat nikmat syukur dirasa,\nJanganlah kufur setiap masa.\n\nSikit atau banyak tetap memadai,\nBerkat hidup tuhan mencintai.', '2025-09-22', 'Approved', 2, 6, 17, 0, NULL),
(148, 'Gurindam Kasih Abadi', 'Kasih sayang bukan sementara,\nIa bersemi di dalam jiwa.\n\nHingga ke akhir hayat menanti,\nCinta yang suci kekal abadi.', '2025-09-26', 'Approved', 4, 4, 17, 0, NULL),
(149, 'Gurindam Mentari Pagi', 'Matahari terbit membawa sinar,\nMendidik kita supaya sedar.\n\nGunakan cahaya untuk kebaikan,\nTerang jalan penuh harapan.', '2025-09-28', 'Approved', 5, 8, 17, 0, NULL),
(150, 'Gurindam Setia Sahabat', 'Kawan lama jangan dilupa,\nSusah senang bersama bapa.\n\nSetia kawan rahsia ukhuwah,\nHidup berkat penuh rahmah.', '2025-09-01', 'Approved', 3, 5, 17, 0, NULL),
(151, 'Gurindam Pelayar Bijak', 'Bahtera hidup perlu dikemudi,\nAgar tidak karam di tengah budi.\n\nIlmu di dada menjadi kompas,\nMenuju destinasi dengan pantas.', '2025-09-06', 'Approved', 1, 3, 17, 0, NULL),
(152, 'Gurindam Doa Mustajab', 'Doa itu senjata mukmin,\nMeminta pada-Nya setiap hari.\n\nJanganlah jemu memohon restu,\nTuhan mendengar setiap waktu.', '2025-09-11', 'Approved', 2, 7, 17, 0, NULL),
(153, 'Gurindam Kasih Terhalang', 'Jurang yang dalam memisah raga,\nNamun jiwa tetap bersama.\n\nSabar menanti saat bertemu,\nKasih bertaut di bawah ilmu.', '2025-09-16', 'Approved', 4, 4, 17, 0, NULL),
(154, 'Gurindam Purnama Alam', 'Bulan terang di malam sunyi,\nMengingatkan kita kebesaran Ilahi.\n\nIndahnya alam tiada tandingan,\nSyukurlah kita dalam lindungan.', '2025-09-21', 'Approved', 5, 8, 17, 0, NULL),
(155, 'Gurindam Bijak Berkata', 'Fikir dahulu sebelum bicara,\nAgar tidak membawa sengsara.\n\nKata yang lembut penyejuk hati,\nDisukai orang ke sana ke mari.', '2025-09-27', 'Approved', 3, 6, 17, 0, NULL),
(156, 'Gurindam Ilmu Digital', 'Tuntutlah ilmu setinggi langit,\nWalau jalannya rasa perit.\n\nIlmu bermanfaat cahaya hidup,\nJangan biarkan ia tertutup.', '2025-10-05', 'Approved', 3, 5, 17, 0, NULL),
(157, 'Gurindam Rahmat Hujan', 'Rintik hujan basahi bumi,\nNikmat Tuhan kita fahami.\n\nJanganlah kita merungut duka,\nKerana hujan membawa suka.', '2025-10-10', 'Approved', 5, 8, 17, 0, NULL),
(158, 'Gurindam Erti Hidup', 'Hidup bukan sekadar bernafas,\nTetapi berbakti dengan tangkas.\n\nSiapa yang banyak memberi jasa,\nNamanya kekal sepanjang masa.', '2025-10-15', 'Approved', 6, 7, 17, 0, NULL),
(159, 'Gurindam Sejarah Silam', 'Jangan dilupa jasa pahlawan,\nBerjuang menentang segala lawan.\n\nNegara merdeka hasil pengorbanan,\nJagalah ia dengan penuh iman.', '2025-10-20', 'Approved', 1, 3, 17, 0, NULL),
(160, 'Gurindam Ikhlas Beramal', 'Beramal ibadat kerana Allah,\nJangan mengharap pujian salah.\n\nIkhlas itu rahsia hati,\nHanya Pencipta yang mengerti.', '2025-10-25', 'Approved', 2, 2, 17, 0, NULL),
(161, 'Gurindam Cinta Sejati', 'Bukan rupa jadi taruhan,\nTapi hati penuh kesabaran.\n\nKasih sejati tidakkan berubah,\nWalau dunia dilanda musibah.', '2025-10-03', 'Approved', 4, 4, 17, 0, NULL),
(162, 'Gurindam Bayu Pagi', 'Angin bertiup sepoi bahasa,\nMenyegarkan jiwa setiap masa.\n\nJagalah udara dari pencemaran,\nAgar hidup penuh kesegaran.', '2025-10-08', 'Approved', 5, 8, 17, 0, NULL),
(163, 'Gurindam Berani Benar', 'Berani kerana menegak keadilan,\nJangan takut pada ancaman.\n\nOrang yang benar tuhan lindungi,\nJalan hidupnya sentiasa berseri.', '2025-10-13', 'Approved', 3, 6, 17, 0, NULL),
(164, 'Gurindam Kerajaan Lama', 'Istana megah tinggal kenangan,\nJadi pengajaran buat zaman.\n\nKekuatan bangsa pada perpaduan,\nBukan pada kemegahan luaran.', '2025-10-18', 'Approved', 1, 1, 17, 0, NULL),
(165, 'Gurindam Redha Ilahi', 'Redha menerima segala takdir,\nJanganlah hati merasa getir.\n\nSetiap yang berlaku ada hikmahnya,\nTuhan lebih tahu segalanya.', '2025-10-23', 'Approved', 2, 6, 17, 0, NULL),
(166, 'Gurindam Asmara Murni', 'Kasih bertaut di laman hati,\nJanji setia hingga ke mati.\n\nJangan biarkan ego memisahkan,\nKasih sayang yang kita bina.', '2025-10-27', 'Approved', 4, 4, 17, 0, NULL),
(167, 'Gurindam Bintang Angkasa', 'Bintang berkelip hiasan malam,\nMenerang jalan di dalam kelam.\n\nAgungnya ciptaan Yang Esa,\nMendidik kita supaya peka.', '2025-10-29', 'Approved', 5, 8, 17, 0, NULL),
(168, 'Gurindam Sopan Santun', 'Sopan santun budaya kita,\nJangan biarkan ia menderita.\n\nAnak muda jaga pekerti,\nAgar bangsa sentiasa dihormati.', '2025-10-01', 'Approved', 3, 5, 17, 0, NULL),
(169, 'Gurindam Strategi Bangsa', 'Perang bukan jalan utama,\nDiplomasi itu lebih bermakna.\n\nBijak berfikir sebelum bertindak,\nAgar darah tidak tertumpah banyak.', '2025-10-06', 'Approved', 1, 3, 17, 0, NULL),
(170, 'Gurindam Zuhud Hati', 'Sederhana dalam serba serbi,\nItulah jalan yang diredhai.\n\nJangan dikejar dunia yang fana,\nHingga akhirat dilupa sana.', '2025-10-11', 'Approved', 2, 7, 17, 0, NULL),
(171, 'Gurindam Kasih Muda', 'Muda mudi jaga pergaulan,\nJangan terikut budaya luaran.\n\nCinta yang suci jaga maruah,\nBarulah hidup mendapat berkat.', '2025-10-16', 'Approved', 4, 4, 17, 0, NULL),
(172, 'Gurindam Awan Biru', 'Awan berarak mengikut angin,\nMembawa hujan yang kita ingin.\n\nSyukurlah kita atas rahmat-Nya,\nBumi hijau penuh nikmat-Nya.', '2025-10-21', 'Approved', 5, 8, 17, 0, NULL),
(173, 'Gurindam Integriti Diri', 'Amanah dijaga janji dikota,\nBarulah martabat sentiasa bertahta.\n\nJangan biarkan rasuah melanda,\nMeruntuhkan bangsa dan negara.', '2025-10-26', 'Approved', 3, 6, 17, 0, NULL),
(174, 'Gurindam Teknologi Zaman', 'Mesin berfikir manusia memimpin,\nIlmu dipadu dengan batin.\n\nJangan biarkan teknologi menguasai,\nHingga kemanusiaan hilang mati.', '2025-10-30', 'Approved', 1, 1, 17, 0, NULL),
(175, 'Gurindam Taqwa Sejati', 'Takutkan Allah dalam rahsia,\nBarulah iman rasa berharga.\n\nJauhi maksiat dekati ibadat,\nHidup tenang dunia akhirat.', '2025-10-02', 'Approved', 2, 2, 17, 0, NULL),
(176, 'Gurindam Kasih Pencipta', 'Cinta Tuhan cinta abadi,\nTiada kecewa di dalam hati.\n\nSujud syukur setiap masa,\nMendapat redha Yang Maha Esa.', '2025-10-07', 'Approved', 2, 6, 17, 0, NULL),
(177, 'Gurindam Keluarga Bahagia', 'Rumah tangga syurga kita,\nSaling menyayangi tanpa sengketa.\n\nHormat ibu muliakan ayah,\nHidup berkat penuh rahmah.', '2025-10-12', 'Approved', 4, 4, 17, 0, NULL),
(178, 'Gurindam Damai Di Hati', 'Keamanan itu nikmat yang besar,\nJagalah ia dengan penuh sabar.\n\nJangan biarkan fitnah memecah,\nUkhuwah kita yang sudah indah.', '2025-11-05', 'Approved', 3, 5, 17, 0, NULL),
(179, 'Gurindam Taman Firdausi', 'Indahnya taman di dalam mimpi,\nMengingatkan kita pada ilahi.\n\nJagalah bumi sebaik mungkin,\nAgar kedamaian dapat diyakini.', '2025-11-10', 'Approved', 5, 8, 17, 0, NULL),
(180, 'Gurindam Hakikat Maya', 'Dunia maya penuh tipuan,\nJanganlah kita hilang haluan.\n\nKembali pada jalan yang benar,\nAgar hidup sentiasa bersinar.', '2025-11-15', 'Approved', 6, 7, 17, 0, NULL),
(181, 'Gurindam Rekod Digital', 'Sejarah baru mula dicatat,\nDalam rangkaian yang sangat padat.\n\nSimpanlah kebenaran untuk masa,\nAgar keadilan sentiasa dirasa.', '2025-11-20', 'Approved', 1, 3, 17, 0, NULL),
(182, 'Gurindam Tawaduk Hati', 'Rendah diri sifat terpuji,\nJanganlah sombong bangga diri.\n\nIlmu banyak bagai padi,\nSemakin berisi semakin tunduk hati.', '2025-11-25', 'Approved', 2, 2, 17, 0, NULL),
(183, 'Gurindam Cinta Romantis', 'Bunga mawar merah merona,\nKasih sayang sungguh bermakna.\n\nJanji setia diikat kemas,\nCinta kita tidakkan lemas.', '2025-11-03', 'Approved', 4, 4, 17, 0, NULL),
(184, 'Gurindam Malam Syahdu', 'Kegelapan malam membawa tenang,\nMengingat tuhan hati pun senang.\n\nZikirullah pembasuh jiwa,\nTerhindar dari segala duka.', '2025-11-08', 'Approved', 5, 8, 17, 0, NULL),
(185, 'Gurindam Amal Soleh', 'Berbuat baik sepanjang waktu,\nTuhan melihat setiap jitu.\n\nJangan mengharap pujian insan,\nCukuplah Allah jadi tumpuan.', '2025-11-13', 'Approved', 3, 6, 17, 0, NULL),
(186, 'Gurindam Sejarah Melaka', 'Kota Melaka kota bersejarah,\nTempat pedagang datang singgah.\n\nWarisan kita jangan dilupa,\nJadi kebanggaan nusa dan bapa.', '2025-11-18', 'Approved', 1, 1, 17, 0, NULL),
(187, 'Gurindam Ibadah Sempurna', 'Solat dijaga khusyuk dirasa,\nMendapat ketenangan setiap masa.\n\nJanganlah leka dengan dunia,\nHingga akhirat terbiar saja.', '2025-11-23', 'Approved', 2, 6, 17, 0, NULL),
(188, 'Gurindam Kasih Lama', 'Kenangan lama jangan dibuang,\nJadi pengajaran masa yang datang.\n\nSetia pada yang satu sahaja,\nBarulah hidup rasa bahagia.', '2025-11-27', 'Approved', 4, 4, 17, 0, NULL),
(189, 'Gurindam Pagi Ceria', 'Cahaya fajar menyinar bumi,\nSyukur pada-Nya kita alami.\n\nMulakan hari dengan bismillah,\nSegala urusan menjadi mudah.', '2025-11-29', 'Approved', 5, 8, 17, 0, NULL),
(190, 'Gurindam Disiplin Diri', 'Waktu dijaga janji dikota,\nBarulah hidup tiada sengketa.\n\nDisiplin itu kunci kejayaan,\nMenuju masa depan yang mapan.', '2025-11-01', 'Approved', 3, 5, 17, 0, NULL),
(191, 'Gurindam Dunia Baru', 'Melihat dunia di balik lensa,\nIlmu dicapai setiap masa.\n\nBijaklah kita memilih jalan,\nAgar tidak hilang haluan.', '2025-11-06', 'Approved', 1, 3, 17, 0, NULL),
(192, 'Gurindam Qanaah Hati', 'Merasa cukup apa yang ada,\nItulah rahsia jiwa bahagia.\n\nJangan dikejar harta melimpah,\nHingga diri menjadi rebah.', '2025-11-11', 'Approved', 2, 7, 17, 0, NULL),
(193, 'Gurindam Cinta Diam', 'Kasih disimpan dalam doa,\nSemoga tuhan menyatukan kita.\n\nTidak perlu dilaung-laung,\nCukup tuhan yang menanggung.', '2025-11-16', 'Approved', 4, 4, 17, 0, NULL),
(194, 'Gurindam Senja Merah', 'Warna jingga di ufuk barat,\nMengingatkan hari akan tamat.\n\nSiapkan bekalan untuk ke sana,\nSebelum nyawa ditarik nyana.', '2025-11-21', 'Approved', 5, 8, 17, 0, NULL),
(195, 'Gurindam Ikhlas Bicara', 'Berkata benar dengan beradab,\nAgar tidak membawa azab.\n\nIkhlas itu penyejuk rasa,\nDisukai orang setiap masa.', '2025-11-26', 'Approved', 3, 6, 17, 0, NULL),
(196, 'Gurindam Jaringan Masa', 'Hubungan tanpa wayar terbina,\nIlmu dikongsi di mana-mana.\n\nJagalah ukhuwah dalam rangkaian,\nAgar harmoni jadi kenyataan.', '2025-11-30', 'Approved', 1, 1, 17, 0, NULL),
(197, 'Gurindam Wara Hati', 'Menjaga diri dari syubhah,\nBarulah iman tidak berubah.\n\nBerhati-hati dalam bertindak,\nAgar dosa tidak membiak.', '2025-11-02', 'Approved', 2, 2, 17, 0, NULL),
(198, 'Gurindam Kasih Suami', 'Pemimpin isteri penuh rahmah,\nMembina syurga di dalam rumah.\n\nSaling menghargai satu sama lain,\nKasih sayang bagaikan kain.', '2025-11-07', 'Approved', 4, 4, 17, 0, NULL),
(199, 'Gurindam Fajar Harapan', 'Sinar pagi membawa azam,\nJangan biarkan hati menteram.\n\nBerusahalah selagi bernyawa,\nTuhan sentiasa beri cahaya.', '2025-11-12', 'Approved', 5, 8, 17, 0, NULL),
(200, 'Gurindam Hormat Menghormati', 'Yang tua dihormati yang muda disayangi,\nBarulah ukhuwah sentiasa berseri.\n\nJangan biarkan ego menguasai,\nHingga hubungan hancur mati.', '2025-11-17', 'Approved', 3, 5, 17, 0, NULL),
(201, 'Gurindam Candi Warisan', 'Batu dipahat menjadi sejarah,\nKekuatan bangsa janganlah menyerah.\n\nWarisan lama kita pelihara,\nUntuk pedoman anak saudara.', '2025-11-22', 'Approved', 1, 3, 17, 0, NULL),
(202, 'Gurindam Istighfar Selalu', 'Memohon ampun setiap masa,\nAtas segala dosa dan leka.\n\nTuhan itu Maha Pengampun,\nHamba yang bertaubat akan dihimpun.', '2025-11-28', 'Approved', 2, 6, 17, 0, NULL),
(203, 'Gurindam Keadilan Jagat', 'Adil itu meletakkan pada tempatnya,\nJanganlah kita menzalimi hamba-Nya.\n\nNegara aman jika adil ditegakkan,\nKesejahteraan rakyat dapat dirasakan.', '2025-12-05', 'Approved', 3, 5, 17, 0, NULL),
(204, 'Gurindam Pantai Biru', 'Pasir putih ombak menderu,\nKeindahan alam yang kita rindu.\n\nJagalah pantai dari sampah,\nAgar nikmatnya tidak tertumpah.', '2025-12-10', 'Approved', 5, 8, 17, 0, NULL),
(205, 'Gurindam Kebebasan Beradab', 'Bebas bersuara bukan menghina,\nAdab dijaga barulah bermakna.\n\nJangan biarkan fitnah berleluasa,\nMeruntuhkan jiwa setiap masa.', '2025-12-15', 'Approved', 6, 7, 17, 0, NULL),
(206, 'Gurindam Demak Sejarah', 'Zaman Demak tersebarnya iman,\nMenjadi obor di serata zaman.\n\nSejarah dakwah kita pelajari,\nAgar kebenaran terus dicari.', '2025-12-20', 'Approved', 1, 3, 17, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `readers`
--

CREATE TABLE `readers` (
  `readerID` int NOT NULL,
  `readerSince` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `readers`
--

INSERT INTO `readers` (`readerID`, `readerSince`) VALUES
(9, '2024-10-28'),
(10, '2024-10-27'),
(11, '2024-10-25'),
(12, '2024-10-20'),
(13, '2024-10-20'),
(14, '2024-10-15'),
(15, '2024-10-10'),
(16, '2024-10-05');

-- --------------------------------------------------------

--
-- Table structure for table `themes`
--

CREATE TABLE `themes` (
  `themeID` int NOT NULL,
  `themeName` varchar(50) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `themes`
--

INSERT INTO `themes` (`themeID`, `themeName`) VALUES
(1, 'Classic / Historical'),
(4, 'Love / Romance'),
(3, 'Moral / Ethical'),
(5, 'Nature / Environment'),
(6, 'Philosophical'),
(2, 'Religious / Spiritual');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `userID` int NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `role` enum('reader','contributor','admin') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'reader'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`userID`, `name`, `email`, `password`, `created_at`, `role`) VALUES
(1, 'Ahmad Zulkarnain', 'ahmad.z@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(2, 'Siti Nurhaliza', 'siti.n@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(3, 'Raja Ali Haji', 'raja.ali@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(4, 'Fatimah Busu', 'fatimah.b@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(5, 'Muhammad Yusof', 'm.yusof@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(6, 'Aishah Rahman', 'aishah.r@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(7, 'Hamzah Fansuri', 'hamzah.f@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(8, 'Noraini Said', 'noraini.s@example.com', 'password123', '2026-01-05 07:49:01', 'contributor'),
(9, 'Ahmad Fauzi', 'ahmad.f@example.com', 'password123', '2025-12-29 07:49:01', 'reader'),
(10, 'Siti Aminah', 'siti.a@example.com', 'password123', '2025-12-30 07:49:01', 'reader'),
(11, 'Rahmat Hidayat', 'rahmat.h@example.com', 'password123', '2025-12-31 07:49:01', 'reader'),
(12, 'Nurul Hasanah', 'nurul.h@example.com', 'password123', '2026-01-01 07:49:01', 'reader'),
(13, 'Muhammad Arif', 'm.arif@example.com', 'password123', '2026-01-02 07:49:01', 'reader'),
(14, 'Sarah Abdullah', 'sarah.a@example.com', 'password123', '2026-01-03 07:49:01', 'reader'),
(15, 'Kamal Hassan', 'kamal.h@example.com', 'password123', '2026-01-04 07:49:01', 'reader'),
(16, 'Zainab Ibrahim', 'zainab.i@example.com', 'password123', '2026-01-05 07:49:01', 'reader'),
(17, 'Admin User', 'admin@gurindam.com', 'admin123', '2026-01-05 07:49:01', 'admin'),
(18, 'admintest', 'admintest@example.com', 'testpassword123', '2026-01-05 09:06:09', 'reader'),
(19, 'Muhammad Baihaqi', 'baihaqi@example.com', 'password123', '2026-01-11 03:29:43', 'reader');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`adminID`);

--
-- Indexes for table `contributors`
--
ALTER TABLE `contributors`
  ADD PRIMARY KEY (`contributorID`);

--
-- Indexes for table `gurindams`
--
ALTER TABLE `gurindams`
  ADD PRIMARY KEY (`gurindamID`),
  ADD KEY `themeID` (`themeID`),
  ADD KEY `authorID` (`authorID`),
  ADD KEY `adminID` (`adminID`);

--
-- Indexes for table `readers`
--
ALTER TABLE `readers`
  ADD PRIMARY KEY (`readerID`);

--
-- Indexes for table `themes`
--
ALTER TABLE `themes`
  ADD PRIMARY KEY (`themeID`),
  ADD UNIQUE KEY `themeName` (`themeName`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`userID`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `gurindams`
--
ALTER TABLE `gurindams`
  MODIFY `gurindamID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=208;

--
-- AUTO_INCREMENT for table `themes`
--
ALTER TABLE `themes`
  MODIFY `themeID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `userID` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admins`
--
ALTER TABLE `admins`
  ADD CONSTRAINT `admins_ibfk_1` FOREIGN KEY (`adminID`) REFERENCES `users` (`userID`) ON DELETE CASCADE;

--
-- Constraints for table `contributors`
--
ALTER TABLE `contributors`
  ADD CONSTRAINT `contributors_ibfk_1` FOREIGN KEY (`contributorID`) REFERENCES `users` (`userID`) ON DELETE CASCADE;

--
-- Constraints for table `gurindams`
--
ALTER TABLE `gurindams`
  ADD CONSTRAINT `gurindams_ibfk_1` FOREIGN KEY (`themeID`) REFERENCES `themes` (`themeID`),
  ADD CONSTRAINT `gurindams_ibfk_2` FOREIGN KEY (`authorID`) REFERENCES `contributors` (`contributorID`),
  ADD CONSTRAINT `gurindams_ibfk_3` FOREIGN KEY (`adminID`) REFERENCES `admins` (`adminID`);

--
-- Constraints for table `readers`
--
ALTER TABLE `readers`
  ADD CONSTRAINT `readers_ibfk_1` FOREIGN KEY (`readerID`) REFERENCES `users` (`userID`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
