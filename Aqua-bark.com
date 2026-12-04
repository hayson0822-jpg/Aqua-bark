<!-- 🔒 子網站防盜連與密碼保護代碼（貼在 <head> 標籤內的最上方） -->
<script>
  (function() {
    // 1. 設定直接開啟子網站時的解鎖密碼（可自行修改單引號內的文字）
    const SECRET_PASSWORD = "123123123"; 
    
    // 2. 檢查是否為透過母網站 (aqua-bark.com) 嵌入開啟
    const isFromParent = (window.self !== window.top) && document.referrer.includes("aqua-bark.com");
    
    // 3. 檢查這台裝置是否已經輸入過密碼
    const isUnlocked = sessionStorage.getItem("aquaparty_unlocked") === "true";

    // 如果不是從母網站進來，且還沒解鎖，就要求輸入密碼
    if (!isFromParent && !isUnlocked) {
      // 先隱藏原本網頁內容，防止偷看
      document.documentElement.style.display = "none";
      
      window.addEventListener("DOMContentLoaded", function() {
        const userInput = prompt("🔒 此為 NFC 專屬互動內容，請輸入存取密碼：");
        if (userInput === SECRET_PASSWORD) {
          sessionStorage.setItem("aquaparty_unlocked", "true");
          document.documentElement.style.display = "block";
        } else {
          // 密碼錯誤或按取消，直接踢回母網站
          alert("密碼錯誤，將為您導向官方網站。");
          window.location.replace("https://aqua-bark.com/");
        }
      });
    }
  })();
</script>









<!-- 🪄 母網站 NFC 隱形載入與返回覆蓋代碼（貼在 </body> 標籤的正上方） -->
<script>
  (function() {
    // 檢查網址是否帶有 NFC 專屬參數 (例如 ?nfc=party03)
    const urlParams = new URLSearchParams(window.location.search);
    const nfcTarget = urlParams.get('nfc');

    // 對應的子網站清單（未來有 party04, 05 可以照格式往下加）
    const subSites = {
      'party03': 'https://aquaparty03.vercel.app/'
    };

    if (nfcTarget && subSites[nfcTarget]) {
      // 1. 立刻把網址列洗乾淨，變回純粹的 https://aqua-bark.com/，讓他人無法複製子網站連結
      window.history.replaceState({ page: 'home' }, '', '/');

      // 2. 接著推入一個虛擬歷史紀錄，這樣使用者按手機「返回鍵」時，會觸發返回母網站而不是離開網頁
      window.history.pushState({ page: 'nfc-subsite' }, '', '/');

      // 3. 建立一個滿版透明無邊框的視窗，把子網站蓋在母網站上面
      const iframe = document.createElement('iframe');
      iframe.id = 'nfc-overlay-frame';
      iframe.src = subSites[nfcTarget];
      iframe.style.cssText = 'position:fixed; top:0; left:0; width:100vw; height:100vh; border:none; z-index:999999; background:#000;';
      iframe.allow = 'autoplay; fullscreen; accelerometer; gyroscope';
      
      document.body.appendChild(iframe);
      // 鎖定母網站背景滾動，避免雙重卷軸
      document.body.style.overflow = 'hidden';

      // 4. 監聽手機/瀏覽器的「返回」動作
      window.addEventListener('popstate', function(event) {
        const frame = document.getElementById('nfc-overlay-frame');
        if (frame) {
          // 移除子網站覆蓋層，立刻露出底下的母網站
          frame.remove();
          document.body.style.overflow = '';
        }
      });
    }
  })();
</script>

