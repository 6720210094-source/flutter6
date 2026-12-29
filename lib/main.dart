import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Activity Registration',
      home: const ActivityForm(),
    );
  }
}

class ActivityForm extends StatefulWidget {
  const ActivityForm({super.key});

  @override
  State<ActivityForm> createState() => _ActivityFormState();
}

class _ActivityFormState extends State<ActivityForm> {
  final _formKey = GlobalKey<FormState>();

  // TextEditingController
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _detailController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();

  // ตัวแปรเก็บข้อมูล
  String? _selectedType;
  String? _participation;

  List<String> _selectedSkills = [];

  bool _isUrgent = false;

  DateTime? _selectedDate;

  // คืนค่าทรัพยากร Controller
  @override
  void dispose() {
    _nameController.dispose();
    _detailController.dispose();
    _locationController.dispose();
    _emailController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  // เลือกวันที่
  Future<void> _selectDate() async {
    DateTime now = DateTime.now();

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime(now.year, now.month, now.day),
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;

        _dateController.text =
            '${pickedDate.day}/${pickedDate.month}/${pickedDate.year}';
      });
    }
  }

  // บันทึกข้อมูล
  void _saveData() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_participation == null || _selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('กรุณาเลือกรูปแบบการเข้าร่วมและวันที่จัดกิจกรรม'),
        ),
      );
      return;
    }

    debugPrint('ชื่อกิจกรรม: ${_nameController.text}');
    debugPrint('รายละเอียด: ${_detailController.text}');
    debugPrint('สถานที่: ${_locationController.text}');
    debugPrint('อีเมล: ${_emailController.text}');
    debugPrint('ประเภทกิจกรรม: $_selectedType');
    debugPrint('รูปแบบการเข้าร่วม: $_participation');
    debugPrint('ทักษะที่ได้รับ: $_selectedSkills');
    debugPrint('กิจกรรมเร่งด่วน: $_isUrgent');
    debugPrint('วันที่จัดกิจกรรม: ${_dateController.text}');

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('บันทึกข้อมูลสำเร็จ')));
  }

  // ล้างข้อมูล
  void _clearData() {
    _formKey.currentState!.reset();

    _nameController.clear();
    _detailController.clear();
    _locationController.clear();
    _emailController.clear();
    _dateController.clear();

    setState(() {
      _selectedType = null;
      _participation = null;
      _selectedSkills = [];
      _isUrgent = false;
      _selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ลงทะเบียนเข้าร่วมกิจกรรม')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ส่วนที่ 1 และ 2 ข้อมูลพื้นฐาน

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อกิจกรรม',
                  hintText: 'กรุณากรอกชื่อกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อกิจกรรม';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _detailController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'รายละเอียดกิจกรรม',
                  hintText: 'กรุณากรอกรายละเอียดกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกรายละเอียดกิจกรรม';
                  }

                  if (value.trim().length < 10) {
                    return 'รายละเอียดต้องไม่น้อยกว่า 10 ตัวอักษร';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'สถานที่จัดกิจกรรม',
                  hintText: 'กรุณากรอกสถานที่จัดกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกสถานที่จัดกิจกรรม';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'อีเมลผู้สมัคร',
                  hintText: 'example@email.com',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกอีเมล';
                  }

                  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                      .hasMatch(value.trim())) {
                    return 'กรุณากรอกอีเมลให้ถูกต้อง';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // ส่วนที่ 3 Dropdown
              const Text('ประเภทกิจกรรม'),

              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                hint: const Text('เลือกประเภทกิจกรรม'),
                items: ['กิจกรรมบังคับ', 'กิจกรรมเลือก', 'บำเพ็ญประโยชน์'].map((
                  type,
                ) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'กรุณาเลือกประเภทกิจกรรม';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // RadioListTile
              const Text('รูปแบบการเข้าร่วม'),

              RadioGroup<String>(
                groupValue: _participation,
                onChanged: (value) {
                  setState(() {
                    _participation = value!;
                  });
                },
                child: Column(
                  children: [
                    RadioListTile<String>(
                      title: const Text('Onsite'),
                      value: 'Onsite',
                    ),
                    RadioListTile<String>(
                      title: const Text('Online'),
                      value: 'Online',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // CheckboxListTile
              const Text('ทักษะที่ได้รับ'),

              CheckboxListTile(
                title: const Text('การเขียนโปรแกรม (Coding)'),
                value: _selectedSkills.contains('Coding'),
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      _selectedSkills.add('Coding');
                    } else {
                      _selectedSkills.remove('Coding');
                    }
                  });
                },
              ),

              CheckboxListTile(
                title: const Text('การทำงานเป็นทีม (Teamwork)'),
                value: _selectedSkills.contains('Teamwork'),
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      _selectedSkills.add('Teamwork');
                    } else {
                      _selectedSkills.remove('Teamwork');
                    }
                  });
                },
              ),

              CheckboxListTile(
                title: const Text('การสื่อสาร (Communication)'),
                value: _selectedSkills.contains('Communication'),
                onChanged: (value) {
                  setState(() {
                    if (value == true) {
                      _selectedSkills.add('Communication');
                    } else {
                      _selectedSkills.remove('Communication');
                    }
                  });
                },
              ),

              const SizedBox(height: 10),

              // SwitchListTile
              SwitchListTile(
                title: const Text('สถานะกิจกรรมเร่งด่วน'),
                value: _isUrgent,
                onChanged: (value) {
                  setState(() {
                    _isUrgent = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              // ส่วนที่ 4 Date Picker
              const Text('วันที่จัดกิจกรรม'),

              TextFormField(
                controller: _dateController,
                readOnly: true,
                decoration: const InputDecoration(
                  hintText: 'เลือกวันที่จัดกิจกรรม',
                  border: OutlineInputBorder(),
                ),
                onTap: _selectDate,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาเลือกวันที่จัดกิจกรรม';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              // ส่วนที่ 5 ปุ่มคำสั่ง
              Row(
                children: [
                  ElevatedButton(
                    onPressed: _saveData,
                    child: const Text('บันทึกข้อมูล'),
                  ),

                  const SizedBox(width: 10),

                  OutlinedButton(
                    onPressed: _clearData,
                    child: const Text('ล้างข้อมูล'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
