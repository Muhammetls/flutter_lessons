class Questions {
  String questionText;
  bool questionAnswer;

  Questions(this.questionText, this.questionAnswer);
}

Questions newQuestion = Questions('text', true);

Questions q1 = Questions('text', true)
  ..questionText = 'question1'; // Cascade operator

List a = [1, 2, 3];
List b = [4, ...a, 5, 6, ...a]; // [1,2,3,4,5,6]

void fn() {
  a.addAll(b); // [1,2,3,4,5,6]

}
