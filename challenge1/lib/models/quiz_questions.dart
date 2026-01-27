class QuizQuestions {
  const QuizQuestions(this.text, this.answere);

  final String text;
  final List<String> answere;

  List <String> getShuffleAnswere() {
    final ShuffleList = List.of(answere);
    ShuffleList.shuffle();
    return ShuffleList;
  }
}

