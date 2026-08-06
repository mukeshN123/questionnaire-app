import 'package:hive/hive.dart';
import '../../models/submission_model.dart';

class SubmissionLocalDataSource {
  static const String boxName = 'submissions';

  Box get _box => Hive.box(boxName);

  Future<void> saveSubmission(
      SubmissionModel submission,
      ) async {
    await _box.add(submission.toJson());
  }

  List<SubmissionModel> getHistory() {
    return _box.values
        .map(
          (e) => SubmissionModel.fromJson(
        Map<String, dynamic>.from(e),
      ),
    )
        .toList()
        .reversed
        .toList();
  }

  int getSubmissionCount() {
    return _box.length;
  }
}