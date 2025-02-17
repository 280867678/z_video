import 'package:dio/dio.dart';
import 'package:videodemo/http/dio_instance.dart';


Future<Response> randomVideo() => DioInstance.instance()
    .get(path: 'https://api.kxzjoker.cn/API/Beautyvideo.php?type=json');
