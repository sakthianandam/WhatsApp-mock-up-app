import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';

import 'constants/data.dart';
import 'router/route name,path.dart';

class Chats extends StatefulWidget {
  const Chats({super.key});

  @override
  State<Chats> createState() => _ChatsState();
}

class _ChatsState extends State<Chats> {
  // Category state
  int cat_index = 0;
  String hint = "Ask Meta AI or Search";
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> getFilteredContacts(
    List<Map<String, dynamic>> sourceContacts,
  ) {
    return sourceContacts.where((contact) {
      final name = (contact['name'] ?? '').toString().toLowerCase();
      final number = (contact['number'] ?? '').toString().toLowerCase();
      final lastMessage = (contact['lastMessage'] ?? '')
          .toString()
          .toLowerCase();

      final query = searchQuery.toLowerCase().trim();

      final matchesSearch =
          query.isEmpty ||
          name.contains(query) ||
          number.contains(query) ||
          lastMessage.contains(query);

      bool matchesCategory = true;

      switch (cat_index) {
        case 0:
          matchesCategory = true;
          break;

        case 1:
          matchesCategory = (contact['unreadCount'] ?? 0) > 0;
          break;

        case 2:
          matchesCategory = contact['isFavorite'] == true;
          break;

        case 3:
          matchesCategory = contact['isGroup'] == true;
          break;

        default:
          if (cat_index < cat.length - 1) {
            final selectedCategory = cat[cat_index];

            matchesCategory = (contact['customCategories'] as List? ?? [])
                .contains(selectedCategory);
          }
          break;
      }

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,

      body: SafeArea(
        child: Column(
          children: [
            // APP BAR
            appBar(),
            //search text form field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: searchFormField(),
            ),
            //body
            Expanded(
              child: ValueListenableBuilder<List<Map<String, dynamic>>>(
                valueListenable: contactsNotifier,
                builder: (context, contactList, child) {
                  final visibleContacts = getFilteredContacts(contactList);

                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Column(
                      children: [
                        const SizedBox(height: 15),

                        category_sec(),

                        const SizedBox(height: 15),

                        visibleContacts.isNotEmpty
                            ? chatsec(visibleContacts)
                            : Padding(
                                padding: const EdgeInsets.only(top: 70),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.search_off,
                                      size: 55,
                                      color: Colors.grey.shade500,
                                    ),

                                    const SizedBox(height: 12),

                                    Text(
                                      searchQuery.isNotEmpty
                                          ? 'No contacts found'
                                          : 'No ${cat[cat_index].toLowerCase()} chats',
                                      style: TextStyle(
                                        color: colors.text_color,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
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
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            width: 45,
            height: 45,
            child: FloatingActionButton(
              heroTag: "meta",
              backgroundColor: colors.button_color,
              onPressed: () {},
              child: ImageIcon(
                AssetImage("assets/icons/meta ai.png"),
                size: 20,
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            width: 50,
            child: FloatingActionButton(
              heroTag: 'select contact',
              onPressed: () {
                context.push(RoutePaths.selectContact);
              },
              backgroundColor: WhatsAppColors.primaryGreen,
              child: Icon(Icons.add_comment, color: colors.bg_color, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget appBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "WhatsApp",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: WhatsAppColors.primaryGreen,
              fontSize: 20,
            ),
          ),

          Row(
            children: [
              InkWell(
                onTap: () {
                  context.push(RoutePaths.payments);
                },
                customBorder: const CircleBorder(),
                child: Container(
                  width: 20,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.icon_color, width: 2),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.currency_rupee,
                      size: 14,
                      color: colors.icon_color,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              iconbutton(Icons.camera_alt_outlined, () {}),
              PopupMenuButton<String>(
                color: colors.bg_color,
                iconColor: colors.icon_color,
                onSelected: (String? value) {
                  if (value == null) {
                    context.pop();
                  } else {
                    context.push(value);
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: RoutePaths.groupCreation,
                    child: Text(
                      'New group',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.newCommunity,
                    child: Text(
                      'New community',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.Broadcasts,
                    child: Text(
                      'Broadcast lists',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.LinkedDevicesPage,
                    child: Text(
                      'Linked devices',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.settings,
                    child: Text(
                      'Starred',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.payments,
                    child: Text(
                      'Payments',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: null,
                    child: Text(
                      'Read all',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.Events,
                    child: Text(
                      'Events',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: RoutePaths.settings,
                    child: Text(
                      'Settings',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget searchFormField() {
    return SizedBox(
      height: 50,
      child: TextField(
        controller: searchController,
        maxLines: 1,

        onChanged: (value) {
          setState(() {
            searchQuery = value;
          });
        },

        style: TextStyle(color: colors.text_color),

        decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.search,
            color: WhatsAppColors.greyTextAndTicks,
          ),

          hintText: hint,

          hintStyle: TextStyle(color: WhatsAppColors.greyTextAndTicks),

          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      searchController.clear();
                      searchQuery = '';
                    });
                  },
                  icon: const Icon(Icons.close, color: Colors.grey),
                )
              : null,

          fillColor: colors.form_color,
          filled: true,

          contentPadding: const EdgeInsets.symmetric(vertical: 12),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget category_sec() {
    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 15),

        itemCount: cat.length,

        itemBuilder: (context, index) {
          // Plus category
          if (cat[index] == "+") {
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: category("+", index),
            );
          }

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: category(cat[index], index),
          );
        },
      ),
    );
  }

  Widget category(String text, int index) {
    bool isSelected = cat_index == index;
    if (text == "+") {
      return InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: addCategory,
        child: Container(
          width: 43,
          height: 50,
          decoration: BoxDecoration(
            color: colors.form_color,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: colors.icon_color, width: .6),
          ),
          child: Icon(Icons.add, color: colors.icon_color, size: 21),
        ),
      );
    }
    return InkWell(
      borderRadius: BorderRadius.circular(20),

      onTap: () {
        setState(() {
          cat_index = index;

          hint = index != 0 ? "Search $text" : "Ask Meta AI or Search";
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),

          color: isSelected ? WhatsAppColors.primaryGreen : colors.form_color,

          border: Border.all(
            width: .6,
            color: isSelected ? WhatsAppColors.chatBubble : colors.icon_color,
          ),
        ),

        child: Center(
          child: Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : colors.text_color,

                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  //adding new category
  void addCategory() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: colors.bg_color,

          title: Text(
            "New category",
            style: TextStyle(color: colors.text_color),
          ),

          content: TextField(
            style: TextStyle(color: colors.icon_color),
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(hintText: "Category name"),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text("Cancel"),
            ),

            TextButton(
              onPressed: () {
                final name = controller.text.trim();

                if (name.isEmpty) return;

                final exists = cat
                    .where((item) => item != "+")
                    .any((item) => item.toLowerCase() == name.toLowerCase());

                if (exists) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Category already exists")),
                  );
                  return;
                }

                setState(() {
                  cat.insert(cat.length - 1, name);
                  cat_index = cat.length - 2;
                  hint = "Search $name";
                });

                Navigator.pop(dialogContext);
              },

              child: const Text(
                "Create",
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    ).then((_) {
      controller.dispose();
    });
  }
}

class CategoryDialog extends StatefulWidget {
  const CategoryDialog({super.key});

  @override
  State<CategoryDialog> createState() => _CategoryDialogState();
}

class _CategoryDialogState extends State<CategoryDialog> {
  final TextEditingController controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("New category"),

      content: TextField(
        controller: controller,
        autofocus: true,
        decoration: const InputDecoration(hintText: "Category name"),
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),

        TextButton(
          onPressed: () {
            Navigator.pop(context, controller.text.trim());
          },
          child: const Text("Create"),
        ),
      ],
    );
  }
}
