{**
 * templates/frontend/pages/indexSite.tpl
 *
 * Custom Denpasar Institute E-Journal Portal Layout
 * Redesigned to match Figma UI mockup
 *}
{assign var="isEn" value=($currentLocale == 'en')}
<!DOCTYPE html>
<html lang="{if $isEn}en{else}id{/if}">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">
	<title>{$pageTitleTranslated|default:"E-Journal Denpasar Institute | Portal Resmi Jurnal Ilmiah"}</title>
	<meta name="description" content="Portal Resmi Jurnal Ilmiah & Publikasi Akademik Denpasar Institute. Dikelola oleh akademisi, peneliti, dan mahasiswa seluruh Indonesia.">
	
	<!-- Favicon -->
	<link rel="icon" type="image/png" href="{$baseUrl}/public/site/images/logo-di.png">
	
	<!-- Fonts & Icons -->
	<link rel="preconnect" href="https://fonts.googleapis.com">
	<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
	<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
	<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
	
	<!-- Custom Portal Stylesheet -->
	<link rel="stylesheet" href="{$baseUrl}/public/site/portal-theme.css?v=2.0.4" type="text/css">
	<script>
		(function() {
			var savedTheme = localStorage.getItem('di_theme');
			if (savedTheme === 'dark') {
				document.documentElement.setAttribute('data-theme', 'dark');
			}
		})();
	</script>
