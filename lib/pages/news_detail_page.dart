import 'package:flutter/material.dart';

class NewsDetailPage extends StatelessWidget {
  const NewsDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF062E6B)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          '新闻',
          style: TextStyle(
            color: Color(0xFF062E6B),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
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
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 0,
                  blurRadius: 8,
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
    );
  }
}
