BLACK HOLE - FABRIC 1.21.1

Bu klasor modun kaynak kodlarini icerir; hazir JAR degildir.

DERLEME
1. Java 21 kurulu olsun. Minecraft 1.21.1 icin mod Java 21 hedefiyle derlenir.
2. Bilgisayar internete bagli olsun (ilk derlemede Gradle ve Minecraft kutuphaneleri indirilir).
3. DERLE.bat dosyasina cift tikla.
4. Basarili olursa JAR dosyasi build\libs\blackhole-1.21.1-java.jar konumunda olusur.
5. Bu JAR dosyasini .minecraft\mods klasorune kopyala.

DERLEME ARACLARI
- Minecraft: 1.21.1
- Fabric Loader API: 0.20.1 (oyunda Fabric Loader gerekir)
- Java hedefi: 21
- Gradle: 8.14.3
- Fabric Loom: 1.11.1 (kararli surum; Java 21 ile calisir)

NOTLAR
- Kaynak kod projesi Fabric icindir. Ayrica bhfabric.jar adinda bir bagimlilik/mod yoktur; ZIP'teki
  bhfabric.jar klasor adi kaynak proje klasoruydu.
- Proje Fabric API kullanmayacak sekilde yazilmis.
- Modu ilk kez denemeden once dunyanin yedegini al. Karadelik bloklari yutacak sekilde ayarlanmis.
- Derleme hatasi olursa DERLE.bat penceresindeki tam hatayi gonder.
DERLEME DÜZELTMESİ (11.12.2026):
Minecraft 1.21.1 Mojang eşlemelerinde BlockEntityType.BlockEntitySupplier erişimi varsayılan olarak kapalıdır. blackhole.accesswidener dosyasına gerekli accessible class satırı eklendi. Bu satır, BlackHoleMod.java içindeki BlockEntityType.Builder.of(BlackHoleBlockEntity::new, ...) çağrısının derlenebilmesi içindir.
