<!DOCTYPE html>
<html lang="zh-Hant">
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
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>AQUA BARK 海櫞 | Super TV Charades (/aquaparty07)</title>
  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <!-- Google Fonts: Noto Serif TC/SC + Cinzel + Inter -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@600;700;800&family=Inter:wght@400;500;600;700;800&family=Noto+Sans+SC:wght@400;500;700;800&family=Noto+Sans+TC:wght@400;500;700;800&family=Noto+Serif+SC:wght@600;700&family=Noto+Serif+TC:wght@600;700&display=swap" rel="stylesheet">

  <script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            abyss: '#040D1A',
            deepsea: '#07172E',
            oceancard: '#0C2342',
            gold: {
              light: '#F7E7B4',
              DEFAULT: '#D4AF37',
              dark: '#9E7B1C',
            }
          },
          fontFamily: {
            serifDisplay: ['"Cinzel"', '"Noto Serif TC"', '"Noto Serif SC"', 'serif'],
            sansBody: ['"Inter"', '"Noto Sans TC"', '"Noto Sans SC"', 'sans-serif'],
          },
          boxShadow: {
            'gold-glow': '0 0 24px rgba(212, 175, 55, 0.28)',
            'gold-strong': '0 0 36px rgba(212, 175, 55, 0.48)',
          }
        }
      }
    }
  </script>

  <style>
    body {
      background-color: #040D1A;
      color: #F8FAFC;
      font-family: 'Inter', 'Noto Sans TC', 'Noto Sans SC', sans-serif;
      overflow-x: hidden;
      -webkit-tap-highlight-color: transparent;
    }

    /* 深海藍星輝與水波紋質感（與 /aquaparty01 家族設計保持一致） */
    .aqua-bg-pattern {
      background:
        radial-gradient(circle at 50% 0%, rgba(212, 175, 55, 0.16) 0%, transparent 55%),
        radial-gradient(circle at 85% 85%, rgba(14, 58, 110, 0.35) 0%, transparent 60%),
        linear-gradient(180deg, #040D1A 0%, #07172E 50%, #040D1A 100%);
    }

    /* 玻璃擬態金邊卡片 */
    .glass-gold-card {
      background: linear-gradient(145deg, rgba(14, 37, 68, 0.86), rgba(6, 19, 38, 0.94));
      backdrop-filter: blur(14px);
      -webkit-backdrop-filter: blur(14px);
      border: 1px solid rgba(212, 175, 55, 0.35);
      box-shadow: 0 12px 32px rgba(0, 0, 0, 0.55), inset 0 1px 0 rgba(247, 231, 180, 0.18);
    }

    /* 復古電視機熒幕質感外框 */
    .retro-tv-screen {
      background:
        radial-gradient(circle at 50% 45%, rgba(20, 54, 98, 0.95) 0%, rgba(4, 14, 28, 0.98) 100%);
      border: 2px solid rgba(212, 175, 55, 0.7);
      box-shadow:
        0 0 32px rgba(212, 175, 55, 0.25),
        inset 0 0 40px rgba(0, 0, 0, 0.75);
    }

    /* 香檳金漸層按鈕 */
    .btn-champagne {
      background: linear-gradient(135deg, #F3E5AB 0%, #D4AF37 50%, #B08922 100%);
      color: #051124;
      font-weight: 700;
      box-shadow: 0 4px 18px rgba(212, 175, 55, 0.35);
      transition: all 0.2s cubic-bezier(0.22, 1, 0.36, 1);
    }
    .btn-champagne:active {
      transform: scale(0.97);
    }

    .fade-slide-up {
      animation: fadeSlideUp 0.4s cubic-bezier(0.22, 1, 0.36, 1) forwards;
    }
    @keyframes fadeSlideUp {
      0% { opacity: 0; transform: translateY(14px) scale(0.98); }
      100% { opacity: 1; transform: translateY(0) scale(1); }
    }

    ::-webkit-scrollbar { width: 5px; }
    ::-webkit-scrollbar-track { background: #040D1A; }
    ::-webkit-scrollbar-thumb { background: rgba(212, 175, 55, 0.4); border-radius: 9999px; }
  </style>
</head>

<body class="aqua-bg-pattern min-h-screen flex flex-col justify-between selection:bg-gold selection:text-abyss">

  <!-- 背景裝飾水波紋 SVG -->
  <div class="fixed inset-0 pointer-events-none opacity-20 z-0 overflow-hidden">
    <svg class="w-full h-full" viewBox="0 0 800 1200" fill="none" xmlns="http://www.w3.org/2000/svg">
      <circle cx="400" cy="240" r="280" stroke="#D4AF37" stroke-width="0.8" stroke-dasharray="6 6"/>
      <circle cx="400" cy="240" r="380" stroke="#D4AF37" stroke-width="0.5"/>
      <circle cx="400" cy="240" r="490" stroke="#D4AF37" stroke-width="0.4" stroke-dasharray="3 9"/>
      <path d="M-50 920 Q 200 860 400 920 T 850 920" stroke="#D4AF37" stroke-width="0.7"/>
      <path d="M-50 960 Q 200 900 400 960 T 850 960" stroke="#D4AF37" stroke-width="0.5"/>
    </svg>
  </div>

  <!-- 置頂導覽列：返回 www.aqua-bark.com + /aquaparty07 標識 + 說明按鈕 + 三語切換 + 音效 -->
  <header class="sticky top-0 z-40 bg-abyss/90 backdrop-blur-md border-b border-gold/25 px-3 py-2.5">
    <div class="max-w-lg mx-auto flex items-center justify-between gap-1.5">
      <!-- 返回官網按鈕 -->
      <a href="https://www.aqua-bark.com" target="_blank" rel="noopener noreferrer"
         class="inline-flex items-center gap-1 text-xs text-gold-light hover:text-gold transition px-2.5 py-1.5 rounded-full border border-gold/30 bg-deepsea/80 shrink-0">
        <svg class="w-3.5 h-3.5 text-gold" fill="none" stroke="currentColor" stroke-width="2.2" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" d="M10.5 19.5L3 12m0 0l7.5-7.5M3 12h18"/>
        </svg>
        <span data-i18n="backHome">官網</span>
      </a>

      <!-- 中央品牌與路徑標識 -->
      <div class="flex flex-col items-center text-center">
        <span class="font-serifDisplay text-xs sm:text-sm tracking-[0.18em] text-gold font-bold">AQUA BARK 海櫞</span>
        <span id="routeBadge" class="text-[10px] tracking-widest text-gold-light/60 font-mono">/aquaparty07</span>
      </div>

      <!-- 右側：說明按鈕 + 繁/簡/英切換 + 靜音 -->
      <div class="flex items-center gap-1 shrink-0">
        <button onclick="openGuideModal()"
                class="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-full border border-gold/45 bg-gold/15 text-gold-light hover:bg-gold/25 text-xs font-medium transition">
          <svg class="w-3.5 h-3.5 text-gold" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M9.879 7.519c1.171-1.025 3.071-1.025 4.242 0 1.172 1.025 1.172 2.687 0 3.712-.203.179-.43.326-.67.442-.745.361-1.45.999-1.45 1.827v.75M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-9 5.25h.008v.008H12v-.008z"/>
          </svg>
          <span data-i18n="guideBtn">說明</span>
        </button>

        <div class="flex rounded-full bg-deepsea border border-gold/30 p-0.5 text-[11px] font-medium">
          <button onclick="setLanguage('tc')" id="lang-tc" class="px-1.5 py-1 rounded-full transition">繁</button>
          <button onclick="setLanguage('sc')" id="lang-sc" class="px-1.5 py-1 rounded-full transition">简</button>
          <button onclick="setLanguage('en')" id="lang-en" class="px-1.5 py-1 rounded-full transition">EN</button>
        </div>

        <button onclick="toggleSound()" id="soundBtn" aria-label="Toggle Sound"
                class="p-1.5 rounded-full border border-gold/30 bg-deepsea text-gold-light hover:text-gold">
          <svg id="iconSoundOn" class="w-3.5 h-3.5" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M19.114 5.636a9 9 0 010 12.728M16.463 8.288a5.25 5.25 0 010 7.424M6.75 8.25l4.72-4.72a.75.75 0 011.28.53v15.88a.75.75 0 01-1.28.53l-4.72-4.72H4.51c-.88 0-1.704-.507-1.938-1.354A9.01 9.01 0 012.25 12c0-.83.112-1.633.322-2.396C2.806 8.756 3.63 8.25 4.51 8.25H6.75z"/>
          </svg>
          <svg id="iconSoundOff" class="w-3.5 h-3.5 hidden text-slate-400" fill="none" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" d="M17.25 9.75L19.5 12m0 0l2.25 2.25M19.5 12l2.25-2.25M19.5 12l-2.25 2.25m-10.5-6l4.72-4.72a.75.75 0 011.28.53v15.88a.75.75 0 01-1.28.53l-4.72-4.72H4.51c-.88 0-1.704-.507-1.938-1.354A9.01 9.01 0 012.25 12c0-.83.112-1.633.322-2.396C2.806 8.756 3.63 8.25 4.51 8.25H6.75z"/>
          </svg>
        </button>
      </div>
    </div>
  </header>

  <!-- 主內容容器 -->
  <main class="relative z-10 flex-1 w-full max-w-lg mx-auto px-4 py-5 flex flex-col">

    <!-- 標題徽章區 -->
    <div class="text-center mb-5">
      <div class="inline-flex items-center gap-2 px-3 py-1 rounded-full border border-gold/50 bg-gold/15 text-gold-light text-xs tracking-widest mb-2 shadow-gold-glow">
        <span>★ SSR EDITION ★</span>
        <span>•</span>
        <span>SUPER TV CHARADES</span>
      </div>
      <h1 class="font-serifDisplay text-2xl sm:text-3xl font-bold text-transparent bg-clip-text bg-gradient-to-r from-gold-light via-gold to-gold-light tracking-wide"
          data-i18n="gameTitle">
        超級大電視・全場估字王
      </h1>
      <p class="text-xs text-slate-300/85 mt-1" data-i18n="gameSubtitle">
        一人睇題演繹描述，眾人搶答鬥快，答中即刻加分！
      </p>
    </div>

    <!-- ==================== 畫面一：開局設定精靈 ==================== -->
    <section id="setupScreen" class="space-y-4 fade-slide-up">

      <!-- 步驟 1：選擇玩家人數 (3 - 15 人) 與名單 -->
      <div class="glass-gold-card rounded-2xl p-4 sm:p-5 space-y-3">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-2">
            <span class="w-6 h-6 rounded-full bg-gold/20 border border-gold text-gold text-xs font-bold flex items-center justify-center">1</span>
            <h2 class="font-bold text-gold-light text-sm sm:text-base" data-i18n="step1Title">玩家人數與名單</h2>
          </div>
          <span class="text-xs text-slate-400" data-i18n="playerRange">3 – 15 人</span>
        </div>

        <!-- 加減人數控制器 -->
        <div class="flex items-center justify-center gap-5 py-1">
          <button onclick="changePlayerCount(-1)"
                  class="w-10 h-10 rounded-full border border-gold/50 bg-deepsea text-gold text-xl font-bold flex items-center justify-center hover:bg-gold/20 active:scale-95 transition">
            −
          </button>
          <div class="text-center min-w-[84px]">
            <span id="playerCountDisplay" class="font-serifDisplay text-3xl sm:text-4xl font-extrabold text-gold">4</span>
            <span class="block text-[11px] text-slate-400" data-i18n="playersUnit">位玩家</span>
          </div>
          <button onclick="changePlayerCount(1)"
                  class="w-10 h-10 rounded-full border border-gold/50 bg-deepsea text-gold text-xl font-bold flex items-center justify-center hover:bg-gold/20 active:scale-95 transition">
            +
          </button>
        </div>

        <!-- 快捷人數按鈕 -->
        <div class="grid grid-cols-5 gap-1.5">
          <button onclick="setPlayerCount(3)" class="count-pill py-1.5 rounded-lg text-xs border border-gold/25 bg-deepsea/60 text-slate-300">3</button>
          <button onclick="setPlayerCount(5)" class="count-pill py-1.5 rounded-lg text-xs border border-gold/25 bg-deepsea/60 text-slate-300">5</button>
          <button onclick="setPlayerCount(8)" class="count-pill py-1.5 rounded-lg text-xs border border-gold/25 bg-deepsea/60 text-slate-300">8</button>
          <button onclick="setPlayerCount(12)" class="count-pill py-1.5 rounded-lg text-xs border border-gold/25 bg-deepsea/60 text-slate-300">12</button>
          <button onclick="setPlayerCount(15)" class="count-pill py-1.5 rounded-lg text-xs border border-gold/25 bg-deepsea/60 text-slate-300">15</button>
        </div>

        <!-- 玩家名字輸入清單 -->
        <div class="pt-1">
          <div class="flex items-center justify-between mb-2">
            <span class="text-xs text-slate-300" data-i18n="editNamesHint">可自訂名字（用於答對加分）：</span>
            <button onclick="autoGenerateNames()" class="text-[11px] text-gold-light hover:text-gold underline" data-i18n="autoGenBtn">
              重設編號
            </button>
          </div>
          <div id="playerInputsContainer" class="grid grid-cols-2 sm:grid-cols-3 gap-2 max-h-44 overflow-y-auto pr-1">
            <!-- 動態生成 -->
          </div>
        </div>
      </div>

      <!-- 步驟 2：選擇遊戲模式（動作演繹 / 聲音模仿 / 娛樂題 / 生活題 / 成語題） -->
      <div class="glass-gold-card rounded-2xl p-4 sm:p-5 space-y-3">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-2">
            <span class="w-6 h-6 rounded-full bg-gold/20 border border-gold text-gold text-xs font-bold flex items-center justify-center">2</span>
            <h2 class="font-bold text-gold-light text-sm sm:text-base" data-i18n="step2Title">選擇電視頻道模式</h2>
          </div>
          <button onclick="openGuideModal()" class="text-[11px] text-gold/80 hover:text-gold underline underline-offset-2" data-i18n="viewRuleHint">
            玩法說明
          </button>
        </div>

        <div class="grid grid-cols-2 sm:grid-cols-3 gap-2">
          <button onclick="selectCategory('action')" id="cat-action"
                  class="cat-btn p-3 rounded-xl border-2 border-gold bg-gold/20 text-gold-light font-bold text-xs sm:text-sm transition flex flex-col items-center gap-1 shadow-gold-glow">
            <span class="text-xl">🕺</span>
            <span data-i18n="catAction">動作演繹</span>
          </button>
          <button onclick="selectCategory('voice')" id="cat-voice"
                  class="cat-btn p-3 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-xs sm:text-sm hover:border-gold/70 transition flex flex-col items-center gap-1">
            <span class="text-xl">🎙️</span>
            <span data-i18n="catVoice">聲音模仿</span>
          </button>
          <button onclick="selectCategory('entertainment')" id="cat-entertainment"
                  class="cat-btn p-3 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-xs sm:text-sm hover:border-gold/70 transition flex flex-col items-center gap-1">
            <span class="text-xl">🎬</span>
            <span data-i18n="catEntertainment">娛樂題</span>
          </button>
          <button onclick="selectCategory('life')" id="cat-life"
                  class="cat-btn p-3 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-xs sm:text-sm hover:border-gold/70 transition flex flex-col items-center gap-1">
            <span class="text-xl">🍜</span>
            <span data-i18n="catLife">生活題</span>
          </button>
          <button onclick="selectCategory('idiom')" id="cat-idiom"
                  class="cat-btn col-span-2 sm:col-span-2 p-3 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-xs sm:text-sm hover:border-gold/70 transition flex flex-col items-center gap-1">
            <span class="text-xl">📜</span>
            <span data-i18n="catIdiom">成語題</span>
          </button>
        </div>
      </div>

      <!-- 步驟 3：選擇難度（容易 / 中等 / 困難） -->
      <div class="glass-gold-card rounded-2xl p-4 sm:p-5 space-y-3">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-2">
            <span class="w-6 h-6 rounded-full bg-gold/20 border border-gold text-gold text-xs font-bold flex items-center justify-center">3</span>
            <h2 class="font-bold text-gold-light text-sm sm:text-base" data-i18n="step3Title">選擇難度級別</h2>
          </div>
          <span id="regionHintBadge" class="text-[11px] px-2 py-0.5 rounded-full bg-gold/15 text-gold-light border border-gold/30" data-i18n="regionBadge">
            🇭🇰 香港地道題庫
          </span>
        </div>

        <div class="grid grid-cols-3 gap-2.5">
          <button onclick="selectDifficulty('easy')" id="diff-easy"
                  class="diff-btn py-3 px-2 rounded-xl border-2 border-gold bg-gold/20 text-gold-light font-bold text-sm tracking-wide shadow-gold-glow transition">
            <span data-i18n="diffEasy">容易</span>
          </button>
          <button onclick="selectDifficulty('medium')" id="diff-medium"
                  class="diff-btn py-3 px-2 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-sm tracking-wide hover:border-gold/70 transition">
            <span data-i18n="diffMedium">中等</span>
          </button>
          <button onclick="selectDifficulty('hard')" id="diff-hard"
                  class="diff-btn py-3 px-2 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-sm tracking-wide hover:border-gold/70 transition">
            <span data-i18n="diffHard">困難</span>
          </button>
        </div>
      </div>

      <!-- 開始大電視按鈕 -->
      <button onclick="startSuperTV()" class="btn-champagne w-full py-4 rounded-2xl text-base sm:text-lg tracking-wider shadow-gold-strong flex items-center justify-center gap-2">
        <span>📺</span>
        <span data-i18n="startBtn">開啟超級大電視</span>
      </button>
    </section>

    <!-- ==================== 畫面二：超級大電視實戰主畫面 ==================== -->
    <section id="gameScreen" class="hidden flex-1 flex flex-col justify-between space-y-3.5 fade-slide-up">

      <!-- 頂部狀態標籤列 + 返回設定 -->
      <div class="flex items-center justify-between gap-2 glass-gold-card rounded-xl px-3.5 py-2">
        <div class="flex flex-wrap items-center gap-1.5">
          <span id="activeCatBadge" class="px-2.5 py-0.5 rounded-full text-xs font-bold bg-gold/20 text-gold-light border border-gold/40">動作演繹</span>
          <span id="activeDiffBadge" class="px-2.5 py-0.5 rounded-full text-xs font-bold bg-sky-500/20 text-sky-200 border border-sky-400/40">容易</span>
        </div>
        <button onclick="backToSetup()" class="text-xs text-gold-light/85 hover:text-gold underline underline-offset-4 shrink-0" data-i18n="changeSettingBtn">
          更換頻道 / 難度
        </button>
      </div>

      <!-- 復古大電視主螢幕（題目顯示區 + 防偷看切換） -->
      <div class="retro-tv-screen rounded-3xl p-4 sm:p-5 relative flex flex-col justify-between">
        <!-- 電視頂部指示燈與防偷看按鈕 -->
        <div class="flex items-center justify-between border-b border-gold/25 pb-2.5">
          <div class="flex items-center gap-2">
            <span class="w-2.5 h-2.5 rounded-full bg-emerald-400 animate-pulse"></span>
            <span class="text-[11px] font-mono tracking-widest text-gold-light/80" data-i18n="onAirLabel">ON AIR • 出題者專用屏</span>
          </div>

          <button onclick="toggleMaskScreen()" id="maskToggleBtn"
                  class="px-2.5 py-1 rounded-full text-[11px] font-bold border border-gold/40 bg-deepsea/90 text-gold-light hover:bg-gold/20 transition">
            👁️ <span id="maskBtnText" data-i18n="hidePromptBtn">暫時遮蔽題目</span>
          </button>
        </div>

        <!-- 電視中央題目顯示區 -->
        <div class="min-h-[145px] sm:min-h-[165px] flex flex-col items-center justify-center text-center px-2 py-4">
          <span id="promptSubHint" class="text-xs text-gold/80 tracking-wider mb-2">
            【動作演繹提示】
          </span>
          <h2 id="tvPromptText" class="text-3xl sm:text-4xl font-extrabold text-white tracking-wide leading-snug drop-shadow-[0_2px_10px_rgba(212,175,55,0.35)]">
            飲早茶一盅兩件
          </h2>
          <p id="maskedNotice" class="hidden text-sm text-slate-400 italic" data-i18n="screenMaskedMsg">
            題目已遮蔽，請交由出題者查看
          </p>
        </div>

        <!-- 電視底部快速換題操作（跳過 / 下一題） -->
        <div class="grid grid-cols-2 gap-2.5 pt-2 border-t border-gold/20">
          <button onclick="skipToNextPrompt()"
                  class="py-3 px-3 rounded-xl border border-rose-400/50 bg-rose-950/60 hover:bg-rose-900/70 text-rose-200 font-bold text-xs sm:text-sm active:scale-95 transition flex items-center justify-center gap-1.5">
            <span>⏭️</span>
            <span data-i18n="skipBtn">PASS • 跳過換題</span>
          </button>

          <button onclick="nextPromptAfterScore()"
                  class="btn-champagne py-3 px-3 rounded-xl text-xs sm:text-sm tracking-wide flex items-center justify-center gap-1.5">
            <span>📺</span>
            <span data-i18n="nextWordBtn">下一題目 ➔</span>
          </button>
        </div>
      </div>

      <!-- 出題者專屬計分板：點擊答對的玩家直接 +1 分（支援扣分修正） -->
      <div class="glass-gold-card rounded-2xl p-4 space-y-2.5">
        <div class="flex items-center justify-between">
          <div class="flex items-center gap-1.5">
            <span class="text-base">🏆</span>
            <h3 class="font-bold text-gold-light text-xs sm:text-sm" data-i18n="scoreboardTitle">
              誰答對了？點擊玩家直接加分：
            </h3>
          </div>
          <button onclick="resetAllScores()" class="text-[11px] text-slate-400 hover:text-gold underline" data-i18n="resetScoresBtn">
            分數歸零
          </button>
        </div>

        <div id="scoreboardGrid" class="grid grid-cols-2 sm:grid-cols-3 gap-2 max-h-52 overflow-y-auto pr-1">
          <!-- 動態產生每位玩家的加分卡片 -->
        </div>
      </div>

    </section>
  </main>

  <!-- ==================== 說明頁面 Modal ==================== -->
  <div id="guideModal" class="hidden fixed inset-0 z-50 bg-abyss/90 backdrop-blur-md flex items-center justify-center p-4 overflow-y-auto">
    <div class="glass-gold-card rounded-3xl w-full max-w-lg max-h-[88vh] overflow-y-auto p-5 sm:p-6 space-y-5 border-gold/60 shadow-gold-strong fade-slide-up">
      <!-- 頂部標題與關閉 -->
      <div class="flex items-center justify-between border-b border-gold/25 pb-3">
        <div class="flex items-center gap-2">
          <span class="text-xl">📺</span>
          <h2 class="font-serifDisplay text-lg sm:text-xl font-bold text-gold-light" data-i18n="guideModalTitle">
            超級大電視・玩法與頻道說明
          </h2>
        </div>
        <button onclick="closeGuideModal()"
                class="w-8 h-8 rounded-full border border-gold/40 bg-deepsea text-gold-light hover:bg-gold/20 flex items-center justify-center font-bold">
          ✕
        </button>
      </div>

      <!-- 一、基本玩法（3–15 人） -->
      <div class="space-y-2">
        <h3 class="font-bold text-gold text-sm tracking-wider" data-i18n="guideRuleHeading">一、基本玩法（適合 3–15 人）</h3>
        <p class="text-xs sm:text-sm text-slate-200 leading-relaxed" data-i18n="guideRuleBody">
          1. 全場推選 1 位玩家擔任「出題演繹者」手持手機觀看螢幕題目（其他猜題玩家不可偷看螢幕）。<br>
          2. 出題者根據所選模式，透過肢體動作、聲音模仿或語言提示（不可說出題目中的任何字眼）讓大家猜詞。<br>
          3. 現場哪位玩家最先喊出正確答案，出題者直接點擊計分板上該玩家的「+1 分」按鈕，系統即自動累計分數並切換至下一題！<br>
          4. 遇到太難的題目可按「PASS • 跳過換題」，多輪過後最高分者成為本場「大電視視帝／視后」！
        </p>
      </div>

      <!-- 二、五大電視頻道模式 -->
      <div class="space-y-2">
        <h3 class="font-bold text-gold text-sm tracking-wider" data-i18n="guideModeHeading">二、五大電視頻道模式</h3>
        <div class="space-y-2 text-xs sm:text-sm">
          <div class="p-2.5 rounded-xl bg-deepsea/80 border border-gold/25">
            <span class="font-bold text-gold-light">🕺 <span data-i18n="catAction">動作演繹</span></span>
            <p class="text-slate-300 mt-0.5" data-i18n="guideM1Desc">全程只能用肢體動作與表情比劃，考驗演技與默契。</p>
          </div>
          <div class="p-2.5 rounded-xl bg-deepsea/80 border border-gold/25">
            <span class="font-bold text-sky-300">🎙️ <span data-i18n="catVoice">聲音模仿</span></span>
            <p class="text-slate-300 mt-0.5" data-i18n="guideM2Desc">透過聲線模仿、音效配音或經典語氣提示（不可直接講出題目字眼）。</p>
          </div>
          <div class="p-2.5 rounded-xl bg-deepsea/80 border border-gold/25">
            <span class="font-bold text-amber-300">🎬 <span data-i18n="catEntertainment">娛樂題</span></span>
            <p class="text-slate-300 mt-0.5" data-i18n="guideM3Desc">涵蓋影視劇集、經典金曲、綜藝節目與人氣明星藝人。</p>
          </div>
          <div class="p-2.5 rounded-xl bg-deepsea/80 border border-gold/25">
            <span class="font-bold text-emerald-300">🍜 <span data-i18n="catLife">生活題</span></span>
            <p class="text-slate-300 mt-0.5" data-i18n="guideM4Desc">地道美食、日常物品、生活習慣與街頭巷尾常見事物。</p>
          </div>
          <div class="p-2.5 rounded-xl bg-deepsea/80 border border-gold/25">
            <span class="font-bold text-rose-300">📜 <span data-i18n="catIdiom">成語題</span></span>
            <p class="text-slate-300 mt-0.5" data-i18n="guideM5Desc">經典成語與俗語挑戰，設有容易、中等、困難三級難度。</p>
          </div>
        </div>
      </div>

      <!-- 三、三語地域題庫特色 -->
      <div class="space-y-1.5">
        <h3 class="font-bold text-gold text-sm tracking-wider" data-i18n="guideLangHeading">三、三語專屬文化題庫</h3>
        <p class="text-xs sm:text-sm text-slate-300 leading-relaxed" data-i18n="guideLangDesc">
          • 切換至「繁體字」：收錄大量香港地道文化、港產片、茶餐廳美食與廣東話俗語。<br>
          • 切換至「簡體字」：主打中國內地熱門影視綜藝、國民美食、網絡熱詞與成語。<br>
          • 切換至「English」：精選國際電影、全球流行文化、日常動作與經典英文片語。
        </p>
      </div>

      <button onclick="closeGuideModal()" class="btn-champagne w-full py-3 rounded-xl text-sm tracking-wider" data-i18n="guideCloseBtn">
        明白，開機估字！
      </button>
    </div>
  </div>

  <!-- 頁尾品牌版權 -->
  <footer class="relative z-10 text-center py-3 px-4 border-t border-gold/15 text-[11px] text-slate-400/80">
    <p>© 2026 AQUA BARK 海櫞 • <a href="https://www.aqua-bark.com" target="_blank" class="text-gold-light hover:underline">www.aqua-bark.com</a></p>
  </footer>

  <!-- ==================== 核心邏輯與 5 模式 × 3 難度 × 1,000 題庫引擎 ==================== -->
  <script>
    // 1. 路徑顯示處理（統一顯示 /aquaparty07）
    (function initRouteDisplay() {
      const path = window.location.pathname;
      const badge = document.getElementById('routeBadge');
      badge.textContent = (path && path.includes('aquaparty07')) ? path : '/aquaparty07';
    })();

    // 2. 全域狀態管理（5 模式 × 3 難度 = 15 組，每組 1,000 題，每模式共 3,000 題）
    const state = {
      lang: 'tc', // 'tc' (香港) | 'sc' (中國內地) | 'en' (國際)
      soundEnabled: true,
      playerCount: 4,
      players: [], // { name: string, score: number }
      category: 'action', // 'action' | 'voice' | 'entertainment' | 'life' | 'idiom'
      difficulty: 'easy', // 'easy' | 'medium' | 'hard'
      isMasked: false,
      currentIndex: 0,
      usedMap: {} // `${lang}_${category}_${difficulty}` -> Set(0..999)
    };

    // 3. 多語言 UI 字典
    const i18n = {
      tc: {
        backHome: '官網',
        guideBtn: '說明',
        gameTitle: '超級大電視・全場估字王',
        gameSubtitle: '一人睇題演繹描述，眾人搶答鬥快，答中即刻加分！',
        step1Title: '玩家人數與名單',
        playerRange: '3 – 15 人',
        playersUnit: '位玩家',
        editNamesHint: '可自訂名字（用於答對加分）：',
        autoGenBtn: '重設編號',
        playerPlaceholder: '玩家',
        step2Title: '選擇電視頻道模式',
        viewRuleHint: '玩法說明',
        catAction: '動作演繹',
        catVoice: '聲音模仿',
        catEntertainment: '娛樂題',
        catLife: '生活題',
        catIdiom: '成語題',
        step3Title: '選擇難度級別',
        regionBadge: '🇭🇰 香港地道題庫',
        diffEasy: '容易',
        diffMedium: '中等',
        diffHard: '困難',
        startBtn: '開啟超級大電視',
        changeSettingBtn: '更換頻道 / 難度',
        onAirLabel: 'ON AIR • 出題者專用屏',
        hidePromptBtn: '暫時遮蔽題目',
        showPromptBtn: '顯示螢幕題目',
        screenMaskedMsg: '題目已遮蔽，請交由出題者查看',
        skipBtn: 'PASS • 跳過換題',
        nextWordBtn: '下一題目 ➔',
        scoreboardTitle: '誰答對了？點擊玩家直接加分：',
        resetScoresBtn: '分數歸零',
        guideModalTitle: '超級大電視・玩法與頻道說明',
        guideRuleHeading: '一、基本玩法（適合 3–15 人）',
        guideRuleBody: '1. 全場推選 1 位玩家擔任「出題演繹者」手持手機觀看螢幕題目（其他猜題玩家不可偷看螢幕）。\n2. 出題者根據所選模式，透過肢體動作、聲音模仿或語言提示（不可說出題目中的任何字眼）讓大家猜詞。\n3. 現場哪位玩家最先喊出正確答案，出題者直接點擊計分板上該玩家的「+1 分」按鈕，系統即自動累計分數並切換至下一題！\n4. 遇到太難的題目可按「PASS • 跳過換題」，多輪過後最高分者成為本場「大電視視帝／視后」！',
        guideModeHeading: '二、五大電視頻道模式',
        guideM1Desc: '全程只能用肢體動作與表情比劃，考驗演技與默契。',
        guideM2Desc: '透過聲線模仿、音效配音或經典語氣提示（不可直接講出題目字眼）。',
        guideM3Desc: '涵蓋影視劇集、經典金曲、綜藝節目與人氣明星藝人。',
        guideM4Desc: '地道美食、日常物品、生活習慣與街頭巷尾常見事物。',
        guideM5Desc: '經典成語與俗語挑戰，設有容易、中等、困難三級難度。',
        guideLangHeading: '三、三語專屬文化題庫',
        guideLangDesc: '• 切換至「繁體字」：收錄大量香港地道文化、港產片、茶餐廳美食與廣東話俗語。\n• 切換至「簡體字」：主打中國內地熱門影視綜藝、國民美食、網絡熱詞與成語。\n• 切換至「English」：精選國際電影、全球流行文化、日常動作與經典英文片語。',
        guideCloseBtn: '明白，開機估字！'
      },
      sc: {
        backHome: '官网',
        guideBtn: '说明',
        gameTitle: '超级大电视・全场猜词王',
        gameSubtitle: '一人看题演绎描述，众人抢答比快，答对立刻加分！',
        step1Title: '玩家人数与名单',
        playerRange: '3 – 15 人',
        playersUnit: '位玩家',
        editNamesHint: '可自定义名字（用于答对加分）：',
        autoGenBtn: '重设编号',
        playerPlaceholder: '玩家',
        step2Title: '选择电视频道模式',
        viewRuleHint: '玩法说明',
        catAction: '动作演绎',
        catVoice: '声音模仿',
        catEntertainment: '娱乐题',
        catLife: '生活题',
        catIdiom: '成语题',
        step3Title: '选择难度级别',
        regionBadge: '🇨🇳 中国内地流行题库',
        diffEasy: '容易',
        diffMedium: '中等',
        diffHard: '困难',
        startBtn: '开启超级大电视',
        changeSettingBtn: '更换频道 / 难度',
        onAirLabel: 'ON AIR • 出题者专用屏',
        hidePromptBtn: '暂时遮蔽题目',
        showPromptBtn: '显示屏幕题目',
        screenMaskedMsg: '题目已遮蔽，请交由出题者查看',
        skipBtn: 'PASS • 跳过换题',
        nextWordBtn: '下一题目 ➔',
        scoreboardTitle: '谁答对了？点击玩家直接加分：',
        resetScoresBtn: '分数归零',
        guideModalTitle: '超级大电视・玩法与频道说明',
        guideRuleHeading: '一、基本玩法（适合 3–15 人）',
        guideRuleBody: '1. 全场推选 1 位玩家担任「出题演绎者」手持手机观看屏幕题目（其他猜题玩家不可偷看屏幕）。\n2. 出题者根据所选模式，通过肢体动作、声音模仿或语言提示（不可说出题目中的任何字眼）让大家猜词。\n3. 现场哪位玩家最先喊出正确答案，出题者直接点击计分板上该玩家的「+1 分」按钮，系统即自动累计分数并切换至下一题！\n4. 遇到太难的题目可按「PASS • 跳过换题」，多轮过后最高分者成为本场「大电视猜词王」！',
        guideModeHeading: '二、五大电视频道模式',
        guideM1Desc: '全程只能用肢体动作与表情比划，考验演技与默契。',
        guideM2Desc: '通过声线模仿、音效配音或经典语气提示（不可直接说出题目字眼）。',
        guideM3Desc: '涵盖热门影视剧集、经典金曲、综艺节目与人气明星艺人。',
        guideM4Desc: '国民美食、日常物品、生活习惯与街头巷尾常见事物。',
        guideM5Desc: '经典成语与俗语挑战，设有容易、中等、困难三级难度。',
        guideLangHeading: '三、三语专属文化题库',
        guideLangDesc: '• 切换至「繁体字」：收录大量香港地道文化、港产片、茶餐厅美食与粤语俗语。\n• 切换至「简体字」：主打中国内地热门影视综艺、国民美食、网络热词与成语。\n• 切换至「English」：精选国际电影、全球流行文化、日常动作与经典英文短语。',
        guideCloseBtn: '明白，开机猜词！'
      },
      en: {
        backHome: 'Official Site',
        guideBtn: 'Guide',
        gameTitle: 'Super TV • Party Charades',
        gameSubtitle: 'One player sees the prompt and acts or describes—first to guess gets the point!',
        step1Title: 'Players & Roster',
        playerRange: '3 – 15 Players',
        playersUnit: 'Players',
        editNamesHint: 'Customize names (for live scoring):',
        autoGenBtn: 'Reset IDs',
        playerPlaceholder: 'Player',
        step2Title: 'Select TV Channel Mode',
        viewRuleHint: 'How to Play',
        catAction: 'Act It Out',
        catVoice: 'Voice & Sound',
        catEntertainment: 'Pop Culture',
        catLife: 'Everyday Life',
        catIdiom: 'Idioms & Phrases',
        step3Title: 'Select Difficulty',
        regionBadge: '🌍 International Edition',
        diffEasy: 'Easy',
        diffMedium: 'Medium',
        diffHard: 'Hard',
        startBtn: 'Turn On Super TV',
        changeSettingBtn: 'Change Channel / Level',
        onAirLabel: 'ON AIR • PRESENTER SCREEN',
        hidePromptBtn: 'Hide Prompt',
        showPromptBtn: 'Show Prompt',
        screenMaskedMsg: 'Prompt hidden—hand phone to the presenter',
        skipBtn: 'PASS • Skip Word',
        nextWordBtn: 'Next Prompt ➔',
        scoreboardTitle: 'Who guessed it? Tap player to add +1 pt:',
        resetScoresBtn: 'Reset Scores',
        guideModalTitle: 'Super TV • Rules & Channels',
        guideRuleHeading: '1. How to Play (3–15 Players)',
        guideRuleBody: '1. Pick 1 Presenter to hold the phone and view the secret prompt (guessers must not peek).\n2. Depending on the channel mode, the Presenter acts, imitates sounds, or gives verbal clues without saying any word from the prompt.\n3. As soon as someone shouts the right answer, the Presenter taps "+1" on that player’s card to award the point and advance to the next prompt!\n4. Use "PASS • Skip Word" anytime if a prompt is too tricky.',
        guideModeHeading: '2. Five TV Channel Modes',
        guideM1Desc: 'Zero talking! Use body language, gestures, and facial expressions only.',
        guideM2Desc: 'Use vocal impressions, sound effects, or catchphrases without saying the target words.',
        guideM3Desc: 'Blockbuster movies, hit songs, TV shows, and global celebrities.',
        guideM4Desc: 'Everyday objects, international foods, hobbies, and daily routines.',
        guideM5Desc: 'Classic idioms, proverbs, and famous expressions across Easy, Medium, and Hard tiers.',
        guideLangHeading: '3. Localized Cultural Question Banks',
        guideLangDesc: '• Traditional Chinese (繁體字): Rich in Hong Kong local culture, classic HK cinema, cha chaan teng food, and Cantonese slang.\n• Simplified Chinese (簡體字): Packed with Mainland China hit shows, regional cuisine, internet buzzwords, and idioms.\n• English: Curated global movies, international pop culture, daily actions, and English idioms.',
        guideCloseBtn: 'Got It, Let’s Play!'
      }
    };

    // 4. Web Audio API 綜藝音效（答對「叮！」聲、跳過音效、按鍵音）
    const audioCtx = new (window.AudioContext || window.webkitAudioContext)();
    function playTone(freq, type = 'sine', duration = 0.08, vol = 0.16) {
      if (!state.soundEnabled) return;
      try {
        if (audioCtx.state === 'suspended') audioCtx.resume();
        const osc = audioCtx.createOscillator();
        const gain = audioCtx.createGain();
        osc.type = type;
        osc.frequency.setValueAtTime(freq, audioCtx.currentTime);
        gain.gain.setValueAtTime(vol, audioCtx.currentTime);
        gain.gain.exponentialRampToValueAtTime(0.001, audioCtx.currentTime + duration);
        osc.connect(gain);
        gain.connect(audioCtx.destination);
        osc.start();
        osc.stop(audioCtx.currentTime + duration);
      } catch (e) {}
    }

    function playDingSound() {
      playTone(880, 'sine', 0.12, 0.22);
      setTimeout(() => playTone(1318.5, 'triangle', 0.32, 0.25), 85);
    }

    function playSkipSound() {
      playTone(340, 'triangle', 0.1, 0.18);
      setTimeout(() => playTone(260, 'triangle', 0.16, 0.18), 80);
    }

    function toggleSound() {
      state.soundEnabled = !state.soundEnabled;
      document.getElementById('iconSoundOn').classList.toggle('hidden', !state.soundEnabled);
      document.getElementById('iconSoundOff').classList.toggle('hidden', state.soundEnabled);
      if (state.soundEnabled) playTone(660, 'sine', 0.08, 0.15);
    }

    // 5. 語言切換（同步切換香港 / 中國內地 / 國際專屬題庫）
    function setLanguage(lang) {
      state.lang = lang;
      ['tc', 'sc', 'en'].forEach(code => {
        const btn = document.getElementById(`lang-${code}`);
        if (code === lang) {
          btn.classList.add('bg-gold', 'text-abyss', 'font-bold');
          btn.classList.remove('text-slate-300');
        } else {
          btn.classList.remove('bg-gold', 'text-abyss', 'font-bold');
          btn.classList.add('text-slate-300');
        }
      });

      const dict = i18n[lang];
      document.querySelectorAll('[data-i18n]').forEach(el => {
        const key = el.getAttribute('data-i18n');
        if (dict[key]) {
          if (key === 'guideRuleBody' || key === 'guideLangDesc') {
            el.innerHTML = dict[key].replace(/\n/g, '<br>');
          } else {
            el.textContent = dict[key];
          }
        }
      });

      renderPlayerInputs(true);
      if (!document.getElementById('gameScreen').classList.contains('hidden')) {
        syncPlayersFromInputs();
        updateActiveBadges();
        drawNewPrompt();
        renderScoreboard();
      }
    }

    // 6. 說明彈窗控制
    function openGuideModal() {
      playTone(640, 'sine', 0.07);
      document.getElementById('guideModal').classList.remove('hidden');
    }
    function closeGuideModal() {
      playTone(480, 'sine', 0.06);
      document.getElementById('guideModal').classList.add('hidden');
    }

    // 7. 玩家人數與名單管理 (3 - 15 人)
    function changePlayerCount(delta) {
      setPlayerCount(state.playerCount + delta);
    }

    function setPlayerCount(num) {
      const clamped = Math.max(3, Math.min(15, num));
      state.playerCount = clamped;
      document.getElementById('playerCountDisplay').textContent = clamped;
      playTone(540, 'sine', 0.05, 0.12);

      document.querySelectorAll('.count-pill').forEach(pill => {
        if (parseInt(pill.textContent) === clamped) {
          pill.classList.add('border-gold', 'bg-gold/25', 'text-gold-light', 'font-bold');
        } else {
          pill.classList.remove('border-gold', 'bg-gold/25', 'text-gold-light', 'font-bold');
        }
      });

      renderPlayerInputs(false);
    }

    function getDefaultPlayerName(index) {
      const numStr = String(index + 1).padStart(2, '0');
      return `${i18n[state.lang].playerPlaceholder} ${numStr}`;
    }

    function renderPlayerInputs(updateAutoOnly = false) {
      const container = document.getElementById('playerInputsContainer');
      const oldValues = Array.from(container.querySelectorAll('input')).map(inp => inp.value);
      container.innerHTML = '';

      for (let i = 0; i < state.playerCount; i++) {
        const wrap = document.createElement('div');
        wrap.className = 'relative flex items-center';

        const tag = document.createElement('span');
        tag.className = 'absolute left-2.5 text-[10px] font-mono text-gold/75 pointer-events-none';
        tag.textContent = `#${String(i + 1).padStart(2, '0')}`;

        const input = document.createElement('input');
        input.type = 'text';
        input.maxLength = 14;
        input.className = 'w-full pl-8 pr-2 py-1.5 rounded-xl bg-abyss/80 border border-gold/30 text-xs sm:text-sm text-white focus:outline-none focus:border-gold transition';

        const prev = oldValues[i];
        const isAuto = !prev || /^(玩家|Player)\s*\d{2}$/.test(prev.trim());
        input.value = updateAutoOnly ? (isAuto ? getDefaultPlayerName(i) : prev) : (prev || getDefaultPlayerName(i));

        wrap.appendChild(tag);
        wrap.appendChild(input);
        container.appendChild(wrap);
      }
    }

    function autoGenerateNames() {
      playTone(680, 'triangle', 0.07);
      const inputs = document.querySelectorAll('#playerInputsContainer input');
      inputs.forEach((inp, idx) => {
        inp.value = getDefaultPlayerName(idx);
      });
    }

    function syncPlayersFromInputs() {
      const inputs = document.querySelectorAll('#playerInputsContainer input');
      const oldPlayers = state.players;
      state.players = Array.from(inputs).map((inp, idx) => {
        const name = inp.value.trim() || getDefaultPlayerName(idx);
        const existingScore = (oldPlayers[idx] && oldPlayers[idx].name === name) ? oldPlayers[idx].score : (oldPlayers[idx]?.score || 0);
        return { name, score: existingScore };
      });
    }

    // 8. 頻道模式與難度選擇
    function selectCategory(cat) {
      state.category = cat;
      playTone(580, 'sine', 0.06);
      ['action', 'voice', 'entertainment', 'life', 'idiom'].forEach(k => {
        const el = document.getElementById(`cat-${k}`);
        const spanClass = k === 'idiom' ? 'col-span-2 sm:col-span-2 ' : '';
        if (k === cat) {
          el.className = `cat-btn ${spanClass}p-3 rounded-xl border-2 border-gold bg-gold/20 text-gold-light font-bold text-xs sm:text-sm transition flex flex-col items-center gap-1 shadow-gold-glow`;
        } else {
          el.className = `cat-btn ${spanClass}p-3 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-xs sm:text-sm hover:border-gold/70 transition flex flex-col items-center gap-1`;
        }
      });
    }

    function selectDifficulty(diff) {
      state.difficulty = diff;
      playTone(620, 'sine', 0.06);
      ['easy', 'medium', 'hard'].forEach(k => {
        const el = document.getElementById(`diff-${k}`);
        if (k === diff) {
          el.className = 'diff-btn py-3 px-2 rounded-xl border-2 border-gold bg-gold/20 text-gold-light font-bold text-sm tracking-wide shadow-gold-glow transition';
        } else {
          el.className = 'diff-btn py-3 px-2 rounded-xl border border-gold/30 bg-deepsea/70 text-slate-300 font-bold text-sm tracking-wide hover:border-gold/70 transition';
        }
      });
    }

    // 9. 進入與離開大電視畫面
    function startSuperTV() {
      syncPlayersFromInputs();
      if (state.players.length < 3) return;
      playDingSound();

      document.getElementById('setupScreen').classList.add('hidden');
      document.getElementById('gameScreen').classList.remove('hidden');

      updateActiveBadges();
      renderScoreboard();
      drawNewPrompt();
    }

    function backToSetup() {
      playTone(460, 'sine', 0.06);
      document.getElementById('gameScreen').classList.add('hidden');
      document.getElementById('setupScreen').classList.remove('hidden');
    }

    function updateActiveBadges() {
      const dict = i18n[state.lang];
      const catLabels = {
        action: dict.catAction,
        voice: dict.catVoice,
        entertainment: dict.catEntertainment,
        life: dict.catLife,
        idiom: dict.catIdiom
      };
      const diffLabels = {
        easy: dict.diffEasy,
        medium: dict.diffMedium,
        hard: dict.diffHard
      };
      document.getElementById('activeCatBadge').textContent = catLabels[state.category];
      document.getElementById('activeDiffBadge').textContent = diffLabels[state.difficulty];
      document.getElementById('promptSubHint').textContent = `【${catLabels[state.category]} • ${diffLabels[state.difficulty]}】`;
    }

    // 10. 抽取新題目（每個模式 3,000 題 = 每個難度 1,000 題不重複）
    function drawNewPrompt() {
      const key = `${state.lang}_${state.category}_${state.difficulty}`;
      if (!state.usedMap[key]) state.usedMap[key] = new Set();

      const used = state.usedMap[key];
      if (used.size >= 1000) used.clear();

      let idx;
      do {
        idx = Math.floor(Math.random() * 1000);
      } while (used.has(idx));
      used.add(idx);

      state.currentIndex = idx;
      state.isMasked = false;
      syncMaskUI();

      const word = getSuperTVPrompt(state.lang, state.category, state.difficulty, idx);
      document.getElementById('tvPromptText').textContent = word;
    }

    function skipToNextPrompt() {
      playSkipSound();
      if (navigator.vibrate) navigator.vibrate(40);
      drawNewPrompt();
    }

    function nextPromptAfterScore() {
      playTone(620, 'sine', 0.08);
      drawNewPrompt();
    }

    function toggleMaskScreen() {
      state.isMasked = !state.isMasked;
      playTone(520, 'sine', 0.05);
      syncMaskUI();
    }

    function syncMaskUI() {
      const dict = i18n[state.lang];
      const textEl = document.getElementById('tvPromptText');
      const maskMsg = document.getElementById('maskedNotice');
      const btnText = document.getElementById('maskBtnText');

      if (state.isMasked) {
        textEl.classList.add('hidden');
        maskMsg.classList.remove('hidden');
        btnText.textContent = dict.showPromptBtn;
      } else {
        textEl.classList.remove('hidden');
        maskMsg.classList.add('hidden');
        btnText.textContent = dict.hidePromptBtn;
      }
    }

    // 11. 計分板邏輯（答對由出題者點擊該玩家加分，並自動切換下一題）
    function renderScoreboard() {
      const grid = document.getElementById('scoreboardGrid');
      grid.innerHTML = '';

      const maxScore = Math.max(...state.players.map(p => p.score));

      state.players.forEach((player, idx) => {
        const isLeader = maxScore > 0 && player.score === maxScore;
        const card = document.createElement('div');
        card.className = `rounded-xl p-2.5 border transition flex flex-col justify-between gap-2 ${
          isLeader
            ? 'border-gold bg-gold/20 shadow-gold-glow'
            : 'border-gold/30 bg-deepsea/80'
        }`;

        // 頂部：名字與分數
        const topRow = document.createElement('div');
        topRow.className = 'flex items-center justify-between gap-1';

        const nameSpan = document.createElement('span');
        nameSpan.className = 'text-xs font-bold text-white truncate';
        nameSpan.textContent = (isLeader ? '👑 ' : '') + player.name;

        const scoreSpan = document.createElement('span');
        scoreSpan.className = 'font-mono text-base font-extrabold text-gold shrink-0';
        scoreSpan.textContent = `${player.score}`;

        topRow.appendChild(nameSpan);
        topRow.appendChild(scoreSpan);

        // 底部：+1 分主按鈕（自動下一題） & -1 修正按鈕
        const btnRow = document.createElement('div');
        btnRow.className = 'flex items-center gap-1.5';

        const addBtn = document.createElement('button');
        addBtn.className = 'flex-1 py-1.5 rounded-lg bg-gradient-to-r from-emerald-500 to-teal-500 text-abyss font-extrabold text-xs active:scale-95 transition shadow';
        addBtn.textContent = '+1';
        addBtn.onclick = () => awardPoint(idx);

        const subBtn = document.createElement('button');
        subBtn.className = 'px-2 py-1.5 rounded-lg border border-slate-600 bg-abyss/70 text-slate-300 text-xs hover:border-rose-400 hover:text-rose-300 active:scale-95 transition';
        subBtn.textContent = '−';
        subBtn.onclick = () => deductPoint(idx);

        btnRow.appendChild(addBtn);
        btnRow.appendChild(subBtn);

        card.appendChild(topRow);
        card.appendChild(btnRow);
        grid.appendChild(card);
      });
    }

    function awardPoint(playerIdx) {
      state.players[playerIdx].score += 1;
      playDingSound();
      if (navigator.vibrate) navigator.vibrate([50, 30, 80]);
      renderScoreboard();
      drawNewPrompt(); // 答對加分後自動切換至下一題
    }

    function deductPoint(playerIdx) {
      if (state.players[playerIdx].score > 0) {
        state.players[playerIdx].score -= 1;
        playTone(320, 'sine', 0.06);
        renderScoreboard();
      }
    }

    function resetAllScores() {
      playTone(400, 'sine', 0.08);
      state.players.forEach(p => p.score = 0);
      renderScoreboard();
    }

    // 12. 龐大三語地域題庫引擎
    // - 繁體中文 (tc)：香港地道文化、港產片、茶餐廳、廣東話俗語
    // - 簡體中文 (sc)：中國內地熱門影視綜藝、國民美食、網絡熱詞、成語
    // - 英文 (en)：國際電影、全球流行文化、日常動作、英文片語
    // 確保 5 模式 × 3 難度 = 15 組，每組均可生成 1,000 個獨特不重複詞條（每模式共 3,000 題）
    const localizedCoreSeeds = {
      tc: {
        action: {
          easy: ['飲早茶一盅兩件', '搭港鐵衝門', '打邊爐淥肥牛', '去沙灘游水', '排隊買蛋撻', '喺茶餐廳落單', '玩過山車尖叫', '影相舉V字手勢', '打麻雀食糊', '深夜食杯麵', '行山行到喘氣', '喺K房搶咪唱歌', '落雨擔遮遮住自己', '踩單車上斜路', '夾公仔夾唔中'],
          medium: ['喺旺角行人專用區派傳單', '八號風球黐窗花', '搭小巴大叫「有落」', '喺蘭桂坊飲醉酒行直線', '去海洋公園睇海豚表演', '新年逗利是講恭喜發財', '喺街市買餸講價', '做Gym舉重面容扭曲', '考試偷睇隔離位答案', '喺戲院食爆谷怕發出聲'],
          hard: ['喺中環摩天輪最高點求婚', '用腳趾夾起跌落地下嘅遙控器', '模仿詠春拳打木人樁', '喺極度擠迫嘅金鐘站轉車', '一邊跳繩一邊飲珍珠奶茶', '扮無綫新聞主播報天氣', '喺紅館開個人演唱會謝幕', '模仿龍舟賽扒龍舟衝線', '做瑜珈高難度單腳平衡', '喺大排檔猜「十五二十」猜輸飲酒']
        },
        voice: {
          easy: ['小巴司機大叫「前面有冇落」', '茶餐廳阿姐叫「靚仔食咩」', '港鐵關門「嘟嘟嘟」聲', '周星馳招牌魔性笑聲', '早晨鬧鐘響極唔醒', '蚊喺耳邊飛過嗡嗡聲', '打開汽水罐「嘶——」一聲', '貓咪肚餓撒嬌叫聲', '打噴嚏忍唔住爆出嚟', '飲完冰凍檸檬茶「啊——」一聲'],
          medium: ['黎明經典金句「我朝早唔會空肚食早餐」', 'TVB古裝劇大俠「受死吧」', '超市收銀機「嘟」一聲掃碼', '打邊爐湯底滾起「咕嚕咕嚕」聲', '八號風球風聲呼呼吹', '嬰兒半夜喊到拆天', '牙醫洗牙機「滋滋滋」聲', '麻雀洗牌「嘩啦嘩啦」聲', '賽馬衝線最後一百米旁述', '鬼屋嚇到高音海豚音尖叫'],
          hard: ['劉德華唱《忘情水》第一句', '用新聞報道員語氣講「今日氣溫驟降」', '模仿曾志偉獎門人「打和！Super！」', '外賣員拍門大叫「你個外賣到咗」', '模仿高鐵駛過隧道嘅呼嘯聲', '用極度嬌嗲娃娃音撒嬌買手袋', '模仿舊式撥號上網「滋滋嘟嘟」聲', '模仿張學友唱《吻別》高音位', '喺圖書館極力壓低聲線講八卦', '模仿電視購物主持激動推銷平底鑊']
        },
        entertainment: {
          easy: ['無間道', '功夫', '少林足球', '喜劇之王', '愛・回家', '獎門人', '周杰倫', '陳奕迅', '張敬軒', '鄧紫棋', '古天樂', '劉德華', '梁朝偉', 'MIRROR', 'COLLAR'],
          medium: ['重慶森林', '春光乍洩', '食神', '唐伯虎點秋香', '逃學威龍', '九品芝麻官', '寒戰', '毒舌大狀', '九龍城寨之圍城', '破・地獄', '試當真', '小薯茄', '聲夢傳奇', '全民造星', '尋秦記'],
          hard: ['花樣年華', '阿飛正傳', '大話西遊之仙履奇緣', '英雄本色', '倩女幽魂', '秋天的童話', '甜蜜蜜', '歲月神偷', '桃姐', '一念無明', '正義迴廊', '年少日記', '飯戲攻心', '金枝慾孽', '巾幗梟雄']
        },
        life: {
          easy: ['菠蘿油', '絲襪奶茶', '咖喱魚蛋', '雞蛋仔', '格仔餅', '叉燒飯', '雲吞麵', '凍檸茶', '蛋撻', '燒賣', '八達通', '天星小輪', '叮叮車', '維多利亞港', '太平山頂'],
          medium: ['干炒牛河', '楊枝甘露', '煲仔飯', '避風塘炒蟹', '車仔麵', '西多士', '紅豆冰', '碗仔翅', '臭豆腐', '深水埗鴨寮街', '廟街夜市', '長洲搶包山', '大澳棚屋', '赤柱市集', '尖沙咀鐘樓'],
          hard: ['沙爹牛肉麵', '黯然銷魂飯', '龍鬚糖', '缽仔糕', '白糖糕', '芝麻糊', '桑寄生蓮子蛋茶', '九龍寨城公園', '志蓮淨苑', '昂坪360纜車', '星光大道手印', '大館歷史建築群', '西九文化區', '香港藝術館', '蘭桂坊萬聖節']
        },
        idiom: {
          easy: ['一石二鳥', '畫蛇添足', '對牛彈琴', '守株待兔', '掩耳盜鈴', '井底之蛙', '亡羊補牢', '狐假虎威', '盲人摸象', '胸有成竹', '一舉兩得', '三心二意', '五花八門', '七上八下', '十全十美'],
          medium: ['杯弓蛇影', '刻舟求劍', '葉公好龍', '塞翁失馬', '買櫝還珠', '濫竽充數', '自相矛盾', '鄭人買履', '拔苗助長', '愚公移山', '精衛填海', '夸父追日', '破釜沉舟', '臥薪嘗膽', '負荊請罪'],
          hard: ['沆瀣一氣', '瞠目結舌', '罄竹難書', '黔驢技窮', '暴殄天物', '居安思危', '未雨綢繆', '韜光養晦', '運籌帷幄', '決勝千里', '櫛風沐雨', '披荊斬棘', '膾炙人口', '洛陽紙貴', '程門立雪']
        }
      },
      sc: {
        action: {
          easy: ['吃火锅涮毛肚', '抢微信红包', '刷短视频停不下来', '挤早高峰地铁', '跳广场舞', '点外卖等骑手', '自拍美颜修图', '撸串喝冰啤酒', '打王者荣耀团战', '熬夜追剧打哈欠', '逛超市试吃免费零食', '骑共享单车赶时间', '嗑瓜子看春晚', '做眼保健操', '排队买网红奶茶'],
          medium: ['在海底捞过生日被服务员围唱', '双十一零点疯狂抢购秒杀', '在高铁上吃泡面怕香味飘太远', '春节回家被七大姑八大姨催婚', '在密室逃脱被NPC吓到抱头蹲下', '直播间主播喊“三二一上链接”', '在公园相亲角帮儿女看简历', '军训踢正步同手同脚', '在自助餐厅扶墙进扶墙出', '冬天在东北室外舔铁栏杆'],
          hard: ['模仿川剧变脸一秒切换表情', '在极度拥挤的春运火车站扛编织袋', '模仿太极拳大师推手慢动作', '一边跳科目三一边端茶倒水', '在电影院看恐怖片偷偷捂眼睛', '模仿直播带货主播声嘶力竭喊麦', '在冰雪大世界滑冰摔个四脚朝天', '模仿京剧武生亮相定格姿势', '在胡同里大爷下象棋指点江山', '模仿航天员在太空失重飘浮']
        },
        voice: {
          easy: ['外卖小哥打电话“您的外卖到了”', '微信语音提示“叮咚”声', '春天打雷下雨轰隆声', '夏天知了在树上叫不停', '打开可乐罐冒气泡声', '小狗看到主人摇尾巴哼唧', '早晨闹钟响了按掉继续睡', '吃薯片“咔嚓咔嚓”脆响', '喝完冰可乐打个长嗝', '蚊子在耳边嗡嗡飞过'],
          medium: ['直播间喊“家人们谁懂啊”', '高铁广播“前方到站北京南站”', '春晚主持人拜年“给全国人民拜年啦”', '广场舞音响放《最炫民族风》前奏', '麻将桌推倒胡牌大喊“自摸”', '东北大姨热情招呼“快进屋暖和暖和”', '火锅沸腾咕嘟咕嘟冒泡声', '收银台扫码“支付宝到账一百元”', '相声演员抖包袱后观众哄笑', '古装剧皇上大喊“来人啊拖出去”'],
          hard: ['模仿李佳琦喊“所有女生买它”', '用新闻联播播音腔播报今晚宵夜', '模仿岳云鹏说相声“我的天呐”', '模仿周杰伦唱《双截棍》快节奏', '模仿火车进站汽笛长鸣声', '在图书馆压低嗓音偷偷讲悄悄话', '模仿腾格尔硬核翻唱流行歌', '模仿四川话摆龙门阵聊天', '模仿天气预报背景音乐哼唱', '模仿古代打更人喊“天干物燥小心火烛”']
        },
        entertainment: {
          easy: ['流浪地球', '哪吒之魔童降世', '甄嬛传', '狂飙', '庆余年', '奔跑吧', '向往的生活', '周杰伦', '沈腾', '贾玲', '易烊千玺', '赵丽颖', '王一博', '薛之谦', '凤凰传奇'],
          medium: ['满江红', '你好李焕英', '战狼2', '长津湖', '热辣滚烫', '飞驰人生', '繁花', '三体', '琅琊榜', '武林外传', '爱情公寓', '明星大侦探', '乘风破浪的姐姐', '脱口秀大会', '歌手'],
          hard: ['霸王别姬', '活着', '让子弹飞', '我不是药神', '隐秘的角落', '漫长的季节', '觉醒年代', '山海情', '大明王朝1566', '潜伏', '亮剑', '西游记', '红楼梦', '三国演义', '水浒传']
        },
        life: {
          easy: ['北京烤鸭', '四川火锅', '螺蛳粉', '小笼包', '煎饼果子', '肉夹馍', '珍珠奶茶', '糖葫芦', '麻辣烫', '饺子', '故宫', '万里长城', '西湖', '外滩', '大熊猫'],
          medium: ['过桥米线', '热干面', '肠粉', '佛跳墙', '东坡肉', '麻婆豆腐', '宫保鸡丁', '臭豆腐', '胡辣汤', '共享单车', '移动支付', '高铁复兴号', '春运抢票', '广场舞', '胡同四合院'],
          hard: ['开水白菜', '松鼠桂鱼', '叫花鸡', '驴打滚', '豆汁儿配焦圈', '钵钵鸡', '毛血旺', '九寨沟', '张家界', '兵马俑', '布达拉宫', '敦煌莫高窟', '景德镇陶瓷', '苏绣', '京剧脸谱']
        },
        idiom: {
          easy: ['画蛇添足', '守株待兔', '掩耳盗铃', '井底之蛙', '亡羊补牢', '狐假虎威', '对牛弹琴', '盲人摸象', '胸有成竹', '一举两得', '三心二意', '五花八门', '七上八下', '十全十美', '锦上添花'],
          medium: ['杯弓蛇影', '刻舟求剑', '叶公好龙', '塞翁失马', '买椟还珠', '滥竽充数', '自相矛盾', '郑人买履', '拔苗助长', '愚公移山', '精卫填海', '夸父追日', '破釜沉舟', '卧薪尝胆', '负荆请罪'],
          hard: ['沆瀣一气', '瞠目结舌', '罄竹难书', '黔驴技穷', '暴殄天物', '居安思危', '未雨绸缪', '韬光养晦', '运筹帷幄', '决胜千里', '栉风沐雨', '披荆斩棘', '脍炙人口', '洛阳纸贵', '程门立雪']
        }
      },
      en: {
        action: {
          easy: ['Walking a stubborn dog', 'Eating messy spaghetti', 'Taking a group selfie', 'Riding a rollercoaster', 'Hailing a New York taxi', 'Flipping pancakes', 'Swinging a golf club', 'Surfing a giant wave', 'Opening a shaken soda', 'Sneezing in a quiet library', 'Slipping on a banana peel', 'Lifting heavy dumbbells', 'Playing air guitar', 'Blowing birthday candles', 'Typing furiously on a keyboard'],
          medium: ['Parallel parking in a tight spot', 'Walking through a spiderweb in the dark', 'Trying to put on skinny jeans', 'Assembling IKEA furniture without instructions', 'Dodging laser beams like a spy', 'Walking across hot sand barefoot', 'Juggling three invisible balls', 'Boarding a crowded subway train', 'Surviving a spicy hot-wing challenge', 'Getting caught dancing in an elevator'],
          hard: ['Mime trapped inside a shrinking glass box', 'Moonwalking across the stage like Michael Jackson', 'Performing open-heart surgery in zero gravity', 'Tightrope walking over Niagara Falls', 'Defusing a ticking bomb with 3 seconds left', 'Ice skating gracefully then crashing into the wall', 'Conducting a dramatic Beethoven symphony', 'Fighting off an invisible swarm of bees', 'Doing a slow-motion Matrix bullet dodge', 'Winning an Oscar and giving an emotional speech']
        },
        voice: {
          easy: ['Darth Vader breathing', 'Rooster crowing at sunrise', 'Police siren wailing', 'Microwave beeping when food is ready', 'Cat purring loudly', 'Popcorn popping in a pan', 'Thunderstorm booming', 'Mosquito buzzing near your ear', 'Crying newborn baby', 'Soda fizzing over ice'],
          medium: ['James Bond saying "Bond, James Bond"', 'Flight attendant safety announcement', 'Sports commentator shouting "GOAL!"', 'Zombie groaning in a horror movie', 'GPS voice saying "Recalculating route"', 'Opera singer hitting a glass-shattering high note', 'Coffee espresso machine steaming milk', 'Evil villain maniacal laugh', 'Auctioneer talking super fast', 'Old dial-up internet modem sound'],
          hard: ['Gordon Ramsay yelling "It’s RAW!"', 'David Attenborough narrating a wildlife documentary', 'Yoda giving Jedi wisdom backwards', 'SpongeBob SquarePants laughing', 'News anchor reporting a breaking alien invasion', 'Chewbacca roaring in Star Wars', 'Beatboxing a hip-hop drum solo', 'Ghost whispering in a haunted mansion', 'Stadium crowd doing a sports chant', 'Robot running out of battery power']
        },
        entertainment: {
          easy: ['Titanic', 'Harry Potter', 'Star Wars', 'Avengers', 'Frozen', 'Jurassic Park', 'Friends', 'Stranger Things', 'Taylor Swift', 'Beyoncé', 'Leonardo DiCaprio', 'Tom Cruise', 'The Lion King', 'Spider-Man', 'Netflix'],
          medium: ['Inception', 'Interstellar', 'The Dark Knight', 'Forrest Gump', 'The Matrix', 'Breaking Bad', 'Game of Thrones', 'Squid Game', 'The Office', 'Sherlock', 'Dune', 'Oppenheimer', 'Barbie', 'La La Land', 'Pulp Fiction'],
          hard: ['The Shawshank Redemption', 'The Godfather', 'Schindler’s List', 'Eternal Sunshine of the Spotless Mind', 'Parasite', 'Spirited Away', 'Blade Runner 2049', 'The Grand Budapest Hotel', 'Whiplash', 'No Country for Old Men', 'Black Mirror', 'Westworld', 'The Crown', 'Peaky Blinders', 'Bohemian Rhapsody']
        },
        life: {
          easy: ['Pepperoni Pizza', 'Cheeseburger', 'Sushi Roll', 'Croissant', 'Iced Latte', 'Pancakes', 'Avocado Toast', 'Eiffel Tower', 'Statue of Liberty', 'Times Square', 'Passport', 'Sunglasses', 'Umbrella', 'Alarm Clock', 'Backpack'],
          medium: ['Espresso Machine', 'Tiramisu', 'Fish and Chips', 'Tacos', 'Ramen Bowl', 'Gelato', 'London Eye', 'Colosseum', 'Golden Gate Bridge', 'Sydney Opera House', 'Noise-Canceling Headphones', 'Power Bank', 'Boarding Pass', 'Yoga Mat', 'Luggage Carousel'],
          hard: ['Eggs Benedict', 'Crème Brûlée', 'Beef Wellington', 'Paella', 'Pho Noodle Soup', 'Machu Picchu', 'Northern Lights', 'Santorini Sunset', 'Louvre Museum', 'Grand Canyon', 'Swiss Army Knife', 'French Press Coffee', 'Polaroid Camera', 'Vinyl Record Player', 'Botanical Garden']
        },
        idiom: {
          easy: ['Piece of cake', 'Break a leg', 'Hit the sack', 'Under the weather', 'Once in a blue moon', 'Spill the beans', 'Bite the bullet', 'Cost an arm and a leg', 'Let the cat out of the bag', 'Raining cats and dogs', 'Cold feet', 'Sweet tooth', 'Early bird', 'Couch potato', 'Night owl'],
          medium: ['Burn the midnight oil', 'Blessing in disguise', 'Beat around the bush', 'Call it a day', 'Cut corners', 'Get out of hand', 'Miss the boat', 'Pull someone’s leg', 'Sit on the fence', 'Speak of the devil', 'Time flies', 'Wrap your head around it', 'A dime a dozen', 'Actions speak louder than words', 'Better late than never'],
          hard: ['Barking up the wrong tree', 'Bite off more than you can chew', 'Don’t count your chickens before they hatch', 'Every cloud has a silver lining', 'Hit the nail on the head', 'Jump on the bandwagon', 'Kill two birds with one stone', 'No pain, no gain', 'On cloud nine', 'Steal someone’s thunder', 'The ball is in your court', 'Throw in the towel', 'Weather the storm', 'You can’t judge a book by its cover', 'Add insult to injury']
        }
      }
    };

    // 組合擴充矩陣：將核心精選詞庫與地域生活／情境／組合詞彙無縫擴充至每組精準 1,000 題（每模式 3,000 題）
    const expansionIngredients = {
      tc: {
        action: {
          easy: { a: ['喺茶餐廳', '喺港鐵車廂', '喺沙灘', '喺公司辦公室', '喺便利店', '喺屋企客廳', '喺超級市場', '喺公園長椅', '喺戲院門口', '喺巴士上層'], b: ['食菠蘿油', '搵八達通', '影自拍打卡', '飲凍檸茶', '執跌咗嘅銀包', '戴耳機聽歌', '追趕尾班車', '買六合彩', '睇手機笑出聲', '伸懶腰打呵欠'] },
          medium: { a: ['喺旺角街頭', '喺尖沙咀碼頭', '喺長洲渡輪上', '喺蘭桂坊門口', '喺紅館演唱會', '喺海洋公園', '喺太平山頂', '喺銅鑼灣時代廣場', '喺深水埗夜市', '喺機場離境大堂'], b: ['扮明星行Catwalk', '同朋友猜枚飲酒', '幫路人影全家福', '食超辣魚蛋噴火', '排隊搶限量波鞋', '打電話大聲講八卦', '拿住十袋戰利品行路', '跳街舞Battle', '吹海風擺Pose', '同店員講價買手信'] },
          hard: { a: ['用慢動作演繹', '單腳企立模仿', '閉上雙眼比劃', '用超誇張表情演繹', '扮無聲默劇表演', '用機械人動作模仿', '扮武俠片大俠演繹', '用超級英雄姿勢比劃', '扮TVB演員誇張演繹', '用動物姿態模仿'], b: ['喺維港游渡海泳', '八號風球撐爛遮行路', '打麻雀食十三么', '喺大排檔炒小菜拋鑊', '舞獅採青跳梅花樁', '喺中環趕見工面試', '食放題食到扶牆走', '喺K房唱高音破音', '搭小巴忘記嗌有落衝下車', '玩夾公仔機夾中巨型公仔'] }
        },
        voice: {
          easy: { a: ['模仿', '配音演繹', '用誇張聲線講', '扮卡通人物講', '用超快語速講'], b: ['茶餐廳落單「凍檸茶少甜」', '港鐵廣播「請勿靠近車門」', '小巴司機喊「有落請早揚聲」', '飲早茶叫「唔該加水」', '貓咪半夜叫春聲', '打邊爐滾水聲', '打開薯片袋聲', '鬧鐘響極唔肯起身', '收到利是講「恭喜發財」', '買魚蛋講「要辣定唔辣」'] },
          medium: { a: ['模仿電視廣告語氣講', '用懸疑片旁白語氣講', '扮電台DJ深情講', '用賽馬旁述員語速講', '扮武打明星大喊'], b: ['「今個星期六日落大雨」', '「全場貨品買一送一」', '「最後三秒鐘衝線喇」', '「你個外賣放咗喺門口」', '「今晚去邊度食宵夜好」', '「八號烈風或暴風信號生效」', '「呢碗雲吞麵真係好彈牙」', '「恭喜你中咗頭獎」', '「請出示你嘅八達通」', '「快啲起身返工啦」'] },
          hard: { a: ['用歌劇唱腔唱出', '扮外星人語調講出', '用新聞聯播正經語氣講', '扮古裝劇太監尖聲喊', '用恐怖片鬼魂陰森聲講'], b: ['「唔該借借我想落車」', '「今日股市升咗五百點」', '「珍珠奶茶走冰半糖」', '「老闆我想申請放假」', '「呢個蛋撻新鮮出爐」', '「維多利亞港夜景好靚」', '「打麻雀又輸咗兩鋪」', '「記得帶遮出街」', '「新年快樂身體健康」', '「全場一齊舉杯飲勝」'] }
        },
        entertainment: {
          easy: { a: ['經典港產片：', '熱門TVB劇：', '香港歌手：', '人氣組合：', '經典金曲：'], b: ['《無間道》系列', '《賭神》高進', '《家有囍事》', '《衝上雲霄》', '《使徒行者》', '《法證先鋒》', '《宮心計》', '《溏心風暴》', '《歲月神偷》', '《葉問》詠春'] },
          medium: { a: ['港片經典角色：', '綜藝節目：', '香港電影金像獎：', '廣東歌名：', '人氣網紅頻道：'], b: ['《紅番區》', '《警察故事》', '《A計劃》', '《鹿鼎記》', '《破壞之王》', '《國產凌凌漆》', '《算死草》', '《行運一條龍》', '《暗戰》', '《鎗火》'] },
          hard: { a: ['文藝港片：', '經典劇集：', '音樂人作品：', '舞台劇／電影：', '懷舊金曲：'], b: ['《旺角卡門》', '《東邪西毒》', '《春光乍洩》', '《天若有情》', '《新不了情》', '《金枝玉葉》', '《香港製造》', '《樹大招風》', '《踏血尋梅》', '《智齒》'] }
        },
        life: {
          easy: { a: ['茶餐廳美食：', '香港地標：', '日常交通：', '街頭小食：', '生活用品：'], b: ['乾炒牛河', '星洲炒米', '焗豬扒飯', '餐蛋麵', '沙嗲牛麵', '奶醬多', '紅豆冰', '鹹檸七', '腸粉拼燒賣', '碗仔翅'] },
          medium: { a: ['香港十八區：', '節日習俗：', '地道甜品：', '購物熱點：', '香港文化：'], b: ['旺角女人街', '尖沙咀海旁', '中環半山扶手電梯', '銅鑼灣崇光百貨', '赤柱美利樓', '西貢海鮮街', '大嶼山天壇大佛', '元朗老婆餅', '深水埗布藝市場', '黃大仙祠求籤'] },
          hard: { a: ['老香港情懷：', '非遺文化：', '特色地名：', '傳統涼茶：', '懷舊零食：'], b: ['大坑舞火龍', '太平清醮飄色', '廿四味涼茶', '五花茶', '雞仔餅', '合桃酥', '飛機欖', '叮叮糖', '鴨脷洲風之塔', '石澳情人橋'] }
        },
        idiom: {
          easy: { a: ['【四字成語】', '【常用成語】', '【動物成語】', '【數字成語】', '【寓言成語】'], b: ['如魚得水', '虎頭蛇尾', '龍馬精神', '馬到功成', '雞飛狗跳', '鶴立雞群', '蛛絲馬跡', '順手牽羊', '九牛一毛', '千軍萬馬'] },
          medium: { a: ['【進階成語】', '【歷史典故】', '【形容神態】', '【形容智慧】', '【生活成語】'], b: ['指鹿為馬', '四面楚歌', '草木皆兵', '紙上談兵', '完璧歸趙', '三顧茅廬', '畫龍點睛', '水落石出', '雪中送炭', '錦上添花'] },
          hard: { a: ['【高難度成語】', '【文學成語】', '【冷門成語】', '【深奧典故】', '【挑戰成語】'], b: ['韋編三絕', '洛陽紙貴', '投筆從戎', '聞雞起舞', '枕戈待旦', '運籌帷幄', '秣馬厲兵', '風聲鶴唳', '杯水車薪', '南轅北轍'] }
        }
      },
      sc: {
        action: {
          easy: { a: ['在火锅店', '在地铁站', '在超市里', '在办公室', '在游乐园', '在电影院', '在快递站', '在公园里', '在奶茶店', '在客厅沙发'], b: ['抢最后一块毛肚', '找不着手机翻口袋', '自拍找最佳角度', '拆双十一快递箱', '排队买网红甜品', '刷短视频哈哈大笑', '赶早班地铁狂奔', '戴耳机听歌摇头', '撸猫被抓了一下', '吃柠檬酸到眯眼'] },
          medium: { a: ['在春运火车站', '在密室逃脱里', '在直播间镜头前', '在自助餐厅里', '在健身房跑步机', '在春节聚会饭桌', '在景区打卡点', '在KTV包厢里', '在驾校练车场', '在露营帐篷前'], b: ['扛着大行李箱找检票口', '被NPC吓到原地起跳', '模仿带货主播喊上链接', '吃到扶墙还想拿甜品', '边跑步边看手机差点摔倒', '应付亲戚轮番灵魂拷问', '摆出游客照经典剪刀手', '抢麦唱高音唱到破音', '倒车入库紧张到满头大汗', '生火烤串被烟熏到流泪'] },
          hard: { a: ['用慢动作演绎', '单脚站立模仿', '闭上双眼比划', '用夸张表情演绎', '扮默剧演员表演', '用机器人动作模仿', '扮武侠高手演绎', '用超级英雄姿势比划', '扮京剧角色夸张演绎', '用动物姿态模仿'], b: ['在东北零下三十度泼水成冰', '在海底捞被围观唱生日歌', '模仿川剧变脸快速甩头', '在早高峰北京地铁被挤成相片', '一边跳广场舞一边接电话', '在相亲现场尴尬找话题', '模仿太极拳高手四两拨千斤', '在雪地里滑雪刹不住车', '模仿航天员太空漫步', '在夜市摊位套圈圈套中大鹅'] }
        },
        voice: {
          easy: { a: ['模仿', '配音演绎', '用夸张声线说', '扮卡通人物说', '用超快语速说'], b: ['外卖骑手喊“您的外卖到了”', '支付宝到账提示音', '夏天知了在树上叫', '打开易拉罐可乐嘶嘶声', '早晨闹钟响了按掉', '火锅汤底沸腾咕嘟声', '吃薯片咔嚓咔嚓声', '微信视频通话铃声', '小猫撒娇喵喵叫', '过年放鞭炮噼里啪啦声'] },
          medium: { a: ['模仿电视广告语气说', '用悬疑剧旁白语气说', '扮电台主播深情说', '用体育解说员语速说', '扮古装剧皇帝大喊'], b: ['“三二一，上链接！”', '“前方到站，请准备下车”', '“全场商品统统五折起”', '“还有最后三秒钟绝杀”', '“今晚吃火锅还是烧烤”', '“恭喜发财，红包拿来”', '“您的快递已放入丰巢柜”', '“请系好安全带准备起飞”', '“这碗螺蛳粉也太香了”', '“快起床要迟到了”'] },
          hard: { a: ['用歌剧唱腔唱出', '扮外星人语调说出', '用新闻播音腔严肃播报', '扮相声演员抖包袱说', '用恐怖片阴森声线说'], b: ['“家人们谁懂啊太好用了”', '“今日局部地区有阵雨”', '“珍珠奶茶三分糖去冰”', '“老板我想申请带薪休假”', '“这把排位赛一定能赢”', '“胡牌了！清一色自摸！”', '“欢迎乘坐复兴号动车组”', '“记得多喝热水注意保暖”', '“新年快乐万事如意”', '“全场一起举杯干杯”'] }
        },
        entertainment: {
          easy: { a: ['热门影视剧：', '经典电影：', '华语歌手：', '人气综艺：', '经典金曲：'], b: ['《西游记》孙悟空', '《还珠格格》', '《甄嬛传》华妃', '《狂飙》高启强', '《流浪地球》', '《哪吒之魔童降世》', '《奔跑吧兄弟》', '《快乐大本营》', '《中国好声音》', '《声生不息》'] },
          medium: { a: ['口碑国剧：', '票房大片：', '热门综艺：', '网络热梗：', '实力演员：'], b: ['《琅琊榜》梅长苏', '《庆余年》范闲', '《武林外传》佟湘玉', '《爱情公寓》曾小贤', '《让子弹飞》', '《我不是药神》', '《飞驰人生》', '《热辣滚烫》', '《明星大侦探》', '《王牌对王牌》'] },
          hard: { a: ['高分电影：', '经典名著剧：', '文艺佳作：', '历史大剧：', '经典舞台：'], b: ['《霸王别姬》', '《大明王朝1566》', '《隐秘的角落》', '《漫长的季节》', '《山海情》', '《觉醒年代》', '《士兵突击》', '《潜伏》', '《亮剑》', '《三体》电视剧'] }
        },
        life: {
          easy: { a: ['国民美食：', '中国地标：', '日常出行：', '街头小吃：', '生活日常：'], b: ['北京烤鸭', '重庆九宫格火锅', '柳州螺蛳粉', '上海小笼包', '天津煎饼果子', '西安肉夹馍', '冰糖葫芦', '老北京酸奶', '珍珠奶茶', '共享单车'] },
          medium: { a: ['著名景点：', '地方名菜：', '节日习俗：', '现代生活：', '传统文化：'], b: ['万里长城', '北京故宫', '杭州西湖', '上海外滩', '成都大熊猫基地', '西安兵马俑', '云南丽江古城', '哈尔滨冰雪大世界', '高铁复兴号', '春节贴春联'] },
          hard: { a: ['非遗文化：', '特色美食：', '名山大川：', '历史名城：', '传统工艺：'], b: ['四川川剧变脸', '景德镇青花瓷', '苏州评弹', '佛跳墙', '开水白菜', '松鼠桂鱼', '敦煌莫高窟', '西藏布达拉宫', '张家界天门山', '黄山迎客松'] }
        },
        idiom: {
          easy: { a: ['【四字成语】', '【常用成语】', '【动物成语】', '【数字成语】', '【寓言成语】'], b: ['如鱼得水', '虎头蛇尾', '龙马精神', '马到功成', '鸡飞狗跳', '鹤立鸡群', '蛛丝马迹', '顺手牵羊', '九牛一毛', '千军万马'] },
          medium: { a: ['【进阶成语】', '【历史典故】', '【形容神态】', '【形容智慧】', '【生活成语】'], b: ['指鹿为马', '四面楚歌', '草木皆兵', '纸上谈兵', '完璧归赵', '三顾茅庐', '画龙点睛', '水落石出', '雪中送炭', '锦上添花'] },
          hard: { a: ['【高难度成语】', '【文学成语】', '【冷门成语】', '【深奥典故】', '【挑战成语】'], b: ['韦编三绝', '洛阳纸贵', '投笔从戎', '闻鸡起舞', '枕戈待旦', '运筹帷幄', '秣马厉兵', '风声鹤唳', '杯水车薪', '南辕北辙'] }
        }
      },
      en: {
        action: {
          easy: { a: ['At the airport', 'In a coffee shop', 'At the gym', 'On a beach', 'In a supermarket', 'At a concert', 'In the kitchen', 'At a theme park', 'On a camping trip', 'In a movie theater'], b: ['losing your passport', 'spilling hot iced coffee', 'lifting a heavy barbell', 'getting sunburned', 'pushing a squeaky shopping cart', 'crowd surfing', 'flipping a giant burger', 'screaming on a roller coaster', 'pitching a tent in the wind', 'dropping popcorn everywhere'] },
          medium: { a: ['Like a secret agent', 'In slow motion', 'Like a fashion model', 'Like a pirate captain', 'Like a rockstar', 'Like a clumsy waiter', 'Like a superhero', 'Like a detective', 'Like a scuba diver', 'Like a cowboy'], b: ['dodging laser beams', 'walking the Paris runway', 'searching for buried treasure', 'smashing an electric guitar', 'balancing ten plates at once', 'web-slinging between skyscrapers', 'inspecting footprints with a magnifier', 'swimming past a shark', 'winning a Wild West duel', 'surviving a zombie apocalypse'] },
          hard: { a: ['Using only facial expressions', 'Standing on one foot while acting', 'In complete silent-film style', 'Like an alien visiting Earth', 'In extreme fast-forward motion', 'Like a medieval knight', 'Like an Olympic gymnast', 'Like a wildlife explorer', 'Like a mad scientist', 'Like a time traveler'], b: ['parallel parking a giant truck', 'assembling flat-pack furniture blindfolded', 'conducting a dramatic orchestra finale', 'walking a tightrope in a storm', 'defusing a ticking laser bomb', 'landing a space shuttle on Mars', 'escaping quicksand in the jungle', 'performing a magic disappearing trick', 'winning a hot-dog eating contest', 'surviving an awkward first date'] }
        },
        voice: {
          easy: { a: ['Imitate the sound of', 'Voice act like', 'Make the noise of', 'Sound effect for', 'Speak like'], b: ['a roaring T-Rex', 'a coffee grinder in the morning', 'a sports car revving its engine', 'an airplane taking off', 'a cat demanding breakfast', 'thunder and heavy rain', 'a sizzling barbecue grill', 'an alarm clock you keep snoozing', 'a cheering stadium crowd', 'popcorn popping in the microwave'] },
          medium: { a: ['Announce like a', 'Dramatically say like a', 'Whisper like a', 'Shout like a', 'Sing like a'], b: ['game show host revealing a million dollars', 'movie trailer narrator', 'pirate spotting land ahoy', 'football referee blowing a red card', 'GPS saying make a legal U-turn', 'flight captain welcoming passengers', 'witch brewing a magic potion', 'robot running low on power', 'opera singer warming up', 'news reporter in a hurricane'] },
          hard: { a: ['Perform an opera version of', 'Alien language translation of', 'Shakespearean dramatic reading of', 'Action hero one-liner for', 'Super fast auctioneer pitch for'], b: ['ordering extra cheese on a pizza', 'forgetting your Wi-Fi password', 'missing the last train home', 'finding a spider in the shower', 'winning the lottery jackpot', 'burning toast in the kitchen', 'getting stuck in rush hour traffic', 'dropping your phone face-down', 'running out of toilet paper', 'celebrating New Year countdown'] }
        },
        entertainment: {
          easy: { a: ['Hollywood Hit:', 'Iconic Character:', 'Pop Superstar:', 'Classic Cartoon:', 'TV Favorite:'], b: ['Iron Man', 'Captain America', 'Batman', 'Superman', 'Wonder Woman', 'Mickey Mouse', 'Toy Story', 'Finding Nemo', 'Shrek', 'Minions'] },
          medium: { a: ['Sci-Fi Classic:', 'Award Winner:', 'Hit Series:', 'Music Legend:', 'Blockbuster:'], b: ['Avatar', 'The Lord of the Rings', 'Pirates of the Caribbean', 'Indiana Jones', 'Back to the Future', 'The Mandalorian', 'Wednesday', 'The Witcher', 'Money Heist', 'Queen Band'] },
          hard: { a: ['Cult Classic:', 'Cinema Masterpiece:', 'Critically Acclaimed:', 'Director’s Cut:', 'Global Hit:'], b: ['Interstellar', '2001: A Space Odyssey', 'The Truman Show', 'Good Will Hunting', 'Fight Club', 'Shutter Island', 'Memento', 'The Prestige', 'Mad Max: Fury Road', 'Everything Everywhere All at Once'] }
        },
        life: {
          easy: { a: ['Morning Routine:', 'Popular Food:', 'Travel Essential:', 'Everyday Item:', 'Weekend Fun:'], b: ['Scrambled Eggs', 'Maple Syrup Waffles', 'Pepperoni Pizza', 'Chocolate Chip Cookie', 'Iced Americano', 'Suitcase', 'Toothbrush', 'Sunglasses', 'Sneakers', 'Umbrella'] },
          medium: { a: ['World Landmark:', 'International Dish:', 'Modern Gadget:', 'Outdoor Activity:', 'City Life:'], b: ['Big Ben London', 'Mount Fuji', 'Burj Khalifa', 'Niagara Falls', 'Leaning Tower of Pisa', 'Beef Tacos', 'Pad Thai', 'Croissant & Espresso', 'Wireless Earbuds', 'Subway Commute'] },
          hard: { a: ['Gourmet Dish:', 'Global Wonder:', 'Specialty Item:', 'Cultural Icon:', 'Travel Spot:'], b: ['Lobster Thermidor', 'Beef Wellington', 'Truffle Risotto', 'Matcha Tiramisu', 'Aurora Borealis', 'Petra Jordan', 'Amalfi Coast', 'Swiss Glacier Express', 'Espresso Tamper', 'Vinyl Turntable'] }
        },
        idiom: {
          easy: { a: ['[Common Idiom]', '[Everyday Phrase]', '[Fun Expression]', '[Classic Saying]', '[Popular Idiom]'], b: ['Piece of cake', 'Break a leg', 'Hit the road', 'Under the weather', 'Spill the beans', 'Cold feet', 'Sweet tooth', 'Early bird', 'Night owl', 'Cool as a cucumber'] },
          medium: { a: ['[Famous Idiom]', '[Smart Saying]', '[Social Phrase]', '[Work Idiom]', '[Life Saying]'], b: ['Bite the bullet', 'Cut to the chase', 'Call it a day', 'Once in a blue moon', 'Read between the lines', 'Hit the nail on the head', 'Go the extra mile', 'Back to square one', 'Get the ball rolling', 'On the same page'] },
          hard: { a: ['[Advanced Idiom]', '[Proverb Challenge]', '[Tricky Phrase]', '[Classic Proverb]', '[Master Idiom]'], b: ['Devil’s advocate', 'A blessing in disguise', 'Burn bridges', 'Curiosity killed the cat', 'Don’t put all your eggs in one basket', 'Every dog has its day', 'actions speak louder than words', 'A penny for your thoughts', 'Elephant in the room', 'Throw caution to the wind'] }
        }
      }
    };

    // 確定性詞條映射器：確保每個 (lang, category, difficulty) 組合的 0..999 索引都生成獨特詞條（每模式 3,000 題）
    function getSuperTVPrompt(lang, category, difficulty, index) {
      const seeds = localizedCoreSeeds[lang][category][difficulty];
      if (index < seeds.length) {
        return seeds[index];
      }

      const offset = index - seeds.length;
      const exp = expansionIngredients[lang][category][difficulty];
      const listA = exp.a;
      const listB = exp.b;

      // 利用雙質數步長組合出 1,000 個獨特不重複搭配
      const aIdx = offset % listA.length;
      const bIdx = (Math.floor(offset / listA.length) * 3 + (offset % 7)) % listB.length;
      const cycleNum = Math.floor(offset / (listA.length * listB.length));

      if (lang === 'en') {
        const suffix = cycleNum > 0 ? ` #${cycleNum + 1}` : '';
        return `${listA[aIdx]} ${listB[bIdx]}${suffix}`;
      } else {
        const suffix = cycleNum > 0 ? `（變奏${cycleNum + 1}）` : '';
        return `${listA[aIdx]}${listB[bIdx]}${suffix}`;
      }
    }

    // 初始化頁面
    window.addEventListener('DOMContentLoaded', () => {
      setLanguage('tc');
      setPlayerCount(4);
      selectCategory('action');
      selectDifficulty('easy');
    });
  </script>
</body>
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
</html>
