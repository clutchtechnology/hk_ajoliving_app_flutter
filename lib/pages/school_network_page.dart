import 'package:flutter/material.dart';

class SchoolNetworkPage extends StatefulWidget {
  const SchoolNetworkPage({super.key});

  @override
  State<SchoolNetworkPage> createState() => _SchoolNetworkPageState();
}

class _SchoolNetworkPageState extends State<SchoolNetworkPage> {
  String _selectedSchoolArea = '全部学校区域';
  String _selectedGender = '全部性别';
  String _selectedFundingType = '全部资助类型';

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
          '校网',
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
                    '学校区域',
                    _selectedSchoolArea,
                    () => _showSchoolAreaFilter(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterButton(
                    '性别',
                    _selectedGender,
                    () => _showGenderFilter(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFilterButton(
                    '资助类型',
                    _selectedFundingType,
                    () => _showFundingTypeFilter(),
                  ),
                ),
              ],
            ),
          ),
          
          // 学校列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return _buildSchoolCard(index);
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

  void _showSchoolAreaFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '选择学校区域',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip('全部学校区域'),
                  _buildFilterChip('幼儿园'),
                  _buildFilterChip('小学'),
                  _buildFilterChip('中学'),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showGenderFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '选择性别',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip('全部性别'),
                  _buildFilterChip('男校'),
                  _buildFilterChip('女校'),
                  _buildFilterChip('男女校'),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showFundingTypeFilter() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '选择资助类型',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildFilterChip('全部资助类型'),
                  _buildFilterChip('官立'),
                  _buildFilterChip('资助'),
                  _buildFilterChip('直资'),
                  _buildFilterChip('私立'),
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
    if (label.contains('学校区域')) {
      isSelected = _selectedSchoolArea == label;
    } else if (label.contains('性别')) {
      isSelected = _selectedGender == label;
    } else if (label.contains('资助类型')) {
      isSelected = _selectedFundingType == label;
    } else {
      if (_selectedSchoolArea == label || 
          _selectedGender == label || 
          _selectedFundingType == label) {
        isSelected = true;
      }
    }

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (selected) {
        setState(() {
          if (label == '全部学校区域' || label == '幼儿园' || label == '小学' || label == '中学') {
            _selectedSchoolArea = label;
          } else if (label == '全部性别' || label == '男校' || label == '女校' || label == '男女校') {
            _selectedGender = label;
          } else if (label == '全部资助类型' || label == '官立' || label == '资助' || label == '直资' || label == '私立') {
            _selectedFundingType = label;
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

  Widget _buildSchoolCard(int index) {
    final schools = [
      {
        'name': '拔萃女书院',
        'type': '中学',
        'gender': '女校',
        'funding': '直资',
        'address': '九龙佐敦道1号'
      },
      {
        'name': '喇沙书院',
        'type': '中学',
        'gender': '男校',
        'funding': '资助',
        'address': '九龙喇沙利道18号'
      },
      {
        'name': '皇仁书院',
        'type': '中学',
        'gender': '男校',
        'funding': '官立',
        'address': '香港铜锣湾高士威道120号'
      },
      {
        'name': '圣保罗男女中学',
        'type': '中学',
        'gender': '男女校',
        'funding': '直资',
        'address': '香港麦当劳道33号'
      },
      {
        'name': '拔萃男书院',
        'type': '中学',
        'gender': '男校',
        'funding': '直资',
        'address': '九龙旺角亚皆老街131号'
      },
      {
        'name': '嘉诺撒圣玛利书院',
        'type': '中学',
        'gender': '女校',
        'funding': '资助',
        'address': '九龙尖沙咀柯士甸道162号'
      },
      {
        'name': '圣士提反女子中学',
        'type': '中学',
        'gender': '女校',
        'funding': '资助',
        'address': '香港列堤顿道2号'
      },
      {
        'name': '协恩中学',
        'type': '中学',
        'gender': '女校',
        'funding': '资助',
        'address': '九龙农圃道1号'
      },
      {
        'name': '玛利诺修院学校',
        'type': '中学',
        'gender': '女校',
        'funding': '资助',
        'address': '九龙何文田窝打老道130号'
      },
      {
        'name': '英华书院',
        'type': '中学',
        'gender': '男校',
        'funding': '直资',
        'address': '九龙深水埗英华街1号'
      },
    ];

    final school = schools[index % schools.length];
    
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
                // 学校信息
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        school['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '类型: ${school['type']}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '性别: ${school['gender']}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '资助: ${school['funding']}',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // 学校地址
            Row(
              children: [
                Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    school['address']!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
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
}
