(function () {
  'use strict';

  // ── Dropdown ─────────────────────────────────────────────────
  function wireDropdown() {
    var btn  = document.getElementById('ddBtn');
    var menu = document.getElementById('ddMenu');
    if (!btn || !menu || btn._wired) return;
    btn._wired = true;

    btn.addEventListener('click', function (e) {
      e.stopPropagation();
      var isOpen = menu.style.display === 'block';
      menu.style.display = isOpen ? 'none' : 'block';
      btn.setAttribute('aria-expanded', String(!isOpen));
    });

    document.addEventListener('click', function (e) {
      if (!btn.contains(e.target) && !menu.contains(e.target)) {
        menu.style.display = 'none';
        btn.setAttribute('aria-expanded', 'false');
      }
    });
  }

  // Try immediately, then watch for Blazor re-renders
  wireDropdown();

  new MutationObserver(function () {
    var btn = document.getElementById('ddBtn');
    if (btn && !btn._wired) wireDropdown();
  }).observe(document.documentElement, { childList: true, subtree: true });

  // ── Navbar scroll ────────────────────────────────────────────
  window.addEventListener('scroll', function () {
    var n = document.getElementById('mainNav');
    if (n) n.classList.toggle('scrolled', window.scrollY > 40);
  }, { passive: true });

  // ── Hero canvas ───────────────────────────────────────────────
  function initCanvas() {
    var c = document.getElementById('heroCanvas');
    if (!c || c._init) return; c._init = true;
    var ctx = c.getContext('2d'), W, H, pts;
    function resize() {
      W = c.width = c.offsetWidth || innerWidth;
      H = c.height = c.offsetHeight || innerHeight;
      pts = Array.from({length:50}, function() {
        return {x:Math.random()*W,y:Math.random()*H,
          vx:(Math.random()-.5)*.3,vy:(Math.random()-.5)*.3,
          r:Math.random()*1.2+.3,o:Math.random()*.2+.04};
      });
    }
    function draw() {
      ctx.clearRect(0,0,W,H);
      pts.forEach(function(p){
        p.x+=p.vx; p.y+=p.vy;
        if(p.x<0||p.x>W) p.vx*=-1;
        if(p.y<0||p.y>H) p.vy*=-1;
        ctx.beginPath(); ctx.arc(p.x,p.y,p.r,0,Math.PI*2);
        ctx.fillStyle='rgba(107,142,35,'+p.o+')'; ctx.fill();
        pts.forEach(function(q){
          var d=Math.hypot(p.x-q.x,p.y-q.y);
          if(d<110){ctx.beginPath();ctx.moveTo(p.x,p.y);ctx.lineTo(q.x,q.y);
          ctx.strokeStyle='rgba(107,142,35,'+(0.04*(1-d/110))+')';
          ctx.lineWidth=.5;ctx.stroke();}
        });
      });
      requestAnimationFrame(draw);
    }
    window.addEventListener('resize', resize);
    resize(); draw();
  }
  initCanvas();
  new MutationObserver(initCanvas).observe(document.body, {childList:true,subtree:true});
})();
