class StyleModel {
  final double? width;
  final double? height;
  final double? fontSize;
  final String? color;
  final String? background;
  final double? paddingTop;
  final double? paddingBottom;
  final double? paddingLeft;
  final double? paddingRight;
  final String? fontFamily;

  const StyleModel({
    this.width,
    this.height,
    this.fontSize,
    this.color,
    this.background,
    this.paddingTop,
    this.paddingBottom,
    this.paddingLeft,
    this.paddingRight,
    this.fontFamily,
  });

  factory StyleModel.fromJson(Map<String, dynamic>? json) {
    if (json == null) return const StyleModel();
    return StyleModel(
      width:         (json['width']  as num?)?.toDouble(),
      height:        (json['height'] as num?)?.toDouble(),
      fontSize:      (json['fontSize'] as num?)?.toDouble(),
      color:         json['color']      as String?,
      background:    json['background'] as String?,
      paddingTop:    (json['paddingTop']    as num?)?.toDouble(),
      paddingBottom: (json['paddingBottom'] as num?)?.toDouble(),
      paddingLeft:   (json['paddingLeft']   as num?)?.toDouble(),
      paddingRight:  (json['paddingRight']  as num?)?.toDouble(),
      fontFamily:    json['fontFamily'] as String?,
    );
  }

}
