<!doctype html>
<html lang="en">
 <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Snapdeal Navigation Bar</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;display=swap" rel="stylesheet">
  <script src="/_sdk/element_sdk.js"></script>
  <style>
    body {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
      background: linear-gradient(135deg, #f5f7fa 0%, #e8ecf1 100%);
      height: 100%;
      width: 100%;
    }

    html, body {
      height: 100%;
      width: 100%;
    }

    * {
      box-sizing: border-box;
    }

    .navbar-wrapper {
      width: 100%;
      height: 100%;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 20px;
    }

    .navbar {
      background: #ffffff;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
      border-radius: 16px;
      padding: 20px 32px;
      display: flex;
      align-items: center;
      gap: 32px;
      width: 100%;
      max-width: 1400px;
      transition: all 0.3s ease;
    }

    .navbar:hover {
      box-shadow: 0 6px 30px rgba(0, 0, 0, 0.12);
    }

    .brand {
      display: flex;
      align-items: center;
      gap: 12px;
      min-width: 180px;
      cursor: pointer;
      transition: transform 0.2s ease;
    }

    .brand:hover {
      transform: scale(1.05);
    }

    .brand-logo {
      width: 48px;
      height: 48px;
      background: linear-gradient(135deg, #e94560 0%, #d63447 100%);
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 24px;
      font-weight: 700;
      color: white;
      box-shadow: 0 4px 12px rgba(233, 69, 96, 0.3);
    }

    .brand-name {
      font-size: 26px;
      font-weight: 700;
      color: #1a1a2e;
      letter-spacing: -0.5px;
    }

    .search-container {
      flex: 1;
      max-width: 600px;
      position: relative;
    }

    .search-box {
      width: 100%;
      padding: 16px 56px 16px 24px;
      border: 2px solid #e0e4e8;
      border-radius: 12px;
      font-size: 16px;
      font-family: 'Inter', sans-serif;
      transition: all 0.3s ease;
      outline: none;
      background: #f8f9fb;
    }

    .search-box:focus {
      border-color: #e94560;
      background: white;
      box-shadow: 0 0 0 4px rgba(233, 69, 96, 0.1);
    }

    .search-button {
      position: absolute;
      right: 8px;
      top: 50%;
      transform: translateY(-50%);
      background: linear-gradient(135deg, #e94560 0%, #d63447 100%);
      border: none;
      border-radius: 8px;
      padding: 10px 18px;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 2px 8px rgba(233, 69, 96, 0.3);
    }

    .search-button:hover {
      transform: translateY(-50%) scale(1.05);
      box-shadow: 0 4px 12px rgba(233, 69, 96, 0.4);
    }

    .search-icon {
      width: 20px;
      height: 20px;
      fill: white;
    }

    .nav-actions {
      display: flex;
      align-items: center;
      gap: 16px;
    }

    .nav-button {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 12px 24px;
      border: none;
      border-radius: 10px;
      font-size: 15px;
      font-weight: 600;
      font-family: 'Inter', sans-serif;
      cursor: pointer;
      transition: all 0.3s ease;
      white-space: nowrap;
    }

    .login-btn {
      background: #f0f2f5;
      color: #1a1a2e;
    }

    .login-btn:hover {
      background: #e3e6ea;
      transform: translateY(-2px);
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    }

    .cart-btn {
      background: linear-gradient(135deg, #e94560 0%, #d63447 100%);
      color: white;
      position: relative;
      box-shadow: 0 2px 8px rgba(233, 69, 96, 0.3);
    }

    .cart-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 4px 16px rgba(233, 69, 96, 0.4);
    }

    .cart-badge {
      position: absolute;
      top: -6px;
      right: -6px;
      background: #ffd700;
      color: #1a1a2e;
      font-size: 11px;
      font-weight: 700;
      padding: 3px 7px;
      border-radius: 10px;
      box-shadow: 0 2px 6px rgba(0, 0, 0, 0.2);
    }

    .icon {
      width: 20px;
      height: 20px;
    }

    @media (max-width: 768px) {
      .navbar {
        flex-direction: column;
        gap: 16px;
        padding: 16px;
      }

      .brand {
        min-width: auto;
      }

      .search-container {
        width: 100%;
        max-width: 100%;
      }

      .nav-actions {
        width: 100%;
        justify-content: center;
      }
    }
  </style>
  <style>@view-transition { navigation: auto; }</style>
  <script src="/_sdk/data_sdk.js" type="text/javascript"></script>
  <script src="https://cdn.tailwindcss.com" type="text/javascript"></script>
 </head>
 <body>
  <div class="navbar-wrapper">
   <nav class="navbar">
    <div class="brand">
     <div class="brand-logo">
      S
     </div><span class="brand-name" id="companyName">Snapdeal</span>
    </div>
    <div class="search-container"><input type="text" class="search-box" id="searchBox" placeholder="Search for products, brands and more..." aria-label="Search products"> <button class="search-button" aria-label="Search" id="searchBtn">
      <svg class="search-icon" viewbox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path d="M21 21l-4.35-4.35M19 11a8 8 0 11-16 0 8 8 0 0116 0z" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none" />
      </svg></button>
    </div>
    <div class="nav-actions"><button class="nav-button login-btn" id="loginBtn">
      <svg class="icon" viewbox="0 0 24 24" fill="currentColor" xmlns="http://www.w3.org/2000/svg"><path d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zm0 2c-2.67 0-8 1.34-8 4v2h16v-2c0-2.66-5.33-4-8-4z" />
      </svg><span id="loginText">Login</span> </button> <button class="nav-button cart-btn" id="cartBtn">
      <svg class="icon" viewbox="0 0 24 24" fill="currentColor" xmlns="http://www.w3.org/2000/svg"><path d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-.9-2-2-2zM1 2v2h2l3.6 7.59-1.35 2.45c-.16.28-.25.61-.25.96 0 1.1.9 2 2 2h12v-2H7.42c-.14 0-.25-.11-.25-.25l.03-.12.9-1.63h7.45c.75 0 1.41-.41 1.75-1.03l3.58-6.49c.08-.14.12-.31.12-.48 0-.55-.45-1-1-1H5.21l-.94-2H1zm16 16c-1.1 0-1.99.9-1.99 2s.89 2 1.99 2 2-.9 2-2-.9-2-2-2z" />
      </svg><span id="cartText">My Cart</span> <span class="cart-badge">3</span> </button>
    </div>
   </nav>
  </div>
  <script>
    const defaultConfig = {
      company_name: "Snapdeal",
      search_placeholder: "Search for products, brands and more...",
      login_text: "Login",
      cart_text: "My Cart",
      brand_color: "#e94560",
      background_color: "#ffffff",
      text_color: "#1a1a2e",
      button_color: "#f0f2f5",
      accent_color: "#e94560",
      font_family: "Inter",
      font_size: 16
    };

    async function onConfigChange(config) {
      const companyName = config.company_name || defaultConfig.company_name;
      const searchPlaceholder = config.search_placeholder || defaultConfig.search_placeholder;
      const loginText = config.login_text || defaultConfig.login_text;
      const cartText = config.cart_text || defaultConfig.cart_text;
      const brandColor = config.brand_color || defaultConfig.brand_color;
      const backgroundColor = config.background_color || defaultConfig.background_color;
      const textColor = config.text_color || defaultConfig.text_color;
      const buttonColor = config.button_color || defaultConfig.button_color;
      const accentColor = config.accent_color || defaultConfig.accent_color;
      const fontFamily = config.font_family || defaultConfig.font_family;
      const fontSize = config.font_size || defaultConfig.font_size;

      document.getElementById('companyName').textContent = companyName;
      document.getElementById('searchBox').placeholder = searchPlaceholder;
      document.getElementById('loginText').textContent = loginText;
      document.getElementById('cartText').textContent = cartText;

      const navbar = document.querySelector('.navbar');
      navbar.style.background = backgroundColor;
      
      const brandLogo = document.querySelector('.brand-logo');
      brandLogo.style.background = `linear-gradient(135deg, ${brandColor} 0%, ${adjustColor(brandColor, -20)} 100%)`;
      brandLogo.textContent = companyName.charAt(0).toUpperCase();

      const brandNameEl = document.querySelector('.brand-name');
      brandNameEl.style.color = textColor;
      brandNameEl.style.fontFamily = `${fontFamily}, -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif`;
      brandNameEl.style.fontSize = `${fontSize * 1.625}px`;

      const searchBox = document.querySelector('.search-box');
      searchBox.style.fontFamily = `${fontFamily}, sans-serif`;
      searchBox.style.fontSize = `${fontSize}px`;

      const searchButton = document.querySelector('.search-button');
      searchButton.style.background = `linear-gradient(135deg, ${accentColor} 0%, ${adjustColor(accentColor, -20)} 100%)`;

      const loginBtn = document.querySelector('.login-btn');
      loginBtn.style.background = buttonColor;
      loginBtn.style.color = textColor;
      loginBtn.style.fontFamily = `${fontFamily}, sans-serif`;
      loginBtn.style.fontSize = `${fontSize * 0.9375}px`;

      const cartBtn = document.querySelector('.cart-btn');
      cartBtn.style.background = `linear-gradient(135deg, ${accentColor} 0%, ${adjustColor(accentColor, -20)} 100%)`;
      cartBtn.style.fontFamily = `${fontFamily}, sans-serif`;
      cartBtn.style.fontSize = `${fontSize * 0.9375}px`;
    }

    function adjustColor(color, percent) {
      const num = parseInt(color.replace("#", ""), 16);
      const amt = Math.round(2.55 * percent);
      const R = (num >> 16) + amt;
      const G = (num >> 8 & 0x00FF) + amt;
      const B = (num & 0x0000FF) + amt;
      return "#" + (0x1000000 + (R < 255 ? R < 1 ? 0 : R : 255) * 0x10000 +
        (G < 255 ? G < 1 ? 0 : G : 255) * 0x100 +
        (B < 255 ? B < 1 ? 0 : B : 255))
        .toString(16).slice(1);
    }

    function mapToCapabilities(config) {
      return {
        recolorables: [
          {
            get: () => config.brand_color || defaultConfig.brand_color,
            set: (value) => {
              config.brand_color = value;
              if (window.elementSdk) window.elementSdk.setConfig({ brand_color: value });
            }
          },
          {
            get: () => config.background_color || defaultConfig.background_color,
            set: (value) => {
              config.background_color = value;
              if (window.elementSdk) window.elementSdk.setConfig({ background_color: value });
            }
          },
          {
            get: () => config.text_color || defaultConfig.text_color,
            set: (value) => {
              config.text_color = value;
              if (window.elementSdk) window.elementSdk.setConfig({ text_color: value });
            }
          },
          {
            get: () => config.button_color || defaultConfig.button_color,
            set: (value) => {
              config.button_color = value;
              if (window.elementSdk) window.elementSdk.setConfig({ button_color: value });
            }
          },
          {
            get: () => config.accent_color || defaultConfig.accent_color,
            set: (value) => {
              config.accent_color = value;
              if (window.elementSdk) window.elementSdk.setConfig({ accent_color: value });
            }
          }
        ],
        borderables: [],
        fontEditable: {
          get: () => config.font_family || defaultConfig.font_family,
          set: (value) => {
            config.font_family = value;
            if (window.elementSdk) window.elementSdk.setConfig({ font_family: value });
          }
        },
        fontSizeable: {
          get: () => config.font_size || defaultConfig.font_size,
          set: (value) => {
            config.font_size = value;
            if (window.elementSdk) window.elementSdk.setConfig({ font_size: value });
          }
        }
      };
    }

    function mapToEditPanelValues(config) {
      return new Map([
        ["company_name", config.company_name || defaultConfig.company_name],
        ["search_placeholder", config.search_placeholder || defaultConfig.search_placeholder],
        ["login_text", config.login_text || defaultConfig.login_text],
        ["cart_text", config.cart_text || defaultConfig.cart_text]
      ]);
    }

    if (window.elementSdk) {
      window.elementSdk.init({
        defaultConfig,
        onConfigChange,
        mapToCapabilities,
        mapToEditPanelValues
      });
    }

    // Search functionality
    document.getElementById('searchBtn').addEventListener('click', function() {
      const searchValue = document.getElementById('searchBox').value;
      if (searchValue.trim()) {
        const message = document.createElement('div');
        message.style.cssText = 'position: fixed; top: 100px; left: 50%; transform: translateX(-50%); background: #e94560; color: white; padding: 16px 32px; border-radius: 12px; box-shadow: 0 4px 20px rgba(233, 69, 96, 0.3); z-index: 1000; font-weight: 600;';
        message.textContent = `Searching for: ${searchValue}`;
        document.body.appendChild(message);
        setTimeout(() => message.remove(), 3000);
      }
    });

    document.getElementById('searchBox').addEventListener('keypress', function(e) {
      if (e.key === 'Enter') {
        document.getElementById('searchBtn').click();
      }
    });

    // Login button functionality
    document.getElementById('loginBtn').addEventListener('click', function() {
      const message = document.createElement('div');
      message.style.cssText = 'position: fixed; top: 100px; left: 50%; transform: translateX(-50%); background: #1a1a2e; color: white; padding: 16px 32px; border-radius: 12px; box-shadow: 0 4px 20px rgba(0, 0, 0, 0.3); z-index: 1000; font-weight: 600;';
      message.textContent = 'Login clicked! 👤';
      document.body.appendChild(message);
      setTimeout(() => message.remove(), 3000);
    });

    // Cart button functionality
    document.getElementById('cartBtn').addEventListener('click', function() {
      const message = document.createElement('div');
      message.style.cssText = 'position: fixed; top: 100px; left: 50%; transform: translateX(-50%); background: #e94560; color: white; padding: 16px 32px; border-radius: 12px; box-shadow: 0 4px 20px rgba(233, 69, 96, 0.3); z-index: 1000; font-weight: 600;';
      message.textContent = 'Opening cart... 🛒';
      document.body.appendChild(message);
      setTimeout(() => message.remove(), 3000);
    });
  </script>
 <script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'9c038fbf90cc84aa',t:'MTc2ODc5NjY1Ni4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>