</head>
<body class="di-portal-body">

	<!-- 1. TOPBAR -->
	<div class="di-topbar">
		<div class="di-container di-topbar-inner">
			<div class="di-topbar-left">
				<span class="di-topbar-item">
					<i class="fas fa-map-marker-alt"></i> Denpasar, Bali Indonesia
				</span>
				<span class="di-topbar-divider">|</span>
				<a href="mailto:info@denpasarinstitute.id" class="di-topbar-item">
					<i class="fas fa-envelope"></i> info@denpasarinstitute.id
				</a>
			</div>
			<div class="di-topbar-right">
				<a href="{url page="login"}" class="di-portal-link">
					<i class="fas fa-user-circle"></i> {if $isEn}Member Portal{else}Portal Anggota{/if}
				</a>
				<div class="di-social-links">
					<a href="https://facebook.com/denpasarinstitute" target="_blank" rel="noopener noreferrer" title="Facebook"><i class="fab fa-facebook-f"></i></a>
					<a href="https://instagram.com/denpasarinstitute" target="_blank" rel="noopener noreferrer" title="Instagram"><i class="fab fa-instagram"></i></a>
					<a href="https://youtube.com/@denpasarinstitute" target="_blank" rel="noopener noreferrer" title="YouTube"><i class="fab fa-youtube"></i></a>
					<a href="https://linkedin.com/company/denpasarinstitute" target="_blank" rel="noopener noreferrer" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>
				</div>
			</div>
		</div>
	</div>

	<!-- 2. NAVBAR -->
	<header class="di-navbar">
		<div class="di-container di-navbar-inner">
			<a href="{$baseUrl}" class="di-brand">
				<img src="{$baseUrl}/public/site/images/logo-di.png" alt="Denpasar Institute" class="di-brand-logo">
				<div class="di-brand-text">
					<span class="di-brand-title">Denpasar Institute</span>
					<span class="di-brand-sub">Research & Innovation</span>
				</div>
			</a>

			<ul class="di-nav-menu" id="diNavMenu">
				<li class="di-nav-item"><a href="{$baseUrl}" onclick="window.scrollTo({ top: 0, behavior: 'smooth' }); return false;">{if $isEn}Home{else}Beranda{/if}</a></li>
				<li class="di-nav-item active"><a href="#daftar-jurnal">{if $isEn}Journals{else}Daftar Jurnal{/if}</a></li>
				<li class="di-nav-item"><a href="javascript:void(0);" onclick="return false;" style="cursor: default;">Croshiding</a></li>
				<li class="di-nav-item"><a href="javascript:void(0);" onclick="return false;" style="cursor: default;">Book Chapter</a></li>
				<li class="di-nav-item" id="navManajemen">
					<a href="javascript:void(0);" onclick="return false;" style="cursor: default; display: inline-flex; align-items: center; gap: 5px;">
						<span>{if $isEn}Journal Management{else}Jurnal Manajemen{/if}</span>
						<i class="fas fa-chevron-down" style="font-size: 10px;"></i>
					</a>
				</li>
			</ul>

			<div class="di-nav-right">
				<button type="button" class="di-theme-toggle" id="themeToggleBtn" onclick="toggleTheme()" title="Ganti Tema Gelap / Terang" aria-label="Ganti Tema Gelap / Terang">
					<i class="fas fa-moon" id="themeToggleIcon"></i>
				</button>
				<div class="di-lang-wrap" id="langWrap">
					<button type="button" class="di-lang-select" onclick="toggleLangMenu(event)" title="Pilih Bahasa" aria-expanded="false">
						{if $currentLocale|default:'id' == 'en'}
							<svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="40" fill="#012169"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#fff" stroke-width="7"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#C8102E" stroke-width="4"/><path d="M30,0 V40 M0,20 H60" stroke="#fff" stroke-width="11"/><path d="M30,0 V40 M0,20 H60" stroke="#C8102E" stroke-width="6"/></svg>
							<span>English</span>
						{else}
							<svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="20" fill="#CE1126"/><rect y="20" width="60" height="20" fill="#FFFFFF"/></svg>
							<span>Indonesia</span>
						{/if}
						<i class="fas fa-chevron-down" style="font-size: 10px; margin-left: 2px;"></i>
					</button>
					<ul class="di-lang-menu">
						<li>
							<a href="{url page="user" op="setLocale" path="id"}" class="{if ($currentLocale|default:'id') == 'id'}active{/if}">
								<svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="20" fill="#CE1126"/><rect y="20" width="60" height="20" fill="#FFFFFF"/></svg>
								<span>Indonesia</span>
							</a>
						</li>
						<li>
							<a href="{url page="user" op="setLocale" path="en"}" class="{if $currentLocale == 'en'}active{/if}">
								<svg class="di-flag-img" viewBox="0 0 60 40" xmlns="http://www.w3.org/2000/svg"><rect width="60" height="40" fill="#012169"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#fff" stroke-width="7"/><path d="M0,0 L60,40 M60,0 L0,40" stroke="#C8102E" stroke-width="4"/><path d="M30,0 V40 M0,20 H60" stroke="#fff" stroke-width="11"/><path d="M30,0 V40 M0,20 H60" stroke="#C8102E" stroke-width="6"/></svg>
								<span>English</span>
							</a>
						</li>
					</ul>
				</div>
				<button class="di-btn-cari" onclick="focusSearch()">
					<span>{if $isEn}Search Journals{else}Cari Jurnal{/if}</span>
					<i class="fas fa-search"></i>
				</button>
				<button type="button" class="di-mobile-menu-btn" id="mobileMenuBtn" onclick="toggleMobileMenu()" aria-label="Buka Menu">
					<i class="fas fa-bars"></i>
				</button>
			</div>
		</div>
	</header>

	<!-- 3. HERO SECTION -->
	<section class="di-hero">
		<div class="di-hero-overlay"></div>
		<div class="di-container di-hero-inner">
			<!-- Hero Left -->
			<div class="di-hero-left">
				<div class="di-badge-academic">
					<i class="fas fa-book-open"></i> {if $isEn}ACADEMIC PORTAL{else}PORTAL AKADEMIK{/if}
				</div>
				<h1 class="di-hero-title">
					E-Journal<br>Denpasar Institute
				</h1>
				<p class="di-hero-subtitle">
					{if $isEn}Official Scientific Journal &amp; Academic Publication Portal of Denpasar Institute{else}Portal Resmi Jurnal Ilmiah &amp; Publikasi Akademik Denpasar Institute{/if}
				</p>
				<div class="di-hero-actions">
					<a href="#daftar-jurnal" class="di-btn-white">
						<i class="fas fa-book-reader"></i> {if $isEn}Explore Journals{else}Jelajahi Jurnal{/if}
					</a>
					<a href="{url page="user" op="register"}" class="di-btn-red">
						<i class="fas fa-paper-plane"></i> {if $isEn}Submit Manuscript{else}Kirim Naskah{/if}
					</a>
				</div>
				<div class="di-hero-note">
					{if $isEn}Managed by academics, researchers, and students across Indonesia.{else}Dikelola oleh akademisi, peneliti, dan mahasiswa seluruh Indonesia.{/if}
				</div>
			</div>

			<!-- Hero Right: JURNAL UNGGULAN -->
			<div class="di-hero-right">
				<div class="di-featured-card" id="featuredJournalCard">
					<div class="di-featured-header">
						<i class="far fa-star"></i> {if $isEn}FEATURED JOURNAL{else}JURNAL UNGGULAN{/if}
					</div>
					<div class="di-featured-content">
						<div class="di-featured-cover">
							<img id="featCover" src="{$baseUrl}/public/site/images/featured-cover.jpg" alt="Cover Jurnal Unggulan">
						</div>
						<div class="di-featured-details">
							<h3 class="di-featured-title" id="featTitle">Jurnal Hukum Prasada</h3>
							<div class="di-featured-meta" id="featMeta">
								<div><strong>Abbrev. :</strong> <span id="featAbbr">JHP</span></div>
								<div><strong>E-ISSN :</strong> <span id="featEissn">2548-4524</span></div>
								<div><strong>P-ISSN :</strong> <span id="featPissn">2337-795X</span></div>
							</div>
							<div class="di-featured-desc" id="featDesc">
								Journal title Initials Frequency DOI Print ISSN Online ISSN Editor-in-chief Publisher Indexing : Jurnal Hukum Prasada...
							</div>
							<div class="di-featured-actions">
								<a href="#" id="featBtnVisit" class="di-btn-outline-sm">
									{if $isEn}Visit{else}Kunjungi{/if} <i class="fas fa-external-link-alt" style="font-size: 10px;"></i>
								</a>
								<a href="{url page="user" op="register"}" id="featBtnSubmit" class="di-btn-red-sm">
									{if $isEn}Submit Manuscript{else}Kirim Naskah{/if}
								</a>
							</div>
						</div>
					</div>
					<div class="di-featured-nav">
						<button class="di-featured-arrow" onclick="prevFeatured()" title="Sebelumnya">
							<i class="fas fa-chevron-left"></i>
						</button>
						<div class="di-featured-dots" id="featDots">
							<span class="di-featured-dot active" onclick="setFeatured(0)"></span>
							<span class="di-featured-dot" onclick="setFeatured(1)"></span>
							<span class="di-featured-dot" onclick="setFeatured(2)"></span>
							<span class="di-featured-dot" onclick="setFeatured(3)"></span>
							<span class="di-featured-dot" onclick="setFeatured(4)"></span>
						</div>
						<button class="di-featured-arrow" onclick="nextFeatured()" title="Selanjutnya">
							<i class="fas fa-chevron-right"></i>
						</button>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- 4. SEARCH & FILTER CARD -->
	<div class="di-container di-filter-section" id="daftar-jurnal">
		<div class="di-filter-card">
			<div class="di-search-box">
				<i class="fas fa-search di-search-icon"></i>
				<input type="text" id="journalSearchInput" class="di-search-input" placeholder="{if $isEn}Search journals by title, abbreviation, or ISSN...{else}Cari jurnal berdasarkan judul, singkatan, atau ISSN...{/if}" onkeyup="filterJournals()">
			</div>
			<div class="di-category-row">
				<span class="di-category-label">{if $isEn}Category:{else}Kategori:{/if}</span>
				<button class="di-pill active" onclick="setCategory('all', this)">{if $isEn}All Fields{else}Semua Bidang{/if}</button>
				<button class="di-pill" onclick="setCategory('lain', this)">{if $isEn}Others{else}Lain-lain{/if}</button>
				<button class="di-pill" onclick="setCategory('ekonomi', this)">{if $isEn}Economics &amp; Business{else}Ekonomi &amp; Bisnis{/if}</button>
				<button class="di-pill" onclick="setCategory('hukum', this)">{if $isEn}Law{else}Ilmu Hukum{/if}</button>
				<button class="di-pill" onclick="setCategory('sosial', this)">{if $isEn}Social &amp; Politics{else}Sosial &amp; Politik{/if}</button>
				<button class="di-pill" onclick="setCategory('kesehatan', this)">{if $isEn}Medicine &amp; Health{else}Kedokteran &amp; Kesehatan{/if}</button>
				<button class="di-pill" onclick="setCategory('teknik', this)">{if $isEn}Engineering &amp; Science{else}Teknik &amp; Sains{/if}</button>
				<button class="di-filter-more" onclick="focusSearch()">
					<i class="fas fa-sliders-h"></i> {if $isEn}Advanced Filter{else}Filter Lanjutan{/if}
				</button>
			</div>
		</div>
	</div>

	<!-- 5. JOURNAL CARDS GRID -->
	<main class="di-container di-journals-section">
		<div class="di-journals-info">
			{if $isEn}Showing <span id="lblCountShown">1-9</span> of <span id="lblCountTotal">{$journals|@count}</span> journals.{else}Menampilkan <span id="lblCountShown">1-9</span> dari <span id="lblCountTotal">{$journals|@count}</span> jurnal.{/if}
		</div>

		<div class="di-journals-grid" id="journalsGrid">
			{foreach from=$journals item=journal}
				{capture assign="url"}{url journal=$journal->getPath()}{/capture}
				{assign var="thumb" value=$journal->getLocalizedData('journalThumbnail')}
				{assign var="desc" value=$journal->getLocalizedDescription()|strip_tags}
				{assign var="acronym" value=$journal->getLocalizedData('acronym')}
				{assign var="onlineIssn" value=$journal->getData('onlineIssn')}
				{assign var="pathLower" value=$journal->getPath()|lower}

				{* Assign category based on path/topic *}
				{assign var="cat" value="lain"}
				{if $pathLower == 'jsea' || $pathLower == 'jset'}
					{assign var="cat" value="ekonomi"}
				{elseif $pathLower == 'jnk'}
					{assign var="cat" value="hukum"}
				{elseif $pathLower == 'jspp' || $pathLower == 'jptp' || $pathLower == 'jnpp'}
					{assign var="cat" value="sosial"}
				{elseif $pathLower == 'jhpsm'}
					{assign var="cat" value="kesehatan"}
				{elseif $pathLower == 'jksta' || $pathLower == 'jsdka' || $pathLower == 'jasintek' || $pathLower == 'ijas' || $pathLower == 'jcddc'}
					{assign var="cat" value="teknik"}
				{/if}

				<div class="di-journal-card" data-category="{$cat}" data-title="{$journal->getLocalizedName()|escape|lower}" data-acronym="{$acronym|default:$journal->getPath()|lower}" data-issn="{$onlineIssn|default:''}">
					<div class="di-card-thumb">
						<a href="{$url}">
							{if $thumb}
								<img src="{$journalFilesPath}{$journal->getId()}/{$thumb.uploadName|escape:"url"}" alt="{$journal->getLocalizedName()|escape}">
							{else}
								<img src="{$baseUrl}/public/site/images/featured-cover.jpg" alt="{$journal->getLocalizedName()|escape}">
							{/if}
						</a>
					</div>
					<div class="di-card-body">
						<div class="di-card-tags">
							<span class="di-card-acronym">{$acronym|default:$journal->getPath()|upper|truncate:6:""}</span>
							<span class="di-card-issn">E-ISSN: {$onlineIssn|default:'2548-xxxx'}</span>
						</div>
						<h3 class="di-card-title">
							<a href="{$url}" title="{$journal->getLocalizedName()|escape}">
								{$journal->getLocalizedName()|escape}
							</a>
						</h3>
						<div class="di-card-desc">
							{$desc|default:"Journal title Initials Frequency DOI Print ISSN Online ISSN Editor-in-chief Publisher Indexing"}
						</div>
						<div class="di-card-actions">
							<a href="{url journal=$journal->getPath() page="about"}" class="di-card-btn-outline">{if $isEn}Details{else}Selengkapnya{/if}</a>
							<a href="{$url}" class="di-card-btn-red">{if $isEn}Visit{else}Kunjungi{/if}</a>
						</div>
					</div>
				</div>
			{/foreach}
		</div>

		<!-- Pagination Controls -->
		<div class="di-pagination" id="paginationControls"></div>
	</main>

	<!-- 5B. BAGIAN BAWAH: EDITOR & REVIEWER (FOTO & ICON) -->
	<section class="di-team-section" id="editor-reviewer">
		<div class="di-container">
			<div class="di-team-header">
				<div>
					<div class="di-team-badge">
						<i class="fas fa-users-cog"></i> {if $isEn}JOURNAL MANAGEMENT{else}JURNAL MANAJEMEN{/if}
					</div>
					<h2 class="di-team-title">{if $isEn}Editorial Board &amp; Reviewers{else}Dewan Editor &amp; Reviewer{/if}</h2>
					<p class="di-team-sub">
						{if $isEn}Professional Editors and Reviewers maintaining scientific publication quality standards at Denpasar Institute.{else}Jajaran Editor dan Reviewer profesional yang menjaga standar kualitas publikasi ilmiah di lingkungan Denpasar Institute.{/if}
					</p>
				</div>
				<div class="di-team-controls">
					<button class="di-team-tab active" data-role="all" onclick="filterTeam('all', this)">
						<i class="fas fa-users"></i> {if $isEn}All{else}Semua{/if}
					</button>
					<button class="di-team-tab" data-role="editor" onclick="filterTeam('editor', this)">
						<i class="fas fa-user-tie"></i> Editor
					</button>
					<button class="di-team-tab" data-role="reviewer" onclick="filterTeam('reviewer', this)">
						<i class="fas fa-user-check"></i> Reviewer
					</button>
					<button class="di-btn-gform" onclick="openGFormModal()">
						<i class="fas fa-file-alt"></i> {if $isEn}Journal Manager Form{else}Form Pengelola Jurnal{/if}
					</button>
				</div>
			</div>

			<div class="di-team-grid" id="teamGrid">
				<!-- Editor 1 -->
				<div class="di-team-card" data-role="editor">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%23b3161b'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23fee2e2'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%23b3161b'>CW</text></svg>" alt="I Nyoman Cahyadi Wijaya">
						<span class="di-team-role-icon editor" title="Editor"><i class="fas fa-user-tie"></i></span>
					</div>
					<span class="di-team-role-pill editor"><i class="fas fa-pen-nib"></i> Editor</span>
					<h3 class="di-team-name">I Nyoman Cahyadi Wijaya</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> Politeknik Negeri Bali</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Jurnal Ilmiah &amp; Terapan</div>
				</div>

				<!-- Editor 2 -->
				<div class="di-team-card" data-role="editor">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%23880e12'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23fee2e2'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%23880e12'>DS</text></svg>" alt="Daeng Sani Ferdiansyah">
						<span class="di-team-role-icon editor" title="Editor"><i class="fas fa-user-tie"></i></span>
					</div>
					<span class="di-team-role-pill editor"><i class="fas fa-pen-nib"></i> Editor</span>
					<h3 class="di-team-name">Daeng Sani Ferdiansyah</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> IAI Hamzanwadi NW Pancor</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Pendidikan &amp; Sosial</div>
				</div>

				<!-- Editor 3 -->
				<div class="di-team-card" data-role="editor">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%23b3161b'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23fee2e2'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%23b3161b'>ED</text></svg>" alt="Editor Denpasar Institute">
						<span class="di-team-role-icon editor" title="Journal Editor"><i class="fas fa-user-tie"></i></span>
					</div>
					<span class="di-team-role-pill editor"><i class="fas fa-pen-nib"></i> Journal Editor</span>
					<h3 class="di-team-name">Dr. Made Sudarma, M.Si.</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> Denpasar Institute</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Ekonomi &amp; Manajemen</div>
				</div>

				<!-- Editor 4 -->
				<div class="di-team-card" data-role="editor">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%23880e12'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23fee2e2'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%23880e12'>KA</text></svg>" alt="Dewan Editor">
						<span class="di-team-role-icon editor" title="Section Editor"><i class="fas fa-user-tie"></i></span>
					</div>
					<span class="di-team-role-pill editor"><i class="fas fa-pen-nib"></i> Section Editor</span>
					<h3 class="di-team-name">Dr. Ni Luh Putu Ariani</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> Denpasar Institute</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Kesehatan &amp; Pariwisata</div>
				</div>

				<!-- Reviewer 1 -->
				<div class="di-team-card" data-role="reviewer">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%230b3b8c'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23dbeafe'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%230b3b8c'>RW</text></svg>" alt="Reviewer">
						<span class="di-team-role-icon reviewer" title="Reviewer"><i class="fas fa-user-check"></i></span>
					</div>
					<span class="di-team-role-pill reviewer"><i class="fas fa-microscope"></i> Reviewer</span>
					<h3 class="di-team-name">Prof. Dr. I Ketutarta, M.Hum.</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> Universitas Udayana</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Linguistik &amp; Budaya</div>
				</div>

				<!-- Reviewer 2 -->
				<div class="di-team-card" data-role="reviewer">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%23082454'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23dbeafe'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%23082454'>AS</text></svg>" alt="Reviewer">
						<span class="di-team-role-icon reviewer" title="Reviewer"><i class="fas fa-user-check"></i></span>
					</div>
					<span class="di-team-role-pill reviewer"><i class="fas fa-microscope"></i> Reviewer</span>
					<h3 class="di-team-name">Dr. Agus Santoso, S.T., M.T.</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> ITB / Mitra Reviewer</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Teknik &amp; Sistem Informasi</div>
				</div>

				<!-- Reviewer 3 -->
				<div class="di-team-card" data-role="reviewer">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%230b3b8c'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23dbeafe'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%230b3b8c'>SH</text></svg>" alt="Reviewer">
						<span class="di-team-role-icon reviewer" title="Reviewer"><i class="fas fa-user-check"></i></span>
					</div>
					<span class="di-team-role-pill reviewer"><i class="fas fa-microscope"></i> Reviewer</span>
					<h3 class="di-team-name">Dr. Siti Hardiyanti, S.H., M.H.</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> Denpasar Institute</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Ilmu Hukum &amp; Kebijakan</div>
				</div>

				<!-- Reviewer 4 -->
				<div class="di-team-card" data-role="reviewer">
					<div class="di-team-avatar-wrap">
						<img class="di-team-avatar" src="data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%23082454'/><circle cx='60' cy='46' r='22' fill='%23ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%23dbeafe'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%23082454'>BP</text></svg>" alt="Reviewer">
						<span class="di-team-role-icon reviewer" title="Reviewer"><i class="fas fa-user-check"></i></span>
					</div>
					<span class="di-team-role-pill reviewer"><i class="fas fa-microscope"></i> Reviewer</span>
					<h3 class="di-team-name">Dr. Bagus Pratama, M.Pd.</h3>
					<div class="di-team-meta"><i class="fas fa-university"></i> Denpasar Institute</div>
					<div class="di-team-meta"><i class="fas fa-book-open"></i> Teknologi Pembelajaran</div>
				</div>
			</div>
		</div>
	</section>

	<!-- GOOGLE FORM MODAL -->
	<div class="di-modal-backdrop" id="gformModal" onclick="if(event.target===this) closeGFormModal();">
		<div class="di-modal-box">
			<div class="di-modal-head">
				<h3><i class="fas fa-file-alt"></i> {if $isEn}Journal Manager Form{else}Form Pengelola Jurnal{/if}</h3>
				<div style="display:flex;align-items:center;gap:10px;">
					<a href="https://docs.google.com/forms/d/e/1FAIpQLSfMOGt-4mKgHnCMDzR7bB4Q5WDh6SY4hyMGMkdc64pcZnya3Q/viewform" target="_blank" rel="noopener noreferrer" style="background:rgba(255,255,255,0.2);color:#fff;padding:5px 12px;border-radius:16px;font-size:12px;font-weight:500;text-decoration:none;display:inline-flex;align-items:center;gap:5px;">
						<i class="fas fa-external-link-alt"></i> {if $isEn}Open in New Tab{else}Buka Tab Baru{/if}
					</a>
					<button class="di-modal-close" onclick="closeGFormModal()" title="{if $isEn}Close{else}Tutup{/if}"><i class="fas fa-times"></i></button>
				</div>
			</div>
			<div class="di-modal-body" id="gformModalBody">
				<!-- Diisi otomatis oleh JavaScript berdasarkan GOOGLE_FORM_URL -->
			</div>
		</div>
	</div>

	<!-- 6. FOOTER -->
	<footer class="di-footer">
		<img src="{$baseUrl}/public/site/images/footer-watermark.jpg" alt="Denpasar Institute" class="di-footer-watermark">
		<div class="di-container di-footer-grid">
			<!-- Col 1 -->
			<div class="di-footer-col">
				<div class="di-brand" style="margin-bottom: 12px;">
					<img src="{$baseUrl}/public/site/images/logo-di.png" alt="Denpasar Institute" class="di-brand-logo" style="height: 42px;">
					<div class="di-brand-text">
						<span class="di-brand-title" style="font-size: 16px;">Denpasar Institute</span>
						<span class="di-brand-sub" style="font-size: 10px;">Research & Innovation</span>
					</div>
				</div>
				<p class="di-footer-desc">
					{if $isEn}Official Scientific Journal Portal managed by Denpasar Institute Research &amp; HR Development{else}Portal Jurnal Ilmiah resmi dikelola oleh Lembaga Riset &amp; Pengembangan SDM Denpasar Institute{/if}
				</p>
				<div class="di-footer-contact">
					<div class="di-footer-contact-item">
						<i class="fas fa-map-marker-alt"></i>
						<span>Denpasar, Bali 80239, Indonesia</span>
					</div>
					<div class="di-footer-contact-item">
						<i class="fas fa-envelope"></i>
						<span>info@denpasarinstitute.id</span>
					</div>
				</div>
			</div>

			<!-- Col 2: Tautan Penting -->
			<div class="di-footer-col">
				<h4>{if $isEn}Important Links{else}Tautan Penting{/if}</h4>
				<div class="di-footer-links-duo">
					<a href="https://denpasarinstitute.com">Denpasar Institute</a>
					<a href="#daftar-jurnal">{if $isEn}Journals{else}Daftar Jurnal{/if}</a>
					<a href="https://denpasarinstitute.com/tentang-kami">{if $isEn}About Us{else}Tentang Kami{/if}</a>
					<a href="https://denpasarinstitute.com/divisi/konsultan">{if $isEn}Consultants{else}Konsultan{/if}</a>
					<a href="https://denpasarinstitute.com/divisi/bursa-sdm">Bursa SDM</a>
					<a href="https://denpasarinstitute.com/grcs-club">GRCS Club</a>
					<a href="https://denpasarinstitute.com/event">Event</a>
					<a href="https://denpasarinstitute.com/kontak">{if $isEn}Contact Us{else}Kontak Kami{/if}</a>
				</div>
			</div>

			<!-- Col 3: Navigasi Portal -->
			<div class="di-footer-col">
				<h4>{if $isEn}Portal Navigation{else}Navigasi Portal{/if}</h4>
				<ul class="di-footer-links">
					<li><a href="{$baseUrl}">{if $isEn}Home{else}Beranda{/if}</a></li>
					<li><a href="#daftar-jurnal">{if $isEn}Journals{else}Daftar Jurnal{/if}</a></li>
					<li><a href="https://denpasarinstitute.com/tentang-kami">{if $isEn}About Us{else}Tentang Kami{/if}</a></li>
					<li><a href="{url page="login"}">{if $isEn}Member Portal{else}Portal Anggota{/if}</a></li>
				</ul>
			</div>

			<!-- Col 4 -->
			<div class="di-footer-col">
				<p class="di-footer-note">
					{if $isEn}Professionally managed to advance research publication and knowledge dissemination.{else}Dikelola secara profesional untuk memajukan publikasi penelitian dan diseminasi ilmu pengetahuan.{/if}
				</p>
			</div>
		</div>

		<!-- Copyright Bottom Bar -->
		<div class="di-copyright-bar">
			<div class="di-container">
				{if $isEn}&copy; 2025 Denpasar Institute. All Rights Reserved.{else}&copy; 2025 Denpasar Institute. Semua Hak Cipta Dilindungi.{/if}
			</div>
		</div>
	</footer>

	<!-- Interactive Client-side Script -->
	<script>
		// Featured Journals Data for Carousel
		var featuredList = [
			{
				title: "Jurnal Hukum Prasada",
				abbr: "JHP",
				eissn: "2548-4524",
				pissn: "2337-795X",
				desc: "Journal title Initials Frequency DOI Print ISSN Online ISSN Editor-in-chief Publisher Indexing : Jurnal Hukum Prasada...",
				cover: "{$baseUrl}/public/site/images/featured-cover.jpg",
				url: "{$baseUrl}/index.php/JNK"
			},
			{
				title: "Jurnal Studi Ekonomi dan Akuntansi",
				abbr: "JSEA",
				eissn: "2987-1234",
				pissn: "2987-5678",
				desc: "Jurnal ilmiah yang menyajikan kajian mendalam mengenai ilmu ekonomi, akuntansi, dan manajemen keuangan terapan.",
				cover: "{$baseUrl}/public/journals/1/journalThumbnail_id_ID.png",
				url: "{$baseUrl}/index.php/jsea"
			},
			{
				title: "Jurnal SDM dan Ekonomi Terapan",
				abbr: "JSET",
				eissn: "2808-9876",
				pissn: "2808-5432",
				desc: "Eksplorasi hubungan antara pengembangan sumber daya manusia dan implementasi ekonomi terapan.",
				cover: "{$baseUrl}/public/journals/2/journalThumbnail_id_ID.jpg",
				url: "{$baseUrl}/index.php/JSET"
			},
			{
				title: "Jurnal Sains Pariwisata dan Perhotelan",
				abbr: "JSPP",
				eissn: "3032-7938",
				pissn: "3032-1122",
				desc: "Publikasi ilmiah mengenai perkembangan terkini industri pariwisata, perhotelan, dan keberlanjutan destinasi.",
				cover: "{$baseUrl}/public/journals/4/journalThumbnail_en_US.png",
				url: "{$baseUrl}/index.php/jspp"
			},
			{
				title: "Jurnal Sains Data & Kecerdasan Artifisial",
				abbr: "JSDKA",
				eissn: "2775-6543",
				pissn: "2775-8901",
				desc: "Publikasi riset mutakhir dalam bidang data science, artificial intelligence, machine learning, dan transformasi digital.",
				cover: "{$baseUrl}/public/journals/9/journalThumbnail_id_ID.png",
				url: "{$baseUrl}/index.php/jsdka"
			}
		];

		var curFeatIndex = 0;
		function updateFeaturedCard() {
			var f = featuredList[curFeatIndex];
			document.getElementById('featTitle').textContent = f.title;
			document.getElementById('featAbbr').textContent = f.abbr;
			document.getElementById('featEissn').textContent = f.eissn;
			document.getElementById('featPissn').textContent = f.pissn;
			document.getElementById('featDesc').textContent = f.desc;
			document.getElementById('featCover').src = f.cover;
			document.getElementById('featBtnVisit').href = f.url;
			
			var dots = document.querySelectorAll('.di-featured-dot');
			dots.forEach(function(dot, idx) {
				if (idx === curFeatIndex) {
					dot.classList.add('active');
				} else {
					dot.classList.remove('active');
				}
			});
		}

		function nextFeatured() {
			curFeatIndex = (curFeatIndex + 1) % featuredList.length;
			updateFeaturedCard();
		}

		function prevFeatured() {
			curFeatIndex = (curFeatIndex - 1 + featuredList.length) % featuredList.length;
			updateFeaturedCard();
		}

		function setFeatured(idx) {
			curFeatIndex = idx;
			updateFeaturedCard();
		}

		// Auto advance carousel every 6 seconds
		setInterval(nextFeatured, 6000);

		// Category & Search Filter
		var currentCategory = 'all';
		var currentPage = 1;
		var itemsPerPage = 9;

		function setCategory(cat, btn) {
			currentCategory = cat;
			currentPage = 1;
			var pills = document.querySelectorAll('.di-pill');
			pills.forEach(function(p) { p.classList.remove('active'); });
			if (btn) btn.classList.add('active');
			filterJournals();
		}

		function focusSearch() {
			var el = document.getElementById('journalSearchInput');
			el.focus();
			el.scrollIntoView({ behavior: 'smooth', block: 'center' });
		}

		function filterJournals() {
			var keyword = document.getElementById('journalSearchInput').value.toLowerCase().trim();
			var cards = document.querySelectorAll('.di-journal-card');
			var matchedCards = [];

			cards.forEach(function(card) {
				var cat = card.getAttribute('data-category');
				var title = card.getAttribute('data-title');
				var acronym = card.getAttribute('data-acronym');
				var issn = card.getAttribute('data-issn');

				var matchCategory = (currentCategory === 'all' || cat === currentCategory);
				var matchKeyword = (!keyword || title.indexOf(keyword) !== -1 || acronym.indexOf(keyword) !== -1 || issn.indexOf(keyword) !== -1);

				if (matchCategory && matchKeyword) {
					matchedCards.push(card);
				} else {
					card.style.display = 'none';
				}
			});

			// Paginate matched cards
			var total = matchedCards.length;
			var totalPages = Math.ceil(total / itemsPerPage) || 1;
			if (currentPage > totalPages) currentPage = totalPages;

			var startIdx = (currentPage - 1) * itemsPerPage;
			var endIdx = startIdx + itemsPerPage;

			matchedCards.forEach(function(card, idx) {
				if (idx >= startIdx && idx < endIdx) {
					card.style.display = 'flex';
				} else {
					card.style.display = 'none';
				}
			});

			// Update counter
			var startLabel = total === 0 ? 0 : startIdx + 1;
			var endLabel = Math.min(endIdx, total);
			document.getElementById('lblCountShown').textContent = startLabel + '-' + endLabel;
			document.getElementById('lblCountTotal').textContent = total;

			// Render Pagination
			renderPagination(totalPages);
		}

		function renderPagination(totalPages) {
			var cont = document.getElementById('paginationControls');
			if (totalPages <= 1) {
				cont.innerHTML = '';
				return;
			}

			var prevLbl = {if $isEn}'&lt; Prev'{else}'&lt; Sebelum'{/if};
			var nextLbl = {if $isEn}'Next &gt;'{else}'Lanjut &gt;'{/if};

			var html = '';
			if (currentPage > 1) {
				html += '<button class="di-page-btn di-page-nav" onclick="goToPage(' + (currentPage - 1) + ')">' + prevLbl + '</button>';
			} else {
				html += '<button class="di-page-btn di-page-nav" style="opacity: 0.5; cursor: not-allowed;" disabled>' + prevLbl + '</button>';
			}

			for (var i = 1; i <= totalPages; i++) {
				if (i === currentPage) {
					html += '<button class="di-page-btn active">' + i + '</button>';
				} else {
					html += '<button class="di-page-btn" onclick="goToPage(' + i + ')">' + i + '</button>';
				}
			}

			if (currentPage < totalPages) {
				html += '<button class="di-page-btn di-page-nav" onclick="goToPage(' + (currentPage + 1) + ')">' + nextLbl + '</button>';
			} else {
				html += '<button class="di-page-btn di-page-nav" style="opacity: 0.5; cursor: not-allowed;" disabled>' + nextLbl + '</button>';
			}

			cont.innerHTML = html;
		}

		function goToPage(page) {
			currentPage = page;
			filterJournals();
			document.getElementById('daftar-jurnal').scrollIntoView({ behavior: 'smooth' });
		}

		// Konfigurasi URL Google Form Pengelola Jurnal
		var GOOGLE_FORM_URL = "https://docs.google.com/forms/d/e/1FAIpQLSfMOGt-4mKgHnCMDzR7bB4Q5WDh6SY4hyMGMkdc64pcZnya3Q/viewform?embedded=true";
		var GOOGLE_FORM_DIRECT_URL = "https://docs.google.com/forms/d/e/1FAIpQLSfMOGt-4mKgHnCMDzR7bB4Q5WDh6SY4hyMGMkdc64pcZnya3Q/viewform";

		function toggleMobileMenu() {
			var menu = document.getElementById('diNavMenu');
			if (menu) menu.classList.toggle('mobile-open');
		}

		function toggleNavDropdown(e) {
			if (e) e.preventDefault();
			var dd = document.getElementById('navManajemen');
			if (dd) dd.classList.toggle('open');
		}

		function toggleLangMenu(e) {
			if (e) {
				e.preventDefault();
				e.stopPropagation();
			}
			var wrap = document.getElementById('langWrap');
			if (wrap) wrap.classList.toggle('open');
		}

		document.addEventListener('click', function(e) {
			var wrap = document.getElementById('langWrap');
			if (wrap && !wrap.contains(e.target)) {
				wrap.classList.remove('open');
			}
		});

		function jumpToTeam(role) {
			var dd = document.getElementById('navManajemen');
			if (dd) dd.classList.remove('open');
			var menu = document.getElementById('diNavMenu');
			if (menu) menu.classList.remove('mobile-open');
			var btn = document.querySelector('.di-team-tab[data-role="' + role + '"]');
			filterTeam(role, btn);
			var sec = document.getElementById('editor-reviewer');
			if (sec) sec.scrollIntoView({ behavior: 'smooth' });
		}

		function filterTeam(role, btn) {
			var tabs = document.querySelectorAll('.di-team-tab');
			tabs.forEach(function(t) { t.classList.remove('active'); });
			if (btn) btn.classList.add('active');

			var cards = document.querySelectorAll('.di-team-card');
			cards.forEach(function(card) {
				var cRole = card.getAttribute('data-role');
				if (role === 'all' || cRole === role) {
					card.style.display = 'flex';
				} else {
					card.style.display = 'none';
				}
			});
		}

		function openGFormModal() {
			var modal = document.getElementById('gformModal');
			var body = document.getElementById('gformModalBody');
			var infoMsg = {if $isEn}'If the form asks for Google Sign-In and does not appear here, click the button on the right.'{else}'Jika formulir meminta login Google dan tidak tampil di jendela ini, klik tombol di samping.'{/if};
			var btnMsg = {if $isEn}'Open Form Directly'{else}'Buka Formulir Langsung'{/if};
			body.innerHTML =
				'<div style="padding:14px 18px 4px 18px;background:#f8fafc;">' +
					'<img src="{$baseUrl}/public/site/images/form-header-banner.png" alt="Header Form Pengelola Jurnal Denpasar Institute" style="width:100%;height:auto;display:block;border-radius:10px;box-shadow:0 2px 8px rgba(0,0,0,0.06);">' +
				'</div>' +
				'<iframe src="' + GOOGLE_FORM_URL + '" loading="lazy">Loading...</iframe>' +
				'<div style="padding:10px 18px;background:#fff;border-top:1px solid #e2e8f0;display:flex;justify-content:space-between;align-items:center;font-size:12px;color:#64748b;flex-wrap:wrap;gap:8px;">' +
					'<span><i class="fas fa-info-circle" style="color:#0b3b8c;"></i> ' + infoMsg + '</span>' +
					'<a href="' + GOOGLE_FORM_DIRECT_URL + '" target="_blank" rel="noopener noreferrer" style="color:#0b3b8c;font-weight:600;text-decoration:none;"><i class="fas fa-external-link-alt"></i> ' + btnMsg + '</a>' +
				'</div>';
			modal.classList.add('open');
		}

		function closeGFormModal() {
			var modal = document.getElementById('gformModal');
			if (modal) modal.classList.remove('open');
		}

		function applyThemeIcon(theme) {
			var icon = document.getElementById('themeToggleIcon');
			var btn = document.getElementById('themeToggleBtn');
			if (!icon) return;
			if (theme === 'dark') {
				icon.className = 'fas fa-sun';
				if (btn) btn.setAttribute('title', 'Beralih ke Tema Terang');
			} else {
				icon.className = 'fas fa-moon';
				if (btn) btn.setAttribute('title', 'Beralih ke Tema Gelap');
			}
		}

		function toggleTheme() {
			var isDark = document.documentElement.getAttribute('data-theme') === 'dark';
			var nextTheme = isDark ? 'light' : 'dark';
			if (nextTheme === 'dark') {
				document.documentElement.setAttribute('data-theme', 'dark');
			} else {
				document.documentElement.removeAttribute('data-theme');
			}
			localStorage.setItem('di_theme', nextTheme);
			applyThemeIcon(nextTheme);
		}

		function updateNavbarScroll() {
			var navbar = document.querySelector('.di-navbar');
			if (!navbar) return;
			if (window.scrollY > 40) {
				navbar.classList.add('scrolled');
			} else {
				navbar.classList.remove('scrolled');
			}
		}

		// Initial filter & theme icon on load
		document.addEventListener('DOMContentLoaded', function() {
			applyThemeIcon(document.documentElement.getAttribute('data-theme') === 'dark' ? 'dark' : 'light');
			updateNavbarScroll();
			window.addEventListener('scroll', updateNavbarScroll, { passive: true });
			filterJournals();
		});
	</script>
</body>
</html>
