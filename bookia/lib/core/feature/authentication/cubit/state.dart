class StateScreen {}

class InitialState extends StateScreen {}

class Finish extends StateScreen {
  Finish({this.correct});
  String? correct;
}

class Loading extends StateScreen {}


class Error extends StateScreen {
    Error({this.error});
  String? error;
}

class UpdateTextFormFieldPassword extends StateScreen {}
