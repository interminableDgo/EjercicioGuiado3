<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/library">
    <html>
      <head>
        <meta charset="UTF-8"/>
        <title>Library</title>
        <link rel="stylesheet" href="estilo.css"/>
        <style>
          .controls { margin: 1rem 0; }
          .controls input { padding: 0.5rem; font-size: 1rem; }
          .controls label { margin-right: 0.5rem; font-weight: bold; }
          .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 16px; }
          .card { background: #fff; border: 1px solid #e1e5ea; border-radius: 10px; padding: 16px; box-shadow: 0 2px 6px rgba(0,0,0,0.06); }
          .card.hidden { display: none; }
          .isbn { font-size: 0.85rem; color: #666; }
          .title { font-weight: 700; font-size: 1.1rem; margin: 6px 0 2px; color: #2c3e50; }
          .meta { color: #555; font-size: 0.95rem; }
          .price { color: #27ae60; font-weight: bold; }
          .badge { display: inline-block; background: #f0f3f7; border: 1px solid #e1e5ea; border-radius: 999px; padding: 2px 8px; font-size: 0.8rem; margin-right: 6px; }
        </style>
        <script>
          <![CDATA[
          function filterByIsbn() {
            var input = document.getElementById('isbnFilter');
            if (!input) return;
            var raw = (input.value || '').toLowerCase();
            var query = raw.replace(/[^0-9a-z]/g, ''); // remove spaces and dashes
            var cards = document.querySelectorAll('#books .card');
            for (var i = 0; i < cards.length; i++) {
              var card = cards[i];
              var isbnRaw = (card.getAttribute('data-isbn') || '').toLowerCase();
              var isbn = isbnRaw.replace(/[^0-9a-z]/g, '');
              if (!query || isbn.indexOf(query) !== -1) {
                card.classList.remove('hidden');
              } else {
                card.classList.add('hidden');
              }
            }
          }
          // Run once on load in case input has prefilled value (e.g., from browser auto-fill)
          window.onload = function() { filterByIsbn(); };
          ]]>
        </script>
      </head>
      <body>
        <div class="controls">
          <label for="isbnFilter">Buscar por ISBN:</label>
          <input id="isbnFilter" type="text" placeholder="Escribe el ISBN..." oninput="filterByIsbn()" />
        </div>
        <div id="books" class="grid">
          <xsl:for-each select="book">
            <div class="card">
              <xsl:attribute name="data-isbn"><xsl:value-of select="@isbn"/></xsl:attribute>
              <div class="isbn"><xsl:value-of select="@isbn"/></div>
              <div class="title"><xsl:value-of select="title"/></div>
              <div class="meta"><xsl:value-of select="author"/> · <xsl:value-of select="year"/></div>
              <div class="meta"><span class="badge"><xsl:value-of select="genre"/></span><span class="badge"><xsl:value-of select="format"/></span></div>
              <div class="meta">Stock: <xsl:value-of select="stock"/> · <span class="price">$<xsl:value-of select="price"/></span></div>
            </div>
          </xsl:for-each>
        </div>
      </body>
    </html>
  </xsl:template>

</xsl:stylesheet>


