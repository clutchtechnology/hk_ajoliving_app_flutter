import 'package:flutter/material.dart';
import 'pages/buy_property_page.dart';
import 'pages/rent_property_page.dart';
import 'pages/new_property_page.dart';
import 'pages/serviced_apartment_page.dart';
import 'pages/furniture_page.dart';
import 'pages/favorite_detail_page.dart';
import 'pages/profile_detail_page.dart';
import 'pages/news_detail_page.dart';
import 'pages/estate_transaction_page.dart';
import 'pages/school_network_page.dart';
import 'pages/property_valuation_page.dart';
import 'pages/real_estate_agent_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AjoLiving',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF062E6B),
          background: const Color(0xFFFFFFFF),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFFFF),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const FavoritePage(),
    const NewsPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF062E6B),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '首页',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: '收藏',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: '新闻',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '我的',
          ),
        ],
      ),
    );
  }
}

// 首页
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 搜索框
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: '搜索楼盘、地区',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                ),
              ),
              
              // 2*4 宫格选择器（横向滑动）
              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  children: [
                    _buildGridSection([
                      _buildGridItem(Icons.apartment, '买楼', const Color(0xFF062E6B), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const BuyPropertyPage()),
                        );
                      }),
                      _buildGridItem(Icons.home, '租屋', const Color(0xFFE74C3C), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RentPropertyPage()),
                        );
                      }),
                      _buildGridItem(Icons.business, '新盘', const Color(0xFF27AE60), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const NewPropertyPage()),
                        );
                      }),
                      _buildGridItem(Icons.hotel, '服务式住宅', const Color(0xFFF39C12), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ServicedApartmentPage()),
                        );
                      }),
                      _buildGridItem(Icons.analytics, '屋苑成交', const Color(0xFF9B59B6), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const EstateTransactionPage()),
                        );
                      }),
                      _buildGridItem(Icons.assessment, '物业估价', const Color(0xFF3498DB), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const PropertyValuationPage()),
                        );
                      }),
                      _buildGridItem(Icons.chair, '家具', const Color(0xFFE67E22), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const FurniturePage()),
                        );
                      }),
                      _buildGridItem(Icons.account_balance, '置业按揭', const Color(0xFF1ABC9C), null),
                    ]),
                    _buildGridSection([
                      _buildGridItem(Icons.add_home, '发布房源', const Color(0xFF16A085), null),
                      _buildGridItem(Icons.school, '校网', const Color(0xFF34495E), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SchoolNetworkPage()),
                        );
                      }),
                      _buildGridItem(Icons.real_estate_agent, '地产代理', const Color(0xFFE74C3C), () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RealEstateAgentPage()),
                        );
                      }),
                      _buildGridItem(Icons.show_chart, '易发楼价指数', const Color(0xFF27AE60), null),
                    ]),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // 精选房源标题
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  '精选房源',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              const SizedBox(height: 12),
              
              // 精选房源卡片（横向滑动）
              SizedBox(
                height: 320,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    final images = ['Frame 11.png', 'Frame 12.png', 'Frame 13.png'];
                    final imagePath = 'assets/images/${images[index]}';
                    
                    return Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            spreadRadius: 0,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 24),
              
              // 一手新盘标题
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  '一手新盘',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              
              const SizedBox(height: 12),
              
              // 一手新盘卡片（横向滑动）
              SizedBox(
                height: 320,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  itemCount: 3,
                  itemBuilder: (context, index) {
                    final images = ['Frame 11.png', 'Frame 12.png', 'Frame 13.png'];
                    final imagePath = 'assets/images/${images[index]}';
                    
                    return Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            spreadRadius: 0,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Image.asset(
                        imagePath,
                        fit: BoxFit.contain,
                      ),
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
  
  // 构建宫格区域
  Widget _buildGridSection(List<Widget> items) {
    return Container(
      width: 320,
      margin: const EdgeInsets.only(right: 8),
      child: GridView.count(
        crossAxisCount: 4,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        children: items,
      ),
    );
  }
  
  // 构建宫格项
  Widget _buildGridItem(IconData icon, String label, Color color, VoidCallback? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: color),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// 收藏页
class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  String _selectedType = '买楼';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: Column(
          children: [
            // 顶部选择器
            Container(
              margin: const EdgeInsets.all(16),
              height: 40,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedType = '买楼';
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _selectedType == '买楼'
                              ? const Color(0xFF062E6B)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            '买楼',
                            style: TextStyle(
                              color: _selectedType == '买楼'
                                  ? Colors.white
                                  : Colors.black87,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedType = '租屋';
                        });
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _selectedType == '租屋'
                              ? const Color(0xFF062E6B)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            '租屋',
                            style: TextStyle(
                              color: _selectedType == '租屋'
                                  ? Colors.white
                                  : Colors.black87,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // 卡片列表
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: 10,
                itemBuilder: (context, index) {
                  // 循环使用三张图片
                  final imageIndex = (index % 3) + 6;
                  final imagePath = 'assets/images/Frame $imageIndex.png';
                  
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          spreadRadius: 0,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 我的页面
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 用户信息
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '用户名',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'user@example.com',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 8),
              
              // 菜单项列表
              _buildMenuSection([
                _buildMenuItem(
                  context,
                  Icons.person_outline,
                  '个人资料',
                  () {
                    // 跳转到个人资料页面
                  },
                ),
                _buildMenuItem(
                  context,
                  Icons.lock_outline,
                  '修改密码',
                  () {
                    // 跳转到修改密码页面
                  },
                ),
              ]),
              
              const SizedBox(height: 8),
              
              _buildMenuSection([
                _buildMenuItem(
                  context,
                  Icons.settings_outlined,
                  '设置',
                  () {
                    // 跳转到设置页面
                  },
                ),
                _buildMenuItem(
                  context,
                  Icons.notifications_outlined,
                  '通知',
                  () {
                    // 跳转到通知页面
                  },
                ),
                _buildMenuItem(
                  context,
                  Icons.language_outlined,
                  '语言',
                  () {
                    // 跳转到语言选择页面
                  },
                ),
              ]),
              
              const SizedBox(height: 8),
              
              _buildMenuSection([
                _buildMenuItem(
                  context,
                  Icons.help_outline,
                  '帮助与反馈',
                  () {
                    // 跳转到帮助页面
                  },
                ),
                _buildMenuItem(
                  context,
                  Icons.info_outline,
                  '关于我们',
                  () {
                    // 跳转到关于页面
                  },
                ),
              ]),
              
              const SizedBox(height: 24),
              
              // 退出登录按钮
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // 退出登录逻辑
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('退出登录'),
                        content: const Text('确定要退出登录吗？'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('取消'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                              // 执行退出登录
                            },
                            child: const Text('确定'),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '退出登录',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
  
  // 构建菜单分组
  static Widget _buildMenuSection(List<Widget> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: items,
      ),
    );
  }
  
  // 构建菜单项
  static Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.grey.withOpacity(0.1),
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 24,
              color: const Color(0xFF062E6B),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Colors.grey,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// 新闻页
class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 10,
          itemBuilder: (context, index) {
            final news = [
              {
                'title': '香港楼市成交量回升 二手住宅注册量增加15%',
                'date': '2023-12-20',
                'summary': '根据土地注册处数据，上周二手住宅注册量达到456宗，较前一周增加15%，显示楼市交投气氛有所改善。',
              },
              {
                'title': '新界东北新盘推售 首批单位超额认购3倍',
                'date': '2023-12-19',
                'summary': '位于新界东北的新盘项目首批推出128个单位，吸引超过400组买家登记，超额认购约3倍，反应热烈。',
              },
              {
                'title': '政府推出新一轮房屋政策 放宽首次置业按揭成数',
                'date': '2023-12-18',
                'summary': '政府宣布放宽首次置业人士的按揭成数上限至9成，适用于价值1500万元以下的住宅物业。',
              },
              {
                'title': '中原城市领先指数微升0.5% 连续三周上升',
                'date': '2023-12-17',
                'summary': '最新一期中原城市领先指数报132.8点，按周微升0.5%，已连续三周上升，显示楼市气氛持续改善。',
              },
              {
                'title': '港岛豪宅成交活跃 半山区录得多宗大额交易',
                'date': '2023-12-16',
                'summary': '港岛半山区上周录得多宗豪宅成交，总值超过10亿元，买家主要为本地及内地投资者。',
              },
              {
                'title': '九龙东商厦价格回稳 写字楼租金按季上升2%',
                'date': '2023-12-15',
                'summary': '九龙东商厦市场呈现回稳迹象，甲级写字楼平均租金按季上升2%，空置率则下降至8%。',
              },
              {
                'title': '新界西住宅供应增加 区内楼价保持平稳',
                'date': '2023-12-14',
                'summary': '随着多个新盘陆续落成，新界西区住宅供应增加，但楼价整体保持平稳，未见大幅波动。',
              },
              {
                'title': '香港地产代理协会：明年楼市料温和上升',
                'date': '2023-12-13',
                'summary': '香港地产代理协会预测，明年楼市将呈现温和上升态势，全年升幅预计在5%至8%之间。',
              },
              {
                'title': '绿色建筑成趋势 环保楼盘受买家青睐',
                'date': '2023-12-12',
                'summary': '越来越多发展商推出绿色建筑项目，配备节能设备及环保设施的楼盘获得市场认可。',
              },
              {
                'title': '租务市场活跃 核心商业区住宅租金企稳',
                'date': '2023-12-11',
                'summary': '租务市场气氛转趋活跃，中环、湾仔等核心商业区的住宅租金已见企稳，部分优质单位更录得轻微升幅。',
              },
            ];
            
            final newsItem = news[index % news.length];
            
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    spreadRadius: 0,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    newsItem['title']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF062E6B),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    newsItem['summary']!,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                      const SizedBox(width: 4),
                      Text(
                        newsItem['date']!,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
