import 'package:awesome_flutter_template/features/home/model/home_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'gen/home_vm.g.dart';

@riverpod
class HomeViewModel extends _$HomeViewModel {
  @override
  HomeModel build() {
    return HomeModel(counter: 0);
  }

  void increment() {
    state = state.copyWith(counter: state.counter + 1);
  }

  void decrement() {
    state = state.copyWith(counter: state.counter - 1);
  }
}
