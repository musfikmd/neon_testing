import 'package:get/get.dart';

class EventController extends GetxController {
  var selectedFilter = 'Events'.obs;

  final allEvents = [
    {'title': 'Glastonbury Festival', 'location': 'Daytona Beach', 'date': '12/12/2024', 'tag': 'Event'},
    {'title': 'Tomorrowland', 'location': 'Boom, Belgium', 'date': '15/07/2024', 'tag': 'Music'},
    {'title': 'Coachella', 'location': 'Indio, California', 'date': '12/04/2024', 'tag': 'Music'},
    {'title': 'Art Basel', 'location': 'Miami Beach', 'date': '05/12/2024', 'tag': 'Event'},
    {'title': 'Burning Man', 'location': 'Black Rock City', 'date': '25/08/2024', 'tag': 'Event'},
    {'title': 'Lollapalooza', 'location': 'Chicago, IL', 'date': '01/08/2024', 'tag': 'Music'},
    {'title': 'Sundance Festival', 'location': 'Park City, Utah', 'date': '18/01/2024', 'tag': 'Event'},
    {'title': 'Ultra Music Festival', 'location': 'Miami, FL', 'date': '22/03/2024', 'tag': 'Music'},
  ].obs;

  List<Map<String, String>> get filteredEvents {
    if (selectedFilter.value == 'Events') {
      return allEvents.where((e) => e['tag'] == 'Event').toList();
    } else if (selectedFilter.value == 'Music') {
      return allEvents.where((e) => e['tag'] == 'Music').toList();
    }
    return allEvents;
  }

  void setFilter(String filter) {
    selectedFilter.value = filter;
  }
}
