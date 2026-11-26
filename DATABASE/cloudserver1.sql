/*
SQLyog Community Edition- MySQL GUI v6.07
Host - 5.1.44-community : Database - cloudserver1
*********************************************************************
Server version : 5.1.44-community
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

create database if not exists `cloudserver1`;

USE `cloudserver1`;

/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;

/*Table structure for table `filestore` */

DROP TABLE IF EXISTS `filestore`;

CREATE TABLE `filestore` (
  `uid` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `fid` varchar(255) NOT NULL,
  `fname` varchar(255) NOT NULL,
  `fsize` varchar(255) NOT NULL,
  `b1` longblob NOT NULL,
  `date` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `shamirshare1` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `filestore` */

insert  into `filestore`(`uid`,`name`,`fid`,`fname`,`fsize`,`b1`,`date`,`status`,`shamirshare1`) values ('13','Balaji','9','java','5.1552734375','0!Wâ%\\ýÛKŽ˜÷ÌW3»Ï2û¿O¼Š¥å%y.UM,±<â75ÛèÒ,N|²Ü\'¼²U\nT£ßBD$*T@ì wS70|Ì.Š-®{VÜöBõºíw±úþgÅÆ›PP†ÝÄÎ‚*¥/N–Á»rÐÖæèßnÐ³©M¥(Yç¯˜ÀD·ÄŸ›äY¤ðÐÿÎUi¤òvˆ¢š\\è_5öù1-öeâ²ó°ën0×Dž!ð_’¤%#TÈœƒH)YÚ\0±Ê¾Ž^=ãV-ì§z¿4¤0DZ²ä-­’”dÀg\nÉ»CˆóuiÓëµ$U#Ý6:€ƒë?¦+ÐÁ«²x\Z[ã·g7\rëþº†Õ8,+f–ËZ å£:ÊÁPÐ’{¼sxŸŽë?Ï\r^Sµ&-½‡>ô`º|†Ô8¿]CM;“iËÝÈ½Þ æœSrhX«\':Ûrk7ü-ctÀ+5€xs#wË°2ˆ(t;šNZ#ò^V$¨5ÿêÏŒ£mnÆK¹¼Ó~àKBqí’°_³:Y0¬çñ1ãN˜\rùda¼xcì›Å2…Ò(«Z8©}\nhxÐnO’>cc~‡­[ÜÞ*´r;$k3à€\'èIÿDÀ+Ä-–¯Ð_> ¹tø\'xA¬éUrÙþR-Æ•üóüà¨oé©—\Zl:V3[¬ã_-c_¹—èªõ\n\0®ôÏaý÷ÌœÝ»6ø=s7yŽ7_’iaÛ)ˆ\nn¯¢öž1X¬Laã# è:Ô@ÑSpèó“½\Z†gww“Q:¨®¼0È¶oxq±âp!ußû=Ê0`äæø4?ùÿ`öppÒ/°Nªå“mUa;ã;øA)föÍÝú«¢¡—Æûž]´Çû˜®ìãYúÞ*ˆîÞù]MGäI·-í)oSÞB]yT@MèÛ‚IÚÄ<Ý°´\rŠ¡}”¶h²×äˆ7Å.UCp/w „5Úí\'T&ÇË}“ŒeËOu©Ý‰ÌêÈ,êdÉÉ5ç/_-|§>§,Q¤\ZÿÖfÜx2F™ ºÛwNÝÓpqbÓ¹Àa<Ü¥³‡\Z¿ŒŠ†RÛô	Žøò5rFFÆiüÒÅ4ú0–’Ú­<¸•Â -ÊéÅ…ê\'^æ!$?ã$ö€moÔîƒ ËøsURÇ×¾GŠ‘×x‡;ÏÁ\Z¹bõ…óèêYÓåÁ^«88ºß?ý§ã<$‹jŒ‰2a+ØÙÚ z|såôL±žÌ•‡èK7¾E([ËW¨úÜš‰¼@=×¦½¸¾§42ZU ‹ùóí‘6—a\Zùº6ë,Ÿ|ÈÎ_¦û‚uØq\\IîÉ)Jc§…>PÀ¶8s9>Ç¿b5BxÙ¤dZmø¾¨+Ã_=h†`\nØr2{+óÃ4!áH>w¼7H¶:êïà:´ô{#^²ò`•ˆˆe‚e#Ëÿä`Ÿ=oñŽÐÂS/ñx§Œ Xá—ï.I’Œqß0qÑ0A L<h/ïôö~¿ü¶Ò5+nè¬(áNñKÛàYœy:hÁ}&G.|ÍçmkV,ëÑ §)ìÞXÔ÷ÐRíâ+bjS)§°;°ÂK>]`Œj*§§o¬›†³ÀêMy±>&š÷®©ÜûPŸäÅ‰ Ìû‚üž<œmj±à¤ÜçÇªQmr	ÝKMø¬Agˆ·0ß†¾¤ªÎP?–B\'›Ñ2Ã”Ê@µïÖï¹ˆ¬|#ò™^ërõo*åÃ©Ì¢¥ÑÑÐ<äs™\0àŽ\"„Þ(É=«L=T“ë\n5r¤ïÛGÕ„öÓk4lio¬Ÿ#“o™,Wk¿Ü§À&°\rwdgo‚ÄY7Ë7Te¬/†2Pä=àbPî“&Hæe¯Rú#3ÚV†*Ö.`ý<¥Ê’6À¯SoAû0¯ˆ|\0Ÿ³à=0G\\ Ü3/›%ðP$¼héwC’nhk×:z’½‚;ûÀé¦)T•‘]ŒÔíØÈÄq©c³ÄZ¥³ý¿¢-gwÀ/dõã5¢§‚Ži:[¹G!QºôróO1v¼/2ë³éàj7<lpßìëÝ3Ã]VË”†Y]íöX§ûKs#Ø²Æ\0…&—š9J›&‰¯¤Î‘Pùå#ƒE-R‘^Ûúå=×ävA€/û0¾dä#i¶uÛ«ÕÀóæõ¥dP6Xiw‡çbø±È\\;-ÂR¯ÑÁÐ\rg \rºU…-½1öÈ¤«×iº8\"/7QUÓ6»ŒÛÒNÂæt¨8è­‘(DÃ¢8','26/05/2012','allowed',NULL),('13','Balaji','10','aspx','0.935546875','$	¦‰×RÔ9¾~¯m®HŽjè¿u~rYÇûBÁj}ëÚ(ðQ²³\nÉÄTiÐeÂ5ƒ®\'lki˜KÈ®¬ÏÁ¦i™<ÈÉ@ ?Fx÷¥hoŸyY$KÃKæ/æ1°9Ûss-$ñÃ^åá:´Ñ%‹E4ùRl•äJ×`2	û—œâëhë\r€\'£x#Ó“¼$^ˆÚ÷w¿Ë´õp÷Í\rÚþ’îšÆ¼aÃ‘m-;d±‡WN\"s\0‘ŸôN0¾suûàzETPhÄª´#“C”ŒmAOý”‚Ÿ¸BŠ}ª+.8qM‰ÿ½ØOÊ éJ·Ž#<h”pâÐù¹¾Eï!Û^Q4ÒÙþrüùê½û[B¨h3sHÖÖûò@T’\rkÈFœî t³ŽHZÈPèÃ|ûBÿHD‰’þ<¿','26/05/2012','allowed',NULL),('12','Ganeshkumar','11','jsp','4.279296875','Ù‘í¡&5,Å@~U7mªAïF­˜ûùT9¾ägÜÄ­WœTjµ…©ÝöRÞ79úLë	ÞŒy5~}0‡(€k\rtFcÿÅ‰b,BD—vñUû6î]X%ýši9ºŸÇ~ˆÌ¾Ë\n}vÑdòOù¢ýX$û\0I%å”lC™ÃõNJ¹p‘œ¡½¨7^²½ù˜Ö·xé³k‘ö{1èbÉåGA©*6yøÙH¨e¯Ö%Hiýž¬Œ‚O]<á¸6gäÆ¢\\§8]ù¹\'Ý¶.µµõ=Ÿ¦EÃMïÑQ¡ÝRib@œkù„œøZrMßÒE ×q„Ê¬NQ¯¨c”ðj`\\Æ	õsê†µ¨ÇÕü…+f¥Oà¸XÕ©Ð©lqämö)\'Ý‰×]ÂÙœôôœ	N¨…!qi˜ùÝbbW×bœ3Ëí²C£XÏ§²K©’¼ÌvÑJ‹ üƒ™Å[ÿÝq?­Çøáð;Õ±­0.†ç÷Ñ•2µÿ‰Í¹Ëá¶1†¥ÿ«Lôí%¨}ó¾Ë½ÚíU^ñ¶rW³XJª…l Û˜\"#D¶ÿÜ^¿™l\\Â=R<ÝÛâDÓË?OíLäçÕà~|ùJÜrŠž³rÀêëÂ[?xÔÈzœÕŽ‚fDÕe`žX¡éŠŸÈ=ªwª#2ÁX®8S\"gÄÏ¥å\n\\y(ÓGîÞ¢·/•æ“WU|üÅ›\09C_Â&¨,9ùE?S‰™eûLv¼PÞ’ÕJ‚O¾Æ%üæÞ\r\'—mõ\0Á»Ï¾®—­ÛšU`í‡	HÞÐ§¨ûaxüIÂ\0á»f\rjÒƒrfÕc\\mã>	‰ÁGÆw§,±?ºÓÚÛùÙð}U‚F§Ôéc.»i˜ÛOî¿È`ÇÊ_‘*é*\rÖëG‹q>%ÐÿšÅ¨©N¶<ì~šÄªQ6Sð„Ë&}á 9–çs|j^Œ\rRt—dòãg©ýWVq*?ç0ç8 $°Ÿù”6yµËƒÿã\"ž_\\PÜ©\réF½(Lo“r{˜‘ZœÚUV\'·¦×Ç<ÿˆ‡I7u6Òˆq>r)À·€îÚð<KšÅdU%4ÉoÌ7‚”ÑKJÏfZzæGïŸtû+ì<ÛÒŠ•!ÈÎÁ¤ïÅa=qÈß—PøÌï·JE§ðQ`\\MÏëOÌÝQ=Á÷ž—~¬ŽéOu«e[ž?÷%\"°Å¶<îEýXÉšÅžFã	À€íh+¼ÑKGHLAÝ‰ýJøáåtîvç,lôá$»C:Iêf’}€%n¶œ:ãzhš«-+\\Ô<iæÚÜ‘R(wwt~›Ô‘_—°æ¼:br¤\n=ëŒ	ú­?2¥~ G<áÁf¡ÇKÞÓXß·)¸cÀÅ<•r:5ïª‹PšqO‘ø/{Ñà†krZ;¹¯?¼Aý£/Fžî!ta—\0“ƒÈ?³ë\".zÄ:2ÒŽÆ|xG¶EÃprMþR…cŸ©-ý£|êû^Ý)}`êå¤Ó™ùÄj°µ—\rj›²fë§øÂQß`ø;T4\"²á{\rj\0YQdeLáGd—æ1!U¾´BëcitBþ½œà²í:SDVY:A­œKoV§£uï`–÷ÿ…Ã>\n_úm0‹A	êQÎ,vä5~ì,=r“dòU{\'F¼Þ\rxùÞrG²¸Y‘ÑÍ\"á¢á©˜€}¬…µ^ä&Ô9¬®ˆhQiqÈ~Â\"úÏ>t^ì›HÍpô,!ú@Óu°›é‚\ZØ+¸]GaÄX3W|ñÌŸ55­œ5^#ÄÍÅ†yy°z3´È¹4ÎNûžöj=íT†¿|åœócù[Â­‡Hóµ´‘Üg£Šç6>è¢ÌF‹GX{óÕ±!\\;f|ãÊÕ\\ìd','26/05/2012','allowed',NULL),('14','Kalaikumar','12','.net','0.9052734375','$	¦‰×RÔ9¾~¯m®HŽjè¿u~rYÇûBÁj}ëÚ(ðQ²³\nÉÄTiÐeÂ5ƒ®\'lki˜KÈ®¬ÏÁ¦i™<ÈÉ@ ?Fx÷¥hoŸyY$KÃKæ/æ1°9Ûss-$ñÃ^åá:´Ñ%‹E4ùRl•äJ×`2	û—œâëhë\r€\'£x#Ó“¼$^ˆÚ÷w¿Ë´õp÷Í\rÚþ’îšÆ¼aÃ‘m-;d±‡WN\"s\0‘ŸôN0¾suûàzETPhÄª´#“C”ŒmAOý”‚Ÿ¸BŠ}ª+.8qM‰ÿ½ØOÊ éJ·Ž#<h”pâÐù¹¾Eï!Û^Q4ÒÙþrüùê½û[B¨h3sHÖÖûò@T’\rkÈFœî t³ŽHZÈPèÃ|ûBÿHD‰’þ<¿','26/05/2012','allowed',NULL),('15','sunny','14','dotnet','0.287109375','uãð7qUë»öÄºbA˜}ëi6e\r^:7¨E?ëäë]›%mänl&ÀsÈ°ÄŽYÕeÀãž8”BL¹û- (v·¼k[Ý?sŽ;/>Ï(âBEö˜\0öY¤2“šTzsZ\0\rG0E\\æ€Ò‡á','22/02/2018','allowed',NULL),('16','kumar','16','run','0.294921875','uãð7qUë»öÄºbA˜}ëi6e\r^:7¨E?ëäë]›%mänl&ÀsÈ°ÄŽYÕeÀãž8”BL¹û- (v·¼k[Ý?sŽ;/>Ï(âBEö˜\0öY¤2“šTzsZ\0\rG0E\\æ€Ò‡á','22/02/2018','allow',NULL),('16','kumar','20','rt','0.0283203125','(?·œÖEü@­õþáÏì','22/02/2018','allowed',NULL),('16','kumar','88','Dengue','0.4716796875','Hùý¾ï ’»4ñßaª¼˜Â{’ú¿\\ßdðQø2q`qRy´GÐ†õ¢‚(Ô5Ê|˜~€³ñÇÇpÃ­·Û:‹ÖÍœóq=ý±ÑKÂO]õÔAêNnœw)!a5<Â³)ef”{Î É/ˆÞ†9­8ÖäÐ4Ö€@_Í…¿MàˆÚ1Pñ5­6e¯€Ì¤”\'ùØ]’ë„VQäOî;ª\\Í','23/02/2018','allowed',NULL),('16','kumar','89','notes','0.873046875','���Ǧ/}�����7�) �.O�W]��QS������j`�5�Z�RkTԁD�e�?	f��l&�m��gW�L���h6�0��;)G���G�(���и���-�P�=��7��<lNxH֯���\nL��]��k��>����Қb�u_q�1��k��F;0\'�8�o�[6�7J�Я���^�s�a�E�����J�����n�o���K>�\\�_|�3�\nX@���/�;�ɼwl���>����P�0xšV3oDo�v,��Ԧ\"*�|��4�-@/�j^�zD?���i��OV \0�ɰ��\'�B�t/','13/09/2019','allowed',NULL),('16','kumar','99','ww','0.873046875','oa1UzuvW55A+Ml9XjZRrsecxeqwHcQYDvquQtt9yuHEEPXYBouJ2q3MigyDmye6U8QR1UOn7DpBMEFaVWd/30nSBrTVQ79t3H/MNI1zj5sPQX92y1oQTesXzBZFihkQY76tV4bfTpwUDrlDA4LAHaZeVLcFAcvOL3WU6FfhR1umXh/2KdbVMMVznhewZvEoOlwgxmDK9laDdgRnK20Ufprxs/SLz+zsM67MsQkSprgYVcY7bWxPfmubS7+6nfcrDme1r681IXwwxkOeTD7oxiJD3B21TM3UvnMngAlXrdDv6KUQbCOHsf6w4+zzDJrziPVNQYtXPI8/V1fAsU/kF6qAPxtUEUrdckLt/hnIgzi2QuH0CR+I1wTvG0DvvT7UO68GDwe/c1uLGOX11d5JvX2pK+ni5fVmdkwSuNCFMgGF1jt2+XKtf19DBuFm2QiVoYROFf8sIt24BdjZV6M5cSrw9wxkhrAWKWgQ+L83yli2COCwZNzVUQBLjqNLT5zSP45CjwPB12QH4EO+ODxEtlrHQcvRPhakfUnSW+/gev+1djLN5UkNRTVK9ycoLgHXlemjQPZC3U59RKQmunab9DzqXmhuhAfpDBcJopiyRnUa5EosrwbBt7jlsKExtGkQX48twzrzy4strwIT437qXgv3Gdi8KUwH1Pp8bOTBKYZYXsOuJzIGkUraLKN4ovMhms/JEcHLzqnB6eghh81MWDnP4LG8259SHF9IwDkiQjDY=','15/09/2019','allowed','8'),('17','raman','100','MyData','0.4716796875','n2Miwb5uKdhgffYqm1TNxrzFoMX0vi5HYGtwdaqNXPrgafFpfMdeNHtcdQfZxfHk2WIrqHFDlexZbOQG/0svM9kSHWgLNXK0uLoME7Z6a/D7a8iQ5HgicybM+QqKgJsZT587pm5INPE900sfClug0TFJF8gbwD2M0VFsZPdx5YCHGe6GBqK/34Zddhp5zqs5i0yxZjDUCI0VY+Z4rngvlbw9KH/4ppfZX+EJ14bV2ECMSqn6HVd03bwxb2Xiuq22DPfCe14IWQ4ZsM26eUSiJ74WbA3WUaMeFMhHMTV5Hco2iAaGKSw4OpoX87T2/e0R','15/09/2019','allowed','15');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
