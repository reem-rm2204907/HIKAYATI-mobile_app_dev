import 'package:floor_annotation/floor_annotation.dart';
import 'package:hikayati/features/learner/domain/entities/learner.dart';

@dao
abstract class LearnerDao {
  @Query("SELECT * FROM learners")
  Stream<List<Learner>> observeLearners();

  @insert
  Future<void> addLearner(Learner learner); // sign up

  @delete
  Future<void> deleteLearner(Learner learner); // delete account

  @update
  Future<void> updateLearner(Learner learner); // update profile

  @Query("SELECT * FROM learners WHERE id=:id")
  Future<Learner?> getLearnerById(int id); // for profile page navigation
}
