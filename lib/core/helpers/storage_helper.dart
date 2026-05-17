class StorageHelper {

  static String getFileExtension(
      String path,
      ) {

    return
      path.split('.').last;
  }

  static bool isImage(
      String path,
      ) {

    final ext =
    getFileExtension(path)
        .toLowerCase();

    return [

      'png',
      'jpg',
      'jpeg',
      'webp',
    ].contains(ext);
  }

  static bool isVideo(
      String path,
      ) {

    final ext =
    getFileExtension(path)
        .toLowerCase();

    return [

      'mp4',
      'mov',
      'avi',
    ].contains(ext);
  }
}