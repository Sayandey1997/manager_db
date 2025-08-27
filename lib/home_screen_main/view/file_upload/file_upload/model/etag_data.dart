class EtagData {
  late final int PartNumber;
  late final String ETag;


  EtagData({required this.ETag,required this.PartNumber});

  Map toJson() => {
    'ETag': ETag,
    'PartNumber': PartNumber,
  };
}