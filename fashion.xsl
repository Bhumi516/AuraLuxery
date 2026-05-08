<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  
  <!-- Direct Output configuration to generate HTML5 -->
  <xsl:output method="html" indent="yes" version="4.0" encoding="UTF-8" doctype-public="html" />
  
  <!-- Root Template -->
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <meta name="description" content="AURA LUXERY - Futuristic Luxury Digital Fashion Trend Magazine &amp; Archive" />
        
        <!-- Google Web Fonts for Luxury Editorial Aesthetic -->
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,300;0,400;0,600;1,300&amp;family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400&amp;family=Poppins:wght@300;400;500;600&amp;display=swap" rel="stylesheet" />
        
        <!-- Custom CSS Link -->
        <link rel="stylesheet" type="text/css" href="style.css" />
        
        <title>
          <xsl:value-of select="archive/magazineInfo/title" /> | <xsl:value-of select="archive/magazineInfo/tagline" />
        </title>
      </head>
      <body>
        <!-- CSS-ONLY DARK/LIGHT MODE CHECKBOX HACK -->
        <input type="checkbox" id="theme-toggle-checkbox" class="theme-toggle-checkbox" />
        
        <!-- SEASON TAB REGISTERS (CSS ONLY DASHBOARD STATE) -->
        <input type="radio" name="season-tab" id="tab-summer" checked="checked" class="season-tab-radio" />
        <input type="radio" name="season-tab" id="tab-winter" class="season-tab-radio" />
        <input type="radio" name="season-tab" id="tab-spring" class="season-tab-radio" />
        <input type="radio" name="season-tab" id="tab-autumn" class="season-tab-radio" />
        <input type="radio" name="season-tab" id="tab-monsoon" class="season-tab-radio" />
        
        <!-- LUXURY NAVIGATION BAR -->
        <nav class="luxury-navbar">
          <div class="nav-container">
            <!-- Brand Logo -->
            <a href="index.html" class="nav-logo">
              <span class="logo-main"><xsl:value-of select="archive/magazineInfo/title" /></span>
              <span class="logo-sub">ARCHIVE</span>
            </a>
            
            <!-- Center Navigation Links -->
            <ul class="nav-links">
              <li><a href="#hero" class="nav-link">ARCHIVE</a></li>
              <li><a href="#collections" class="nav-link">COLLECTIONS</a></li>
              <li><a href="#designers" class="nav-link">VISIONARIES</a></li>
              <li><a href="#categories" class="nav-link">CATEGORIES</a></li>
              <li><a href="#timeline" class="nav-link">TIMELINE</a></li>
              <li><a href="#dashboard" class="nav-link">DASHBOARD</a></li>
              <li><a href="#subscribe" class="nav-link">SUBSCRIBE</a></li>
            </ul>
            
            <!-- Theme Toggle Switch Layout -->
            <div class="theme-toggle-wrapper">
              <label for="theme-toggle-checkbox" class="theme-toggle-label" title="Toggle Light/Dark Theme">
                <span class="toggle-icon sun">☀️</span>
                <span class="toggle-track"></span>
                <span class="toggle-icon moon">🌙</span>
              </label>
            </div>
          </div>
        </nav>
        
        <!-- 1. LANDING/HERO SECTION -->
        <header id="hero" class="hero-section">
          <div class="hero-bg-overlay"></div>
          <div class="hero-content">
            <span class="hero-volume-badge"><xsl:value-of select="archive/magazineInfo/volume" /> • <xsl:value-of select="archive/magazineInfo/date" /></span>
            <h1 class="hero-title">
              <span class="reveal-text">THE FUTURE</span>
              <span class="reveal-text accent-text">OF FASHION</span>
            </h1>
            <p class="hero-tagline"><xsl:value-of select="archive/magazineInfo/tagline" /></p>
            
            <!-- Luxury Floating Fashion Quote Section -->
            <div class="hero-quote-box">
              <span class="quote-mark">“</span>
              <p class="quote-text"><xsl:value-of select="archive/magazineInfo/quote" /></p>
              <span class="quote-author">— <xsl:value-of select="archive/magazineInfo/quoteAuthor" /></span>
            </div>
            
            <a href="#collections" class="btn-primary">EXPLORE COLLECTIONS <span class="arrow">⟶</span></a>
          </div>
          <div class="hero-scroll-indicator">
            <span class="scroll-line"></span>
            <span class="scroll-text">SCROLL TO DISCOVER</span>
          </div>
        </header>
        
        <!-- 2. TRENDING COLLECTIONS SECTION -->
        <section id="collections" class="collections-section">
          <div class="section-container">
            <div class="section-header">
              <span class="section-subtitle">CURATED HIGH FASHION</span>
              <h2 class="section-title">TRENDING COLLECTIONS</h2>
              <div class="header-divider"></div>
            </div>
            
            <!-- Magazine-style Grid Layout -->
            <div class="collections-grid">
              <xsl:for-each select="archive/collections/collection">
                <article class="collection-card">
                  <!-- Highlight Featured Couture with border effects -->
                  <xsl:if test="@featured = 'true'">
                    <div class="featured-glow-border"></div>
                  </xsl:if>
                  
                  <div class="card-img-wrapper">
                    <img src="{image}" alt="{name}" class="card-img" />
                    <span class="card-badge">
                      <xsl:value-of select="season" /> • <xsl:value-of select="year" />
                    </span>
                    <xsl:if test="@featured = 'true'">
                      <span class="featured-badge">⚜ FEATURED COUTURE</span>
                    </xsl:if>
                  </div>
                  
                  <div class="card-info">
                    <span class="card-category"><xsl:value-of select="category" /></span>
                    <h3 class="card-name"><xsl:value-of select="name" /></h3>
                    <span class="card-designer">by <xsl:value-of select="designer" /></span>
                    <p class="card-desc"><xsl:value-of select="description" /></p>
                    <div class="card-footer-line"></div>
                  </div>
                </article>
              </xsl:for-each>
            </div>
          </div>
        </section>
        
        <!-- 3. DESIGNER SHOWCASE SECTION -->
        <section id="designers" class="designers-section">
          <div class="section-container">
            <div class="section-header">
              <span class="section-subtitle">AURA LUXERY</span>
              <h2 class="section-title">DESIGNER SHOWCASE</h2>
              <div class="header-divider"></div>
            </div>
            
            <!-- Designer Profile Rows/Grid -->
            <div class="designers-grid">
              <xsl:for-each select="archive/designers/designer">
                <div class="designer-card">
                  <div class="designer-photo-container">
                    <img src="{image}" alt="{name}" class="designer-photo" />
                    <div class="designer-photo-overlay"></div>
                  </div>
                  
                  <div class="designer-details">
                    <h3 class="designer-name"><xsl:value-of select="name" /></h3>
                    <span class="designer-specialty"><xsl:value-of select="specialty" /></span>
                    
                    <div class="signature-line"></div>
                    
                    <p class="designer-bio"><xsl:value-of select="bio" /></p>
                    
                    <div class="famous-collection">
                      <span class="label">ICONIC COLLECTION:</span>
                      <span class="collection-title"><xsl:value-of select="famousCollection" /></span>
                    </div>
                  </div>
                </div>
              </xsl:for-each>
            </div>
          </div>
        </section>
        
        <!-- 4. FASHION CATEGORIES SECTION -->
        <section id="categories" class="categories-section">
          <div class="section-container">
            <div class="section-header">
              <span class="section-subtitle">STYLES &amp; SILHOUETTES</span>
              <h2 class="section-title">FASHION GENRES</h2>
              <div class="header-divider"></div>
            </div>
            
            <!-- Interactive Category Grid -->
            <div class="categories-grid">
              <xsl:for-each select="archive/categories/category">
                <div class="category-tile">
                  <!-- Custom Background Photo Backing -->
                  <img src="{image}" alt="{name}" class="category-tile-bg" />
                  
                  <div class="tile-icon-box">
                    <span class="tile-icon"><xsl:value-of select="icon" /></span>
                  </div>
                  <h3 class="tile-title"><xsl:value-of select="name" /></h3>
                  <span class="tile-tagline"><xsl:value-of select="tagline" /></span>
                  
                  <!-- Reveal details on hover via CSS transitions -->
                  <div class="tile-reveal">
                    <p class="tile-desc"><xsl:value-of select="description" /></p>
                    <span class="tile-link">EXPLORE THEME ⟶</span>
                  </div>
                  
                  <div class="tile-bg-accent"></div>
                </div>
              </xsl:for-each>
            </div>
          </div>
        </section>
        
        <!-- 5. TREND TIMELINE SECTION -->
        <section id="timeline" class="timeline-section">
          <div class="section-container">
            <div class="section-header">
              <span class="section-subtitle">HISTORICAL SHIFTS</span>
              <h2 class="section-title">TREND EVOLUTION</h2>
              <div class="header-divider"></div>
            </div>
            
            <!-- Vertical Timeline Structure -->
            <div class="timeline-container">
              <div class="timeline-vertical-line"></div>
              
              <xsl:for-each select="archive/timeline/era">
                <div class="timeline-item">
                  <!-- Custom marker node -->
                  <div class="timeline-marker">
                    <span class="marker-dot"></span>
                  </div>
                  
                  <!-- Alternating card classes or left/right column structure handled in CSS -->
                  <div class="timeline-content">
                    <div class="timeline-image-box">
                      <img src="{image}" alt="{title}" class="timeline-image" />
                      <div class="timeline-image-overlay"></div>
                    </div>
                    <span class="timeline-decade"><xsl:value-of select="decade" /></span>
                    <h3 class="timeline-title"><xsl:value-of select="title" /></h3>
                    <p class="timeline-desc"><xsl:value-of select="description" /></p>
                    <div class="timeline-trend-box">
                      <span class="trend-label">KEY STYLING INDICATION:</span>
                      <p class="trend-text"><xsl:value-of select="keyTrend" /></p>
                    </div>
                  </div>
                </div>
              </xsl:for-each>
            </div>
          </div>
        </section>
        
        <!-- 6. SEASONAL LUXURY DASHBOARD SECTION -->
        <section id="dashboard" class="dashboard-section">
          <div class="section-container">
            <div class="section-header">
              <span class="section-subtitle">DASHBOARD EXPERIMENT</span>
              <h2 class="section-title">SEASONAL COUTURE</h2>
              <div class="header-divider"></div>
            </div>
            
            <!-- Dashboard Outer Interactive Frame -->
            <div class="seasonal-dashboard-container">
              
              <!-- Dashboard Tabs Navigation Menu -->
              <div class="dashboard-tabs-nav">
                <label for="tab-summer" class="tab-btn label-summer">☀️ SUMMER</label>
                <label for="tab-winter" class="tab-btn label-winter">❄️ WINTER</label>
                <label for="tab-spring" class="tab-btn label-spring">🌸 SPRING</label>
                <label for="tab-autumn" class="tab-btn label-autumn">🍂 AUTUMN</label>
                <label for="tab-monsoon" class="tab-btn label-monsoon">🌧️ MONSOON</label>
              </div>

              <!-- Loop over seasons inside XML to build mood details and outfit panels -->
              <xsl:for-each select="archive/seasons/season">
                <div class="season-panel season-panel-{@id}">
                  <div class="dashboard-grid">
                    
                    <!-- Left Sidebar Column: Mood, Palette, Trends -->
                    <div class="dashboard-mood-panel">
                      <div class="mood-header">
                        <span class="mood-icon"><xsl:value-of select="icon" /></span>
                        <h3 class="mood-title"><xsl:value-of select="name" /> Collection</h3>
                        <span class="mood-tagline"><xsl:value-of select="title" /></span>
                      </div>
                      
                      <div class="mood-divider"></div>
                      
                      <div class="mood-body">
                        <p class="mood-desc"><xsl:value-of select="description" /></p>
                        
                        <div class="mood-meta-row">
                          <span class="meta-label">PALETTE:</span>
                          <span class="meta-value"><xsl:value-of select="palette" /></span>
                        </div>
                        
                        <div class="mood-meta-row">
                          <span class="meta-label">TREND FORECAST:</span>
                          <span class="meta-value"><xsl:value-of select="trends" /></span>
                        </div>
                      </div>
                      
                      <!-- Ambient Seasonal Glow element -->
                      <div class="seasonal-ambient-glow"></div>
                    </div>
                    
                    <!-- Right Column: Clothing Cards Grid -->
                    <div class="dashboard-cards-panel">
                      <div class="cards-grid">
                        <!-- Match outfits corresponding to active season name -->
                        <xsl:variable name="seasonName" select="name" />
                        <xsl:for-each select="/archive/outfits/outfit[@season=$seasonName]">
                          <div class="outfit-card">
                            <div class="outfit-image-box">
                              <img src="{image}" alt="{name}" class="outfit-image" />
                              <div class="outfit-glow-layer"></div>
                            </div>
                            
                            <div class="outfit-details">
                              <span class="outfit-meta"><xsl:value-of select="style" /></span>
                              <h4 class="outfit-name"><xsl:value-of select="name" /></h4>
                              <p class="outfit-desc"><xsl:value-of select="description" /></p>
                              
                              <div class="outfit-colors">
                                <span class="colors-label">SWATCHES:</span>
                                <div class="swatches-container">
                                  <xsl:for-each select="colors/color">
                                    <span class="color-dot" style="background-color: {.};" title="{.}"></span>
                                  </xsl:for-each>
                                </div>
                              </div>
                            </div>
                          </div>
                        </xsl:for-each>
                      </div>
                    </div>
                    
                  </div>
                </div>
              </xsl:for-each>
              
            </div>
          </div>
        </section>
        
        <!-- 7. CONTACT / SUBSCRIPTION SECTION -->
        <section id="subscribe" class="subscribe-section">
          <div class="section-container subscribe-grid">
            <div class="subscribe-text-content">
              <span class="sub-label">BECOME A MEMBER</span>
              <h2 class="sub-title">JOIN THE AURA LUXERY INNER CIRCLE</h2>
              <p class="sub-desc">Subscribe to unlock our quarterly digital catalog, private designer runway invites, and curated fashion drift reports from our digital laboratories.</p>
              
              <div class="luxury-branding-seal">
                <span class="seal-logo">AURA</span>
                <span class="seal-text">LUXERY</span>
              </div>
            </div>
            
            <div class="subscribe-form-box">
              <form class="luxury-form" action="#" onsubmit="return false;">
                <div class="form-group">
                  <input type="text" id="user-name" name="name" class="form-input" required="required" placeholder=" " />
                  <label for="user-name" class="form-label">Full Name</label>
                  <span class="input-line"></span>
                </div>
                
                <div class="form-group">
                  <input type="email" id="user-email" name="email" class="form-input" required="required" placeholder=" " />
                  <label for="user-email" class="form-label">Email Address</label>
                  <span class="input-line"></span>
                </div>
                
                <div class="form-group">
                  <textarea id="user-message" name="message" class="form-input text-area" required="required" placeholder=" "></textarea>
                  <label for="user-message" class="form-label">Inquiry / Message</label>
                  <span class="input-line"></span>
                </div>
                
                <div class="checkbox-group">
                  <input type="checkbox" id="newsletter-check" class="newsletter-checkbox" />
                  <label for="newsletter-check" class="checkbox-label">
                    <span class="custom-checkbox"></span>
                    Sign me up for exclusive seasonal trend forecasts.
                  </label>
                </div>
                
                <button type="submit" class="btn-submit">
                  SEND TRANSMISSION <span class="btn-arrow">⟶</span>
                </button>
              </form>
            </div>
          </div>
        </section>
        
        <!-- LUXURY FOOTER -->
        <footer class="luxury-footer">
          <div class="footer-container">
            <div class="footer-brand-column">
              <span class="footer-brand">AURA LUXERY</span>
              <p class="footer-brand-desc">A premium, open-source fashion database and trend archive exploring the intersection of biological design, technology, and avant-garde luxury.</p>
            </div>
            
            <div class="footer-links-column">
              <h4 class="footer-title">THE ARCHIVES</h4>
              <ul class="footer-links">
                <li><a href="#collections">Trending Collections</a></li>
                <li><a href="#designers">Designer Showcases</a></li>
                <li><a href="#categories">Fashion Genres</a></li>
                <li><a href="#timeline">Style Timeline</a></li>
                <li><a href="#dashboard">Seasonal Dashboard</a></li>
              </ul>
            </div>
            
            <div class="footer-social-column">
              <h4 class="footer-title">COMMUNICATION</h4>
              <div class="social-icons">
                <a href="#" class="social-icon" title="Instagram">INSTAGRAM</a>
                <a href="#" class="social-icon" title="Pinterest">PINTEREST</a>
                <a href="#" class="social-icon" title="Runway">RUNWAY.NET</a>
                <a href="#" class="social-icon" title="Discord">DISCORD</a>
              </div>
            </div>
          </div>
          
          <div class="footer-bottom">
            <p class="copyright-text">&#169; 2026 AURA LUXERY FASHION LABS. ALL RIGHTS RESERVED. POWERED BY XML &amp; XSLT.</p>
            <div class="footer-bottom-accents">
              <span class="footer-accent-dot"></span>
              <span class="footer-accent-text">PARIS • TOKYO • NEW YORK • MILAN</span>
            </div>
          </div>
        </footer>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
