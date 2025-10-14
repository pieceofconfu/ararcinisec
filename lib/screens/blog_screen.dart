import 'package:flutter/material.dart';
import 'blog_detail_screen.dart'; // Detay sayfasını import ediyoruz

// Blog yazıları için basit bir model
class BlogPost {
  final String title;
  final String date;
  final String imageUrl;
  final String summary;

  BlogPost({
    required this.title,
    required this.date,
    required this.imageUrl,
    required this.summary,
  });
}

// Blog verileri
final List<BlogPost> blogPosts = [
  BlogPost(
    title: "Elektrikli Araçlar: Gerçekten Gelecek mi?",
    date: "10 Ekim 2025",
    imageUrl: "assets/car1.jpg",
    summary: "Şarj istasyonları, batarya ömrü ve menzil kaygısı: Elektrikli araçlara geçiş yapmadan bilmeniz gereken her şey bu yazıda.",
  ),
  BlogPost(
    title: "2025'in En Popüler Sedan Modelleri",
    date: "03 Ekim 2025",
    imageUrl: "assets/car2.jpg",
    summary: "Aileler için konfor, iş seyahatleri için yakıt verimliliği. Bu yıl piyasayı sallayan 5 sedanı inceledik.",
  ),
  BlogPost(
    title: "Motosiklet Bakımında 5 Önemli İpucu",
    date: "26 Eylül 2025",
    imageUrl: "assets/car3.jpg",
    summary: "Kışa girmeden önce motosikletinizin performansını ve güvenliğini koruyacak pratik bakım rehberi.",
  ),
];


class BlogScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // Estetik bir üst başlık için SliverAppBar kullanıyoruz
          SliverAppBar(
            title: Text("Aracını Seç Blog"),
            floating: true,
            pinned: true,
            expandedHeight: 120.0,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Tavsiye ve Güncel Haberler',
                style: TextStyle(fontSize: 14.0, color: Colors.black87),
              ),
              background: Container(color: Colors.white),
            ),
          ),

          // Blog yazılarını listeleyen SliverList
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                final post = blogPosts[index];
                return _buildBlogPostCard(context, post);
              },
              childCount: blogPosts.length,
            ),
          ),
        ],
      ),
    );
  }

  // Her blog yazısı için ayrı bir kart widget'ı
  Widget _buildBlogPostCard(BuildContext context, BlogPost post) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          // Detay sayfasına navigasyon yapıyoruz
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BlogDetailScreen(post: post),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // Sol Tarafta Görsel
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset(
                  post.imageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 100,
                    height: 100,
                    color: Colors.grey.shade300,
                    child: Icon(Icons.image_not_supported, color: Colors.grey),
                  ),
                ),
              ),
              SizedBox(width: 12.0),

              // Sağ Tarafta Başlık ve Özet
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      post.title,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Text(
                      post.summary,
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 8),
                    Text(
                      post.date,
                      style: TextStyle(fontSize: 12, color: Colors.blue.shade700),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}