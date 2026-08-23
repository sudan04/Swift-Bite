part of 'menu_items_bloc.dart';

sealed class MenuState {
  const MenuState();
}

class MenuInitial extends MenuState {
  const MenuInitial();
}

class MenuLoading extends MenuState {
  const MenuLoading();
}

class MenuLoaded extends MenuState {
  final List<MenuItemEntity> items;
  const MenuLoaded(this.items);
}

class MenuError extends MenuState {
  final String message;
  const MenuError(this.message);
}

// a failed mutation (add/update/toggle/delete) — doesn't replace MenuLoaded,
// since the list itself is still valid; the UI shows this as a transient
// snackbar via BlocListener rather than losing the current menu view
class MenuActionFailure extends MenuState {
  final String message;
  const MenuActionFailure(this.message);
}
