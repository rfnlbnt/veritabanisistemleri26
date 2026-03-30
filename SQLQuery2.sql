use KutuphaneSistemi
select * from Uyeler
insert into Uyeler values ('Raif','Nalbant','Er',5340337385,'rfnlbnt@gmail.com',1)
insert into Uyeler values ('Ra','Nalba','Er',5340337384,'rfnlbnt@gmail.com',2)

select * from Adresler
select * from emanet
insert into emanet values ('2024-01-01','2025-01-01',2,'A123')
insert into emanet values ('2023-01-01','2025-01-01',2,'B123')
select * from kategori
select * from kategori_kitap
select * from kitap_yazarlar
select * from kitaplar
insert into kitaplar values ('A124','vtys I',300,2025-11-11)
insert into kitaplar values ('B124','vtys II',400,2026-01-11)
select * from kutuphane
insert into kutuphane values (1,'Kayü','Kayseri','kayseri şehrinde',1)
insert into kutuphane values (2,'Kayü','Kayseri','istanbul şehrinde',2)
insert into Adresler values (3,'Kayseri','mevlana',38,3800,'Türkiye','15 Temmuz')

update Uyeler set eposta = 'raifea5@gmail.com' where uyeNO =2
delete from Uyeler where uyeNO=3
