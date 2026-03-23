--create database KutuphaneSistemi
--use KutuphaneSistemi
create table Adresler(
adresNo int Primary Key not null ,
sehir nvarchar (50) not null,
mahalle nvarchar (50),
binaNo int,
postakodu int,
ulke nvarchar (50) not null,
cadde nvarchar(50)
);

create table Uyeler(
uyeNO int Primary Key identity (1,1) not null,
uyeAdi nvarchar(100) not null,
uyeSoyadi nvarchar (100) not null,
cinsiyet char(2), 
telefon nvarchar(50),
eposta nvarchar(50)
);

alter table Uyeler add adresNo Int constraint "adresler_uyeler" foreign key (adresNo)
References Adresler (adresNo);

create table kutuphane(
KutuphaneNo int Primary Key identity (1,1) not null,
KutuphaneIsmi nvarchar (100) not null,
Aciklama nvarchar (100),
adresNo int foreign key (adresNo)
References Adresler (adresNo)
);

create table kitaplar(
ISBN nvarchar (50) not null Primary Key,
kitapAdi nvarchar(50) not null,
sayfaSayisi int,
YayinTarihi datetime
);

create table emanet (
emanetNo int Primary Key not null identity (1,1),
emanetTarihi datetime,
teslimTarihi datetime, 
uyeNo int foreign key (uyeNo) references Uyeler(uyeNo),
ISBN nvarchar(50) foreign key (ISBN) References Kitaplar (ISBN)
);

create table kategori (
kategoriNo int Primary Key not null identity (1,1),
kategoriAdi nvarchar (100) not null
);

create table yazarlar (
yazarNo int Primary Key identity (1,1),
yazarAdi nvarchar (50) not null,
yazarSoyadi nvarchar (50),
);

create table kategori_kitap(
id int primary key not null identity (1,1),
ISBN nvarchar(50) foreign key (ISBN) references kitaplar (ISBN),
kategoriNo int foreign key (kategoriNo) references kategori (kategoriNo),
);

create table kitap_yazarlar(
id int primary key not null identity (1,1),
ISBN nvarchar(50) foreign key (ISBN) references kitaplar (ISBN),
yazarNo int foreign key (yazarNo) references yazarlar (yazarNo),
);

create table kitap_kutuphane(
id int primary key not null identity (1,1),
miktar int not null,
ISBN nvarchar (50) foreign key (ISBN) references kitaplar (ISBN),
kutuphaneNo int foreign key (kutuphaneNo) references kutuphane (kutuphaneNo)
);
