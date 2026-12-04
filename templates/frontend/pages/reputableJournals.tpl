{assign var="isEn" value=($currentLocale == 'en')}
<!DOCTYPE html>
<html lang="{if $isEn}en{else}id{/if}">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>{$pageTitleTranslated|escape}</title>
	<link rel="icon" type="image/png" href="{$baseUrl}/public/site/images/logo-di.png">
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
	<link rel="stylesheet" href="{$baseUrl}/public/site/portal-theme.css?v=2.8.0" type="text/css">
	<style>
		.di-reputable-page { min-height: 70vh; padding: 42px 0 64px; background: var(--di-bg); }
		.di-reputable-heading { margin-bottom: 28px; }
		.di-reputable-heading h1 { margin-bottom: 8px; color: var(--di-text); font-size: clamp(26px, 3vw, 36px); }
		.di-reputable-heading p { color: var(--di-text-muted); font-size: 15px; }
		.di-reputable-search { width: min(100%, 520px); margin-bottom: 24px; }
		.di-reputable-grid { display: grid; grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 22px; }
		.di-reputable-card { display: flex; gap: 16px; min-width: 0; padding: 18px; border: 1px solid var(--di-border); border-radius: 16px; background: var(--di-white); box-shadow: 0 8px 22px rgba(15, 40, 80, .06); transition: transform .2s ease, box-shadow .2s ease, border-color .2s ease; }
		.di-reputable-card[hidden] { display: none !important; }
		.di-reputable-card:hover { transform: translateY(-3px); border-color: var(--di-blue-border); box-shadow: 0 14px 28px rgba(15, 40, 80, .1); }
		.di-reputable-cover { flex: 0 0 96px; width: 96px; height: 140px; overflow: hidden; border: 1px solid var(--di-border); border-radius: 8px; background: var(--di-bg); box-shadow: 0 3px 8px rgba(15, 40, 80, .1); }
		.di-reputable-cover img { width: 100%; height: 100%; object-fit: cover; }
		.di-reputable-content { display: flex; flex: 1; min-width: 0; flex-direction: column; }
		.di-reputable-meta { display: flex; align-items: center; gap: 10px; margin-bottom: 8px; color: var(--di-text-muted); font-size: 11px; }
		.di-reputable-acronym { padding: 3px 9px; border: 1px solid var(--di-blue-border); border-radius: 20px; background: var(--di-blue-tint); color: var(--di-blue); font-weight: 700; }
		.di-reputable-title { margin-bottom: 6px; color: var(--di-text); font-size: 15px; font-weight: 700; line-height: 1.35; }
		.di-reputable-description { display: -webkit-box; overflow: hidden; margin-bottom: 14px; color: var(--di-text-muted); font-size: 12px; line-height: 1.55; -webkit-box-orient: vertical; -webkit-line-clamp: 2; }
		.di-reputable-actions { display: flex; gap: 8px; margin-top: auto; }
		.di-reputable-actions a { display: inline-flex; flex: 1; align-items: center; justify-content: center; min-height: 36px; padding: 7px 10px; border: 1px solid var(--di-blue); border-radius: 7px; color: var(--di-blue); font-size: 11px; font-weight: 600; text-align: center; }
		.di-reputable-actions a:last-child { background: var(--di-blue); color: #fff; }
		.di-reputable-actions a:hover { opacity: .86; }
		.di-reputable-empty { grid-column: 1 / -1; padding: 36px; border: 1px solid var(--di-border); border-radius: 14px; background: var(--di-white); color: var(--di-text-muted); text-align: center; }
		.di-reputable-pagination { display: flex; justify-content: center; gap: 8px; margin-top: 30px; }
		.di-reputable-pagination button { min-width: 38px; padding: 8px 12px; border: 1px solid var(--di-border); border-radius: 7px; background: var(--di-white); color: var(--di-text); cursor: pointer; }
		.di-reputable-pagination button.active { border-color: var(--di-blue); background: var(--di-blue); color: #fff; }
		[data-theme="dark"] .di-reputable-page { background: #071426; }
		[data-theme="dark"] .di-reputable-heading h1 { color: #f1f5f9; }
		[data-theme="dark"] .di-reputable-heading p,
		[data-theme="dark"] .di-reputable-meta,
		[data-theme="dark"] .di-reputable-description { color: #a9bbd2; }
		[data-theme="dark"] .di-reputable-card,
		[data-theme="dark"] .di-reputable-empty,
		[data-theme="dark"] .di-reputable-pagination button { border-color: #253b5c; background: #10213a; }
		[data-theme="dark"] .di-reputable-title { color: #f1f5f9; }
		[data-theme="dark"] .di-reputable-cover { border-color: #344a68; background: #0b1b31; }
		[data-theme="dark"] .di-reputable-acronym { border-color: #31588d; background: #142e50; color: #93c5fd; }
		[data-theme="dark"] .di-reputable-actions a { border-color: #60a5fa; color: #93c5fd; }
		[data-theme="dark"] .di-reputable-actions a:last-child { background: #174b91; color: #fff; }
		[data-theme="dark"] .di-reputable-empty { color: #a9bbd2; }
		[data-theme="dark"] .di-reputable-pagination button { color: #dbeafe; }
		[data-theme="dark"] .di-reputable-pagination button.active { border-color: #2563eb; background: #174b91; color: #fff; }
		@media (max-width: 1050px) { .di-reputable-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); } }
		@media (max-width: 650px) { .di-reputable-page { padding-top: 28px; } .di-reputable-grid { grid-template-columns: 1fr; gap: 14px; } .di-reputable-card { padding: 14px; gap: 12px; } .di-reputable-cover { flex-basis: 78px; width: 78px; height: 116px; } .di-reputable-title { font-size: 13px; } }
	</style>
	<script>
		(function() {
			if (localStorage.getItem('di_theme') === 'dark') document.documentElement.setAttribute('data-theme', 'dark');
		})();
	</script>
</head>
<body class="di-portal-body">
	<div class="di-topbar">
		<div class="di-container di-topbar-inner">
			<div class="di-topbar-left">
				<span class="di-topbar-item"><i class="fas fa-map-marker-alt"></i> Denpasar, Bali Indonesia</span>
				<span class="di-topbar-divider">|</span>
				<a href="mailto:info@denpasarinstitute.id" class="di-topbar-item"><i class="fas fa-envelope"></i> info@denpasarinstitute.id</a>
			</div>
			<div class="di-topbar-right">
				<a href="{url page="login"}" class="di-portal-link"><i class="fas fa-user-circle"></i> {if $isEn}Member Portal{else}Portal Anggota{/if}</a>
				<div class="di-social-links">
					<a href="https://facebook.com/denpasarinstitute" target="_blank" rel="noopener noreferrer" title="Facebook"><i class="fab fa-facebook-f"></i></a>
					<a href="https://instagram.com/denpasarinstitute" target="_blank" rel="noopener noreferrer" title="Instagram"><i class="fab fa-instagram"></i></a>
					<a href="https://youtube.com/@denpasarinstitute" target="_blank" rel="noopener noreferrer" title="YouTube"><i class="fab fa-youtube"></i></a>
					<a href="https://linkedin.com/company/denpasarinstitute" target="_blank" rel="noopener noreferrer" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
				</div>
			</div>
		</div>
	</div>
	<header class="di-navbar">
		<div class="di-container di-navbar-inner">
			<a href="{$baseUrl}" class="di-brand">
				<img src="{$baseUrl}/public/site/images/logo-di.png" alt="Denpasar Institute" class="di-brand-logo">
				<div class="di-brand-text"><span class="di-brand-title">Denpasar Institute</span><span class="di-brand-sub">Research &amp; Innovation</span></div>
			</a>
			<ul class="di-nav-menu" id="diNavMenu">
				<li class="di-nav-item"><a href="{$baseUrl}">{if $isEn}Home{else}Beranda{/if}</a></li>
				<li class="di-nav-item"><a href="{$baseUrl}#daftar-jurnal">{if $isEn}Journals{else}Daftar Jurnal{/if}</a></li>
				<li class="di-nav-item"><a href="{$baseUrl}#daftar-jurnal">Croshiding</a></li>
				<li class="di-nav-item"><a href="{$baseUrl}#daftar-jurnal">Book Chapter</a></li>
				<li class="di-nav-item di-nav-dropdown" id="navManajemen">
					<a href="javascript:void(0);" onclick="toggleNavDropdown(event);" aria-haspopup="true" aria-expanded="false"><span>{if $isEn}Journal Management{else}Jurnal Manajemen{/if}</span><i class="fas fa-chevron-down" style="font-size:10px"></i></a>
					<ul class="di-dropdown-menu">
						<li><a href="{$baseUrl}#editor-reviewer"><i class="fas fa-pen-nib" aria-hidden="true"></i><span>{if $isEn}Editors{else}Editor{/if}</span></a></li>
						<li><a href="{$baseUrl}#editor-reviewer"><i class="fas fa-microscope" aria-hidden="true"></i><span>Reviewer</span></a></li>
					</ul>
				</li>
				<li class="di-nav-item active"><a href="{url page="reputableJournals"}">{if $isEn}Reputable Journals{else}Reputable Jurnal{/if}</a></li>
			</ul>
			<div class="di-nav-right">
				<button type="button" class="di-theme-toggle" id="themeToggleBtn" onclick="toggleTheme()" title="Ganti Tema Gelap / Terang" aria-label="Ganti Tema Gelap / Terang"><i class="fas fa-moon" id="themeToggleIcon"></i></button>
				<div class="di-lang-wrap" id="langWrap">
					<button type="button" class="di-lang-select" onclick="toggleLangMenu(event)" title="Pilih Bahasa" aria-expanded="false">
						{if $isEn}
							<svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="40" fill="#012169"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#fff" stroke-width="7"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#C8102E" stroke-width="4"/><path d="M30,0 V40 M0,20 H60" stroke="#fff" stroke-width="11"/><path d="M30,0 V40 M0,20 H60" stroke="#C8102E" stroke-width="6"/></svg>
							<span>English</span>
						{else}
							<svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="20" fill="#CE1126"/><rect y="20" width="60" height="20" fill="#FFFFFF"/></svg>
							<span>Indonesia</span>
						{/if}
						<i class="fas fa-chevron-down" style="font-size:10px;margin-left:2px"></i>
					</button>
					<ul class="di-lang-menu">
						<li><a href="{url page="user" op="setLocale" path="id"}" class="{if ($currentLocale|default:'id') == 'id'}active{/if}"><svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="20" fill="#CE1126"/><rect y="20" width="60" height="20" fill="#FFFFFF"/></svg><span>Indonesia</span></a></li>
						<li><a href="{url page="user" op="setLocale" path="en"}" class="{if $currentLocale == 'en'}active{/if}"><svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="40" fill="#012169"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#fff" stroke-width="7"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#C8102E" stroke-width="4"/><path d="M30,0 V40 M0,20 H60" stroke="#fff" stroke-width="11"/><path d="M30,0 V40 M0,20 H60" stroke="#C8102E" stroke-width="6"/></svg><span>English</span></a></li>
					</ul>
				</div>
				<a class="di-btn-cari" href="#reputableSearch" onclick="focusReputableSearch(event)"><span>{if $isEn}Search Journals{else}Cari Jurnal{/if}</span><i class="fas fa-search"></i></a>
				<button type="button" class="di-mobile-menu-btn" onclick="toggleMobileMenu()" aria-label="Buka Menu"><i class="fas fa-bars"></i></button>
			</div>
		</div>
	</header>
	<main class="di-reputable-page">
		<div class="di-container">
			<div class="di-reputable-heading">
				<h1>{if $isEn}Reputable Journals{else}Reputable Jurnal{/if}</h1>
				<p>{if $isEn}Explore journals published by Denpasar Institute.{else}Jelajahi jurnal yang diterbitkan oleh Denpasar Institute.{/if}</p>
			</div>
			<div class="di-search-box di-reputable-search">
				<i class="fas fa-search di-search-icon"></i>
				<input id="reputableSearch" class="di-search-input" type="search" placeholder="{if $isEn}Search journals by title, acronym, or ISSN...{else}Cari jurnal berdasarkan judul, singkatan, atau ISSN...{/if}">
			</div>
			<div class="di-reputable-grid" id="reputableGrid">
				{foreach from=$journals item=journal}
					{capture assign="journalUrl"}{url journal=$journal->getPath()}{/capture}
					{assign var="thumb" value=$journal->getLocalizedData('journalThumbnail')}
					{assign var="acronym" value=$journal->getLocalizedData('acronym')}
					{assign var="onlineIssn" value=$journal->getData('onlineIssn')}
					{assign var="description" value=$journal->getLocalizedDescription()|strip_tags}
					<div class="di-reputable-card" data-search="{$journal->getLocalizedName()|escape|lower} {$acronym|default:$journal->getPath()|escape|lower} {$onlineIssn|default:''|escape|lower}">
						<a class="di-reputable-cover" href="{$journalUrl}">
							{if $thumb}<img src="{$journalFilesPath}{$journal->getId()}/{$thumb.uploadName|escape:'url'}" alt="{$journal->getLocalizedName()|escape}">{else}<img src="{$baseUrl}/public/site/images/featured-cover.jpg" alt="{$journal->getLocalizedName()|escape}">{/if}
						</a>
						<div class="di-reputable-content">
							<div class="di-reputable-meta"><span class="di-reputable-acronym">{$acronym|default:$journal->getPath()|upper|escape}</span><span>E-ISSN: {$onlineIssn|default:'—'|escape}</span></div>
							<h2 class="di-reputable-title">{$journal->getLocalizedName()|escape}</h2>
							<p class="di-reputable-description">{$description|default:'—'|escape}</p>
							<div class="di-reputable-actions"><a href="{url journal=$journal->getPath() page="about"}">{if $isEn}Details{else}Selengkapnya{/if}</a><a href="{$journalUrl}">{if $isEn}Visit{else}Kunjungi{/if}</a></div>
						</div>
					</div>
				{foreachelse}
					<div class="di-reputable-empty">{if $isEn}No published journals are available.{else}Belum ada jurnal yang tersedia.{/if}</div>
				{/foreach}
			</div>
		</div>
	</main>
	<script>
		function focusReputableSearch(event) {
			if (event) event.preventDefault();
			var input = document.getElementById('reputableSearch');
			if (input) { input.focus(); input.scrollIntoView({ behavior: 'smooth', block: 'center' }); }
		}
		function toggleMobileMenu() { var menu = document.getElementById('diNavMenu'); if (menu) menu.classList.toggle('mobile-open'); }
		function toggleNavDropdown(event) { if (event) event.preventDefault(); var item = document.getElementById('navManajemen'); if (item) item.classList.toggle('open'); }
		function toggleLangMenu(event) { if (event) { event.preventDefault(); event.stopPropagation(); } var wrap = document.getElementById('langWrap'); if (wrap) wrap.classList.toggle('open'); }
		function toggleTheme() {
			var dark = document.documentElement.getAttribute('data-theme') === 'dark';
			if (dark) { document.documentElement.removeAttribute('data-theme'); localStorage.setItem('di_theme', 'light'); }
			else { document.documentElement.setAttribute('data-theme', 'dark'); localStorage.setItem('di_theme', 'dark'); }
			var icon = document.getElementById('themeToggleIcon');
			if (icon) icon.className = dark ? 'fas fa-moon' : 'fas fa-sun';
		}
		var initialThemeIcon = document.getElementById('themeToggleIcon');
		if (initialThemeIcon && document.documentElement.getAttribute('data-theme') === 'dark') initialThemeIcon.className = 'fas fa-sun';
		var search = document.getElementById('reputableSearch');
		var cards = Array.prototype.slice.call(document.querySelectorAll('.di-reputable-card'));
		function normalizeSearchText(value) {
			return String(value || '').toLocaleLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
		}
		if (search) search.addEventListener('input', function() {
			var query = normalizeSearchText(search.value.trim());
			cards.forEach(function(card) {
				card.hidden = normalizeSearchText(card.getAttribute('data-search')).indexOf(query) === -1;
			});
		});
		var navbar = document.querySelector('.di-navbar');
		window.addEventListener('scroll', function() { if (navbar) navbar.classList.toggle('scrolled', window.scrollY > 40); }, { passive: true });
	</script>
</body>
</html>
