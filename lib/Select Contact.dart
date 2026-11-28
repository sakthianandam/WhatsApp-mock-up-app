import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/constants/data.dart';


class selectContact extends StatefulWidget {
  const selectContact({super.key});

  @override
  State<selectContact> createState() => _selectContactState();
}

class _selectContactState extends State<selectContact> {

  final TextEditingController searchController =
  TextEditingController();

  bool isSearching = false;
  List<Map<String, dynamic>> get filteredContacts {
    final query = searchController.text.toLowerCase();

    if (query.isEmpty) return contacts;

    return contacts.where((contact) {
      return contact['name'].toString().toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget actionTile({
  required IconData icon,
    required String title,
    required VoidCallback onTap,

  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor:WhatsAppColors.primaryGreen,
              child: Icon(
                icon,
                color: Colors.black,
                size: 21,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style:TextStyle(color: colors.icon_color,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (title=="New contact")
              const Icon(
                Icons.qr_code,
                size: 17,
                color: Color(0xFF008F72),
              ),
          ],
        ),
      ),
    );
  }


  Widget contactTile(Map<String, dynamic> contact) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        child: Row(
          children: [

            // Profile Picture with Fallback Icon
            CircleAvatar(
              radius: 19,
              backgroundColor: contact['color'],
              child: ClipOval(
                child: (contact['profile'] != null &&
                    contact['profile'].toString().isNotEmpty)
                    ? Image.network(
                  contact['profile'],
                  width: 38,
                  height: 38,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      contact['icon'] ?? Icons.person,
                      color: Colors.white,
                      size: 24,
                    );
                  },
                )
                    : Icon(
                  contact['icon'] ?? Icons.person,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),

            const SizedBox(width: 13),

            // Contact Name and Status
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    (contact['name']?.toString().trim().isNotEmpty ?? false)
                        ? contact['name']
                        : contact['number'],
                    style: TextStyle(
                      color: colors.icon_color,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    contact['status'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: colors.text_color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 9, 16, 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: colors.bg_color,
      appBar: AppBar(
        backgroundColor: colors.bg_color,
        foregroundColor:colors.icon_color,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.maybePop(context);
          },
        ),
        title: isSearching
            ? TextField(
          controller: searchController,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Search contacts',
            hintStyle: TextStyle(color: Colors.white70),
            border: InputBorder.none,
          ),
          onChanged: (_) => setState(() {}),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select contact',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              '${contacts.length} contacts',
              style: TextStyle(fontSize: 10),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              isSearching ? Icons.close : Icons.search,
            ),
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                searchController.clear();
              });
            },
          ),
          PopupMenuButton<String>(color: colors.bg_color,
            onSelected: (value) => showMessage(value),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: '',
                child: Text('Contact setting',style: TextStyle(color: colors.icon_color),
              )),
            PopupMenuItem(
                value: '',
                child: Text('Invite a friend',style: TextStyle(color: colors.icon_color)),
              ),
              PopupMenuItem(
                value: 'Refresh contacts',
                child: Text('Contacts',style: TextStyle(color: colors.icon_color)),
              ),
               PopupMenuItem(
                value: 'Settings selected',
                child: Text('Refresh',style: TextStyle(color: colors.icon_color)),
              ),PopupMenuItem(
                value: 'help selected',
                child: Text('Help',style: TextStyle(color: colors.icon_color)),
              )
            ],
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                actionTile(
                  icon: Icons.group_add,
                  title: 'New group',
                  onTap: () {
                    showMessage('Create a new group');
                  },
                ),

                actionTile(
                  icon: Icons.person_add,
                  title: 'New contact',
                  onTap: () {

                  },
                ),

                actionTile(
                  icon: Icons.groups,
                  title: 'New community',
                  onTap: () {
                    showMessage('Create a new community');
                  },
                ),
                actionTile(
                  icon: Icons.business,
                  title: 'New event',
                  onTap: () {
                    showMessage('Open businesses');
                  },
                ),

                sectionTitle('Contacts on WhatsApp'),

                ...filteredContacts.map(
                      (contact) => contactTile(contact),
                ),

                if (filteredContacts.isEmpty)
                  const Padding(
                    padding: EdgeInsets.all(25),
                    child: Center(
                      child: Text('No contacts found'),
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

