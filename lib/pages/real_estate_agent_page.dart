import 'package:flutter/material.dart';

class RealEstateAgentPage extends StatefulWidget {
  const RealEstateAgentPage({super.key});

  @override
  State<RealEstateAgentPage> createState() => _RealEstateAgentPageState();
}

class _RealEstateAgentPageState extends State<RealEstateAgentPage> {
  String _selectedArea = '全部区域';
  String _selectedCategory = '全部类别';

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
          '地产代理',
          style: TextStyle(
            color: Color(0xFF062E6B),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 筛选器
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _buildFilterButton(
                    '区域',
                    _selectedArea,
                    () => _showAreaFilter(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterButton(
                    '类别',
                    _selectedCategory,
                    () => _showCategoryFilter(),
                  ),
                ),
              ],
            ),
          ),
          
          // 地产代理列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 12,
              itemBuilder: (context, index) {
                return _buildAgentCard(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton(String label, String value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey[300]!),
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                value == '全部$label' ? label : value,
                style: const TextStyle(fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_drop_down, size: 20, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  void _showAreaFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '选择区域',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip('全部区域'),
                  _buildFilterChip('香港岛'),
                  _buildFilterChip('九龙'),
                  _buildFilterChip('新界'),
                  _buildFilterChip('离岛'),
                  _buildFilterChip('中西区'),
                  _buildFilterChip('湾仔'),
                  _buildFilterChip('东区'),
                  _buildFilterChip('南区'),
                  _buildFilterChip('油尖旺'),
                  _buildFilterChip('深水埗'),
                  _buildFilterChip('九龙城'),
                  _buildFilterChip('黄大仙'),
                  _buildFilterChip('观塘'),
                  _buildFilterChip('荃湾'),
                  _buildFilterChip('屯门'),
                  _buildFilterChip('元朗'),
                  _buildFilterChip('沙田'),
                  _buildFilterChip('大埔'),
                  _buildFilterChip('西贡'),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showCategoryFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '选择类别',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip('全部类别'),
                  _buildFilterChip('大型代理'),
                  _buildFilterChip('中小型代理'),
                  _buildFilterChip('专业代理'),
                  _buildFilterChip('买卖专家'),
                  _buildFilterChip('租赁专家'),
                  _buildFilterChip('豪宅专家'),
                  _buildFilterChip('工商铺专家'),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = false;
    if (label.contains('区域')) {
      isSelected = _selectedArea == label;
    } else if (label.contains('类别')) {
      isSelected = _selectedCategory == label;
    } else {
      if (_selectedArea == label || _selectedCategory == label) {
        isSelected = true;
      }
    }

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (label == '全部区域' || label == '香港岛' || label == '九龙' || 
              label == '新界' || label == '离岛' || label == '中西区' || 
              label == '湾仔' || label == '东区' || label == '南区' || 
              label == '油尖旺' || label == '深水埗' || label == '九龙城' || 
              label == '黄大仙' || label == '观塘' || label == '荃湾' || 
              label == '屯门' || label == '元朗' || label == '沙田' || 
              label == '大埔' || label == '西贡') {
            _selectedArea = label;
          } else if (label == '全部类别' || label == '大型代理' || 
                     label == '中小型代理' || label == '专业代理' || 
                     label == '买卖专家' || label == '租赁专家' || 
                     label == '豪宅专家' || label == '工商铺专家') {
            _selectedCategory = label;
          }
        });
        Navigator.pop(context);
      },
      selectedColor: const Color(0xFF062E6B),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
      ),
    );
  }

  Widget _buildAgentCard(int index) {
    final agentNames = [
      '中原地产',
      '美联物业',
      '利嘉阁',
      '世纪21',
      '香港置业',
      '太平洋房屋',
      '领汇地产',
      '富联地产',
      '嘉诺地产',
      '恒基地产',
      '新鸿基地产',
      '长江实业',
    ];

    final areas = [
      '中西区',
      '九龙城',
      '沙田',
      '油尖旺',
      '湾仔',
      '东区',
      '观塘',
      '荃湾',
      '元朗',
      '屯门',
      '大埔',
      '西贡',
    ];

    final categories = [
      '大型代理',
      '大型代理',
      '专业代理',
      '中小型代理',
      '大型代理',
      '专业代理',
      '买卖专家',
      '租赁专家',
      '豪宅专家',
      '大型代理',
      '大型代理',
      '大型代理',
    ];

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      color: const Color(0xFFFFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 代理信息
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        agentNames[index],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF062E6B).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          categories[index],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF062E6B),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 14, color: Colors.grey[600]),
                          const SizedBox(width: 4),
                          Text(
                            areas[index],
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            '${(4.0 + (index % 10) / 10).toStringAsFixed(1)} 分',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // 联系方式
            Row(
              children: [
                Icon(Icons.phone, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(
                  '电话: ${_generatePhoneNumber(index)}',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            
            // 操作按钮
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.phone, size: 16),
                    label: const Text('致电', style: TextStyle(fontSize: 13)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF062E6B),
                      side: const BorderSide(color: Color(0xFF062E6B)),
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.chat, size: 16),
                    label: const Text('咨询', style: TextStyle(fontSize: 13)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF062E6B),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _generatePhoneNumber(int index) {
    final base = 23456789 + index * 111111;
    return base.toString().substring(0, 8);
  }
}
