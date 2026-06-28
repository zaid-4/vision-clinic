import { Controller } from "@hotwired/stimulus"

// Fills description and price when a medicine is selected from the medicine dropdown
export default class extends Controller {
  static targets = ["medicineSelect", "description", "unitPrice"]

  fillFromMedicine() {
    const opt = this.medicineSelectTarget.selectedOptions[0]
    if (!opt || !opt.value) return
    const name  = opt.dataset.name  || opt.text
    const price = opt.dataset.price || "0"
    if (this.hasDescriptionTarget && !this.descriptionTarget.value) {
      this.descriptionTarget.value = name
    }
    if (this.hasUnitPriceTarget && !this.unitPriceTarget.value) {
      this.unitPriceTarget.value = parseFloat(price).toFixed(0)
    }
  }
}
