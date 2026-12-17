import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  connect() {
  console.log("inline_edit connected")
  }
  
  submit(event) {
    const form = event.target.closest("form")

    if (form) {
      console.log("autosave fired")
      form.requestSubmit()
    }
  }
}
