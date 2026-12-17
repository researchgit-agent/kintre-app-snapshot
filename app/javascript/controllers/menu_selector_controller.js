import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["list"]

  toggle() {
    const list = this.listTarget
    list.style.display = list.style.display === "none" ? "block" : "none"
  }
}
