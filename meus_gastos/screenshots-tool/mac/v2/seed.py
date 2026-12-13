#!/usr/bin/env python3
"""Seed demo data (per language, currency-scaled) into the My Expenses macOS container.
    seed.py <lang>   lang in pt en es fr de it ja ko zh ar id tr
"""
import json, plistlib, random, subprocess, sys, datetime, os


ROWS = [
  ("Shopping",       [("groceries", 90, 320), ("market", 45, 130), ("bakery", 12, 38)], 9),
  ("Restaurant",     [("lunch", 28, 62), ("dinner", 75, 190), ("coffee", 14, 32), ("delivery", 38, 95)], 8),
  ("Transport",      [("ride", 14, 46), ("subway", 5, 9), ("parking", 12, 35)], 7),
  ("Home",           [("power", 120, 260), ("internet", 99, 139), ("rent", 1650, 1650), ("water", 68, 130)], 4),
  ("GasStation",     [("gas", 150, 300)], 4),
  ("Drink",          [("drinks", 45, 110)], 3),
  ("Hospital",       [("pharmacy", 25, 120), ("doctor", 180, 350)], 3),
  ("Education",      [("course", 89, 240), ("book", 39, 95)], 2),
  ("Movie",          [("cinema", 32, 68), ("streaming", 19, 55)], 3),
  ("Phone",          [("phone", 55, 79)], 2),
  ("ShoppingBasket", [("monthly", 180, 420), ("cleaning", 45, 110)], 3),
]

T = {
 "pt": dict(groceries="Supermercado", market="Feira da semana", bakery="Padaria", lunch="Almoço", dinner="Jantar fora", coffee="Café da tarde", delivery="Delivery", ride="Uber", subway="Metrô", parking="Estacionamento", power="Conta de luz", internet="Internet", rent="Aluguel", water="Conta de água", gas="Gasolina", drinks="Happy hour", pharmacy="Farmácia", doctor="Consulta", course="Curso online", book="Livro", cinema="Cinema", streaming="Streaming", phone="Plano do celular", monthly="Compras do mês", cleaning="Produtos de limpeza"),
 "en": dict(groceries="Groceries", market="Farmers market", bakery="Bakery", lunch="Lunch", dinner="Dinner out", coffee="Coffee", delivery="Delivery", ride="Rideshare", subway="Subway", parking="Parking", power="Electricity", internet="Internet", rent="Rent", water="Water bill", gas="Gas", drinks="Drinks with friends", pharmacy="Pharmacy", doctor="Doctor visit", course="Online course", book="Book", cinema="Movie night", streaming="Streaming", phone="Phone plan", monthly="Monthly shop", cleaning="Cleaning supplies"),
 "es": dict(groceries="Supermercado", market="Mercado", bakery="Panadería", lunch="Almuerzo", dinner="Cena fuera", coffee="Café", delivery="Comida a domicilio", ride="Taxi", subway="Metro", parking="Estacionamiento", power="Luz", internet="Internet", rent="Alquiler", water="Agua", gas="Gasolina", drinks="Copas con amigos", pharmacy="Farmacia", doctor="Consulta médica", course="Curso online", book="Libro", cinema="Cine", streaming="Streaming", phone="Plan del móvil", monthly="Compra del mes", cleaning="Limpieza"),
 "fr": dict(groceries="Courses", market="Marché", bakery="Boulangerie", lunch="Déjeuner", dinner="Dîner au resto", coffee="Café", delivery="Livraison repas", ride="VTC", subway="Métro", parking="Parking", power="Électricité", internet="Internet", rent="Loyer", water="Eau", gas="Essence", drinks="Apéro entre amis", pharmacy="Pharmacie", doctor="Médecin", course="Cours en ligne", book="Livre", cinema="Cinéma", streaming="Streaming", phone="Forfait mobile", monthly="Courses du mois", cleaning="Produits ménagers"),
 "de": dict(groceries="Supermarkt", market="Wochenmarkt", bakery="Bäckerei", lunch="Mittagessen", dinner="Abendessen", coffee="Kaffee", delivery="Lieferdienst", ride="Taxi", subway="U-Bahn", parking="Parken", power="Strom", internet="Internet", rent="Miete", water="Wasser", gas="Tanken", drinks="Drinks mit Freunden", pharmacy="Apotheke", doctor="Arztbesuch", course="Onlinekurs", book="Buch", cinema="Kino", streaming="Streaming", phone="Handyvertrag", monthly="Monatseinkauf", cleaning="Putzmittel"),
 "it": dict(groceries="Supermercato", market="Mercato", bakery="Panetteria", lunch="Pranzo", dinner="Cena fuori", coffee="Caffè", delivery="Cibo a domicilio", ride="Taxi", subway="Metro", parking="Parcheggio", power="Luce", internet="Internet", rent="Affitto", water="Acqua", gas="Benzina", drinks="Aperitivo", pharmacy="Farmacia", doctor="Visita medica", course="Corso online", book="Libro", cinema="Cinema", streaming="Streaming", phone="Piano telefonico", monthly="Spesa del mese", cleaning="Detersivi"),
 "ja": dict(groceries="スーパー", market="八百屋", bakery="パン屋", lunch="ランチ", dinner="外食", coffee="カフェ", delivery="デリバリー", ride="タクシー", subway="電車", parking="駐車場", power="電気代", internet="ネット代", rent="家賃", water="水道代", gas="ガソリン", drinks="飲み会", pharmacy="薬局", doctor="病院", course="オンライン講座", book="本", cinema="映画", streaming="サブスク", phone="スマホ代", monthly="まとめ買い", cleaning="日用品"),
 "ko": dict(groceries="마트", market="시장", bakery="빵집", lunch="점심", dinner="외식", coffee="카페", delivery="배달", ride="택시", subway="지하철", parking="주차", power="전기요금", internet="인터넷", rent="월세", water="수도요금", gas="주유", drinks="술자리", pharmacy="약국", doctor="병원", course="온라인 강의", book="책", cinema="영화", streaming="구독 서비스", phone="휴대폰 요금", monthly="장보기", cleaning="생활용품"),
 "zh": dict(groceries="超市", market="菜市场", bakery="面包店", lunch="午饭", dinner="聚餐", coffee="咖啡", delivery="外卖", ride="打车", subway="地铁", parking="停车费", power="电费", internet="宽带", rent="房租", water="水费", gas="加油", drinks="朋友小聚", pharmacy="药店", doctor="看医生", course="网课", book="书", cinema="电影", streaming="会员订阅", phone="话费", monthly="月度采购", cleaning="清洁用品"),
 "ar": dict(groceries="سوبرماركت", market="سوق الخضار", bakery="مخبز", lunch="غداء", dinner="عشاء بالخارج", coffee="قهوة", delivery="توصيل طعام", ride="تاكسي", subway="مترو", parking="موقف سيارات", power="فاتورة الكهرباء", internet="إنترنت", rent="الإيجار", water="فاتورة المياه", gas="بنزين", drinks="لقاء مع الأصدقاء", pharmacy="صيدلية", doctor="زيارة الطبيب", course="دورة أونلاين", book="كتاب", cinema="سينما", streaming="اشتراك بث", phone="باقة الجوال", monthly="مشتريات الشهر", cleaning="مواد تنظيف"),
 "id": dict(groceries="Supermarket", market="Pasar", bakery="Toko roti", lunch="Makan siang", dinner="Makan malam di luar", coffee="Kopi", delivery="Pesan antar", ride="Ojek online", subway="KRL", parking="Parkir", power="Listrik", internet="Internet", rent="Sewa kos", water="Air PDAM", gas="Bensin", drinks="Nongkrong", pharmacy="Apotek", doctor="Periksa dokter", course="Kursus online", book="Buku", cinema="Bioskop", streaming="Langganan streaming", phone="Pulsa & paket data", monthly="Belanja bulanan", cleaning="Alat kebersihan"),
 "tr": dict(groceries="Market", market="Pazar", bakery="Fırın", lunch="Öğle yemeği", dinner="Akşam yemeği", coffee="Kahve", delivery="Yemek siparişi", ride="Taksi", subway="Metro", parking="Otopark", power="Elektrik faturası", internet="İnternet", rent="Kira", water="Su faturası", gas="Benzin", drinks="Arkadaşlarla buluşma", pharmacy="Eczane", doctor="Doktor", course="Online kurs", book="Kitap", cinema="Sinema", streaming="Dijital abonelik", phone="Telefon faturası", monthly="Aylık alışveriş", cleaning="Temizlik ürünleri"),
}
FACTOR = {"pt": (1, 0.01), "en": (1, 0.01), "es": (1, 0.01), "fr": (1, 0.01), "de": (1, 0.01), "it": (1, 0.01),
          "ja": (40, 10), "ko": (300, 100), "zh": (2, 0.1), "ar": (1, 0.01), "id": (3000, 500), "tr": (10, 0.5)}
