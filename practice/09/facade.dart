class RoomBookingSystem {
  void bookRoom(String name) => print("Room booked for $name");
  void cancelRoom(String name) => print("Room booking canceled for $name");
  bool isAvailable() => true;
}

class RestaurantSystem {
  void bookTable(String name) => print("Table booked for $name");
  void orderFood(String name) => print("Food ordered for $name");
}

class EventManagementSystem {
  void bookHall(String event) => print("Hall booked for $event");
  void orderEquipment(String event) => print("Equipment ordered for $event");
}

class CleaningService {
  void scheduleCleaning(String room) => print("Cleaning scheduled for $room");
  void cleanNow(String room) => print("Cleaning now for $room");
}

class TaxiService {
  void orderTaxi(String name) => print("Taxi ordered for $name");
}

class HotelFacade {
  final RoomBookingSystem rooms;
  final RestaurantSystem restaurant;
  final EventManagementSystem events;
  final CleaningService cleaning;
  final TaxiService taxi;

  HotelFacade(this.rooms, this.restaurant, this.events, this.cleaning, this.taxi);

  void bookRoomWithServices(String name) {
    if (rooms.isAvailable()) {
      rooms.bookRoom(name);
      restaurant.orderFood(name);
      cleaning.scheduleCleaning(name);
    }
  }

  void organizeEvent(String event, List<String> guests) {
    events.bookHall(event);
    events.orderEquipment(event);
    for (var g in guests) {
      rooms.bookRoom(g);
    }
  }

  void bookRestaurantWithTaxi(String name) {
    restaurant.bookTable(name);
    taxi.orderTaxi(name);
  }

  void cancelRoomBooking(String name) {
    rooms.cancelRoom(name);
  }

  void requestCleaning(String room) {
    cleaning.cleanNow(room);
  }
}

void main() {
  var hotel = HotelFacade(
    RoomBookingSystem(),
    RestaurantSystem(),
    EventManagementSystem(),
    CleaningService(),
    TaxiService(),
  );

  hotel.bookRoomWithServices("Antoha");
  print("");
  hotel.organizeEvent("Conference", ["Dinna", "Serezha"]);
  print("");
  hotel.bookRestaurantWithTaxi("Mishka");
  print("");
  hotel.cancelRoomBooking("Alexandr");
  print("");
  hotel.requestCleaning("Room 228");
}
