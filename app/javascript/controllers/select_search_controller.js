import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "select"]

  connect() {
    this._allOptions = Array.from(this.selectTarget.options)
  }

  filter() {
    const q = this.inputTarget.value.toLowerCase().trim()
    this._allOptions.forEach(opt => {
      opt.hidden = q.length > 0 && !opt.text.toLowerCase().includes(q)
    })
    // If current selection is now hidden, clear it
    const selected = this.selectTarget.selectedOptions[0]
    if (selected && selected.hidden) {
      this.selectTarget.value = ""
    }
  }
}