BUDGETS = {"Shopping": 1400.0, "Restaurant": 800.0, "Transport": 450.0,
           "Home": 2600.0, "GasStation": 600.0, "Drink": 320.0}


def rnd(v, step):
    return float(round(round(v / step) * step, 2))


def main(lang):
    """Prints the MG_SHOT_SEED JSON (the debug app writes it into its own prefs)."""
    f, step = FACTOR[lang]
    names = T[lang]
    random.seed(2609)
    now = datetime.datetime.now()
    cards = []

    def add(day, hour, minute):
        cat_id, descs, _w = random.choices(ROWS, weights=[r[2] for r in ROWS])[0]
        key, lo, hi = random.choice(descs)
        when = day.replace(hour=hour, minute=minute, second=0, microsecond=0)
        if when > now:
            when = now - datetime.timedelta(minutes=25)
        cards.append({"amount": rnd(random.uniform(lo, hi) * f, step), "description": names[key],
                      "date": when.isoformat(), "categoryId": cat_id})

    for offset in range(0, 61):
        day = now - datetime.timedelta(days=offset)
        dense = day.month == now.month and day.year == now.year
        count = random.choices([1, 2, 3, 4] if dense else [0, 1, 2, 3], weights=[2, 4, 3, 1])[0]
        used = set()
        for _ in range(count):
            hour = random.choice([h for h in range(8, 22) if h not in used] or [12])
            used.add(hour)
            add(day, hour, random.choice([0, 15, 30, 45]))
    budgets = [{"categoryId": k, "value": rnd(v * f, max(step, 1))} for k, v in BUDGETS.items()]
    print(json.dumps({"cards": cards, "budgets": budgets}, ensure_ascii=False))


if __name__ == "__main__":
    if sys.argv[1] == "--prefill":   # amount + description for the add screen
        lang = sys.argv[2]; f, step = FACTOR[lang]
        print(rnd(186.4 * f, step)); print(T[lang]["groceries"])
    else:
        main(sys.argv[1])
