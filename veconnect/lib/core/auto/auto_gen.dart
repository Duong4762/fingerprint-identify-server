import 'dart:io';


/// Auto generic class size for application
void main() async {
  // path folder exact file
  var pathRootFile = 'lib/gen/';
  Directory directory = Directory(pathRootFile);
  var isExits = await directory.exists();
  if (!isExits) await directory.create();

  var createFile = File('$pathRootFile/app_size.dart');
  var fileExits = await createFile.exists();
  if (fileExits) {
    await createFile.delete();
  }
  await createFile.create();
  var contentFile = await writeContentSize();

  await createFile.writeAsString(contentFile);
}

Future<String> writeContentSize() async {
  var sizeLoop = 150;
  var message = StringBuffer('class AppSize {');
  for (var index = 0; index < sizeLoop; index++) {
    if (index == 0) {
      message.write('\n');
    } else if (index == (sizeLoop - 1)) {
      // Last Row
      message.write('}');
    } else {
      var write =
          '   static const size${index * 4} = ${(index * 4).toDouble()};';
      message.write(write);
      message.write('\n');
    }
  }
  return message.toString();
}
