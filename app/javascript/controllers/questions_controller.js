import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  checkQuestions(e) {
    let answers = this.element.querySelectorAll("input");
    let quizId = e.currentTarget.getAttribute("quiz-id");
  
    let answers_array = [];
    answers.forEach((answer) => {
      let question_type = answer.getAttribute("question-type");

      if (question_type === "mcqs") {
        if (answer.checked) {
          answers_array.push({ id: answer.id, value: answer.checked });
        }
      } else if (question_type === "true_false") {
        if (answer.checked) {
          answers_array.push({ id: answer.id, value: answer.value });
        }
      } else if (question_type === "text") {
        answers_array.push({ id: answer.id, value: answer.value });
      }
    });
    
    fetch(`/quiz/${quizId}/calculate`, {
      method: "GET",
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: JSON.stringify({ answers: answers_array }),
    })
      .then((response) => response.json())
      .then((data) => {
        alert(`Your Score is: ${data.score}`);
      })
      .catch((error) => {
        console.error("Error:", error);
      });
  }
}
