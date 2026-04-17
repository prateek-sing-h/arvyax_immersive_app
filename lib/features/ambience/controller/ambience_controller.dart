import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/ambience_model.dart';
import '../../../data/repositories/ambience_repository.dart';

final ambienceRepositoryProvider = Provider<AmbienceRepository>((ref) {
  return AmbienceRepository();
});

final ambienceControllerProvider =
    StateNotifierProvider<AmbienceController, AsyncValue<List<AmbienceModel>>>((ref) {
  return AmbienceController(ref.read(ambienceRepositoryProvider))..load();
});

class AmbienceController extends StateNotifier<AsyncValue<List<AmbienceModel>>> {
  AmbienceController(this._repository) : super(const AsyncValue.loading());

  final AmbienceRepository _repository;

  Future<void> load() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(_repository.loadAmbiences);
  }
}
