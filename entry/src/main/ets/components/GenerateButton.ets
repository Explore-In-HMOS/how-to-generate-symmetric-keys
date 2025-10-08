@Component
export struct KeyButton {
  @Prop title: string = ''
  onGenerate: () => Promise<void> = async () => {
  }

  build() {
    Button(this.title)
      .fontSize(14)
      .onClick(async () => {
        await this.onGenerate()
      })
  }
}