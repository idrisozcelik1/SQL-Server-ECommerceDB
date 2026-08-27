131. Yeni sipariş oluştur:

Sipariş
↓
Sipariş Detayı
↓
Stok Güncelleme
↓
Ödeme

işlemlerinin tamamını tek Transaction içerisinde yap.

132. Stok yetersizse sipariş işleminin tamamını rollback yap.

133. Sipariş oluşturulurken ödeme başarısız olursa siparişi de geri al.

134. Bir müşterinin siparişini başka müşteriye taşıyan Transaction yaz.

135. Bir ürünü başka kategoriye taşıyan Transaction oluştur.

136. İade işlemini Transaction haline getir:

İade oluştur
↓
Ödeme iade
↓
Stok artır
↓
İade tamamlandı

137. Bir siparişin tüm detaylarını silmeden önce Transaction kullan.

138. Birden fazla ürünün stoklarını aynı anda güncelle. Herhangi biri başarısız olursa hepsini rollback yap.

139. TRY/CATCH içerisinde hata mesajını yakala ve uygun şekilde ROLLBACK yap.

140. XACT_STATE() kullanarak Transaction'ın durumunu kontrol eden bir işlem oluştur.