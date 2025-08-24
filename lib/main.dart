import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:fenggu/notifiction_util.dart';
import 'package:fenggu/viewmode/affiche_response.dart';
import 'package:fenggu/viewmode/market_item_detail_response.dart';
import 'package:fenggu/viewmode/market_item_list.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import './fluttertoast_plugin.dart';
import './url_constant.dart';
import 'package:flutter/material.dart';
import './request.dart';
import './global_data.dart';
import 'package:get/get.dart';
import 'package:flutter_background/flutter_background.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';

// 用来控制节流的 Timer
Timer? throttleTimer;
bool _isThrottled = false; // 控制是否在冷却期

// 节流函数
void throttle(Function callback, [int milliseconds = 1500]) {
  if (_isThrottled) {
    return; // 如果处于冷却期，忽略当前的事件
  }

  callback(); // 执行实际的回调

  // 设置冷却期
  _isThrottled = true;
  throttleTimer = Timer(Duration(milliseconds: milliseconds), () {
    _isThrottled = false; // 冷却期结束，允许再次执行
  });
}

var notifiction = NotificationUtil();

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void requestNotificationPermission() async {
  var status = await Permission.notification.status;
  if (!status.isGranted) {
    ToastUtils.showToast('未授权消息通知');
    await Permission.notification.request();
  } else {
    ToastUtils.showToast('已授权消息通知');
  }
}

void setProxy(String proxy) {
  dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: () {
      final client = HttpClient();
      // Config the client.
      client.findProxy = (uri) {
        // Forward all request to proxy "localhost:8888".
        // Be aware, the proxy should went through you running device,
        // not the host platform.
        return 'PROXY $proxy';
      };
      // 跳过证书校验（调试用！）
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      // You can also create a new HttpClient for Dio instead of returning,
      // but a client must being returned here.
      return client;
    },
  );
}

void switchIp() async {
  //获取代理ip
  var d = Dio();
  var ipResponse = await d.get(
    'https://sch.shanchendaili.com/api.html?action=get_ip&key=HUf231bcb13283538491QfIf&time=1&count=1&type=json&only=1',
  );
  var ipResponseS = json.decode(ipResponse.toString());
  print(ipResponseS);
  var proxyList = ipResponseS['list'] as List;
  String proxyS = '${proxyList[0]['sever']}:${proxyList[0]['port']}';
  print(proxyS);
  setProxy(proxyS);
}

Future<void> onNotificationResponse(NotificationResponse response) async {
  final String? payload = response.payload;

  if (payload != null) {
    final Uri uri = Uri.parse(payload);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ToastUtils.showToast('打开支付页面失败，请用户登录账号支付！');
    }
  }
}
String _twoDigits(int n) => n.toString().padLeft(2, '0');
String formatTimestamp(int timestamp, {bool isSeconds = true}) {
  // 如果是秒时间戳，先转换成毫秒
  if (isSeconds) {
    timestamp *= 1000;
  }

  DateTime date = DateTime.fromMillisecondsSinceEpoch(timestamp);
  return "${date.year}-${_twoDigits(date.month)}-${_twoDigits(date.day)} "
         "${_twoDigits(date.hour)}:${_twoDigits(date.minute)}:${_twoDigits(date.second)}";
}

