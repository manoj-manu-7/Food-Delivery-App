-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: online_food_delivery_app
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `addressId` int NOT NULL AUTO_INCREMENT,
  `userId` int DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `address` varchar(600) DEFAULT NULL,
  `city` varchar(455) DEFAULT NULL,
  `pincode` int DEFAULT NULL,
  PRIMARY KEY (`addressId`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,1,'Aman','8523697410','Kr Puram','Bengaluru',560049),(5,1,'Ajay','7896541330','Sindhanur','Raichur',584128),(6,1,'Mani','9856321047','Kr Puram','Bengaluru',560049),(7,1,'Loki','9658741230','Sripuram Junction','Sindhanur',584128),(8,3,'Guru','9668966999','Hanchinal Camp','Sindhanur',584128),(9,1,'Mahi','8121992214','BTM','Bengaluru',560049),(10,3,'Roopa','7946523419','Hanchinal Camp near post office','Sindhanur',584128),(11,5,'Hruday','7412365894','Tc Palya, near Cambridge collage','Banglore',560049),(12,1,'user1','1236547890','BTM','Bengaluru',560049);
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `menuId` int NOT NULL AUTO_INCREMENT,
  `restaurantId` int DEFAULT NULL,
  `itemName` varchar(255) DEFAULT NULL,
  `description` varchar(400) DEFAULT NULL,
  `price` float DEFAULT NULL,
  `ratings` float DEFAULT NULL,
  `isAvailable` int DEFAULT NULL,
  `imagePath` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`menuId`),
  KEY `restaurantId` (`restaurantId`),
  CONSTRAINT `menu_ibfk_1` FOREIGN KEY (`restaurantId`) REFERENCES `restaurant` (`resturantid`)
) ENGINE=InnoDB AUTO_INCREMENT=502 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu`
--

LOCK TABLES `menu` WRITE;
/*!40000 ALTER TABLE `menu` DISABLE KEYS */;
INSERT INTO `menu` VALUES (7,2,'Butter Chicken','Creamy tomato-based chicken curry',260,4.5,1,'images\\empirerestaurant\\1.jpg'),(8,2,'Tandoori Chicken','Roasted chicken marinated in spices',280,4.6,1,'images\\empirerestaurant\\2.jpg'),(9,2,'Chicken Shawarma','Arabic-style chicken wrap',150,4.3,1,'images\\empirerestaurant\\3.jpg'),(10,2,'Veg Fried Rice','Stir-fried rice with veggies',180,4.2,1,'images\\empirerestaurant\\4.webp'),(11,2,'Chicken Fried Rice','Fried rice with chicken chunks',210,4.3,1,'images\\empirerestaurant\\5.jpg'),(12,2,'Gulab Jamun','Warm milk-solid dessert',90,4.4,1,'images\\empirerestaurant\\6.webp'),(13,3,'All American Cheese Burger','Classic beef patty burger with cheese',330,4.7,1,'images\\truffles\\intro-import.jpg'),(14,3,'Chicken Steak','Grilled chicken with pepper sauce',360,4.6,1,'images\\truffles\\7-scaled.jpg'),(15,3,'BBQ Chicken Wings','Juicy wings glazed with BBQ sauce',280,4.4,1,'images\\truffles\\BBQ-chicken-wings-21-1200.jpg'),(16,3,'Peri Peri Fries','Crispy fries with peri-peri spice',160,4.3,1,'images\\truffles\\OIP.webp'),(17,3,'Chocolate Lava Cake','Delicious choco cake with a gooey lava filling',200,4.6,1,'images\\truffles\\molten-chocolate-lava-cakes-for-two-7641.jpg'),(18,3,'Brownie with Ice Cream','Fudgy brownie topped with vanilla ice cream',190,4.5,1,'images\\truffles\\brownie-with-vanilla-ice-cream.webp'),(19,4,'Andhra Veg Meals','Traditional Andhra thali with rice, dal, curries, chutneys, and sweets for a wholesome meal',200,4.4,1,'images\\restaurants\\meghana\\meals.jpg'),(20,4,'Natukodi Pulusu','Tender country chicken slow-cooked in a flavorful, spicy, tangy Andhra-style gravy.',280,4.5,1,'images\\restaurants\\meghana\\2.png'),(29,6,'Grilled Prawns','Fresh prawns grilled with butter',380,4.7,1,'images\\restaurants\\bbq\\prawns.avif'),(30,6,'Chicken Tikka','Spicy tandoor-cooked chicken',320,4.6,1,'images\\restaurants\\bbq\\chicken.avif'),(31,6,'Paneer Tikka','Cottage cheese grilled with spices',290,4.5,1,'images\\restaurants\\bbq\\panner.avif'),(32,6,'BBQ Buffet','Unlimited BBQ & meals',999,4.8,1,'images\\restaurants\\bbq\\bbq.avif'),(33,6,'Chocolate Fountain','Dessert buffet special',250,4.7,1,'images\\restaurants\\bbq\\chocolet.avif'),(44,9,'Benne Masala Dosa','Famous butter dosa',110,4.6,1,'images\\restaurants\\ctr\\1.avif'),(45,9,'Idli Vada','Soft idlis and crispy vada',90,4.3,1,'images\\restaurants\\ctr\\2.webp'),(46,9,'Chow Chow Bath','Sweet and khara mix',120,4.2,1,'images\\restaurants\\ctr\\3.jpg'),(47,9,'Coffee','Filter coffee',50,4.5,1,'images\\restaurants\\ctr\\4.webp'),(48,9,'Kesari Bath','Sweet semolina dish',100,4.3,1,'images\\restaurants\\ctr\\5.webp'),(49,10,'Ghee Idli','Soft idlis topped with ghee',100,4.4,1,'images\\restaurants\\rameshwaram\\1.avif'),(50,10,'Thatte Idli','Large fluffy idli',120,4.3,1,'images\\restaurants\\rameshwaram\\2.avif'),(51,10,'Neer Dosa','Light Mangalorean dosa',130,4.2,1,'images\\restaurants\\rameshwaram\\3.avif'),(52,10,'Coffee','South Indian filter coffee',50,4.5,1,'images\\restaurants\\rameshwaram\\4.avif'),(53,10,'Rava Kesari','Semolina dessert with ghee',100,4.3,1,'images\\restaurants\\rameshwaram\\5.avif'),(74,16,'Whopper','Flame-grilled beef patty with fresh vegetables',189,4.3,1,'images\\restaurants\\burgerking\\1.jpg'),(75,16,'Chicken Whopper','Crispy chicken patty with lettuce and mayo',199,4.2,1,'images\\restaurants\\burgerking\\2.jpg'),(76,16,'Veg Whopper','Crispy veg patty with fresh veggies and creamy sauce.',169,4.1,1,'images\\restaurants\\burgerking\\3.jpg'),(77,16,'French Fries','Crispy golden fries served hot and fresh.',89,4,1,'images\\restaurants\\burgerking\\OIP.webp'),(78,16,'Onion Rings','Crispy battered onion rings',99,4.2,1,'images\\restaurants\\burgerking\\5.jpg'),(79,17,'Zinger Burger','Crispy chicken fillet with spicy sauce',199,4.4,1,'images\\restaurants\\kfc\\1.avif'),(80,17,'Hot & Crispy Chicken','2 pieces of signature fried chicken',239,4.5,1,'images\\restaurants\\kfc\\2.avif'),(81,17,'Popcorn Chicken','Bite-sized crispy chicken pieces',149,4.3,1,'images\\restaurants\\kfc\\3.avif'),(82,17,'Chicken Bucket','8 pieces of fried chicken',649,4.6,1,'images\\restaurants\\kfc\\4.avif'),(83,17,'Peri Peri Fries','Spicy peri peri seasoned fries',99,4.1,1,'images\\restaurants\\kfc\\5.avif'),(84,18,'Margherita Pizza','Classic pizza with cheese and tomato',299,4.2,1,'images\\restaurants\\pizzahut\\1.jpg_compressed'),(85,18,'Pepperoni Pizza','Loaded with pepperoni and cheese',399,4.4,1,'images\\restaurants\\pizzahut\\2.avif'),(86,18,'Veggie Supreme','Mixed vegetables with cheese',349,4.1,1,'images\\restaurants\\pizzahut\\3.jpg_compressed'),(87,18,'Chicken BBQ Pizza','BBQ chicken with onions and peppers',429,4.5,1,'images\\restaurants\\pizzahut\\4.webp'),(88,18,'Garlic Bread','Buttery garlic bread sticks',129,4,1,'images\\restaurants\\pizzahut\\5.avif'),(89,19,'Farmhouse Pizza','Loaded with fresh veggies',319,4.3,1,'images\\restaurants\\dominos\\1.jpg'),(90,19,'Mexican Green Wave','Spicy Mexican style pizza',349,4.2,1,'images\\restaurants\\dominos\\2.jpg'),(91,19,'Chicken Dominator','Triple chicken topping pizza',449,4.5,1,'images\\restaurants\\dominos\\3.jpg'),(92,19,'Cheese Burst Pizza','Pizza with molten cheese filling',399,4.6,1,'images\\restaurants\\dominos\\4.avif'),(93,19,'Garlic Breadsticks','Cheesy garlic breadsticks',149,4.1,1,'images\\restaurants\\dominos\\5.jpg'),(99,20,'McAloo Tikki Burger','Crispy potato patty burger',59,4.2,1,'images\\restaurants\\mcdonalds\\1.jpg'),(100,20,'Big Mac','Double beef patty with special sauce',219,4.4,1,'images\\restaurants\\mcdonalds\\2.avif'),(101,20,'Chicken McNuggets','6 pieces chicken nuggets',179,4.3,1,'images\\restaurants\\mcdonalds\\3.avif'),(102,20,'McSpicy Chicken Burger','Spicy chicken fillet burger',189,4.5,1,'images\\restaurants\\mcdonalds\\4.avif'),(103,20,'McFlurry Oreo','Soft serve with Oreo crumbles',119,4.6,1,'images\\restaurants\\mcdonalds\\5.avif'),(104,21,'Veggie Delite Sub','Fresh vegetables in whole wheat bread',159,4,1,'images\\restaurants\\subway\\1.avif'),(105,21,'Chicken Teriyaki Sub','Grilled chicken with teriyaki sauce',219,4.3,1,'images\\restaurants\\subway\\2.avif'),(106,21,'Italian BMT','Salami, pepperoni and ham sub',239,4.2,1,'images\\restaurants\\subway\\3.avif'),(107,21,'Paneer Tikka Sub','Spicy paneer tikka filling',199,4.1,1,'images\\restaurants\\subway\\4.avif'),(108,21,'Cookie Combo','3 freshly baked cookies',99,4.4,1,'images\\restaurants\\subway\\5.avif'),(109,22,'Crunchy Taco','Crispy taco shell with seasoned beef',99,4.1,1,'images\\restaurants\\tocobell\\1.avif'),(110,22,'Chicken Quesadilla','Grilled chicken with melted cheese',189,4.3,1,'images\\restaurants\\tocobell\\2.jpg'),(111,22,'Burrito Supreme','Loaded burrito with beans and rice',219,4.2,1,'images\\restaurants\\tocobell\\3.avif'),(112,22,'Nachos Supreme','Crispy nachos with cheese sauce',169,4,1,'images\\restaurants\\tocobell\\4.avif'),(113,22,'Mexican Rice Bowl','Spicy rice with toppings',159,4.1,1,'images\\restaurants\\tocobell\\5.avif'),(114,23,'Flat White','Smooth espresso with steamed milk',189,4.2,1,'images\\restaurants\\costacoffee\\1.avif'),(115,23,'Cappuccino','Classic Italian coffee',169,4.1,1,'images\\restaurants\\costacoffee\\2.avif'),(116,23,'Mocha','Espresso with chocolate and milk',199,4.3,1,'images\\restaurants\\costacoffee\\3.avif'),(117,23,'Blueberry Muffin','Freshly baked muffin',129,4,1,'images\\restaurants\\costacoffee\\4.avif'),(118,23,'Chicken Sandwich','Grilled chicken panini',249,4.2,1,'images\\restaurants\\costacoffee\\5.avif'),(119,24,'Caffe Latte','Espresso with steamed milk',220,4.3,1,'images\\restaurants\\starbucks\\1.avif'),(120,24,'Caramel Macchiato','Vanilla and caramel espresso drink',280,4.5,1,'images\\restaurants\\starbucks\\2.avif'),(121,24,'Java Chip Frappuccino','Mocha frappuccino with java chips',320,4.6,1,'images\\restaurants\\starbucks\\3.avif'),(122,24,'Blueberry Cheesecake','Rich creamy cheesecake',250,4.4,1,'images\\restaurants\\starbucks\\4.avif'),(123,24,'Chicken Croissant','Buttery croissant with chicken filling',290,4.2,1,'images\\restaurants\\starbucks\\5.avif'),(124,1,'Chicken Biryani Full','Dum biryani with 4 pieces of chicken (with bone), 1 boiled egg & raita. Salan available as an add-on.',319,4.5,1,'images\\mani\'s\\chicken-leg-piece-biryani.webp'),(125,1,'Chicken Biryani Value','Dum biryani with 1 piece of chicken (with bone), 1 boiled egg & raita. Salan available as an add-on.',149,4.4,1,'images\\mani\'s\\ChickenBiryani_c56e51fe-7bdb-4a8a-9ba1-d73963bac59c.webp'),(126,1,'Chicken Masaledar Biryani','Dum biryani rice served with masaledar boneless chicken(10-12 pieces), 1 boiled egg & raita.',219,4.6,0,'images\\mani\'s\\thumb__1200_0_0_0_auto.jpg'),(127,1,'Chicken 65 Biryani','Flavorful dum biryani rice topped with our signature spicy chicken 65 (3 pcs), 1 boiled egg, and refreshing raita.',209,4.6,1,'images\\mani\'s\\chicken-65-biryani.webp'),(128,1,'Chicken Achari Biryani','Dum biryani rice topped with fried achari flavoured boneless chicken, 1 boiled egg, raita.',209,4.6,1,'images\\mani\'s\\R.jpeg'),(129,1,'Paneer Thukuda Fry','16 small cubes of paneer, batter-fried and flavoured with a hot & spicy masala mix.',299,4.3,1,'images\\mani\'s\\paneer-recipe.webp'),(130,1,'Andhra Paneer Biryani Full','Plain vegetarian dum biryani topped with paneer cubes sauteed in spicy andhra masala & raita.',349,4.8,1,'images\\mani\'s\\paneer-biryani.webp'),(131,1,'Veg Biryani Full','Aromatic vegetarian dum biryani with fresh vegetables, soft paneer cubes, and refreshing raita.',279,4.2,1,'images\\mani\'s\\VegBiryani-v2.webp'),(132,1,'Egg Masaledar Biryani','Dum biryani rice served with masaledar egg (2 nos), raita.',209,4.5,1,'images\\mani\'s\\75cc87fc8318df8e5967c517738ebf4b.avif'),(133,1,'Fish Kabab','8 pieces of fried marinated boneless fish.',329,4.4,1,'images\\mani\'s\\fish.png'),(134,1,'Chicken Kabab Fry','Kabab made with marinated chicken (12 pieces).',299,4.5,1,'images\\mani\'s\\generated-image.png'),(135,1,'Gulab Jamun (2 pcs)','Warm, melt-in-mouth Gulab Jamuns in sugar syrup.',63,4.5,1,'images\\mani\'s\\GulabJamun_2pcs.webp'),(148,4,'Chicken Boneless Biryani','Long grain basmati rice, boneless chicken, andra spices. Served with raita & gravy.',360,4.6,1,'images\\restaurants\\meghana\\3.avif'),(149,4,'Meghana Special Biryani','Flavorful chicken with rich egg coating and authentic Andhra spices. Moderately spicy.',370,4.7,1,'images\\restaurants\\meghana\\4.avif'),(150,4,'Mutton Keema Biryani','Minced mutton with andra spices, served with gravy & raita. ',470,4.3,1,'images\\restaurants\\meghana\\5.avif'),(151,4,'Paneer Biryani','Paneer marinated in special spice blend, slightly spicy.',365,4.6,1,'images\\restaurants\\meghana\\6.avif'),(152,4,'Spl Veg Biryani','Special vegetable biryani, aromatic basmati rice, andra spices.',330,4.6,1,'images\\restaurants\\meghana\\7.avif'),(153,4,'Chicken 65','Boneless chicken pan-fried, andra spice mix and green chilies. Spicy.',360,4.6,1,'images\\restaurants\\meghana\\8.avif'),(154,4,'Pepper Chicken','Boneless chicken with black pepper, andra spices, green chilies.',360,4.6,1,'images\\restaurants\\meghana\\9.avif'),(155,13,'Shiitake Udon Noodles','Soft udon noodles with juicy chicken, shiitake mushrooms, and a rich savory sauce.',275,4.2,1,'images\\restaurants\\fattybao\\1.avif'),(156,13,'Pad Thai Noodles - Prawns','Thai-style sticky noodles cooked in flavorful homemade pad Thai sauce with prawns.',630,5,1,'images\\restaurants\\fattybao\\5.avif'),(157,13,'Shiitake Udon Noodles - Veg','Pan tossed Japanese wheat noodles cooked with shiitake mushroom, vegetables and garlic crumble.',250,4.9,1,'images\\restaurants\\fattybao\\3.avif'),(158,13,'Singapore Chicken Rice','Sous vide chicken served with bokchoy, chicken broth, flavoured rice and condiments.',790,5,1,'images\\restaurants\\fattybao\\4.avif'),(160,13,'Bacon Asparagus Fried Rice','Delicious bacon asparagus fried rice blend.',555,4.9,1,'images\\restaurants\\fattybao\\2.avif'),(163,13,'Fatty Chilli Chicken','Chicken tossed in oyster sauce, soy, fresh chilli and bell peppers.',620,4.8,1,'images\\restaurants\\fattybao\\7.avif'),(165,14,'Cake Fudge','Two scoops of vanilla ice cream served with chocolate sponge cake and topped with chocolate sauce and peanuts.',150,4.7,1,'images\\restaurants\\cornerhouse\\1.avif'),(169,14,'Royal Butterscotch','2 scoops butterscotch ice cream, cream, butterscotch sauce, roasted almonds.',200,4.6,1,'images\\restaurants\\cornerhouse\\6.avif'),(180,26,'Grilled Barbeque Chicken Rice Bowl (Regular)','Fresh cilantro rice topped with fajita veggies, pico de gallo, and tender grilled chicken.',319,4.7,1,'images\\restaurants\\CaliforniaBurrito\\1.png'),(181,26,'Hot Habanero Burrito - Chicken','Fresh cilantro rice, juicy chicken, peri peri potatoes, pico de gallo, habanero kick, southwest sauce.',169,4.6,1,'images\\restaurants\\CaliforniaBurrito\\2.jpg'),(182,26,'Barbeque Paneer Burrito (Regular)','Soft flour tortilla stuffed with paneer, pinto beans, fajita veggies, pico de gallo, sour cream.',319,4.6,1,'images\\restaurants\\CaliforniaBurrito\\3.avif'),(183,26,'Crispy Peri Peri Chicken Burrito (Regular)','Soft flour tortilla stuffed with crispy chicken, pinto beans, fajita veggies, pico de gallo, sour cream.',319,4.6,1,'images\\restaurants\\CaliforniaBurrito\\5.jpg'),(185,26,'Chipotle Potato Taco','Crisp potatoes, pinto beans, chipotle mayo, cheese, pico de gallo, lettuce in hard shell tortillas.',89,4.7,1,'images\\restaurants\\CaliforniaBurrito\\6.avif'),(186,26,'Popcorn Chicken','Bite-sized seasoned boneless chicken, peri peri seasoning, served with chipotle mayo & cheesy queso.',169,5,1,'images\\restaurants\\CaliforniaBurrito\\7.jpg'),(187,25,'Margherita Pizza','Classic pizza with Italian mozzarella, fresh tomatoes, and basil.',399,4.8,1,'images\\restaurants\\pizza4p\'s\\1.jpg'),(188,25,'Four Cheese Pizza','A blend of house-made mozzarella, parmesan and gorgonzola cheese.',499,4.7,1,'images\\restaurants\\pizza4p\'s\\2.jpg'),(189,25,'Farmhouse Pizza','Topped with bell peppers, mushrooms, onions, sweet corn, and mozzarella.',449,4.7,1,'images\\restaurants\\pizza4p\'s\\3.jpg'),(190,25,'Pepperoni Pizza','Loaded with Italian pepperoni slices, house tomato sauce, and mozzarella.',549,4.9,1,'images\\restaurants\\pizza4p\'s\\4.jpg'),(191,25,'BBQ Chicken Pizza','Grilled chicken, BBQ sauce, onions, green peppers, and mozzarella.',499,4.8,1,'images\\restaurants\\pizza4p\'s\\5.jpg'),(192,25,'Vegetarian Pesto Pizza','Basil pesto base with mushrooms, olives, cherry tomatoes and mozzarella.',469,4.7,1,'images\\restaurants\\pizza4p\'s\\5.png'),(193,25,'Garlic Cheese Bread','Freshly baked bread topped with minced garlic and cheese.',229,4.6,1,'images\\restaurants\\pizza4p\'s\\7.jpg'),(194,27,'Classic Chicken Sandwich','Crispy Popeyes chicken fillet, mayo, pickles, soft brioche bun.',219,4.7,1,'images\\restaurants\\Popeyes\\1.png'),(195,27,'Spicy Chicken Sandwich','Crispy spicy chicken fillet, spicy mayo, pickles, brioche bun.',229,4.8,1,'images\\restaurants\\Popeyes\\2.webp'),(196,27,'Cajun Fries','Crunchy, seasoned fries with Cajun spices.',119,4.5,1,'images\\restaurants\\Popeyes\\3.jpg'),(197,27,'Buttermilk Biscuit','Classic Popeyes buttermilk biscuit, soft and flaky.',69,4.3,1,'images\\restaurants\\Popeyes\\6.webp'),(198,27,'Mashed Potatoes with Cajun Gravy','Creamy mashed potatoes topped with Cajun style gravy.',109,4.6,1,'images\\restaurants\\Popeyes\\5.jpg'),(199,27,'Popeyes Chicken Bucket (6 Pc)','A bucket of 6 signature Popeyes fried chicken pieces.',439,4.8,1,'images\\restaurants\\Popeyes\\4.jpg'),(201,28,'Vada','Golden fried crunchy urad dal vadas served with chutney.',30,4.7,1,'images\\restaurants\\vidyabavan\\5.avif'),(202,28,'Plain Dosa','Classic crisp dosa served with coconut chutney and sambar.',60,4.8,1,'images\\restaurants\\vidyabavan\\2.avif'),(203,28,'Idli Sambar','Steamed rice cakes served with piping hot sambar and coconut chutney.',50,4.7,1,'images\\restaurants\\vidyabavan\\3.avif'),(204,28,'Filter Coffee','Traditional strong South Indian filter coffee.',30,4.8,1,'images\\restaurants\\vidyabavan\\4.webp'),(205,28,'Masala Dosa','Crispy golden-brown dosa filled with a spicy potato masala, served with chutney and sambar.',70,4.9,1,'images\\restaurants\\vidyabavan\\1.avif'),(206,28,'Poori Sagu','Deep-fried fluffy wheat bread (poori) served with vegetables in mild spice gravy.',65,4.6,1,'images\\restaurants\\vidyabavan\\6.avif'),(208,29,'Classic Cappuccino','Rich espresso with steamed milk and a smooth milk foam.',180,4.8,1,'images\\restaurants\\Third\\1.jpg_compressed'),(209,29,'Pour Over Coffee','Single-origin hand-brewed coffee for a complex flavor experience.',200,4.7,1,'images\\restaurants\\Third\\2.jpg'),(210,29,'Cold Brew','Slow-steeped cold brew coffee served over ice.',220,4.7,1,'images\\restaurants\\Third\\3.jpg_compressed'),(211,29,'Hazelnut Latte','Espresso with steamed milk and hazelnut flavor.',210,4.6,1,'images\\restaurants\\Third\\4.jpg'),(212,29,'Avocado Toast','Sourdough toast topped with smashed avocado, feta, herbs, and chili flakes.',275,4.5,1,'images\\restaurants\\Third\\5.jpg'),(213,29,'Banana Walnut Loaf','Moist banana bread slice with crunchy walnuts.',130,4.5,1,'images\\restaurants\\Third\\6.jpg_compressed'),(214,30,'Hot Chocolate Fudge','Rich vanilla ice cream topped with thick hot chocolate sauce and roasted nuts.',180,4.7,1,'images\\restaurants\\Lakeview\\1.avif'),(215,30,'Classic Banana Split','Scoops of triple ice cream with bananas, cream, and syrup.',220,4.6,1,'images\\restaurants\\Lakeview\\2.avif'),(216,30,'Strawberry Sundae','Creamy strawberry ice cream with fresh strawberries and syrup.',170,4.5,1,'images\\restaurants\\Lakeview\\3.jpg'),(217,30,'Butterscotch Milkshake','Deliciously thick and smooth butterscotch milkshake blend.',150,4.5,1,'images\\restaurants\\Lakeview\\4.avif'),(218,30,'Chocolate Brownie','Warm, fudgy chocolate brownie served with ice cream.',160,4.8,1,'images\\restaurants\\Lakeview\\5.webp'),(219,30,'Mango Ice Cream','Fresh mango ice cream made with Alphonso mangoes.',140,4.7,1,'images\\restaurants\\Lakeview\\6.avif'),(220,31,'Tender Coconut Ice Cream','Made with real coconut; sweet, creamy, and refreshing.',95,4.8,1,'images\\restaurants\\Natural\\1.avif'),(221,31,'Roasted Almond Ice Cream','Rich almond ice cream with crunchy roasted almond bits.',95,4.7,1,'images\\restaurants\\Natural\\2.avif'),(222,31,'Chocobite Ice Cream','Chocolate ice cream with chocolate fudge bits.',95,4.6,1,'images\\restaurants\\Natural\\3.avif'),(223,31,'Kaju Kismis Ice Cream','Cashew and raisin ice cream with nuts and dried fruit.',95,4.7,1,'images\\restaurants\\Natural\\4.avif'),(224,31,'Coffee Walnut Ice Cream','Smooth coffee ice cream blended with walnut pieces.',95,4.7,1,'images\\restaurants\\Natural\\5.avif'),(225,31,'Belgian Chocolate Ice Cream','Premium Belgian dark chocolate ice cream, intensely rich.',95,4.8,1,'images\\restaurants\\Natural\\6.avif'),(226,32,'Barbeque Chicken Skewers','Tender chicken grilled on skewers with BBQ spices.',320,4.7,1,'images\\restaurants\\Barbeque\\1.jpg'),(227,32,'Crispy Corn','Crispy, spiced corn niblets tossed with onions and herbs.',210,4.6,1,'images\\restaurants\\Barbeque\\2.avif'),(228,32,'Paneer Tikka','Chunks of cottage cheese in tangy, spicy marinade, grilled to perfection.',290,4.8,1,'images\\restaurants\\Barbeque\\3.webp'),(229,32,'Mutton Seekh Kebab','Juicy mutton mince mixed with spices and grilled on skewers.',370,4.6,1,'images\\restaurants\\Barbeque\\new.jpg'),(230,32,'Fish Fingers','Batter-fried fish served with tartar sauce.',340,4.5,1,'images\\restaurants\\Barbeque\\5.webp'),(231,32,'Veg Dum Biryani','Basmati rice cooked with vegetables, spices, and saffron.',260,4.6,1,'images\\restaurants\\Barbeque\\6.avif'),(232,33,'Fish Tikka','Spiced and grilled boneless fish pieces served with chutney.',379,4.6,1,'images\\restaurants\\Absolute\\5.avif'),(233,33,'Paneer Tikka','Cottage cheese cubes marinated in a special masala and grilled on skewers.',330,4.7,1,'images\\restaurants\\Absolute\\2.avif'),(234,33,'Crispy Corn','Deep-fried corn niblets tossed in spices and fresh herbs.',220,4.7,1,'images\\restaurants\\Absolute\\3.avif'),(235,33,'Chicken Biryani','Basmati rice cooked with succulent chicken pieces and aromatic spices.',349,4.7,1,'images\\restaurants\\Absolute\\4.avif'),(236,33,'Wish Grill Exotic Meat Platter','Selection of exotic grilled meats (quail, rabbit, emu, chicken sausages) grilled to order.',499,4.8,1,'images\\restaurants\\Absolute\\1.avif'),(237,14,'Death By Chocolate','Creamy vanilla ice cream and soft chocolate sponge cake, chocolate, cream, cherries, and peanuts.',230,4.6,1,'images\\restaurants\\cornerhouse\\2.avif'),(238,14,'Chocolate Fudge Magnum','4 scoops of vanilla ice cream topped with chocolate sauce and roasted  peanuts.',200,4.8,1,'images\\restaurants\\cornerhouse\\3.avif'),(239,14,'Cake A Mocha','2 scoops of creamy mocha ice cream and chocolate cake topped with rich chocolate sauce and roasted peanuts.',160,4.8,1,'images\\restaurants\\cornerhouse\\4.avif'),(240,14,'Brown Bomb','Chocolate brownie with vanilla ice cream, topped with chocolate sauce. Best enjoyed warm.',185,4.8,1,'images\\restaurants\\cornerhouse\\5.avif');
/*!40000 ALTER TABLE `menu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order`
--

DROP TABLE IF EXISTS `order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order` (
  `orderId` int NOT NULL AUTO_INCREMENT,
  `userId` int DEFAULT NULL,
  `restaurantId` int DEFAULT NULL,
  `orderDate` timestamp(6) NULL DEFAULT NULL,
  `totalAmount` float DEFAULT NULL,
  `status` enum('Pending','Delivered','Cancelled') DEFAULT NULL,
  `paymentMode` enum('UPI','COD','CARD') DEFAULT NULL,
  PRIMARY KEY (`orderId`),
  KEY `userId` (`userId`),
  KEY `restaurantId` (`restaurantId`),
  CONSTRAINT `order_ibfk_1` FOREIGN KEY (`userId`) REFERENCES `user` (`user_id`),
  CONSTRAINT `order_ibfk_2` FOREIGN KEY (`restaurantId`) REFERENCES `restaurant` (`resturantid`)
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order`
--

