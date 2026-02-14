part of 'group_cubit.dart';

@immutable
abstract class GroupState {}

class GroupInitial extends GroupState {}

class AddGroupSuccess extends GroupState {
  final String message;

  AddGroupSuccess(this.message);
}
class AddGroupLoading extends GroupState {

}

class AddGroupFailure extends GroupState {
  final String message;

  AddGroupFailure(this.message);
}

class GetAllGroupsSuccess extends GroupState {
  final String message;
  List<GroupModel> allGroups=[];
  GetAllGroupsSuccess(this.message,this.allGroups);
}

class GetAllGroupsFailure extends GroupState {
  final String message;

  GetAllGroupsFailure(this.message);
}

class GetGroupSuccess extends GroupState {
  final String message;

  GetGroupSuccess(this.message);
}

class GetGroupFailure extends GroupState {
  final String message;

  GetGroupFailure(this.message);
}

class UpdateGroupSuccess extends GroupState {
  final String message;

  UpdateGroupSuccess(this.message);
}

class UpdateGroupLoading extends GroupState {

}

class UpdateGroupFailure extends GroupState {
  final String message;

  UpdateGroupFailure(this.message);
}

class DeleteGroupSuccess extends GroupState {
  final String message;

  DeleteGroupSuccess(this.message);
}

class DeleteGroupFailure extends GroupState {
  final String message;

  DeleteGroupFailure(this.message);
}
