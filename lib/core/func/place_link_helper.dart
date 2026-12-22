/// رابط الموقع على خرائط Google (بيفتح تطبيق الخرائط إذا موجود)
String placeMapsUrl(double lat, double lng) =>
    'https://www.google.com/maps/search/?api=1&query=$lat,$lng';

/// نص المشاركة: اسم المكان + رابط الموقع
String placeShareText(String name, double lat, double lng) =>
    '$name\n${placeMapsUrl(lat, lng)}';
