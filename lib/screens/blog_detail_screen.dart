import 'package:flutter/material.dart';
import 'blog_screen.dart'; // BlogPost modelini kullanmak için import edin

class BlogDetailScreen extends StatelessWidget {
  final BlogPost post;

  const BlogDetailScreen({required this.post, super.key});

  final String _longContent = """
  Son yılların en çok tartışılan konularından biri olan elektrikli araçlar, sadece bir trend mi yoksa gerçekten ulaşımın geleceği mi? 
  Bu yazımızda, batarya teknolojilerindeki son gelişmeleri, şarj altyapısının yaygınlaşmasını ve menzil endişesinin ne kadar geçerli olduğunu derinlemesine inceliyoruz.

  [Görsel Detayı: Elektrikli bir aracın hızlı şarj istasyonunda olduğu bir görsel buraya gelebilir.]

  Batarya Teknolojileri ve Menzil:
  Günümüzde ortalama bir elektrikli araç, tek şarjla 400-500 km menzil sunabiliyor. Bu menziller, şehir içi kullanım için fazlasıyla yeterli iken, uzun yolculuklarda planlama gerektirebiliyor. Yeni nesil katı hal (solid-state) bataryalar ise menzil ve şarj süresi konularında devrim yaratmaya hazırlanıyor.

  Şarj Altyapısı:
  Türkiye'de ve dünyada şarj istasyonu sayısı hızla artıyor. AVM'ler, otoparklar ve ana arterler artık elektrikli araç kullanıcılarına hizmet veriyor. Uygulamalar aracılığıyla en yakın istasyonu bulmak artık saniyeler sürüyor.

  Sonuç:
  Maliyet, vergi avantajları ve çevresel etki göz önüne alındığında, elektrikli araçlar sadece geleceğin değil, aynı zamanda bugünün de bir parçası. Ancak geçiş yapmadan önce kendi kullanım alışkanlıklarınızı iyi değerlendirmeniz gerekiyor.
  """;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(post.title),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. Görseli Gösterme
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.asset(
                post.imageUrl,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 200,
                  color: Colors.grey.shade300,
                  child: const Center(child: Icon(Icons.image_not_supported, size: 40, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 2. Başlık ve Tarih
            Text(
              post.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            Text(
              "Yayın Tarihi: ${post.date}",
              style: TextStyle(fontSize: 14, color: Colors.blue.shade700),
            ),
            const Divider(height: 32),

            // 3. Blog İçeriği (Tam Metin)
            Text(
              _longContent,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}