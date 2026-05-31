

CREATE TABLE nhanvien (
    manv INT AUTO_INCREMENT PRIMARY KEY,
    hoten VARCHAR(100) NOT NULL
);
CREATE TABLE phongban (
    mapb INT AUTO_INCREMENT PRIMARY KEY,
    tenpb VARCHAR(100) NOT NULL
);
CREATE TABLE nhanvien_phongban (
    manv INT,
    mapb INT,
    PRIMARY KEY (manv, mapb),
    FOREIGN KEY (manv) REFERENCES nhanvien(manv),
    FOREIGN KEY (mapb) REFERENCES phongban(mapb)
);
INSERT INTO nhanvien(hoten)
VALUES ('Nguyen Dang Tho');

INSERT INTO phongban(tenpb)
VALUES ('IT'),
       ('HR'),
       ('Customer Support');
INSERT INTO nhanvien_phongban(manv, mapb)
VALUES
(1,1),
(1,2);

SELECT pb.tenpb
FROM phongban pb
JOIN nhanvien_phongban nvpb
    ON pb.mapb = nvpb.mapb
WHERE nvpb.manv = 1;

SELECT nv.manv,
       nv.hoten,
       GROUP_CONCAT(pb.tenpb SEPARATOR ', ') AS phongban
FROM nhanvien nv
JOIN nhanvien_phongban nvpb
    ON nv.manv = nvpb.manv
JOIN phongban pb
    ON pb.mapb = nvpb.mapb
GROUP BY nv.manv, nv.hoten;

update nhanvien
SET hoten = 'Forest Lam'
where manv = 2;

SELECT * FROM phongban;
SELECT * FROM nhanvien;


insert into nhanvien (hoten)
values ("Ten gi cung dc");

select * from nhanvien;


update nhanvien 
set hoten = "Ten moi"
where manv = 3

# gen Ten moi cho phong ban HR 
insert into nhanvien (hoten)
values ("Thuy Trinh")

insert into nhanvien_phongban(manv, mapb)
values
(4,2);