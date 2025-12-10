import { Controller } from "@hotwired/stimulus"
import flatpickr from "flatpickr";

export default class extends Controller {

  connect() {
    if(this.flatpickrInstance) return

    this.flatpickrInstance = flatpickr(this.element, {
      dateFormat: "Y-m-d",
      appendTo: this.element.closest('div')
    });
  }

  disconnect() {
    if(this.flatpickrInstance) {
      this.flatpickrInstance.destroy();
      this.flatpickrInstance = null;
    }
  }
}