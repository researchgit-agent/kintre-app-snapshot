import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["slider", "label", "low", "mid", "high"]

  connect() {
    this.levels = ["低重量", "中重量", "高重量"]
  }

  change() {
    const index = parseInt(this.sliderTarget.value)
    this.labelTarget.textContent = this.levels[index]
  }
  
  apply(){
    console.log("=== apply start ===")

    const form = this.element.closest("form")
    console.log("form:", form)

    const index = parseInt(this.sliderTarget.value)
    console.log("index:", index)
  
    const weight = this.weightForLevel(index)
    console.log("weight:", weight)

    const inputs = this.element.querySelectorAll("input.inline-input[name*='weight']")
    console.log("inputs:", inputs)

    inputs.forEach(input => {
      input.value = weight
    })

    form.requestSubmit()

    console.log("=== apply end ===")
      // const weight = this.weightForLevel(index)
      // if (weight === null) return

      // const inputs = this.element.querySelectorAll("input.inline-input[name*='weight']")
      // inputs.forEach(input => {
      //   input.value = weight
      //   // input.dispatchEvent(new Event("change", { bubbles: true }))
      // })

      // this.element.closest("form").requestSubmit()
  }

  weightForLevel(index) {
    const targets = [this.lowTarget, this.midTarget, this.highTarget]
    const val = parseFloat(targets[index].value)
    return isNaN(val) ? null : val
  }
}
