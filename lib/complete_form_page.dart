import 'package:flutter/material.dart';

class CompleteFormPage extends StatefulWidget {
  const CompleteFormPage({super.key});

  @override
  State<CompleteFormPage> createState() => _CompleteFormPageState();
}

class _CompleteFormPageState extends State<CompleteFormPage> {
  double satisfaction = 3.0;
  double progress = 50.0;
  RangeValues budget = const RangeValues(20, 80);

  // لتخزين اختيار المهارات
  final Map<String, bool> selectedSkills = {
    "Flutter": false,
    "Dart": false,
    "Firebase": false,
    "API Integration": false,
    "Testing": false,
    "State Management": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Form Example"),
        backgroundColor: Colors.teal,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.tealAccent, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====== PERSONAL INFORMATION ======
              sectionTitle("Personal Information", Icons.person, Colors.teal),
              const SizedBox(height: 10),
              _buildTextField("Full Name", icon: Icons.person),
              _buildTextField("Email Address", icon: Icons.email),
              _buildTextField("Password", isPassword: true, icon: Icons.lock),
              _buildTextField("Phone Number", icon: Icons.phone),
              _buildTextField("Age", icon: Icons.cake),

              const SizedBox(height: 25),

              // ====== DEMOGRAPHICS ======
              sectionTitle("Demographics", Icons.group, Colors.deepPurple),
              const SizedBox(height: 10),
              _buildDropdown("Select your gender", icon: Icons.male),
              _buildDropdown("Select your country", icon: Icons.flag),

              const SizedBox(height: 25),

              // ===== DATE & TIME =====
              sectionTitle("Date & Time", Icons.calendar_today, Colors.orange),
              const SizedBox(height: 10),
              _buildButton("Birth Date", icon: Icons.date_range),
              _buildButton("Preferred Time", icon: Icons.access_time),

              const SizedBox(height: 25),

              // ===== SKILLS =====
              sectionTitle("Skills & Experience", Icons.school, Colors.pink),
              const SizedBox(height: 10),
              _buildDropdown("Select your experience level", icon: Icons.work),
              const SizedBox(height: 10),
              const Text(
                "Select Your Skills:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                children:
                    selectedSkills.keys.map((skill) {
                      final isSelected = selectedSkills[skill]!;
                      return ChoiceChip(
                        label: Text(
                          skill,
                          style: const TextStyle(color: Colors.white),
                        ),
                        selected: isSelected,
                        selectedColor: Colors.blueAccent,
                        backgroundColor: Colors.grey,
                        onSelected: (selected) {
                          setState(() {
                            selectedSkills[skill] = selected;
                          });
                        },
                      );
                    }).toList(),
              ),
              const SizedBox(height: 20),
              _buildTextField(
                "Bio / Description",
                maxLines: 4,
                icon: Icons.note,
              ),

              const SizedBox(height: 25),

              // ===== RATING ======
              sectionTitle("Ratings & Preferences", Icons.star, Colors.amber),
              const SizedBox(height: 20),

              Text("Satisfaction Rating: ${satisfaction.toStringAsFixed(1)}"),
              Slider(
                value: satisfaction,
                min: 1,
                max: 5,
                activeColor: Colors.amber,
                onChanged: (v) {
                  setState(() {
                    satisfaction = v;
                  });
                },
              ),

              Text("Progress Level: ${progress.toInt()}%"),
              Slider(
                value: progress,
                min: 0,
                max: 100,
                activeColor: Colors.green,
                onChanged: (v) {
                  setState(() {
                    progress = v;
                  });
                },
              ),

              Text(
                "Budget Range: £${budget.start.toInt()} - £${budget.end.toInt()}",
              ),
              RangeSlider(
                values: budget,
                min: 0,
                max: 200,
                activeColor: Colors.purple,
                onChanged: (v) {
                  setState(() {
                    budget = v;
                  });
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ----------- WIDGETS -----------

  Widget _buildTextField(
    String hint, {
    bool isPassword = false,
    int maxLines = 1,
    IconData? icon,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        obscureText: isPassword,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: hint,
          prefixIcon: icon != null ? Icon(icon) : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          filled: true,
          fillColor: Colors.white.withOpacity(0.8),
        ),
      ),
    );
  }

  Widget _buildDropdown(String text, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              if (icon != null) Icon(icon, color: Colors.grey.shade700),
              if (icon != null) const SizedBox(width: 10),
              Expanded(child: Text(text)),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(String text, {IconData? icon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {},
        child: Container(
          height: 55,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.shade400),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) Icon(icon, color: Colors.teal),
                if (icon != null) const SizedBox(width: 8),
                Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}
