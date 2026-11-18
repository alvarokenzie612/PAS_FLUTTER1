import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_flutter/models/prem_model.dart';

class PremController extends GetxController {
  var isLoading = true.obs;
  var listTeam = <Team>[].obs;

  @override
  void onInit() {
    fetchPremTeams();
    super.onInit();
  }

  void fetchPremTeams() async {
    try {
      isLoading.value = true;
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php? l=English%20Premier%20League",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        var premModel = premierLeagueModelFromJson(response.body);
        listTeam.value = premModel.teams;
      } else {
        Get.snackbar("Gagal", "Gagal mengambil data dari server");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void reload() {
    fetchPremTeams();
  }
}
