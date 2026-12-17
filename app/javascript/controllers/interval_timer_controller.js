import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["display", "overlay"]
  static values = { duration: { type: Number, default: 60 } }

  connect() {
    this.remaining = this.durationValue
    this.intervalId = null
    this.audioContext = null
  }

  complete(event) {
    const checkBtn = event.currentTarget
    if (checkBtn && checkBtn.classList) {
      checkBtn.classList.add("checked")
    }
    this.remaining = this.durationValue
    this.updateDisplay()
    this.overlayTarget.style.display = "flex"
    this.startCountdown()
  }

  startCountdown() {
    this.stopCountdown()
    this.intervalId = setInterval(() => {
      this.remaining--
      this.updateDisplay()
      if (this.remaining <= 0) {
        this.stopCountdown()
        this.playAlarm()
      }
    }, 1000)
  }

  stop() {
    this.stopCountdown()
    this.overlayTarget.style.display = "none"
  }

  reset() {
    this.stopCountdown()
    this.remaining = this.durationValue
    this.updateDisplay()
    this.startCountdown()
  }

  add() {
    this.remaining += 10
    this.updateDisplay()
  }

  subtract() {
    this.remaining = Math.max(0, this.remaining - 10)
    this.updateDisplay()
  }

  stopCountdown() {
    if (this.intervalId) {
      clearInterval(this.intervalId)
      this.intervalId = null
    }
  }

  updateDisplay() {
    const min = Math.floor(this.remaining / 60)
    const sec = this.remaining % 60
    this.displayTarget.textContent =
      `${String(min).padStart(2, "0")}:${String(sec).padStart(2, "0")}`
  }

  playAlarm() {
    try {
      const ctx = new (window.AudioContext || window.webkitAudioContext)()
      const playBeep = (time) => {
        const osc = ctx.createOscillator()
        const gain = ctx.createGain()
        osc.connect(gain)
        gain.connect(ctx.destination)
        osc.frequency.value = 880
        osc.type = "sine"
        gain.gain.setValueAtTime(0.5, time)
        gain.gain.exponentialRampToValueAtTime(0.01, time + 0.3)
        osc.start(time)
        osc.stop(time + 0.3)
      }
      // 3 beeps
      playBeep(ctx.currentTime)
      playBeep(ctx.currentTime + 0.4)
      playBeep(ctx.currentTime + 0.8)
    } catch (e) {
      // Audio not supported
    }
  }

  disconnect() {
    this.stopCountdown()
  }
}
