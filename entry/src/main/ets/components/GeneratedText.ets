@Component
export struct GeneratedText {
  @Prop code: string = ''

  build() {
    Text(this.code)
      .fontSize(14)
      .margin({ top: 10, bottom: 12 })
  }
}
