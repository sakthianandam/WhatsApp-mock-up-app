import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/data.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route name,path.dart';

class SelectCall extends StatefulWidget {
  const SelectCall({super.key});

  @override
  State<SelectCall> createState() => _SelectCallState();
}

class _SelectCallState extends State<SelectCall> {
  final TextEditingController searchController = TextEditingController();

  bool isSearching = false;
  final Set<String> selectedIds = {};

  List<CallPerson> get availablePeople {
    final list = <CallPerson>[];
    for (var i = 0; i < contacts.length; i++) {
      if (contacts[i]['isGroup'] != true) {
        list.add(CallPerson.fromContactMap(contacts[i], i));
      }
    }
    list.sort(
          (a, b) => a.displayName.toLowerCase().compareTo(b.displayName.toLowerCase()),
    );
    return list;
  }

  List<CallPerson> get filteredPeople {
    final query = searchController.text.trim().toLowerCase();
    final source = availablePeople;

    if (query.isEmpty) return source;

    return source.where((person) {
      return person.displayName.toLowerCase().contains(query) ||
          person.number.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void toggleSearch() {
    setState(() {
      isSearching = !isSearching;
      searchController.clear();
    });
  }

  void togglePerson(String id) {
    setState(() {
      if (!selectedIds.remove(id)) {
        selectedIds.add(id);
      }
    });
  }

  void initiateGroupCall({required bool isVideo}) {
    final chosen = availablePeople
        .where((person) => selectedIds.contains(person.id))
        .toList();

    if (chosen.isEmpty) return;

    addGroupCallToHistory(
      participants: chosen,
      isVideo: isVideo,
    );

    final me = CallPerson.fromCurrentUser(user.value);

    context.pushReplacement(
      RoutePaths.Callui,
      extra: CallArgs(
        participants: chosen,
        caller: me,
        isVideo: isVideo,
      ),
    );
  }
  Widget _avatar(
      CallPerson person, {
        required double radius,
        required double iconSize,
      }) {
    ImageProvider? imageProvider;
    if (person.profileBytes != null) {
      imageProvider = MemoryImage(person.profileBytes!);
    } else if (person.profile.trim().startsWith('http')) {
      imageProvider = NetworkImage(person.profile.trim());
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: colors.button_color,
      backgroundImage: imageProvider,
      child: imageProvider == null
          ? Icon(Icons.person, size: iconSize, color: colors.icon_color)
          : null,
    );
  }

  Widget contactTile(CallPerson person) {
    final isSelected = selectedIds.contains(person.id);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      onTap: () => togglePerson(person.id),
      leading: _avatar(person, radius: 25, iconSize: 24),
      title: Text(
        person.displayName,
        style: TextStyle(
          color: colors.heading_color,
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),
      subtitle: Text(
        person.status,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: colors.text_color, fontSize: 12),
      ),
      trailing: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 23,
        height: 23,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? WhatsAppColors.primaryGreen : colors.text_color,
            width: 2,
          ),
          color: isSelected ? WhatsAppColors.primaryGreen : Colors.transparent,
        ),
        child: isSelected
            ? const Icon(Icons.check, color: Colors.white, size: 15)
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allPeople = availablePeople;
    final displayedPeople = filteredPeople;
    final chosenPeople =
    allPeople.where((person) => selectedIds.contains(person.id)).toList();

    return Scaffold(
      backgroundColor: colors.bg_color,
      appBar: AppBar(
        backgroundColor: colors.bg_color,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: colors.icon_color,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: isSearching
            ? TextField(
          controller: searchController,
          autofocus: true,
          onChanged: (_) => setState(() {}),
          style: TextStyle(color: colors.heading_color),
          decoration: InputDecoration(
            hintText: 'Name, number, @username',
            hintStyle: TextStyle(color: colors.text_color, fontSize: 14),
            border: InputBorder.none,
          ),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select contact',
              style: TextStyle(
                color: colors.heading_color,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '${allPeople.length} contacts',
              style: TextStyle(color: colors.text_color, fontSize: 11),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: toggleSearch,
            icon: Icon(
              isSearching ? Icons.close : Icons.search,
              color: colors.icon_color,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (chosenPeople.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 85,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: chosenPeople.map((person) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 14),
                            child: Column(
                              children: [
                                _avatar(person, radius: 25, iconSize: 24),
                                const SizedBox(height: 5),
                                SizedBox(
                                  width: 60,
                                  child: Text(
                                    person.displayName,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: colors.heading_color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => initiateGroupCall(isVideo: true),
                    icon: const Icon(
                      Icons.videocam_outlined,
                      color: WhatsAppColors.primaryGreen,
                      size: 27,
                    ),
                  ),
                  IconButton(
                    onPressed: () => initiateGroupCall(isVideo: false),
                    icon: const Icon(
                      Icons.call_outlined,
                      color: WhatsAppColors.primaryGreen,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          if (chosenPeople.isNotEmpty)
            Divider(
              color: WhatsAppColors.darkDividerGrey,
              height: 1,
            ),
          actionTile(
            icon: Icons.link,
            title: "New call link",
            onTap: () {},
          ),
          actionTile(
            icon: Icons.dialpad,
            title: "Call a number",
            onTap: () {},
          ),
          actionTile(
            icon: Icons.person_add_alt_1,
            title: "New contact",
            onTap: () {},
          ),
          actionTile(
            icon: Icons.calendar_month_outlined,
            title: "Schedule call",
            onTap: () {},
          ),
          if (!isSearching && displayedPeople.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Frequently contacted',
                  style: TextStyle(
                    color: colors.heading_color,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          Expanded(
            child: displayedPeople.isEmpty
                ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.person_search,
                    size: 55,
                    color: colors.text_color,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'No contacts found',
                    style: TextStyle(
                      color: colors.text_color,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: displayedPeople.length,
              itemBuilder: (context, index) {
                return contactTile(displayedPeople[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}