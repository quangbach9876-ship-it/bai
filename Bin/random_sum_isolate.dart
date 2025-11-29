import 'dart:async';
import 'dart:isolate';
import 'dart:math';

void main() async {
  // ReceivePort ở main isolate để nhận message từ worker
  final receivePort = ReceivePort();

  // Spawn worker isolate
  final isolate = await Isolate.spawn<_IsolateConfig>(
    _workerMain,
    _IsolateConfig(sendPort: receivePort.sendPort),
  );

  double sum = 0;
  SendPort? workerSendPort;

  print('Main: Isolate started, waiting for messages...');

  await for (final message in receivePort) {
    if (message is SendPort) {
      // Lần đầu, worker gửi SendPort của nó cho main
      workerSendPort = message;
      print('Main: received worker SendPort.');
    } else if (message is double) {
      sum += message;
      print('Main: received $message, current sum = $sum');

      if (sum > 100 && workerSendPort != null) {
        print('Main: sum exceeded 100, sending stop command...');
        workerSendPort!.send('stop');
      }
    } else if (message is String && message == 'done') {
      print('Main: worker reported done. Closing receivePort.');
      receivePort.close();
      isolate.kill(priority: Isolate.immediate);
      break;
    }
  }

  print('Main: program finished.');
}

class _IsolateConfig {
  final SendPort sendPort;

  _IsolateConfig({required this.sendPort});
}

void _workerMain(_IsolateConfig config) {
  final mainSendPort = config.sendPort;
  final random = Random();
  final commandPort = ReceivePort();

  // Gửi SendPort của worker cho main để main có thể gửi lệnh
  mainSendPort.send(commandPort.sendPort);

  Timer? timer;

  void startSending() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final value = random.nextDouble() * 10; // 0..10
      print('Worker: sending $value');
      mainSendPort.send(value);
    });
  }

  startSending();

  commandPort.listen((message) {
    if (message is String && message == 'stop') {
      print('Worker: received stop command, exiting...');
      timer?.cancel();
      // Gửi 'done' cho main rồi thoát isolate
      mainSendPort.send('done');
      Isolate.exit();
    }
  });
}