LOCK TABLES `order` WRITE;
/*!40000 ALTER TABLE `order` DISABLE KEYS */;
INSERT INTO `order` VALUES (86,1,26,'2025-11-07 13:48:40.099000',169,'Delivered','CARD'),(87,1,14,'2025-11-07 13:49:14.251000',185,'Delivered','UPI'),(88,1,4,'2025-11-07 13:51:31.875000',360,'Delivered','COD'),(89,1,2,'2025-11-07 13:57:33.191000',280,'Delivered','COD'),(90,1,17,'2025-11-07 16:43:38.027000',149,'Delivered','UPI'),(91,1,9,'2025-11-07 16:55:51.050000',50,'Delivered','COD'),(92,1,6,'2025-11-07 17:04:05.478000',290,'Delivered','COD'),(93,1,13,'2025-11-07 18:00:49.420000',790,'Delivered','COD'),(94,1,27,'2025-11-07 18:02:14.599000',439,'Delivered','COD'),(95,1,17,'2025-11-07 18:11:19.339000',649,'Delivered','CARD'),(96,5,6,'2025-11-07 18:17:30.831000',290,'Delivered','COD'),(97,1,6,'2025-11-08 10:25:09.443000',320,'Delivered','COD'),(98,1,16,'2025-11-08 10:36:55.544000',89,'Delivered','COD'),(99,1,2,'2025-11-08 10:41:41.693000',150,'Delivered','COD'),(100,1,6,'2025-11-08 10:42:31.036000',290,'Delivered','COD'),(101,1,19,'2025-11-08 10:44:09.590000',349,'Delivered','UPI'),(102,1,2,'2025-11-09 05:41:24.286000',330,'Delivered','COD'),(103,1,1,'2025-11-09 06:38:45.975000',567,'Delivered','COD'),(104,1,6,'2025-11-09 06:49:33.237000',1998,'Delivered','COD'),(105,1,32,'2025-11-09 07:10:52.818000',260,'Delivered','COD'),(106,1,1,'2025-11-09 07:15:55.705000',209,'Delivered','COD'),(107,1,2,'2025-11-10 04:50:50.156000',430,'Delivered','UPI');
/*!40000 ALTER TABLE `order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orderitem`
--

DROP TABLE IF EXISTS `orderitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orderitem` (
  `orderitemId` int NOT NULL AUTO_INCREMENT,
  `orderId` int DEFAULT NULL,
  `itemId` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `totalPrice` float DEFAULT NULL,
  PRIMARY KEY (`orderitemId`),
  KEY `orderId` (`orderId`),
  CONSTRAINT `orderId` FOREIGN KEY (`orderId`) REFERENCES `order` (`orderId`)
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderitem`
--

LOCK TABLES `orderitem` WRITE;
/*!40000 ALTER TABLE `orderitem` DISABLE KEYS */;
INSERT INTO `orderitem` VALUES (126,86,181,1,169),(127,87,240,1,185),(128,88,148,1,360),(129,89,8,1,280),(130,90,81,1,149),(131,91,47,1,50),(132,92,31,1,290),(133,93,158,1,790),(134,94,199,1,439),(135,95,82,1,649),(136,96,31,1,290),(137,97,30,1,320),(138,98,77,1,89),(139,99,9,1,150),(140,100,31,1,290),(141,101,90,1,349),(142,102,9,1,150),(143,102,10,1,180),(144,103,125,1,149),(145,103,127,2,209),(146,104,32,2,999),(147,105,231,1,260),(148,106,127,1,209),(149,107,8,1,280),(150,107,9,1,150);
/*!40000 ALTER TABLE `orderitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurant`
--

DROP TABLE IF EXISTS `restaurant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurant` (
  `resturantid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `rating` float DEFAULT NULL,
  `cusineType` varchar(255) DEFAULT NULL,
  `isActive` int DEFAULT NULL,
  `eta` int DEFAULT NULL,
  `adminUserId` int DEFAULT NULL,
  `ImagePath` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`resturantid`),
  KEY `adminUserId` (`adminUserId`),
  CONSTRAINT `restaurant_ibfk_1` FOREIGN KEY (`adminUserId`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=82 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurant`
--

LOCK TABLES `restaurant` WRITE;
/*!40000 ALTER TABLE `restaurant` DISABLE KEYS */;
INSERT INTO `restaurant` VALUES (1,'Mani\'s Dum Biryani','Marathalli','9874563210',4.6,'Biryani & Indian',1,30,1,'images\\restaurants\\1.png'),(2,'Empire Restaurant','Church Street, MG Road, Bangalore','080-2558-7777',4.3,'Biryani & Indian',1,25,1,'images\\empire.jpg'),(3,'Truffles','Koramangala 5th Block, Bangalore','080-4146-1222',4.5,'Fried Chicken & American',1,30,2,'images\\img\\truffles (4).jpg'),(4,'Meghana Foods','Residency Road, Bangalore','080-4093-1444',4.6,'Biryani & Indian',1,20,3,'images\\Meghana Foods _ 360°.png'),(6,'BBQ Nation','Whitefield, Bangalore','080-4965-8989',4.4,'BBQ/Grill',1,40,6,'images\\img\\Barbeque nation.avif'),(9,'CTR (Sri Sagar)','Malleshwaram, Bangalore','080-2331-5978',4.7,'South Indian',1,15,9,'images\\restaurants\\5.png'),(10,'Rameshwaram Café','Jayanagar, Bangalore','080-4680-5566',4.5,'South Indian',1,20,10,'images\\restaurants\\6.png'),(13,'The Fatty Bao','Indiranagar, Bangalore','080-4965-1717',4.6,'Asian Fusion',1,35,13,'images\\restaurants\\9.png'),(14,'Corner House Ice Cream','Jayanagar, Bangalore','080-4123-0909',4.8,'Desserts',1,10,14,'images\\img\\corner house.avif'),(16,'Burger King','Church Street, Bangalore','080-1234-5678',4.2,'Burgers',1,20,16,'images\\img\\burgerking.avif'),(17,'KFC','MG Road, Bangalore','080-2345-6789',4.1,'Fried Chicken',1,25,17,'images\\kfc.jpg'),(18,'Pizza Hut','Brigade Road, Bangalore','080-3456-7890',4,'Pizza',1,30,18,'images\\img\\Pizza Hut.avif'),(19,'Domino’s Pizza','Indiranagar, Bangalore','080-4567-8901',4.3,'Pizza',1,25,19,'images\\restaurants\\11.png'),(20,'McDonald’s','Commercial Street, Bangalore','080-5678-9012',4.2,'Burgers',1,20,20,'images\\restaurants\\12.png'),(21,'Subway','Jayanagar, Bangalore','080-6789-0123',4,'Burgers',1,15,21,'images\\restaurants\\subway\\13.png'),(22,'Taco Bell','Koramangala, Bangalore','080-7890-1234',4.1,'Asian Fusion',1,30,22,'images\\restaurants\\14.png'),(23,'Costa Coffee','Indiranagar, Bangalore','080-8901-2345',4.1,'Cafés & Beverages',1,15,23,'images\\restaurants\\15.png'),(24,'Starbucks','MG Road, Bangalore','080-9012-3456',4.4,'Cafés & Beverages',1,15,5,'images\\restaurants\\16.png'),(25,'Pizza 4P\'s','Indiranagar, Bangalore','08012345678',4.7,'Pizza & Italian',1,35,1,'images\\restaurants\\pizza4p\'s\\logo.webp'),(26,'California Burrito','Koramangala, Bangalore','08023456789',4.5,'Mexican & Asian Fusion',1,30,1,'images\\restaurants\\CaliforniaBurrito\\logo califorina.png'),(27,'Popeyes','MG Road, Bangalore','08034567890',4.4,'Fried Chicken & American',1,32,1,'images\\restaurants\\Popeyes\\Popeyes-Logo.wine.png'),(28,'Vidyarthi Bhavan','Basavanagudi, Bangalore','08045678901',4.8,'South Indian',1,25,1,'images\\restaurants\\vidyabavan\\logo vidd.png'),(29,'Third Wave Coffee Roasters','Multiple Locations, Bangalore','08056789012',4.7,'Cafés & Beverages',1,28,1,'images\\restaurants\\Third\\logo thirdwave.png'),(30,'Lakeview Milk Bar','MG Road, Bangalore','08067890123',4.6,'Desserts & Ice Cream',1,27,1,'images\\restaurants\\Lakeview\\logo lakeview.png'),(31,'Natural Ice Cream','Jayanagar, Bangalore','08078901234',4.7,'Desserts & Ice Cream',1,24,1,'images\\restaurants\\Natural\\logo.png'),(32,'Barbeque Nation Express','Whitefield, Bangalore','08089012345',4.5,'BBQ & Grills',1,38,1,'images\\restaurants\\Barbeque\\logo.avif'),(33,'Absolute Barbecues (AB\'s)','Banaswadi, Bangalore','08090123456',4.8,'BBQ & Grills',1,40,1,'images\\restaurants\\Absolute\\logo.webp');
/*!40000 ALTER TABLE `restaurant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) DEFAULT NULL,
  `username` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  `email` varchar(45) DEFAULT NULL,
  `phone` varchar(45) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `role` enum('customer','restaurant_admin','delivery_agent','super_admin') DEFAULT NULL,
  `createdDate` varchar(255) DEFAULT NULL,
  `lastLoginDate` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Manoj','Manu123','Poij1234','manoj@gmail.com','7894561230','BTM','customer','2025-09-17 18:07:32.279','2025-09-17 18:07:32.279'),(2,'Mahesh','Mahi123','Mahi@2005','mahesh@gmail.com','9874561230','KrPuram','restaurant_admin','2025-09-17 18:27:10.324','2025-09-17 18:27:10.324'),(3,'Guru','guru123','Guru@2003','guru@gmail.com','8529637410','Sindhanur','super_admin','2025-09-17 18:28:51.485','2025-09-17 18:28:51.485'),(5,'Hruday','Hruday123','Hrudaayaa@123','hruday@gmail.com','7896541230','Tc Palya','customer','2025-09-18 11:32:56.496','2025-09-18 11:32:56.496'),(6,'Admin One','admin1','admin123','admin1@example.com','9999000001','MG Road, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(7,'Admin Two','admin2','admin123','admin2@example.com','9999000002','Koramangala, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(8,'Admin Three','admin3','admin123','admin3@example.com','9999000003','Residency Road, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(9,'Admin Four','admin4','admin123','admin4@example.com','9999000004','Indiranagar, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(10,'Admin Five','admin5','admin123','admin5@example.com','9999000005','Basavanagudi, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(11,'Admin Six','admin6','admin123','admin6@example.com','9999000006','Whitefield, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(12,'Admin Seven','admin7','admin123','admin7@example.com','9999000007','Lavelle Road, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(13,'Admin Eight','admin8','admin123','admin8@example.com','9999000008','St. Mark’s Road, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(14,'Admin Nine','admin9','admin123','admin9@example.com','9999000009','Malleshwaram, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(15,'Admin Ten','admin10','admin123','admin10@example.com','9999000010','Jayanagar, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(16,'Admin Eleven','admin11','admin123','admin11@example.com','9999000011','Indiranagar, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(17,'Admin Twelve','admin12','admin123','admin12@example.com','9999000012','BTM Layout, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(18,'Admin Thirteen','admin13','admin123','admin13@example.com','9999000013','Indiranagar, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(19,'Admin Fourteen','admin14','admin123','admin14@example.com','9999000014','Jayanagar, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(20,'Admin Fifteen','admin15','admin123','admin15@example.com','9999000015','Koramangala, Bangalore','restaurant_admin','2025-10-14 12:55:23','2025-10-14 12:55:23'),(21,'Karthik','Karthik123','Karthik@123','karthik@gmail.com','8529637410','Jaya Nagar','customer','2025-10-14 16:40:17.809','2025-10-14 16:40:17.809'),(22,'jgf','f','wf','f@gmail.com','dfff','dffd','restaurant_admin','2025-10-14 16:49:17.613','2025-10-14 16:49:17.613'),(23,'Admin','Admin123','Admin123','admin@gmail.com','8974563210','Raichur','customer','2025-10-31 18:55:59.077','2025-10-31 18:55:59.077'),(25,'Admins','Admins123','Admin123','admins@gmail.com','7854123690','Sindhanur','customer','2025-11-09 11:14:23.909','2025-11-09 11:14:23.909');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-27 11:47:42