void main() async {
  // Globaldata.token = 'f73b6e04-c4f0-480d-80a1-67ec267ce0b2';
  WidgetsFlutterBinding.ensureInitialized();
  // 初始化通知
  const AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');
  final InitializationSettings initSettings = InitializationSettings(
    android: androidSettings,
  );
  await flutterLocalNotificationsPlugin.initialize(
    initSettings,
    onDidReceiveNotificationResponse: onNotificationResponse,
  );

  // 申请通知权限
  await Permission.notification.request();
  runApp(
    const MaterialApp(
      home: MyHomePage(title: '蜂谷科技'),
      debugShowCheckedModeBanner: false,
    ),
  );
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  void initState() {
    super.initState();
    requestNotificationPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.fromLTRB(8, 8, 8, 20),
          child: Column(
            spacing: 5,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Align(
                alignment: Alignment.topLeft,
                child: Text('登录', style: const TextStyle(fontSize: 16)),
              ),
              // const Verify(),
              const LoginForm(),
              const Buy(),
              const Affiche(),
            ],
          ),
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class Verify extends StatefulWidget {
  const Verify({super.key});

  @override
  State<Verify> createState() => _VerifyState();
}

class _VerifyState extends State<Verify> {
  RxString kami = ''.obs;
  final TextEditingController _kamiController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getPrefs();
  }

  @override
  void dispose() {
    super.dispose();
    _kamiController.dispose();
  }

  getPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    kami.value = prefs.getString('kami') ?? '';
    _kamiController.text = kami.value;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        spacing: 20,
        children: [
          SizedBox(
            width: 200,
            child: TextField(
              controller: _kamiController,
              decoration: const InputDecoration(hintText: '请输入卡密:'),
              onChanged: (value) {
                print(value);
                kami.value = value;
              },
            ),
          ),
          ElevatedButton(
            onPressed: () async {
              print(Globaldata.token);
            },
            child: const Text('验证'),
          ),
        ],
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  RxString account = ''.obs;
  RxString password = ''.obs;
  final TextEditingController _accountController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getPrefs();
  }

  getPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    account.value = prefs.getString('account') ?? '';
    password.value = prefs.getString('password') ?? '';
    _accountController.text = account.value;
    _passwordController.text = password.value;
  }

  Future login() async {
    return dio.post(
      UrlConstant.login,
      data: {'account': account.value, 'password': password.value},
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _accountController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.blue[50],
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          spacing: 8,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  child: TextField(
                    controller: _accountController,
                    decoration: const InputDecoration(hintText: '请输入账号:'),
                    onChanged: (value) {
                      print(value);
                      account.value = value;
                    },
                  ),
                ),
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 200,
                  child: TextField(
                    controller: _passwordController,
                    decoration: const InputDecoration(hintText: '请输入密码:'),
                    onChanged: (value) {
                      print(value);
                      password.value = value;
                    },
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () async {
                var result = await login();
                Map<String, dynamic> map = json.decode(result.toString());
                if (map['code'] == 1) {
                  setState(() {
                    Globaldata.token = map['data']['userinfo']['token'];
                  });
                  final prefs = await SharedPreferences.getInstance();
                  prefs.setString('account', account.value);
                  prefs.setString('password', password.value);
                  ToastUtils.showToast(map['msg']);
                } else {
                  ToastUtils.showToast(map['msg']);
                }
                print(Globaldata.token);
              },
              child: const Text('登录'),
            ),
          ],
        ),
      ),
    );
  }
}

class Affiche extends StatefulWidget {
  const Affiche({super.key});

  @override
  State<Affiche> createState() => _AfficheState();
}

class _AfficheState extends State<Affiche> {
  RxList<Data1> afficheList = <Data1>[].obs;
  late Timer _timer; // 定时器变量
  int afficheNum = 0;

  @override
  void initState() {
    super.initState();
    //进行公告获取
    _initializeBackgroundTask();
    getAffiche();
  }

  @override
  void dispose() {
    super.dispose();
    _timer.cancel(); // 释放定时器，防止内存泄漏
  }

  Future<void> _initializeBackgroundTask() async {
    bool success = await FlutterBackground.initialize();
    if (success) {
      // 在后台运行时开始定时任务
      FlutterBackground.enableBackgroundExecution();
    }
  }

  getAffiche() {
    // 如果定时器已存在并正在运行，先取消再重新启动
    _timer = Timer.periodic(Duration(milliseconds: 1000), (Timer timer) async {
      var response = await dio.post(
        UrlConstant.getAfficheList,
        data: {"page": 1, "category": 0, "list_rows": 5},
        options: Options(headers: {'Token':Globaldata.token})
      );
      // 从响应体中获取数据
      var afficheResponse = AfficheResponse.fromJson(response.data);
      // print(response.data);

      if (afficheResponse.data?.total != afficheNum) {
        afficheList.clear();
        afficheList.value = afficheResponse.data!.data!;
        afficheNum = afficheResponse.data?.total ?? 0;
        Timer(Duration(seconds: 2), () {
          notifiction.showSimpleNotification(
            '新公告',
            "${afficheResponse.data!.data![0].title!} 监控时间:${DateTime.now().toString().split('.').first}\n发布时间：${formatTimestamp(afficheList[0].createtime!)}点我去查看公告",
            'https://h5.new.beevalley.top/#/pages/notice/noticeDetails?id=${afficheList[0].id}',
          );
        });
      }
    });
  }

