// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'UmbraWay';

  @override
  String get tabMap => '阴凉地图';

  @override
  String get tabComfort => '舒适度';

  @override
  String get tabSettings => '设置';

  @override
  String get spotAll => '全部';

  @override
  String get spotFountain => '饮水处';

  @override
  String get spotPark => '公园';

  @override
  String get spotBench => '长椅';

  @override
  String get spotShelter => '遮蔽处';

  @override
  String get spotToilet => '公厕';

  @override
  String get spotUnnamed => '避暑点';

  @override
  String get useGps => '使用 GPS';

  @override
  String get refresh => '刷新';

  @override
  String get nowButton => '现在';

  @override
  String get nightShadeAdvice => '日落后 — 街道已全面进入阴凉。';

  @override
  String sidewalkAdvice(String ew, String ns, int pct) {
    return '建议走$ew侧人行道（东西向街道）和$ns侧人行道（南北向街道）· 约 $pct% 阴凉';
  }

  @override
  String get dirNorth => '北';

  @override
  String get dirSouth => '南';

  @override
  String get dirEast => '东';

  @override
  String get dirWest => '西';

  @override
  String sunElevationLabel(int elev) {
    return '太阳高度 $elev°';
  }

  @override
  String walkMinutes(int min) {
    return '步行 $min 分钟';
  }

  @override
  String get navigateExternal => '在地图中导航';

  @override
  String get offlineBadge => '示例 / 缓存数据';

  @override
  String get liveBadge => 'Open-Meteo 实时';

  @override
  String get loadingData => '正在更新阴凉和空气数据...';

  @override
  String get chooseCity => '选择城市';

  @override
  String get modeDogWalk => '遛狗';

  @override
  String get modeRun => '跑步';

  @override
  String get modeStrollerSenior => '婴儿与长者';

  @override
  String get verdictGood => '非常适合外出';

  @override
  String get verdictModerate => '建议沿阴凉处并携带饮水';

  @override
  String get verdictAvoid => '避免正午烈日与高温';

  @override
  String get bestWindowsTitle => '今日最佳时段';

  @override
  String get previewShade => '查看阴凉';

  @override
  String get asphaltTitle => '路面温度与爪垫安全';

  @override
  String get asphaltSunlit => '暴晒沥青';

  @override
  String get asphaltShaded => '阴凉人行道';

  @override
  String get pawSafe => '爪垫安全';

  @override
  String get pawCaution => '注意 — 请先用手背测试路面';

  @override
  String get pawDanger => '烫伤风险！请在阴凉处或草地行走';

  @override
  String get pawRuleHint => '5 秒规则：如果手掌无法在地面停留 5 秒，路面就会烫伤狗狗爪垫。';

  @override
  String get metricTemp => '体感温度';

  @override
  String get metricUv => '紫外线指数';

  @override
  String get metricAqi => '空气质量';

  @override
  String get metricPollen => '花粉';

  @override
  String get uvLow => '低';

  @override
  String get uvModerate => '中等';

  @override
  String get uvHigh => '高';

  @override
  String get uvVeryHigh => '非常高';

  @override
  String get aqiGood => '优';

  @override
  String get aqiModerate => '良';

  @override
  String get aqiPoor => '差';

  @override
  String get pollenNa => '暂无';

  @override
  String get pollenLow => '低';

  @override
  String get pollenModerate => '中等';

  @override
  String get pollenHigh => '高';

  @override
  String get timelineTitle => '24 小时舒适度走势';

  @override
  String get timelineHint => '点击任意柱形预览该时段的阴凉分布';

  @override
  String get nearestRefugesTitle => '最近的避暑点';

  @override
  String get noSpotsMatch => '附近没有匹配的地点。';

  @override
  String get settingsTitle => '设置';

  @override
  String get languageLabel => '语言';

  @override
  String get languageSystem => '跟随系统';

  @override
  String get themeLabel => '外观';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '石灰岩浅色';

  @override
  String get themeDark => '暮色深色';

  @override
  String get unitsTitle => '单位';

  @override
  String get tempUnitLabel => '温度';

  @override
  String get distUnitLabel => '距离';

  @override
  String get openDataTitle => '100% 免费与开放数据';

  @override
  String get openDataBody =>
      '阴凉范围在本地根据 OpenStreetMap 建筑高度计算。天气、紫外线、空气质量和花粉来自 Open-Meteo（无需密钥、无账号、无广告、零追踪）。';

  @override
  String get gpsUnavailable => '无法获取定位 — 当前使用所选城市。';

  @override
  String get searchCityHint => '搜索任意城市';

  @override
  String get searchNoResults => '未找到城市';

  @override
  String get searchThisArea => '搜索此区域';
}
