int opacityToAlpha(double opacity) {
  return (opacity * 255).toInt();
}

extension OpacityToAlpha on double {
  int get alpha => opacityToAlpha(this);
}
