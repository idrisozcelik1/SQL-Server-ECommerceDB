121. Sipariş detayına fiziksel ürün eklendiğinde ürün stok miktarını otomatik azaltan Trigger yaz.

122. Sipariş detayına eklenen adet stoktan fazlaysa işlemi:

RAISERROR
ROLLBACK

ile iptal et.

123. Dijital ürün sipariş edildiğinde stok miktarının değiştirilmediğinden emin ol.

124. Sipariş detayı silindiğinde fiziksel ürün stoğunu geri artır.

125. Sipariş detayı güncellendiğinde eski adet ile yeni adet arasındaki farkı hesaplayarak stok güncelle.

🔥 Bu çok önemli bir Trigger sorusu.

126. İade durumu Tamamlandı olduğunda ürün stoğunu otomatik artır.

127. Ödeme durumu Başarılı olduğunda sipariş durumunu otomatik olarak Hazırlanıyor yap.

128. Sipariş durumu İptal olduğunda fiziksel ürünlerin stoklarını geri ekleyen Trigger yaz.

129. Kupon kullanım sayısı limitini aşmaya çalışan işlemi engelle.

130. Bir ürünün fiyatı %50'den fazla artırılmak istenirse UPDATE işlemini engelle.