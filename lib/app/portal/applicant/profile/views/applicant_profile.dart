import 'package:flutter/material.dart';

class ProfileApplicantProfile extends StatelessWidget {
  const ProfileApplicantProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),

        // Profile Picture
        Center(
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blue.shade200,
            backgroundImage: const NetworkImage(
              "https://i.pravatar.cc/300", // sample image
            ),
          ),
        ),

        const SizedBox(height: 10),

        // Name
        const Text(
          "Marlou D.",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Text(
          "marlou@example.com",
          style: TextStyle(color: Colors.grey),
        ),

        const SizedBox(height: 20),

        // Info Cards
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              _buildInfoCard(Icons.phone, "Personal Information", "+63 912 345 6789"),
              _buildInfoCard(
                  Icons.location_on, "Address Information", "Cebu, Philippines"),
              _buildInfoCard(Icons.work, "Government Information", "Software Engineer"),
              _buildInfoCard(Icons.work, "Working Experience", "Software Engineer"),
              _buildInfoCard(Icons.work, "Emergency Contact Information", "Software Engineer"),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Action Buttons
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Edit profile
                },
                icon: const Icon(Icons.edit),
                label: const Text("Edit Profile"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {
                  // TODO: Log out
                },
                icon: const Icon(Icons.logout),
                label: const Text("Logout"),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.blue, width: 2),
                  foregroundColor: Colors.blue,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }

  // Reusable card builder
  Widget _buildInfoCard(IconData icon, String title, String subtitle) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // TODO: Handle tap
        },
      ),
    );
  }
}
