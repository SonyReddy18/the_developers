import 'package:flutter/material.dart';

void main() {
  runApp(const CompanyPortfolioApp());
}

class CompanyPortfolioApp extends StatelessWidget {
  const CompanyPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Company Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: AppBarTheme(iconTheme: IconThemeData(color: Colors.white)),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'The Developers',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'THE DEVELOPERS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About Us'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AboutSection()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.build),
              title: const Text('Services'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ServicesSection()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text('Projects'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PortfolioSection(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail),
              title: const Text('Careers'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CareersSection(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          Center(
            child: Opacity(
              opacity: 0.05,
              child: Image.asset(
                'assets/logo18.png',
                width: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              children: [
                const HeroSection(),
                // const ServicesSection(),
                // const Divider(),
                // const PortfolioSection(),
              ],
            ),
          ),
        ],
      ),

      // bottomNavigationBar: BottomNavigationBar(
      //   type: BottomNavigationBarType.fixed,
      //   onTap: (index) {
      //     switch (index) {
      //       case 0:
      //         Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (context) => const HomePage()),
      //         );
      //         break;
      //       case 1:
      //         Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (context) => const HelpSection()),
      //         );

      //         break;
      //     }
      //   },
      //   items: const [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.notifications),
      //       label: 'Home',
      //     ),

      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.help_outline),
      //       label: 'Help',
      //     ),
      //   ],
      // ),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(16.0),
            width: double.infinity,
            child: Column(
              children: [
                Image.asset('assets/logo18.png'),
                SizedBox(height: 20),
                const Text(
                  "Welcome to THE DEVELOPERS! We specialize in creating high-performance web and mobile solutions tailored to your business needs.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Meet Our Leadership Team',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Text(
                  '''JOHN — Founder & CEO  
Visionary leader driving innovation and quality. Passionate about transforming ideas into digital products that make an impact.
                  ''',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Contact us at:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Phone: +91 98542 45123',
                  style: TextStyle(fontSize: 14),
                ),
                const Text(
                  'Email:thedevelopersprivatelimited@gmail.com',
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class HelpSection extends StatelessWidget {
  const HelpSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          // Watermark (positioned in the center with transparency)
          Center(
            child: Opacity(
              opacity: 0.05, // Adjust visibility
              child: Image.asset(
                'assets/logo18.png',
                width: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'For assistance, please contact our support team at thedevelopersprivatelimited@gmail.com or call us at +91 93924 46659. We are here to help you with any inquiries or issues you may have.',
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          // Watermark (positioned in the center with transparency)
          Center(
            child: Opacity(
              opacity: 0.05, // Adjust visibility
              child: Image.asset(
                'assets/logo18.png',
                width: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'IT Service Provider for Modern Businesses | THE DEVELOPERS',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'At THE DEVELOPERS, we turn your digital vision into reality with innovative, scalable, and high-performance technology solutions. As a reliable IT service provider, we blend Flutter app development, robust PHP backend systems, and data-driven digital marketing to build digital ecosystems that accelerate growth. From startups to enterprises, we tailor our strategies to meet your current goals and future scalability. Our focus is not just on development — we build meaningful user experiences that drive results and create lasting impressions.',
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Business Growth with our IT Services',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Empower your business with future-ready digital solutions. At THE DEVELOPERS, we specialize in building responsive websites, cross-platform Flutter mobile apps, and smart marketing strategies that boost your online presence. Whether you're looking to improve operational efficiency, engage more customers, or grow revenue, our tailored solutions are designed to deliver measurable results. With our support, you can confidently scale your business and stay ahead of the competition.",
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Technology Consultancy',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Unlock your digital potential with expert-led technology consultancy. Our seasoned team guides you through every stage of your transformation journey — from choosing the right architecture to building scalable solutions with modern frameworks like Flutter and PHP. Whether you're migrating legacy systems, embracing cloud-native technologies, or optimizing performance, we help maximize your return on technology investments. With DHA Code Designers, you get a tech roadmap aligned to business success.",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {
        'title': 'Database Security',
        'description':
            '''Our database security services are tailored to meet the unique needs of modern businesses leveraging web and mobile technologies. Whether you’re running a PHP-powered website, a Flutter mobile application, or a complete digital ecosystem, we provide comprehensive security solutions that protect your data integrity and business continuity.Our expert team conducts thorough security assessments, implements robust access controls, and establishes monitoring systems that detect and prevent unauthorized activities. We ensure your database infrastructure is not just secure, but also optimized for the performance demands of your applications.


Key Security Features:

Advanced Encryption: End-to-end encryption for data at rest and in transit
Access Control Management: Role-based permissions and authentication systems
SQL Injection Prevention: Comprehensive protection against database attacks
API Security: Secure data exchange for Flutter and web applications
Regular Security Audits: Continuous monitoring and vulnerability assessments
Backup & Recovery: Automated secure backups with disaster recovery planning
Compliance Support: GDPR, HIPAA, and industry-specific compliance assistance
Main Services
Database Security
– Vulnerability Assessment & Penetration Testing
– SQL Injection Prevention & Protection
– Data Encryption Implementation
– Access Control & User Management
– Database Firewall Configuration
– Security Monitoring & Intrusion DetectionTechnology Consultancy
– Database Architecture Planning
– Security Framework Selection
– Cloud Migration Security
– Performance Optimization
– Compliance Strategy DevelopmentApp Development
– Secure Flutter Mobile Applications
– Protected PHP Backend Systems
– Encrypted API Development
– Secure Authentication SystemsUI/UX Design
– Security-Focused User Interfaces
– Secure Login & Registration Forms
– Data Privacy Controls
– User Access Management DashboardsCyber Security
– Complete Security Audits
– Threat Detection Systems
– Security Training & Awareness
– Incident Response Planning''',
        'image': 'assets/db.jpg', // Replace with your asset path
      },
      {
        'title': 'Technology Consultancy',
        'description':
            'We offer expert technology consultancy to optimize systems, drive innovation, reduce costs, enhance efficiency, and align IT solutions with business needs.',
        'image': 'assets/tech_consultant.jpg', // Replace with your asset path
      },
      {
        'title': 'App Development',
        'description':
            'We provide custom app development services, building intuitive, scalable, and high-performance mobile applications tailored to your business goals.',
        'image': 'assets/app_dev.jpg', // Replace with your asset path
      },
      {
        'title': 'UI/UX Design',
        'description':
            'We deliver responsive, user-friendly, and SEO-optimized web development solutions to enhance your online presence and drive business growth.',
        'image': 'assets/ui.jpg', // Replace with your asset path
      },
      {
        'title': 'Cyber Security',
        'description':
            'We offer comprehensive digital marketing services, including SEO, social media, and content marketing to boost your brand visibility and engagement.',
        'image': 'assets/cyber.jpg', // Replace with your asset path
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Services', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          Center(
            child: Opacity(
              opacity: 0.05,
              child: Image.asset(
                'assets/logo18.png', // Watermark background
                width: 250,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              itemCount: services.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1, // Use 2 for tablets/desktops
                childAspectRatio: 2 / 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemBuilder: (context, index) {
                final service = services[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image section
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.asset(
                          service['image']!,
                          height: 150,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      // Text section
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service['title']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              service['description']!,
                              maxLines: 5,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12),
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ServiceDetailScreen(
                                      title: service['title']!,
                                      description:
                                          service['fullDescription'] ??
                                          service['description']!,
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                'Read More',
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceDetailScreen extends StatelessWidget {
  final String title;
  final String description;

  const ServiceDetailScreen({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Text(description, style: const TextStyle(fontSize: 16)),
        ),
      ),
    );
  }
}

class PortfolioSection extends StatelessWidget {
  const PortfolioSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'title': 'Vetassess', 'description': 'Migration Consultancy'},
      {'title': 'Banquetbookz', 'description': 'Event Application'},
      {'title': 'Gomed Serv', 'description': 'Medical Equipment'},
      {'title': 'Sree Lalithpeetham', 'description': 'All Service provider'},
      {'title': 'Ever Qpid', 'description': 'Dating App'},
      {'title': 'Elight Model Institute', 'description': 'Modeling Website'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Projects', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          // Watermark (positioned in the center with transparency)
          Center(
            child: Opacity(
              opacity: 0.05, // Adjust visibility
              child: Image.asset(
                'assets/logo18.jpg',
                width: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Projects',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Column(
                  children: projects.map((project) {
                    return Card(
                      child: ListTile(
                        title: Text(project['title']!),
                        subtitle: Text(project['description']!),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CareersSection extends StatelessWidget {
  const CareersSection({super.key});

  // final String _applicationUrl = 'https://yourcompany.com/careers/apply';

  // Future<void> _launchApplicationForm(BuildContext context) async {
  //   final Uri url = Uri.parse(_applicationUrl);
  //   if (await canLaunchUrl(url)) {
  //     await launchUrl(url, mode: LaunchMode.externalApplication);
  //   } else {
  //     // ignore: use_build_context_synchronously
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Could not launch the application form')),
  //     );
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> jobOpenings = [
      {
        'title': 'Flutter Developer',
        'location': 'Hyderabad',
        'description': 'Build high-performance cross-platform apps.',
      },
      {
        'title': 'UI/UX Designer',
        'location': 'Hyderab',
        'description': 'Design intuitive user interfaces and experiences.',
      },
      {
        'title': 'Backend Engineer',
        'location': 'Hyderabad',
        'description': 'Develop scalable backend systems and APIs.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Careers', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          Center(
            child: Opacity(
              opacity: 0.05,
              child: Image.asset(
                'assets/logo18.jpg',
                width: 200,
                fit: BoxFit.contain,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                const Text(
                  'Join Our Team!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'At THE DEVELOPERS, we’re always on the lookout for talented individuals to join our growing team. Explore our current job openings below:',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                ...jobOpenings.map((job) {
                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(
                        job['title']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(job['location']!),
                          const SizedBox(height: 5),
                          Text(job['description']!),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                    ),
                    onPressed: () => launchApplicationForm(context),
                    child: const Text(
                      'Apply Now',
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> launchApplicationForm(BuildContext context) async {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: const Text("Note"),
        content: const Text("There are no vacancies."),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      );
    },
  );
}
