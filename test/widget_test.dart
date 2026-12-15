import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:f7_ghi_chu/data/cai_dat.dart';
import 'package:f7_ghi_chu/models/ghi_chu.dart';

void main() {
  test('GhiChu toMap and fromMap round-trip', () {
    final now = DateTime(2026, 12, 15, 14, 5);
    final gc = GhiChu(
      id: 7,
      tieuDe: 'Học sqflite',
      noiDung: 'Kiểm tra bool và DateTime',
      ghim: true,
      capNhatLuc: now,
    );

    final map = gc.toMap();
    expect(map['ghim'], 1);
    expect(map['cap_nhat_luc'], now.millisecondsSinceEpoch);

    final restored = GhiChu.fromMap(map);
    expect(restored.id, 7);
    expect(restored.tieuDe, 'Học sqflite');
    expect(restored.ghim, true);
    expect(restored.capNhatLuc, now);
    expect(restored.thoiGianNgan, '14:05 · 15/12');
  });

  test('CaiDat persists dark mode and sort order', () async {
    SharedPreferences.setMockInitialValues({});
    await CaiDat.instance.khoiTao();

    expect(CaiDat.instance.cheDoToi, false);
    expect(CaiDat.instance.sapXep, KieuSapXep.moiNhat);

    await CaiDat.instance.datCheDoToi(true);
    await CaiDat.instance.datSapXep(KieuSapXep.tieuDe);
    await CaiDat.instance.tangSoLanMo();

    expect(CaiDat.instance.cheDoToi, true);
    expect(CaiDat.instance.sapXep, KieuSapXep.tieuDe);
    expect(CaiDat.instance.soLanMo, 1);
  });
}
