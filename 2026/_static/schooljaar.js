// Schooljaar-kiezer voor de documentatie op GitHub Pages.
// Leest <site>/versions.json (gemaakt door de GitHub Actions workflow) en zet een
// keuzelijst "Schooljaar" in de zijbalk. Bij een lokale build (geen versions.json)
// gebeurt er niets.
(function () {
  function start() {
    // DOCUMENTATION_OPTIONS is in nieuwere Sphinx-versies een const, dus niet via window bereikbaar.
    var opties = (typeof DOCUMENTATION_OPTIONS !== 'undefined' && DOCUMENTATION_OPTIONS) || {};
    var huidig = opties.VERSION || '';
    var contentRoot = document.documentElement.getAttribute('data-content_root') || opties.URL_ROOT || './';
    var docRoot = new URL(contentRoot, window.location.href);   // .../2026/
    var siteRoot = new URL('../', docRoot);                       // .../
    var pagina = window.location.pathname.slice(docRoot.pathname.length) || 'index.html';

    fetch(new URL('versions.json', siteRoot), { cache: 'no-cache' })
      .then(function (r) { return r.ok ? r.json() : Promise.reject(); })
      .then(function (jaren) {
        if (!Array.isArray(jaren) || jaren.indexOf(huidig) < 0) return;
        maakKiezer(jaren);
        var nieuwste = jaren[jaren.length - 1];
        if (huidig !== nieuwste) maakMelding(nieuwste);
      })
      .catch(function () { /* geen versies beschikbaar (lokale build) */ });

    function naarJaar(jaar) {
      var doel = new URL(jaar + '/' + pagina, siteRoot);
      fetch(doel, { method: 'HEAD' })
        .then(function (r) { window.location.href = r.ok ? doel.href : new URL(jaar + '/index.html', siteRoot).href; })
        .catch(function () { window.location.href = new URL(jaar + '/index.html', siteRoot).href; });
    }

    function maakKiezer(jaren) {
      var plek = document.querySelector('.wy-side-nav-search');
      if (!plek) return;
      var blok = document.createElement('div');
      blok.className = 'schooljaar-kiezer';
      var label = document.createElement('label');
      label.htmlFor = 'schooljaar-select';
      label.textContent = 'Schooljaar';
      var select = document.createElement('select');
      select.id = 'schooljaar-select';
      jaren.slice().reverse().forEach(function (jaar) {
        var o = document.createElement('option');
        o.value = jaar;
        o.textContent = jaar;
        if (jaar === huidig) o.selected = true;
        select.appendChild(o);
      });
      select.addEventListener('change', function () { naarJaar(select.value); });
      blok.appendChild(label);
      blok.appendChild(select);
      plek.appendChild(blok);
    }

    function maakMelding(nieuwste) {
      var inhoud = document.querySelector('[role="main"]');
      if (!inhoud) return;
      var melding = document.createElement('div');
      melding.className = 'admonition warning schooljaar-melding';
      var p = document.createElement('p');
      p.appendChild(document.createTextNode('Je bekijkt de documentatie van schooljaar ' + huidig + '. '));
      var a = document.createElement('a');
      a.href = '#';
      a.textContent = 'Ga naar schooljaar ' + nieuwste;
      a.addEventListener('click', function (e) { e.preventDefault(); naarJaar(nieuwste); });
      p.appendChild(a);
      p.appendChild(document.createTextNode('.'));
      melding.appendChild(p);
      inhoud.insertBefore(melding, inhoud.firstChild);
    }
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start);
  else start();
})();