  Widget afficheItemLayout(index) {
    var affiche = afficheList[index];

    // 确保数据不为空，避免 null 导致错误
    var afficheType = affiche.afficheType ?? '';
    var title = affiche.title ?? '';
    return Container(
      color: Colors.grey,
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Row(
          children: [
            Text(afficheType),
            SizedBox(width: 20),
            Text(title),
            InkWell(
              child: Icon(Icons.open_in_browser),
              onTap: () {
                Uri url = Uri.parse(
                  'https://h5.new.beevalley.top/#/pages/notice/noticeDetails?id=${affiche.id}',
                );
                launchUrl(url, mode: LaunchMode.externalApplication);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: const Text('最新公告', style: TextStyle(fontSize: 16)),
          ),
          SizedBox(
            height: 200,
            child: Obx(
              () => ListView.builder(
                padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                itemCount: afficheList.length,
                itemBuilder: (BuildContext context, int index) {
                  return afficheItemLayout(index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class Buy extends StatefulWidget {
  const Buy({super.key});

  @override
  State<Buy> createState() => _BuyState();
}

class _BuyState extends State<Buy> {
  Timer _timer = Timer.periodic(Duration(seconds: 10), (timer) {}); // 定时器变量
  MarketItem selectedValue = MarketItem(); // 初始值
  RxString state = '待抢购'.obs;
  String payUrl = '';

  @override
  void initState() {
    super.initState();
    // getMarketList();
  }

  getMarketList() async {
    if (Globaldata.token.isEmpty) {
      ToastUtils.showToast('未登录！');
      return;
    }
    var response = await dio.post(
      UrlConstant.getMarketList,
      data: {"goods_type": 2, "page": 1, "list_rows": 10, "series_id": 0},
    );
    var marketList = json.decode(response.toString())['data'];
    List<MarketItem> ls = [];

    for (var item in marketList) {
      // print(item);
      MarketItem temp = MarketItem();
      temp.id = item['id'];
      temp.name = item['name'];
      // //获取每个商品的key,用于抢购
      var response1 = json.decode(
        (await dio.post(
          UrlConstant.getmarketGoodsDetail,
          data: {"id": temp.id.toString(), "type": item['goods_type']},
          options: Options(headers: {"Token": Globaldata.token}),
        )).toString(),
      );
      // temp.key = response1
      temp.key = response1['data']['key'];
      ls.add(temp);
    }
    setState(() {
      Globaldata.marketItemList = ls;
      // print(Globaldata.marketItemList);
      for (var element in Globaldata.marketItemList) {
        print({element.id, element.key, element.name});
      }
    });
  }

  doBuy() async {
    if (Globaldata.token.isEmpty) {
      ToastUtils.showToast('未登录！');
      return;
    }
    if (selectedValue.name.isEmpty) {
      ToastUtils.showToast('未选择抢购商品！');
      return;
    }
    // 如果定时器已存在并正在运行，先取消再重新启动
    _timer.cancel();
    state.value = '正在抢购';
    _timer = Timer.periodic(Duration(milliseconds: 1000), (Timer timer) async {
      try {
        var response = await dio.post(
          UrlConstant.fastOrderNew,
          data: {
            "goods_id": selectedValue.id,
            "key": selectedValue.key,
            "pay_way": "huifu",
          },
          options: Options(headers: {"Token": Globaldata.token}),
        );
        var resS = json.decode(response.toString());
        print(resS);
        if (resS['msg'] == '访问频繁，请稍后后再试!') {
          throttle(switchIp);
          return;
        }
        if (resS['code'] == 0) {
          notifiction.showFailOnGoing(
            '抢购 ${selectedValue.name}',
            '抢购失败 ${resS['msg']} ${DateTime.now().toString()}',
          );
        } else {
          ToastUtils.showToast('抢购成功');
          state.value = '抢购成功';
          _timer.cancel();
          await getPayUrl(resS['data']['order_sn'], resS['data']['order_id']);
          Timer(Duration(seconds: 2), () {
            notifiction.showSimpleNotification(
              '抢购 ${selectedValue.name}',
              '抢购成功 ${DateTime.now().toString()} 点我去支付',
              payUrl,
            );
            notifiction.showFailOnGoing(
              '抢购 ${selectedValue.name}',
              '抢购成功 ${resS['msg']} ${DateTime.now().toString()} 点我去支付',
              payUrl,
            );
          });
        }
      } on DioException catch (e) {
        final errorStr = e.error?.toString() ?? "";

        if (e.error is HandshakeException ||
            errorStr.contains("HandshakeException") ||
            errorStr.contains("Broken pipe")) {
          print('出现网络异常，切换 IP 继续尝试...');
          switchIp();
        }
      }
    });
  }

  cancelBuy() {
    if (Globaldata.token.isEmpty) {
      ToastUtils.showToast('未登录！');
      return;
    }
    if (selectedValue.name.isEmpty) {
      ToastUtils.showToast('未选择抢购商品！');
      return;
    }
    _timer.cancel();
    payUrl = '';
    ToastUtils.showToast('已暂停抢购');
    state.value = '待抢购';
    notifiction.showFailOnGoing('抢购通知', '待抢购');
  }

  getPayUrl(String orderNumber, String orderId) async {
    //提取支付链接
    var res = await dio.post(
      UrlConstant.doPay,
      data: {
        "pay_type": 4,
        "order_number": orderNumber,
        "order_type": 2,
        "pay_way": "huifu",
        "pay_scene": "H5",
        "returnurl":
            "https%3A%2F%2Fh5.new.beevalley.top%2F%23%2Fpages%2Forder%2FdefaultDetail%3Fid%3D$orderId",
      },
      options: Options(headers: {"Token": Globaldata.token}),
    );
    var resS = json.decode(res.toString());
    if (resS['code'] == 1) {
      payUrl = resS['data']['pay']['pay_url'];
    } else {
      ToastUtils.showToast('提取支付链接失败，请登录账号支付！');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('商品', style: TextStyle(fontSize: 16)),
              TextButton(
                onPressed: () {
                  getMarketList();
                },
                child: Text('获取商品信息'),
              ),
            ],
          ),

          SizedBox(
            width: double.infinity,
            height: 200,
            child: ListView.builder(
              itemCount: Globaldata.marketItemList.length,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  width: 300,
                  color: Colors.grey,
                  padding: EdgeInsets.all(20),
                  child: SizedBox(
                    child: Row(
                      spacing: 8,
                      children: [
                        Text(
                          "id: " +
                              Globaldata.marketItemList[index].id.toString(),
                        ),
                        Text(
                          "name: " +
                              Globaldata.marketItemList[index].name.toString(),
                        ),
                        // Text(
                        //   "key: " +
                        //       Globaldata.marketItemList[index].key.toString(),
                        //       style: TextStyle(fontSize: 10),
                        // ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              DropdownButton(
                hint: Text('请选择要抢购的藏品'),
                value: selectedValue.name.isEmpty ? null : selectedValue,
                items:
                    Globaldata.marketItemList.isNotEmpty
                        ? Globaldata.marketItemList.map((MarketItem item) {
                          return DropdownMenuItem<MarketItem>(
                            value: item,
                            child: Text(item.name),
                          );
                        }).toList()
                        : [],
                onChanged: (newValue) {
                  setState(() {
                    selectedValue = newValue! as MarketItem;
                  });
                },
              ),
              TextButton(
                onPressed: () {
                  doBuy();
                },
                child: Text('抢购'),
              ),
              TextButton(
                onPressed: () {
                  cancelBuy();
                },
                child: Text('暂停抢购'),
              ),
            ],
          ),
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            child: Obx(
              () => GestureDetector(
                child: Text('抢购状态：$state (支付成功可点击我去支付)'),
                onTap: () {
                  if (payUrl.isEmpty) {
                    return;
                  }
                  Uri url = Uri.parse(payUrl);
                  launchUrl(url, mode: LaunchMode.externalApplication);
                },
              ),
            ),
          ),
          //抢购选择
        ],
      ),
    );
  }
}
