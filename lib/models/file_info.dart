class FileInfo{
  int id;
  String fileName;
  String fileType;
  String url;
  int size;
  // 无参构造函数
  FileInfo()
      : id = 0,
        fileName = '',
        fileType = '',
        url = '',
        size = 0;


  FileInfo.withDetails({
    required this.id,
    required this.fileName,
    required this.fileType,
    required this.url,
    required this.size,
  });

  // 将对象转换为 JSON 的方法
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fileName': fileName,
      'fileType': fileType,
      'url': url,
      'size': size,
    };
  }
  // 从 JSON 转换为对象的工厂方法
  factory FileInfo.fromJson(Map<String, dynamic> json) {
    return FileInfo.withDetails(
      id: json['id'],
      fileName: json['fileName'],
      fileType: json['fileType'],
      url: json['url'],
      size: json['size'],
    );
  }


  List<FileInfo> getTestData(){
    List<FileInfo> fileInfoList = [
      FileInfo.withDetails(
        id: 1,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/7d2f410791315d12a5d6931441cb940.jpg',
        size: 3072,
      ),
      FileInfo.withDetails(
        id: 2,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/5dc86dc73ebe27e692c0401e53d62ed.jpg',
        size: 3072,
      ),
      FileInfo.withDetails(
        id: 3,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/2477abaccc167436c125c18ead01659.jpg',
        size: 3072,
      ),
      FileInfo.withDetails(
        id: 4,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/7d2f410791315d12a5d6931441cb940.jpg',
        size: 3072,
      ),
      FileInfo.withDetails(
        id: 5,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/5dc86dc73ebe27e692c0401e53d62ed.jpg',
        size: 3072,
      ),
      FileInfo.withDetails(
        id: 6,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/2477abaccc167436c125c18ead01659.jpg',
        size: 3072,
      ),
      // FileInfo.withDetails(
      //   id: 7,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/7c64f12bddff2d3e27e68d740580a7e.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 8,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/5dc86dc73ebe27e692c0401e53d62ed.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 9,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/2477abaccc167436c125c18ead01659.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 10,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/7c64f12bddff2d3e27e68d740580a7e.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 11,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/2477abaccc167436c125c18ead01659.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 12,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/7c64f12bddff2d3e27e68d740580a7e.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 13,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/5dc86dc73ebe27e692c0401e53d62ed.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 14,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/2477abaccc167436c125c18ead01659.jpg',
      //   size: 3072,
      // ),
      // FileInfo.withDetails(
      //   id: 15,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/7c64f12bddff2d3e27e68d740580a7e.jpg',
      //   size: 3072,
      // ),
    ];
    return fileInfoList;
  }

}

