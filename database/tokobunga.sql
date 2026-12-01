-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: tokobunga
-- ------------------------------------------------------
-- Server version	8.0.30

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `barang`
--

DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `barang` (
  `idbarang` int NOT NULL AUTO_INCREMENT,
  `jenis` char(1) NOT NULL,
  `nama` varchar(45) NOT NULL,
  `idsatuan` int NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  `harga` int NOT NULL,
  PRIMARY KEY (`idbarang`),
  UNIQUE KEY `nama` (`nama`),
  KEY `fk_barang_satuan` (`idsatuan`),
  CONSTRAINT `fk_barang_satuan` FOREIGN KEY (`idsatuan`) REFERENCES `satuan` (`idsatuan`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `barang`
--

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES (1,'P','Mawar Merah',1,0,8000),(2,'P','Lily Putih',1,1,15000),(3,'L','Baby Breath',2,1,25000),(4,'D','Daun Eukaliptus',2,1,20000),(5,'B','Mawar Plastik',3,1,5000),(6,'K','Kertas Pembungkus',5,1,30000),(7,'A','Pita Satin',3,0,3000),(42,'P','Bunga Tulip',4,1,45000);
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_penerimaan`
--

DROP TABLE IF EXISTS `detail_penerimaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_penerimaan` (
  `iddetail_penerimaan` bigint NOT NULL AUTO_INCREMENT,
  `idpenerimaan` bigint NOT NULL,
  `barang_idbarang` int NOT NULL,
  `jumlah_terima` int NOT NULL,
  `harga_satuan_terima` int NOT NULL,
  `sub_total_terima` int NOT NULL,
  PRIMARY KEY (`iddetail_penerimaan`),
  KEY `fk_dpener_penerimaan` (`idpenerimaan`),
  KEY `fk_dpener_barang` (`barang_idbarang`),
  CONSTRAINT `fk_dpener_barang` FOREIGN KEY (`barang_idbarang`) REFERENCES `barang` (`idbarang`),
  CONSTRAINT `fk_dpener_penerimaan` FOREIGN KEY (`idpenerimaan`) REFERENCES `penerimaan` (`idpenerimaan`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penerimaan`
--

LOCK TABLES `detail_penerimaan` WRITE;
/*!40000 ALTER TABLE `detail_penerimaan` DISABLE KEYS */;
INSERT INTO `detail_penerimaan` VALUES (1,1,6,10,30000,300000),(2,2,1,50,8000,400000),(3,2,2,50,15000,750000),(4,2,3,50,25000,1250000),(5,2,4,36,20000,720000),(6,2,5,50,5000,250000),(7,2,6,50,30000,1500000),(8,2,7,50,3000,150000),(9,3,3,10,25000,250000),(10,4,3,3,25000,75000),(11,5,4,20,20000,400000),(12,6,3,60,25000,1500000),(13,7,6,5,30000,150000),(14,7,7,5,3000,15000),(16,8,7,5,3000,15000),(17,9,4,30,20000,600000),(18,10,3,20,25000,500000),(19,11,6,15,30000,450000),(20,11,42,25,45000,1125000),(22,12,42,25,45000,1125000),(23,13,3,15,25000,375000),(24,13,6,10,30000,300000),(26,14,3,10,25000,250000),(27,14,6,10,30000,300000),(29,15,2,20,15000,300000),(30,15,3,10,25000,250000);
/*!40000 ALTER TABLE `detail_penerimaan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_penerimaan_bi` BEFORE INSERT ON `detail_penerimaan` FOR EACH ROW BEGIN
    IF NEW.jumlah_terima <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jumlah penerimaan harus lebih dari 0.';
    END IF;
    SET NEW.sub_total_terima = NEW.harga_satuan_terima * NEW.jumlah_terima;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_penerimaan_selesai` AFTER INSERT ON `detail_penerimaan` FOR EACH ROW BEGIN
    DECLARE v_idpengadaan BIGINT;
    DECLARE v_kurang INT DEFAULT 0;

    SELECT idpengadaan INTO v_idpengadaan
      FROM penerimaan WHERE idpenerimaan = NEW.idpenerimaan;

    SELECT COUNT(*) INTO v_kurang
      FROM detail_pengadaan d
     WHERE d.idpengadaan = v_idpengadaan
       AND fn_jumlah_diterima(d.idpengadaan, d.idbarang) < d.jumlah;

    IF v_kurang = 0 THEN
        UPDATE pengadaan SET status = 'S'
         WHERE idpengadaan = v_idpengadaan AND status = 'P';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_penerimaan_ai` AFTER INSERT ON `detail_penerimaan` FOR EACH ROW BEGIN
    DECLARE v_lama INT DEFAULT 0;

    SELECT stock INTO v_lama FROM kartu_stok
     WHERE idbarang = NEW.barang_idbarang
     ORDER BY created_at DESC, idkartu_stok DESC
     LIMIT 1 FOR UPDATE;

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stock, idtransaksi, idbarang)
    VALUES ('P', NEW.jumlah_terima, 0, v_lama + NEW.jumlah_terima, NEW.idpenerimaan, NEW.barang_idbarang);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_pengadaan`
--

DROP TABLE IF EXISTS `detail_pengadaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_pengadaan` (
  `iddetail_pengadaan` bigint NOT NULL AUTO_INCREMENT,
  `harga_satuan` int NOT NULL,
  `jumlah` int NOT NULL,
  `sub_total` int NOT NULL,
  `idbarang` int NOT NULL,
  `idpengadaan` bigint NOT NULL,
  PRIMARY KEY (`iddetail_pengadaan`),
  KEY `fk_dpeng_barang` (`idbarang`),
  KEY `fk_dpeng_pengadaan` (`idpengadaan`),
  CONSTRAINT `fk_dpeng_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`),
  CONSTRAINT `fk_dpeng_pengadaan` FOREIGN KEY (`idpengadaan`) REFERENCES `pengadaan` (`idpengadaan`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_pengadaan`
--

LOCK TABLES `detail_pengadaan` WRITE;
/*!40000 ALTER TABLE `detail_pengadaan` DISABLE KEYS */;
INSERT INTO `detail_pengadaan` VALUES (1,30000,10,300000,6,1),(2,8000,50,400000,1,2),(3,15000,50,750000,2,2),(4,25000,50,1250000,3,2),(5,20000,36,720000,4,2),(6,5000,50,250000,5,2),(7,30000,50,1500000,6,2),(8,3000,50,150000,7,2),(9,25000,10,250000,3,3),(10,25000,3,75000,3,4),(11,20000,20,400000,4,5),(12,30000,5,150000,6,6),(13,3000,10,30000,7,6),(15,25000,60,1500000,3,7),(16,25000,30,750000,3,8),(17,20000,30,600000,4,9),(18,25000,20,500000,3,10),(19,30000,15,450000,6,11),(20,45000,50,2250000,42,11),(22,25000,25,625000,3,12),(23,30000,20,600000,6,12),(25,15000,20,300000,2,13),(26,25000,10,250000,3,13);
/*!40000 ALTER TABLE `detail_pengadaan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_pengadaan_bi` BEFORE INSERT ON `detail_pengadaan` FOR EACH ROW BEGIN
    IF NEW.jumlah <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jumlah pengadaan harus lebih dari 0.';
    END IF;
    SET NEW.sub_total = NEW.harga_satuan * NEW.jumlah;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_pengadaan_total` AFTER INSERT ON `detail_pengadaan` FOR EACH ROW BEGIN
    DECLARE v_sub BIGINT DEFAULT 0;

    SELECT IFNULL(SUM(sub_total), 0) INTO v_sub
      FROM detail_pengadaan
     WHERE idpengadaan = NEW.idpengadaan;

    UPDATE pengadaan
       SET subtotal_nilai = v_sub,
           ppn            = fn_hitung_ppn(v_sub),
           total_nilai    = v_sub + fn_hitung_ppn(v_sub)
     WHERE idpengadaan = NEW.idpengadaan;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_penjualan`
--

DROP TABLE IF EXISTS `detail_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_penjualan` (
  `iddetail_penjualan` bigint NOT NULL AUTO_INCREMENT,
  `harga_satuan` int NOT NULL,
  `jumlah` int NOT NULL,
  `subtotal` int NOT NULL,
  `penjualan_idpenjualan` int NOT NULL,
  `idbarang` int NOT NULL,
  PRIMARY KEY (`iddetail_penjualan`),
  KEY `fk_djual_penjualan` (`penjualan_idpenjualan`),
  KEY `fk_djual_barang` (`idbarang`),
  CONSTRAINT `fk_djual_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`),
  CONSTRAINT `fk_djual_penjualan` FOREIGN KEY (`penjualan_idpenjualan`) REFERENCES `penjualan` (`idpenjualan`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penjualan`
--

LOCK TABLES `detail_penjualan` WRITE;
/*!40000 ALTER TABLE `detail_penjualan` DISABLE KEYS */;
INSERT INTO `detail_penjualan` VALUES (1,39000,4,156000,1,6),(5,26000,6,156000,4,4),(6,39000,6,234000,4,6),(7,32500,10,325000,5,3),(8,32500,3,97500,6,3),(10,26000,20,520000,11,4),(11,32500,20,650000,12,3),(12,32500,20,650000,13,3),(13,26000,20,520000,14,4),(14,19500,20,390000,15,2),(15,10400,10,104000,16,1),(16,26000,10,260000,17,4),(17,39000,5,195000,18,6),(18,39000,15,585000,19,6),(19,32500,20,650000,20,3),(20,32500,20,650000,21,3),(21,32500,1,32500,22,3),(22,39000,10,390000,22,6),(24,32500,1,32500,23,3),(25,39000,10,390000,23,6),(27,32500,1,32500,24,3),(28,32500,1,32500,25,3),(29,32500,1,32500,26,3),(30,32500,20,650000,27,3),(31,30000,10,300000,28,3);
/*!40000 ALTER TABLE `detail_penjualan` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_penjualan_bi` BEFORE INSERT ON `detail_penjualan` FOR EACH ROW BEGIN
    IF NEW.jumlah <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Jumlah penjualan harus lebih dari 0.';
    END IF;
    SET NEW.subtotal = NEW.harga_satuan * NEW.jumlah;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_penjualan_total` AFTER INSERT ON `detail_penjualan` FOR EACH ROW BEGIN
    DECLARE v_sub BIGINT DEFAULT 0;

    SELECT IFNULL(SUM(subtotal), 0) INTO v_sub
      FROM detail_penjualan
     WHERE penjualan_idpenjualan = NEW.penjualan_idpenjualan;

    UPDATE penjualan
       SET subtotal_nilai = v_sub,
           ppn            = fn_hitung_ppn(v_sub),
           total_nilai    = v_sub + fn_hitung_ppn(v_sub)
     WHERE idpenjualan = NEW.penjualan_idpenjualan;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_detail_penjualan_ai` AFTER INSERT ON `detail_penjualan` FOR EACH ROW BEGIN
    DECLARE v_lama INT DEFAULT 0;

    SELECT stock INTO v_lama FROM kartu_stok
     WHERE idbarang = NEW.idbarang
     ORDER BY created_at DESC, idkartu_stok DESC
     LIMIT 1 FOR UPDATE;

    IF v_lama - NEW.jumlah < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stok tidak cukup: stok barang tidak boleh negatif.';
    END IF;

    INSERT INTO kartu_stok (jenis_transaksi, masuk, keluar, stock, idtransaksi, idbarang)
    VALUES ('J', 0, NEW.jumlah, v_lama - NEW.jumlah, NEW.penjualan_idpenjualan, NEW.idbarang);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detail_retur`
--

DROP TABLE IF EXISTS `detail_retur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_retur` (
  `iddetail_retur` int NOT NULL AUTO_INCREMENT,
  `jumlah` int NOT NULL,
  `alasan` varchar(200) NOT NULL,
  `idretur` bigint NOT NULL,
  `iddetail_penerimaan` bigint NOT NULL,
  PRIMARY KEY (`iddetail_retur`),
  KEY `fk_dretur_retur` (`idretur`),
  KEY `fk_dretur_dpener` (`iddetail_penerimaan`),
  CONSTRAINT `fk_dretur_dpener` FOREIGN KEY (`iddetail_penerimaan`) REFERENCES `detail_penerimaan` (`iddetail_penerimaan`),
  CONSTRAINT `fk_dretur_retur` FOREIGN KEY (`idretur`) REFERENCES `retur` (`idretur`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_retur`
--

LOCK TABLES `detail_retur` WRITE;
/*!40000 ALTER TABLE `detail_retur` DISABLE KEYS */;
/*!40000 ALTER TABLE `detail_retur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kartu_stok`
--

DROP TABLE IF EXISTS `kartu_stok`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kartu_stok` (
  `idkartu_stok` bigint NOT NULL AUTO_INCREMENT,
  `jenis_transaksi` char(1) NOT NULL,
  `masuk` int NOT NULL DEFAULT '0',
  `keluar` int NOT NULL DEFAULT '0',
  `stock` int NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `idtransaksi` int NOT NULL,
  `idbarang` int NOT NULL,
  PRIMARY KEY (`idkartu_stok`),
  KEY `fk_kstok_barang` (`idbarang`),
  CONSTRAINT `fk_kstok_barang` FOREIGN KEY (`idbarang`) REFERENCES `barang` (`idbarang`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kartu_stok`
--

LOCK TABLES `kartu_stok` WRITE;
/*!40000 ALTER TABLE `kartu_stok` DISABLE KEYS */;
INSERT INTO `kartu_stok` VALUES (1,'P',10,0,10,'2026-11-05 12:23:48',1,6),(2,'J',0,4,6,'2026-11-05 12:29:11',1,6),(5,'P',50,0,50,'2026-11-12 10:26:47',2,1),(6,'P',50,0,50,'2026-11-12 10:26:47',2,2),(7,'P',50,0,50,'2026-11-12 10:26:47',2,3),(8,'P',36,0,36,'2026-11-12 10:26:47',2,4),(9,'P',50,0,50,'2026-11-12 10:26:47',2,5),(10,'P',50,0,56,'2026-11-12 10:26:47',2,6),(11,'P',50,0,50,'2026-11-12 10:26:47',2,7),(12,'J',0,6,30,'2026-11-12 10:28:37',4,4),(13,'J',0,6,50,'2026-11-12 10:28:37',4,6),(14,'J',0,10,40,'2026-11-13 00:32:52',5,3),(15,'P',10,0,50,'2026-11-13 00:33:42',3,3),(16,'J',0,3,47,'2026-11-13 00:52:37',6,3),(17,'P',3,0,50,'2026-11-13 00:56:10',4,3),(18,'P',20,0,50,'2026-11-13 02:49:02',5,4),(19,'P',20,0,70,'2026-11-13 02:49:02',5,4),(20,'J',0,20,50,'2026-11-17 13:32:33',11,4),(21,'J',0,20,30,'2026-11-19 22:18:00',12,3),(22,'J',0,20,10,'2026-11-19 22:23:02',13,3),(23,'J',0,20,30,'2026-11-20 18:03:04',14,4),(24,'J',0,20,30,'2026-11-20 20:33:04',15,2),(25,'J',0,10,40,'2026-11-21 01:00:59',16,1),(26,'J',0,10,20,'2026-11-21 01:39:45',17,4),(27,'J',0,5,45,'2026-11-21 01:45:50',18,6),(28,'J',0,15,30,'2026-11-21 03:08:48',19,6),(29,'P',60,0,70,'2026-11-21 03:22:35',6,3),(30,'P',5,0,35,'2026-11-21 03:36:28',7,6),(31,'P',5,0,55,'2026-11-21 03:36:28',7,7),(32,'P',5,0,60,'2026-11-21 03:37:04',8,7),(33,'J',0,20,50,'2026-11-21 04:43:03',20,3),(34,'P',30,0,50,'2026-11-21 04:54:29',9,4),(35,'P',20,0,70,'2026-11-21 05:00:56',10,3),(36,'J',0,20,50,'2026-11-27 09:13:00',21,3),(37,'J',0,1,49,'2026-11-27 22:17:51',22,3),(38,'J',0,10,25,'2026-11-27 22:17:51',22,6),(39,'J',0,1,48,'2026-11-27 22:17:51',23,3),(40,'J',0,10,15,'2026-11-27 22:17:51',23,6),(41,'J',0,1,47,'2026-11-27 22:22:06',24,3),(42,'J',0,1,46,'2026-11-27 22:22:55',25,3),(43,'J',0,1,45,'2026-11-27 22:22:56',26,3),(44,'J',0,20,25,'2026-11-30 07:34:49',27,3),(45,'P',15,0,30,'2026-11-30 07:40:07',11,6),(46,'P',25,0,25,'2026-11-30 07:40:07',11,42),(47,'P',25,0,50,'2026-11-30 07:43:17',12,42),(48,'P',15,0,40,'2026-11-30 08:21:21',13,3),(49,'P',10,0,40,'2026-11-30 08:21:21',13,6),(50,'P',10,0,50,'2026-11-30 08:21:45',14,3),(51,'P',10,0,50,'2026-11-30 08:21:45',14,6),(52,'J',0,10,40,'2026-11-30 13:47:22',28,3),(53,'P',20,0,50,'2026-11-30 21:32:21',15,2),(54,'P',10,0,50,'2026-11-30 21:32:21',15,3);
/*!40000 ALTER TABLE `kartu_stok` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `margin_penjualan`
--

DROP TABLE IF EXISTS `margin_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `margin_penjualan` (
  `idmargin_penjualan` int NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `persen` double NOT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `iduser` int NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `aktif_unik` tinyint GENERATED ALWAYS AS (if((`status` = 1),1,NULL)) STORED,
  PRIMARY KEY (`idmargin_penjualan`),
  UNIQUE KEY `uq_margin_persen` (`persen`),
  UNIQUE KEY `uq_margin_aktif` (`aktif_unik`),
  KEY `fk_margin_user` (`iduser`),
  CONSTRAINT `fk_margin_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `margin_penjualan`
--

LOCK TABLES `margin_penjualan` WRITE;
/*!40000 ALTER TABLE `margin_penjualan` DISABLE KEYS */;
INSERT INTO `margin_penjualan` (`idmargin_penjualan`, `created_at`, `persen`, `status`, `iduser`, `updated_at`) VALUES (1,'2026-11-05 11:01:02',10,0,1,'2026-11-05 11:01:02'),(2,'2026-11-05 11:01:02',20,1,1,'2026-11-30 09:46:38'),(3,'2026-11-05 11:01:02',30,0,1,'2026-11-30 09:46:38'),(4,'2026-11-05 11:01:02',40,0,1,'2026-11-05 11:01:02'),(5,'2026-11-05 11:01:02',50,0,1,'2026-11-27 22:34:44');
/*!40000 ALTER TABLE `margin_penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penerimaan`
--

DROP TABLE IF EXISTS `penerimaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penerimaan` (
  `idpenerimaan` bigint NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` char(1) NOT NULL DEFAULT 'P',
  `idpengadaan` bigint NOT NULL,
  `iduser` int NOT NULL,
  PRIMARY KEY (`idpenerimaan`),
  KEY `fk_penerimaan_pengadaan` (`idpengadaan`),
  KEY `fk_penerimaan_user` (`iduser`),
  CONSTRAINT `fk_penerimaan_pengadaan` FOREIGN KEY (`idpengadaan`) REFERENCES `pengadaan` (`idpengadaan`),
  CONSTRAINT `fk_penerimaan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penerimaan`
--

LOCK TABLES `penerimaan` WRITE;
/*!40000 ALTER TABLE `penerimaan` DISABLE KEYS */;
INSERT INTO `penerimaan` VALUES (1,'2026-11-05 12:23:48','S',1,1),(2,'2026-11-12 10:26:47','S',2,1),(3,'2026-11-13 00:33:42','S',3,1),(4,'2026-11-13 00:56:10','S',4,1),(5,'2026-11-13 02:49:02','S',5,1),(6,'2026-11-21 03:22:35','S',7,1),(7,'2026-11-21 03:36:28','S',6,1),(8,'2026-11-21 03:37:04','S',6,1),(9,'2026-11-21 04:54:29','S',9,1),(10,'2026-11-21 05:00:56','S',10,1),(11,'2026-11-30 07:40:07','S',11,1),(12,'2026-11-30 07:43:17','S',11,1),(13,'2026-11-30 08:21:21','S',12,1),(14,'2026-11-30 08:21:45','S',12,1),(15,'2026-11-30 21:32:21','S',13,1);
/*!40000 ALTER TABLE `penerimaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengadaan`
--

DROP TABLE IF EXISTS `pengadaan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengadaan` (
  `idpengadaan` bigint NOT NULL AUTO_INCREMENT,
  `timestamp` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `user_iduser` int NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'P',
  `vendor_idvendor` int NOT NULL,
  `subtotal_nilai` int NOT NULL DEFAULT '0',
  `ppn` int NOT NULL DEFAULT '0',
  `total_nilai` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`idpengadaan`),
  KEY `fk_pengadaan_user` (`user_iduser`),
  KEY `fk_pengadaan_vendor` (`vendor_idvendor`),
  CONSTRAINT `fk_pengadaan_user` FOREIGN KEY (`user_iduser`) REFERENCES `user` (`iduser`),
  CONSTRAINT `fk_pengadaan_vendor` FOREIGN KEY (`vendor_idvendor`) REFERENCES `vendor` (`idvendor`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengadaan`
--

LOCK TABLES `pengadaan` WRITE;
/*!40000 ALTER TABLE `pengadaan` DISABLE KEYS */;
INSERT INTO `pengadaan` VALUES (1,'2026-11-05 12:23:31',1,'S',4,300000,33000,333000),(2,'2026-11-12 10:18:11',1,'S',4,5020000,552200,5572200),(3,'2026-11-13 00:33:30',1,'S',5,250000,27500,277500),(4,'2026-11-13 00:55:37',1,'S',4,75000,8250,83250),(5,'2026-11-13 02:48:50',1,'S',4,400000,44000,444000),(6,'2026-11-21 02:22:45',1,'S',1,180000,19800,199800),(7,'2026-11-21 03:16:26',1,'S',4,1500000,165000,1665000),(8,'2026-11-21 03:37:19',1,'B',5,750000,82500,832500),(9,'2026-11-21 04:50:36',1,'S',4,600000,66000,666000),(10,'2026-11-21 04:59:53',1,'S',4,500000,55000,555000),(11,'2026-11-30 07:39:37',1,'S',5,2700000,297000,2997000),(12,'2026-11-30 08:20:58',1,'S',5,1225000,134750,1359750),(13,'2026-11-30 21:29:04',1,'S',1,550000,60500,610500);
/*!40000 ALTER TABLE `pengadaan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penjualan`
--

DROP TABLE IF EXISTS `penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penjualan` (
  `idpenjualan` int NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `subtotal_nilai` int NOT NULL DEFAULT '0',
  `ppn` int NOT NULL DEFAULT '0',
  `total_nilai` int NOT NULL DEFAULT '0',
  `iduser` int NOT NULL,
  `idmargin_penjualan` int NOT NULL,
  PRIMARY KEY (`idpenjualan`),
  KEY `fk_penjualan_user` (`iduser`),
  KEY `fk_penjualan_margin` (`idmargin_penjualan`),
  CONSTRAINT `fk_penjualan_margin` FOREIGN KEY (`idmargin_penjualan`) REFERENCES `margin_penjualan` (`idmargin_penjualan`),
  CONSTRAINT `fk_penjualan_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penjualan`
--

LOCK TABLES `penjualan` WRITE;
/*!40000 ALTER TABLE `penjualan` DISABLE KEYS */;
INSERT INTO `penjualan` VALUES (1,'2026-11-05 12:29:11',156000,17160,173160,2,3),(4,'2026-11-12 10:28:37',390000,42900,432900,2,3),(5,'2026-11-13 00:32:52',325000,35750,360750,3,3),(6,'2026-11-13 00:52:37',97500,10725,108225,2,3),(11,'2026-11-17 13:32:33',520000,57200,577200,3,3),(12,'2026-11-19 22:18:00',650000,71500,721500,4,3),(13,'2026-11-19 22:23:02',650000,71500,721500,5,3),(14,'2026-11-20 18:03:04',520000,57200,577200,3,3),(15,'2026-11-20 20:33:04',390000,42900,432900,3,3),(16,'2026-11-21 01:00:59',104000,11440,115440,3,3),(17,'2026-11-21 01:39:45',260000,28600,288600,3,3),(18,'2026-11-21 01:45:50',195000,21450,216450,3,3),(19,'2026-11-21 03:08:48',585000,64350,649350,3,3),(20,'2026-11-21 04:43:03',650000,71500,721500,3,3),(21,'2026-11-27 09:13:00',650000,71500,721500,5,3),(22,'2026-11-27 22:17:51',422500,46475,468975,3,3),(23,'2026-11-27 22:17:51',422500,46475,468975,3,3),(24,'2026-11-27 22:22:06',32500,3575,36075,3,3),(25,'2026-11-27 22:22:55',32500,3575,36075,3,3),(26,'2026-11-27 22:22:56',32500,3575,36075,3,3),(27,'2026-11-30 07:34:49',650000,71500,721500,3,3),(28,'2026-11-30 13:47:22',300000,33000,333000,3,2);
/*!40000 ALTER TABLE `penjualan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `retur`
--

DROP TABLE IF EXISTS `retur`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `retur` (
  `idretur` bigint NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `idpenerimaan` bigint NOT NULL,
  `iduser` int NOT NULL,
  PRIMARY KEY (`idretur`),
  KEY `fk_retur_penerimaan` (`idpenerimaan`),
  KEY `fk_retur_user` (`iduser`),
  CONSTRAINT `fk_retur_penerimaan` FOREIGN KEY (`idpenerimaan`) REFERENCES `penerimaan` (`idpenerimaan`),
  CONSTRAINT `fk_retur_user` FOREIGN KEY (`iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `retur`
--

LOCK TABLES `retur` WRITE;
/*!40000 ALTER TABLE `retur` DISABLE KEYS */;
/*!40000 ALTER TABLE `retur` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `idrole` int NOT NULL AUTO_INCREMENT,
  `nama_role` varchar(100) NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`idrole`),
  UNIQUE KEY `nama_role` (`nama_role`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Admin',1),(2,'Pembeli',1),(4,'Kasir',1),(5,'Gudang',1),(6,'Manager',1);
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `satuan`
--

DROP TABLE IF EXISTS `satuan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `satuan` (
  `idsatuan` int NOT NULL AUTO_INCREMENT,
  `nama_satuan` varchar(45) NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`idsatuan`),
  UNIQUE KEY `nama_satuan` (`nama_satuan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `satuan`
--

LOCK TABLES `satuan` WRITE;
/*!40000 ALTER TABLE `satuan` DISABLE KEYS */;
INSERT INTO `satuan` VALUES (1,'Tangkai',1),(2,'Ikat',1),(3,'Pcs',1),(4,'Buket',1),(5,'Pack',1);
/*!40000 ALTER TABLE `satuan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `iduser` int NOT NULL AUTO_INCREMENT,
  `username` varchar(45) NOT NULL,
  `password` varchar(100) NOT NULL,
  `idrole` int NOT NULL,
  `status` tinyint NOT NULL DEFAULT '1',
  PRIMARY KEY (`iduser`),
  UNIQUE KEY `username` (`username`),
  KEY `fk_user_role` (`idrole`),
  CONSTRAINT `fk_user_role` FOREIGN KEY (`idrole`) REFERENCES `role` (`idrole`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'admin','$2y$10$Pe8owCxDmkEwYozFPKOLlOU3ihfpM8/55SY3i9DkD0FCqKMK51G52',1,1),(2,'pembeli','$2y$10$iGVBHAH5WGrEFXnbyLD2h.pj64zyPIboiGJYWBZMhNrDVqKChVa4G',2,1),(3,'yuli','$2y$10$YVKOK75YI1cxwZ5AdjOuEuegUdmhjhEkdUIvkMH3/xnKoB9kJBGdC',2,1),(4,'azizah','$2y$10$QjvjrTRmMgaULNKVZu3j9evbKgJbxsG6Xcue4Q4MrNljBLKP1rPY.',2,1),(5,'daniel','$2y$10$1GIcbhkhAH1.x/AdaIm8zOVBd03bTLI6NzRpJwtWEMgQRrG1tr5Qy',2,0);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_barang`
--

DROP TABLE IF EXISTS `v_barang`;
/*!50001 DROP VIEW IF EXISTS `v_barang`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_barang` AS SELECT 
 1 AS `idbarang`,
 1 AS `nama`,
 1 AS `jenis`,
 1 AS `nama_jenis`,
 1 AS `nama_satuan`,
 1 AS `harga`,
 1 AS `status`,
 1 AS `ket_status`,
 1 AS `idsatuan`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_barang_aktif`
--

DROP TABLE IF EXISTS `v_barang_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_barang_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_barang_aktif` AS SELECT 
 1 AS `idbarang`,
 1 AS `nama`,
 1 AS `jenis`,
 1 AS `nama_jenis`,
 1 AS `nama_satuan`,
 1 AS `harga`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_dashboard`
--

DROP TABLE IF EXISTS `v_dashboard`;
/*!50001 DROP VIEW IF EXISTS `v_dashboard`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_dashboard` AS SELECT 
 1 AS `jml_satuan`,
 1 AS `jml_role`,
 1 AS `jml_user`,
 1 AS `jml_vendor`,
 1 AS `jml_barang`,
 1 AS `jml_margin`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_kartu_stok`
--

DROP TABLE IF EXISTS `v_kartu_stok`;
/*!50001 DROP VIEW IF EXISTS `v_kartu_stok`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_kartu_stok` AS SELECT 
 1 AS `idkartu_stok`,
 1 AS `created_at`,
 1 AS `idbarang`,
 1 AS `nama`,
 1 AS `nama_satuan`,
 1 AS `jenis_transaksi`,
 1 AS `ket_jenis`,
 1 AS `masuk`,
 1 AS `keluar`,
 1 AS `stock`,
 1 AS `idtransaksi`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_katalog_jual`
--

DROP TABLE IF EXISTS `v_katalog_jual`;
/*!50001 DROP VIEW IF EXISTS `v_katalog_jual`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_katalog_jual` AS SELECT 
 1 AS `idbarang`,
 1 AS `jenis`,
 1 AS `nama`,
 1 AS `nama_satuan`,
 1 AS `harga_acuan`,
 1 AS `stok`,
 1 AS `idmargin_penjualan`,
 1 AS `persen`,
 1 AS `harga`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_login`
--

DROP TABLE IF EXISTS `v_login`;
/*!50001 DROP VIEW IF EXISTS `v_login`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_login` AS SELECT 
 1 AS `iduser`,
 1 AS `username`,
 1 AS `password`,
 1 AS `nama_role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_margin`
--

DROP TABLE IF EXISTS `v_margin`;
/*!50001 DROP VIEW IF EXISTS `v_margin`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_margin` AS SELECT 
 1 AS `idmargin_penjualan`,
 1 AS `persen`,
 1 AS `status`,
 1 AS `ket_status`,
 1 AS `updated_at`,
 1 AS `username`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_margin_aktif`
--

DROP TABLE IF EXISTS `v_margin_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_margin_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_margin_aktif` AS SELECT 
 1 AS `idmargin_penjualan`,
 1 AS `persen`,
 1 AS `updated_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_penerimaan`
--

DROP TABLE IF EXISTS `v_penerimaan`;
/*!50001 DROP VIEW IF EXISTS `v_penerimaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_penerimaan` AS SELECT 
 1 AS `idpenerimaan`,
 1 AS `created_at`,
 1 AS `status`,
 1 AS `idpengadaan`,
 1 AS `iduser`,
 1 AS `nama_vendor`,
 1 AS `username`,
 1 AS `nilai`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_penerimaan_item`
--

DROP TABLE IF EXISTS `v_penerimaan_item`;
/*!50001 DROP VIEW IF EXISTS `v_penerimaan_item`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_penerimaan_item` AS SELECT 
 1 AS `iddetail_penerimaan`,
 1 AS `idpenerimaan`,
 1 AS `barang_idbarang`,
 1 AS `jumlah_terima`,
 1 AS `harga_satuan_terima`,
 1 AS `sub_total_terima`,
 1 AS `nama`,
 1 AS `nama_satuan`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_pengadaan`
--

DROP TABLE IF EXISTS `v_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_pengadaan` AS SELECT 
 1 AS `idpengadaan`,
 1 AS `timestamp`,
 1 AS `tanggal`,
 1 AS `user_iduser`,
 1 AS `status`,
 1 AS `vendor_idvendor`,
 1 AS `subtotal_nilai`,
 1 AS `ppn`,
 1 AS `total_nilai`,
 1 AS `nama_vendor`,
 1 AS `username`,
 1 AS `jml_penerimaan`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_pengadaan_item`
--

DROP TABLE IF EXISTS `v_pengadaan_item`;
/*!50001 DROP VIEW IF EXISTS `v_pengadaan_item`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_pengadaan_item` AS SELECT 
 1 AS `iddetail_pengadaan`,
 1 AS `harga_satuan`,
 1 AS `jumlah`,
 1 AS `sub_total`,
 1 AS `idbarang`,
 1 AS `idpengadaan`,
 1 AS `nama`,
 1 AS `nama_satuan`,
 1 AS `diterima`,
 1 AS `stok`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_penjualan_item`
--

DROP TABLE IF EXISTS `v_penjualan_item`;
/*!50001 DROP VIEW IF EXISTS `v_penjualan_item`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_penjualan_item` AS SELECT 
 1 AS `iddetail_penjualan`,
 1 AS `harga_satuan`,
 1 AS `jumlah`,
 1 AS `subtotal`,
 1 AS `penjualan_idpenjualan`,
 1 AS `idbarang`,
 1 AS `nama`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_riwayat_penjualan`
--

DROP TABLE IF EXISTS `v_riwayat_penjualan`;
/*!50001 DROP VIEW IF EXISTS `v_riwayat_penjualan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_riwayat_penjualan` AS SELECT 
 1 AS `idpenjualan`,
 1 AS `created_at`,
 1 AS `subtotal_nilai`,
 1 AS `ppn`,
 1 AS `total_nilai`,
 1 AS `iduser`,
 1 AS `idmargin_penjualan`,
 1 AS `username`,
 1 AS `persen`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_role`
--

DROP TABLE IF EXISTS `v_role`;
/*!50001 DROP VIEW IF EXISTS `v_role`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_role` AS SELECT 
 1 AS `idrole`,
 1 AS `nama_role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_role_aktif`
--

DROP TABLE IF EXISTS `v_role_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_role_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_role_aktif` AS SELECT 
 1 AS `idrole`,
 1 AS `nama_role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_satuan`
--

DROP TABLE IF EXISTS `v_satuan`;
/*!50001 DROP VIEW IF EXISTS `v_satuan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_satuan` AS SELECT 
 1 AS `idsatuan`,
 1 AS `nama_satuan`,
 1 AS `status`,
 1 AS `ket_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_satuan_aktif`
--

DROP TABLE IF EXISTS `v_satuan_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_satuan_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_satuan_aktif` AS SELECT 
 1 AS `idsatuan`,
 1 AS `nama_satuan`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_status_pengadaan`
--

DROP TABLE IF EXISTS `v_status_pengadaan`;
/*!50001 DROP VIEW IF EXISTS `v_status_pengadaan`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_status_pengadaan` AS SELECT 
 1 AS `idpengadaan`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_stok_barang`
--

DROP TABLE IF EXISTS `v_stok_barang`;
/*!50001 DROP VIEW IF EXISTS `v_stok_barang`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_stok_barang` AS SELECT 
 1 AS `idbarang`,
 1 AS `jenis`,
 1 AS `nama`,
 1 AS `nama_satuan`,
 1 AS `harga`,
 1 AS `status`,
 1 AS `stok`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_aktif`
--

DROP TABLE IF EXISTS `v_user_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_user_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_aktif` AS SELECT 
 1 AS `iduser`,
 1 AS `username`,
 1 AS `nama_role`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_user_role`
--

DROP TABLE IF EXISTS `v_user_role`;
/*!50001 DROP VIEW IF EXISTS `v_user_role`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_user_role` AS SELECT 
 1 AS `iduser`,
 1 AS `username`,
 1 AS `nama_role`,
 1 AS `idrole`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_vendor`
--

DROP TABLE IF EXISTS `v_vendor`;
/*!50001 DROP VIEW IF EXISTS `v_vendor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_vendor` AS SELECT 
 1 AS `idvendor`,
 1 AS `nama_vendor`,
 1 AS `badan_hukum`,
 1 AS `ket_badan_hukum`,
 1 AS `status`,
 1 AS `ket_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_vendor_aktif`
--

DROP TABLE IF EXISTS `v_vendor_aktif`;
/*!50001 DROP VIEW IF EXISTS `v_vendor_aktif`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_vendor_aktif` AS SELECT 
 1 AS `idvendor`,
 1 AS `nama_vendor`,
 1 AS `badan_hukum`,
 1 AS `ket_badan_hukum`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor` (
  `idvendor` int NOT NULL AUTO_INCREMENT,
  `nama_vendor` varchar(100) NOT NULL,
  `badan_hukum` char(1) NOT NULL,
  `status` char(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`idvendor`),
  UNIQUE KEY `nama_vendor` (`nama_vendor`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor`
--

LOCK TABLES `vendor` WRITE;
/*!40000 ALTER TABLE `vendor` DISABLE KEYS */;
INSERT INTO `vendor` VALUES (1,'Toko Kemasan Bunga Indah','N','A'),(2,'UD Pita dan Kertas Cantik','N','A'),(3,'Toko Plastik Sinar Jaya','N','A'),(4,'CV Wrapping Florist','Y','A'),(5,'Toko Aksesoris Bunga Melati','N','A'),(6,'PT Yuli','Y','A');
/*!40000 ALTER TABLE `vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'tokobunga'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_harga_jual` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_harga_jual`(p_harga INT, p_persen DOUBLE) RETURNS int
    NO SQL
    DETERMINISTIC
BEGIN
    RETURN ROUND(p_harga * (1 + p_persen / 100));
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_hitung_ppn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_hitung_ppn`(p_subtotal BIGINT) RETURNS bigint
    NO SQL
    DETERMINISTIC
BEGIN
    RETURN ROUND(p_subtotal * 0.11);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_jumlah_diterima` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_jumlah_diterima`(p_idpengadaan BIGINT, p_idbarang INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_jumlah INT DEFAULT 0;

    SELECT IFNULL(SUM(x.jumlah_terima), 0) INTO v_jumlah
      FROM detail_penerimaan x
      JOIN penerimaan r ON r.idpenerimaan = x.idpenerimaan
     WHERE r.idpengadaan = p_idpengadaan
       AND r.status = 'S'
       AND x.barang_idbarang = p_idbarang;

    RETURN v_jumlah;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `fn_stok_terakhir` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_stok_terakhir`(p_idbarang INT) RETURNS int
    READS SQL DATA
BEGIN
    DECLARE v_stok INT DEFAULT 0;

    SELECT stock INTO v_stok
      FROM kartu_stok
     WHERE idbarang = p_idbarang
     ORDER BY created_at DESC, idkartu_stok DESC
     LIMIT 1;

    RETURN IFNULL(v_stok, 0);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_aktifkan_margin` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_aktifkan_margin`(
IN p_idmargin INT, 
IN p_iduser INT)
BEGIN
    DECLARE v_ada INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_ada
      FROM margin_penjualan
     WHERE idmargin_penjualan = p_idmargin
       FOR UPDATE;
    IF v_ada = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Margin tidak ditemukan.';
    END IF;

    UPDATE margin_penjualan SET status = 0 WHERE status = 1;
    UPDATE margin_penjualan
       SET status = 1, iduser = p_iduser
     WHERE idmargin_penjualan = p_idmargin;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_batalkan_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_batalkan_pengadaan`(IN p_idpengadaan BIGINT)
BEGIN
    DECLARE v_status CHAR(1) DEFAULT NULL;
    DECLARE v_terima INT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT status INTO v_status
      FROM pengadaan
     WHERE idpengadaan = p_idpengadaan
       FOR UPDATE;

    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pengadaan tidak ditemukan.';
    END IF;
    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Hanya pengadaan yang masih menunggu barang yang bisa dibatalkan.';
    END IF;

    SELECT COUNT(*) INTO v_terima
      FROM penerimaan WHERE idpengadaan = p_idpengadaan;
    IF v_terima > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Pengadaan ini sudah pernah diterima sebagian, tidak bisa dibatalkan.';
    END IF;

    UPDATE pengadaan SET status = 'B' WHERE idpengadaan = p_idpengadaan;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buat_pengadaan` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buat_pengadaan`(IN p_iduser INT, IN p_idvendor INT, IN p_items JSON)
BEGIN
    DECLARE v_total   INT DEFAULT 0;
    DECLARE v_ada     INT DEFAULT 0;
    DECLARE v_status  CHAR(1) DEFAULT NULL;
    DECLARE v_id      BIGINT DEFAULT 0;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT status INTO v_status FROM vendor WHERE idvendor = p_idvendor FOR UPDATE;
    IF v_status IS NULL OR v_status <> 'A' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pilih vendor yang aktif.';
    END IF;

    SELECT COUNT(*) INTO v_total
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j;
    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pilih minimal satu barang dengan jumlah lebih dari 0.';
    END IF;

    SELECT COUNT(*) INTO v_ada
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j
      JOIN barang b ON b.idbarang = j.idbarang AND b.status = 1;
    IF v_ada <> v_total THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ada barang yang tidak aktif lagi. Muat ulang halaman.';
    END IF;

    INSERT INTO pengadaan (user_iduser, vendor_idvendor) VALUES (p_iduser, p_idvendor);
    SET v_id = LAST_INSERT_ID();

    INSERT INTO detail_pengadaan (harga_satuan, jumlah, idbarang, idpengadaan)
    SELECT b.harga, j.jumlah, b.idbarang, v_id
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang',
                                               jumlah   INT PATH '$.jumlah')) j
      JOIN barang b ON b.idbarang = j.idbarang
     ORDER BY b.idbarang;

    COMMIT;
    SELECT v_id AS idpengadaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_checkout` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_checkout`(IN p_iduser INT, IN p_items JSON)
BEGIN
    DECLARE v_total   INT DEFAULT 0;
    DECLARE v_ada     INT DEFAULT 0;
    DECLARE v_margin  INT DEFAULT NULL;
    DECLARE v_nama    VARCHAR(100) DEFAULT NULL;
    DECLARE v_stok    INT DEFAULT 0;
    DECLARE v_id      BIGINT DEFAULT 0;
    DECLARE v_pesan   VARCHAR(200);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*) INTO v_total
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j;
    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pilih minimal satu barang dengan jumlah lebih dari 0.';
    END IF;

    -- semua barang harus ada di katalog (aktif)
    SELECT COUNT(*) INTO v_ada
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j
      JOIN v_katalog_jual k ON k.idbarang = j.idbarang;
    IF v_ada <> v_total THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ada barang yang tidak tersedia lagi. Muat ulang halaman.';
    END IF;

    -- harus ada margin aktif
    SELECT MAX(k.idmargin_penjualan) INTO v_margin
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j
      JOIN v_katalog_jual k ON k.idbarang = j.idbarang;
    IF v_margin IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Belum ada margin aktif. Hubungi admin.';
    END IF;

    -- cek stok (pesan menyebut barang pertama yang kurang)
    SELECT k.nama, k.stok INTO v_nama, v_stok
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang',
                                               jumlah   INT PATH '$.jumlah')) j
      JOIN v_katalog_jual k ON k.idbarang = j.idbarang
     WHERE j.jumlah > k.stok
     ORDER BY k.idbarang
     LIMIT 1;
    IF v_nama IS NOT NULL THEN
        SET v_pesan = CONCAT('Stok ', v_nama, ' tidak cukup (tersisa ', v_stok, ').');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_pesan;
    END IF;

    INSERT INTO penjualan (iduser, idmargin_penjualan) VALUES (p_iduser, v_margin);
    SET v_id = LAST_INSERT_ID();

    INSERT INTO detail_penjualan (harga_satuan, jumlah, penjualan_idpenjualan, idbarang)
    SELECT k.harga, j.jumlah, v_id, k.idbarang
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang',
                                               jumlah   INT PATH '$.jumlah')) j
      JOIN v_katalog_jual k ON k.idbarang = j.idbarang
     ORDER BY k.idbarang;

    COMMIT;
    SELECT v_id AS idpenjualan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_terima_barang` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_terima_barang`(IN p_iduser INT, IN p_idpengadaan BIGINT, IN p_items JSON)
BEGIN
    DECLARE v_total   INT DEFAULT 0;
    DECLARE v_ada     INT DEFAULT 0;
    DECLARE v_status  CHAR(1) DEFAULT NULL;
    DECLARE v_nama    VARCHAR(100) DEFAULT NULL;
    DECLARE v_sisa    INT DEFAULT 0;
    DECLARE v_id      BIGINT DEFAULT 0;
    DECLARE v_pesan   VARCHAR(200);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- kunci pengadaan: dua penerimaan atas pengadaan yang sama berjalan bergantian
    SELECT status INTO v_status FROM pengadaan WHERE idpengadaan = p_idpengadaan FOR UPDATE;
    IF v_status IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pengadaan tidak ditemukan.';
    END IF;
    IF v_status <> 'P' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pengadaan ini sudah selesai atau dibatalkan.';
    END IF;

    SELECT COUNT(*) INTO v_total
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j;
    IF v_total = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Isi jumlah yang diterima untuk minimal satu barang.';
    END IF;

    SELECT COUNT(*) INTO v_ada
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang')) j
      JOIN detail_pengadaan d ON d.idpengadaan = p_idpengadaan AND d.idbarang = j.idbarang;
    IF v_ada <> v_total THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ada barang yang tidak termasuk dalam pengadaan ini.';
    END IF;

    -- jumlah diterima tidak boleh melebihi sisa pesanan
    SELECT b.nama, d.jumlah - fn_jumlah_diterima(d.idpengadaan, d.idbarang)
      INTO v_nama, v_sisa
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang',
                                               jumlah   INT PATH '$.jumlah')) j
      JOIN detail_pengadaan d ON d.idpengadaan = p_idpengadaan AND d.idbarang = j.idbarang
      JOIN barang b           ON b.idbarang = d.idbarang
     WHERE j.jumlah > d.jumlah - fn_jumlah_diterima(d.idpengadaan, d.idbarang)
     ORDER BY d.idbarang
     LIMIT 1;
    IF v_nama IS NOT NULL THEN
        SET v_pesan = CONCAT('Jumlah ', v_nama, ' melebihi sisa pesanan (sisa ', v_sisa, ').');
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = v_pesan;
    END IF;

    INSERT INTO penerimaan (status, idpengadaan, iduser) VALUES ('S', p_idpengadaan, p_iduser);
    SET v_id = LAST_INSERT_ID();

    INSERT INTO detail_penerimaan (idpenerimaan, barang_idbarang, jumlah_terima, harga_satuan_terima)
    SELECT v_id, d.idbarang, j.jumlah, d.harga_satuan
      FROM JSON_TABLE(p_items, '$[*]' COLUMNS (idbarang INT PATH '$.idbarang',
                                               jumlah   INT PATH '$.jumlah')) j
      JOIN detail_pengadaan d ON d.idpengadaan = p_idpengadaan AND d.idbarang = j.idbarang
     ORDER BY d.idbarang;

    COMMIT;
    SELECT v_id AS idpenerimaan;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_barang`
--

/*!50001 DROP VIEW IF EXISTS `v_barang`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_barang` AS select `b`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama`,`b`.`jenis` AS `jenis`,(case `b`.`jenis` when 'P' then 'Bunga potong' when 'L' then 'Bunga pelengkap' when 'D' then 'Daun pelengkap' when 'B' then 'Bunga buatan' when 'K' then 'Kemasan' when 'A' then 'Aksesori' else concat('Jenis lama (',`b`.`jenis`,')') end) AS `nama_jenis`,`s`.`nama_satuan` AS `nama_satuan`,`b`.`harga` AS `harga`,`b`.`status` AS `status`,(case `b`.`status` when 1 then 'Aktif' else 'Nonaktif' end) AS `ket_status`,`b`.`idsatuan` AS `idsatuan` from (`barang` `b` join `satuan` `s` on((`s`.`idsatuan` = `b`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_barang_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_barang_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_barang_aktif` AS select `v_barang`.`idbarang` AS `idbarang`,`v_barang`.`nama` AS `nama`,`v_barang`.`jenis` AS `jenis`,`v_barang`.`nama_jenis` AS `nama_jenis`,`v_barang`.`nama_satuan` AS `nama_satuan`,`v_barang`.`harga` AS `harga` from `v_barang` where (`v_barang`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_dashboard`
--

/*!50001 DROP VIEW IF EXISTS `v_dashboard`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_dashboard` AS select (select count(0) from `satuan`) AS `jml_satuan`,(select count(0) from `role`) AS `jml_role`,(select count(0) from `user`) AS `jml_user`,(select count(0) from `vendor`) AS `jml_vendor`,(select count(0) from `barang`) AS `jml_barang`,(select count(0) from `margin_penjualan`) AS `jml_margin` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_kartu_stok`
--

/*!50001 DROP VIEW IF EXISTS `v_kartu_stok`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_kartu_stok` AS select `k`.`idkartu_stok` AS `idkartu_stok`,`k`.`created_at` AS `created_at`,`k`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama`,`s`.`nama_satuan` AS `nama_satuan`,`k`.`jenis_transaksi` AS `jenis_transaksi`,(case `k`.`jenis_transaksi` when 'P' then 'Penerimaan' when 'J' then 'Penjualan' else 'Lainnya' end) AS `ket_jenis`,`k`.`masuk` AS `masuk`,`k`.`keluar` AS `keluar`,`k`.`stock` AS `stock`,`k`.`idtransaksi` AS `idtransaksi` from ((`kartu_stok` `k` join `barang` `b` on((`b`.`idbarang` = `k`.`idbarang`))) join `satuan` `s` on((`s`.`idsatuan` = `b`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_katalog_jual`
--

/*!50001 DROP VIEW IF EXISTS `v_katalog_jual`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_katalog_jual` AS select `s`.`idbarang` AS `idbarang`,`s`.`jenis` AS `jenis`,`s`.`nama` AS `nama`,`s`.`nama_satuan` AS `nama_satuan`,`s`.`harga` AS `harga_acuan`,`s`.`stok` AS `stok`,`m`.`idmargin_penjualan` AS `idmargin_penjualan`,`m`.`persen` AS `persen`,`fn_harga_jual`(`s`.`harga`,ifnull(`m`.`persen`,0)) AS `harga` from (`v_stok_barang` `s` left join `v_margin_aktif` `m` on(true)) where (`s`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_login`
--

/*!50001 DROP VIEW IF EXISTS `v_login`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_login` AS select `u`.`iduser` AS `iduser`,`u`.`username` AS `username`,`u`.`password` AS `password`,`r`.`nama_role` AS `nama_role` from (`user` `u` join `role` `r` on((`r`.`idrole` = `u`.`idrole`))) where (`u`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_margin`
--

/*!50001 DROP VIEW IF EXISTS `v_margin`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_margin` AS select `m`.`idmargin_penjualan` AS `idmargin_penjualan`,`m`.`persen` AS `persen`,`m`.`status` AS `status`,(case `m`.`status` when 1 then 'Aktif' else 'Nonaktif' end) AS `ket_status`,`m`.`updated_at` AS `updated_at`,`u`.`username` AS `username` from (`margin_penjualan` `m` join `user` `u` on((`u`.`iduser` = `m`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_margin_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_margin_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_margin_aktif` AS select `margin_penjualan`.`idmargin_penjualan` AS `idmargin_penjualan`,`margin_penjualan`.`persen` AS `persen`,`margin_penjualan`.`updated_at` AS `updated_at` from `margin_penjualan` where (`margin_penjualan`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penerimaan`
--

/*!50001 DROP VIEW IF EXISTS `v_penerimaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penerimaan` AS select `r`.`idpenerimaan` AS `idpenerimaan`,`r`.`created_at` AS `created_at`,`r`.`status` AS `status`,`r`.`idpengadaan` AS `idpengadaan`,`r`.`iduser` AS `iduser`,`v`.`nama_vendor` AS `nama_vendor`,`u`.`username` AS `username`,(select sum(`x`.`sub_total_terima`) from `detail_penerimaan` `x` where (`x`.`idpenerimaan` = `r`.`idpenerimaan`)) AS `nilai` from (((`penerimaan` `r` join `pengadaan` `p` on((`p`.`idpengadaan` = `r`.`idpengadaan`))) join `vendor` `v` on((`v`.`idvendor` = `p`.`vendor_idvendor`))) join `user` `u` on((`u`.`iduser` = `r`.`iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penerimaan_item`
--

/*!50001 DROP VIEW IF EXISTS `v_penerimaan_item`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penerimaan_item` AS select `x`.`iddetail_penerimaan` AS `iddetail_penerimaan`,`x`.`idpenerimaan` AS `idpenerimaan`,`x`.`barang_idbarang` AS `barang_idbarang`,`x`.`jumlah_terima` AS `jumlah_terima`,`x`.`harga_satuan_terima` AS `harga_satuan_terima`,`x`.`sub_total_terima` AS `sub_total_terima`,`b`.`nama` AS `nama`,`s`.`nama_satuan` AS `nama_satuan` from ((`detail_penerimaan` `x` join `barang` `b` on((`b`.`idbarang` = `x`.`barang_idbarang`))) join `satuan` `s` on((`s`.`idsatuan` = `b`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_pengadaan` AS select `p`.`idpengadaan` AS `idpengadaan`,`p`.`timestamp` AS `timestamp`,`p`.`timestamp` AS `tanggal`,`p`.`user_iduser` AS `user_iduser`,`p`.`status` AS `status`,`p`.`vendor_idvendor` AS `vendor_idvendor`,`p`.`subtotal_nilai` AS `subtotal_nilai`,`p`.`ppn` AS `ppn`,`p`.`total_nilai` AS `total_nilai`,`v`.`nama_vendor` AS `nama_vendor`,`u`.`username` AS `username`,(select count(0) from `penerimaan` `r` where (`r`.`idpengadaan` = `p`.`idpengadaan`)) AS `jml_penerimaan` from ((`pengadaan` `p` join `vendor` `v` on((`v`.`idvendor` = `p`.`vendor_idvendor`))) join `user` `u` on((`u`.`iduser` = `p`.`user_iduser`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_pengadaan_item`
--

/*!50001 DROP VIEW IF EXISTS `v_pengadaan_item`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_pengadaan_item` AS select `d`.`iddetail_pengadaan` AS `iddetail_pengadaan`,`d`.`harga_satuan` AS `harga_satuan`,`d`.`jumlah` AS `jumlah`,`d`.`sub_total` AS `sub_total`,`d`.`idbarang` AS `idbarang`,`d`.`idpengadaan` AS `idpengadaan`,`b`.`nama` AS `nama`,`s`.`nama_satuan` AS `nama_satuan`,`fn_jumlah_diterima`(`d`.`idpengadaan`,`d`.`idbarang`) AS `diterima`,`fn_stok_terakhir`(`d`.`idbarang`) AS `stok` from ((`detail_pengadaan` `d` join `barang` `b` on((`b`.`idbarang` = `d`.`idbarang`))) join `satuan` `s` on((`s`.`idsatuan` = `b`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_penjualan_item`
--

/*!50001 DROP VIEW IF EXISTS `v_penjualan_item`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_penjualan_item` AS select `d`.`iddetail_penjualan` AS `iddetail_penjualan`,`d`.`harga_satuan` AS `harga_satuan`,`d`.`jumlah` AS `jumlah`,`d`.`subtotal` AS `subtotal`,`d`.`penjualan_idpenjualan` AS `penjualan_idpenjualan`,`d`.`idbarang` AS `idbarang`,`b`.`nama` AS `nama` from (`detail_penjualan` `d` join `barang` `b` on((`b`.`idbarang` = `d`.`idbarang`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_riwayat_penjualan`
--

/*!50001 DROP VIEW IF EXISTS `v_riwayat_penjualan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_riwayat_penjualan` AS select `j`.`idpenjualan` AS `idpenjualan`,`j`.`created_at` AS `created_at`,`j`.`subtotal_nilai` AS `subtotal_nilai`,`j`.`ppn` AS `ppn`,`j`.`total_nilai` AS `total_nilai`,`j`.`iduser` AS `iduser`,`j`.`idmargin_penjualan` AS `idmargin_penjualan`,`u`.`username` AS `username`,`m`.`persen` AS `persen` from ((`penjualan` `j` join `user` `u` on((`u`.`iduser` = `j`.`iduser`))) join `margin_penjualan` `m` on((`m`.`idmargin_penjualan` = `j`.`idmargin_penjualan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_role`
--

/*!50001 DROP VIEW IF EXISTS `v_role`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_role` AS select `role`.`idrole` AS `idrole`,`role`.`nama_role` AS `nama_role` from `role` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_role_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_role_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_role_aktif` AS select `role`.`idrole` AS `idrole`,`role`.`nama_role` AS `nama_role` from `role` where (`role`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_satuan`
--

/*!50001 DROP VIEW IF EXISTS `v_satuan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_satuan` AS select `satuan`.`idsatuan` AS `idsatuan`,`satuan`.`nama_satuan` AS `nama_satuan`,`satuan`.`status` AS `status`,(case `satuan`.`status` when 1 then 'Aktif' else 'Nonaktif' end) AS `ket_status` from `satuan` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_satuan_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_satuan_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_satuan_aktif` AS select `satuan`.`idsatuan` AS `idsatuan`,`satuan`.`nama_satuan` AS `nama_satuan` from `satuan` where (`satuan`.`status` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_status_pengadaan`
--

/*!50001 DROP VIEW IF EXISTS `v_status_pengadaan`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_status_pengadaan` AS select `pengadaan`.`idpengadaan` AS `idpengadaan`,`pengadaan`.`status` AS `status` from `pengadaan` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_stok_barang`
--

/*!50001 DROP VIEW IF EXISTS `v_stok_barang`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stok_barang` AS select `b`.`idbarang` AS `idbarang`,`b`.`jenis` AS `jenis`,`b`.`nama` AS `nama`,`s`.`nama_satuan` AS `nama_satuan`,`b`.`harga` AS `harga`,`b`.`status` AS `status`,`fn_stok_terakhir`(`b`.`idbarang`) AS `stok` from (`barang` `b` join `satuan` `s` on((`s`.`idsatuan` = `b`.`idsatuan`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_user_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_aktif` AS select `u`.`iduser` AS `iduser`,`u`.`username` AS `username`,`r`.`nama_role` AS `nama_role` from (`user` `u` join `role` `r` on((`r`.`idrole` = `u`.`idrole`))) where ((`u`.`status` = 1) and (`r`.`status` = 1)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_user_role`
--

/*!50001 DROP VIEW IF EXISTS `v_user_role`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_user_role` AS select `u`.`iduser` AS `iduser`,`u`.`username` AS `username`,`r`.`nama_role` AS `nama_role`,`u`.`idrole` AS `idrole`,`u`.`status` AS `status` from (`user` `u` join `role` `r` on((`r`.`idrole` = `u`.`idrole`))) where (`u`.`status` in (0,1)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_vendor`
--

/*!50001 DROP VIEW IF EXISTS `v_vendor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_vendor` AS select `vendor`.`idvendor` AS `idvendor`,`vendor`.`nama_vendor` AS `nama_vendor`,`vendor`.`badan_hukum` AS `badan_hukum`,(case `vendor`.`badan_hukum` when 'Y' then 'Ya' when 'N' then 'Tidak' end) AS `ket_badan_hukum`,`vendor`.`status` AS `status`,(case `vendor`.`status` when 'A' then 'Aktif' when 'I' then 'Nonaktif' end) AS `ket_status` from `vendor` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_vendor_aktif`
--

/*!50001 DROP VIEW IF EXISTS `v_vendor_aktif`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_vendor_aktif` AS select `v_vendor`.`idvendor` AS `idvendor`,`v_vendor`.`nama_vendor` AS `nama_vendor`,`v_vendor`.`badan_hukum` AS `badan_hukum`,`v_vendor`.`ket_badan_hukum` AS `ket_badan_hukum` from `v_vendor` where (`v_vendor`.`status` = 'A') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-01  9:08:02
