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
      // FileInfo(
      //   id: 1,
      //   fileName: 'example1.pdf',
      //   fileType: 'pdf',
      //   url: 'http://182.92.157.51:9000/apps/images/3238e6488b3b8f70a353878c75de6e4.jpg',
      //   size: 1024,
      // ),
      // FileInfo(
      //   id: 2,
      //   fileName: 'example2.jpg',
      //   fileType: 'image',
      //   url: 'http://182.92.157.51:9000/apps/images/40462741b0e087d06ad8acfb67ef054.jpg',
      //   size: 2048,
      // ),
      // FileInfo(
      //   id: 3,
      //   fileName: 'example3.mp4',
      //   fileType: 'video',
      //   url: 'http://182.92.157.51:9000/apps/images/53234a7c38a700fca0269d93943e239.jpg',
      //   size: 3072,
      // ),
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
      FileInfo.withDetails(
        id: 7,
        fileName: 'example3.mp4',
        fileType: 'video',
        url: 'http://182.92.157.51:9000/apps/images/7c64f12bddff2d3e27e68d740580a7e.jpg',
        size: 3072,
      ),
    ];
    return fileInfoList;
  }

}

