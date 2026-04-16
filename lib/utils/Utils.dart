import 'dart:ui';

class Utils {



  String mapStatus(String status) {
    if (status.toLowerCase() == "pending") {
      return "PENDING";
    } else if (status.toLowerCase() == "ongoing") {
      return "ONGOING";
    } else if (status.toLowerCase() == "apply_now") {
      return "APPLY NOW";
    } else if (status.toLowerCase() == "completed") {
      return "COMPLETED";
    } else if (status.toLowerCase() == "rejected") {
      return "REJECTED";
    } else {
      return "APPROVED";
    }
  }



  Color mapStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
      case 'approved':
      case 'completed':
        return const Color(0xFF25B054);

      case 'ongoing':
        return const Color(0xFFFE9926);

      case 'rejected':
        return const Color(0xFFD71C20);
      case "apply_now":
        return const Color(0xFFF30606);
      case "pending":
        return const Color(0xFF987F05);

      default:
        return const Color(0xFF1B272F);
    }
  }




}
