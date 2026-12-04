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
	<link rel="stylesheet" href="{$baseUrl}/public/site/portal-theme.css?v=2.8.0" type="text/css">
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
					<i class="fas fa-map-marker-alt"></i> {$portalConfig.locationText|default:'Denpasar, Bali Indonesia'|escape}
				</span>
				<span class="di-topbar-divider">|</span>
				<a href="mailto:{$portalConfig.contactEmail|default:'info@denpasarinstitute.id'|escape}" class="di-topbar-item">
					<i class="fas fa-envelope"></i> {$portalConfig.contactEmail|default:'info@denpasarinstitute.id'|escape}
				</a>
			</div>
			<div class="di-topbar-right">
				<a href="{url page="login"}" class="di-portal-link">
					<i class="fas fa-user-circle"></i> {if $isEn}Member Portal{else}Portal Anggota{/if}
				</a>
				<div class="di-social-links">
					{if $portalConfig.facebookUrl}<a href="{$portalConfig.facebookUrl|escape}" target="_blank" rel="noopener noreferrer" title="Facebook"><i class="fab fa-facebook-f"></i></a>{/if}
					{if $portalConfig.instagramUrl}<a href="{$portalConfig.instagramUrl|escape}" target="_blank" rel="noopener noreferrer" title="Instagram"><i class="fab fa-instagram"></i></a>{/if}
					{if $portalConfig.youtubeUrl}<a href="{$portalConfig.youtubeUrl|escape}" target="_blank" rel="noopener noreferrer" title="YouTube"><i class="fab fa-youtube"></i></a>{/if}
					{if $portalConfig.linkedinUrl}<a href="{$portalConfig.linkedinUrl|escape}" target="_blank" rel="noopener noreferrer" title="LinkedIn"><i class="fab fa-linkedin-in"></i></a>{/if}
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
				<li class="di-nav-item active"><a href="{$baseUrl}" onclick="scrollToPortalSection('beranda'); return false;">{if $isEn}Home{else}Beranda{/if}</a></li>
				<li class="di-nav-item"><a href="#daftar-jurnal" onclick="scrollToPortalSection('daftar-jurnal'); return false;">{if $isEn}Journals{else}Daftar Jurnal{/if}</a></li>
				<li class="di-nav-item">
					{if $portalConfig.proceedingUrl}
						<a href="{$portalConfig.proceedingUrl|escape}">Croshiding</a>
					{else}
						<a href="#daftar-jurnal" onclick="scrollToPortalSection('daftar-jurnal'); return false;">Croshiding</a>
					{/if}
				</li>
				<li class="di-nav-item">
					{if $portalConfig.bookChapterUrl}
						<a href="{$portalConfig.bookChapterUrl|escape}">Book Chapter</a>
					{else}
						<a href="#daftar-jurnal" onclick="scrollToPortalSection('daftar-jurnal'); return false;">Book Chapter</a>
					{/if}
				</li>
				{if $portalConfig.showTeamSection}
					<li class="di-nav-item di-nav-dropdown" id="navManajemen">
						<a href="javascript:void(0);" onclick="toggleNavDropdown(event);" aria-haspopup="true" aria-expanded="false" style="display: inline-flex; align-items: center; gap: 5px;">
							<span>{if $isEn}Journal Management{else}Jurnal Manajemen{/if}</span>
							<i class="fas fa-chevron-down" style="font-size: 10px;"></i>
						</a>
						<ul class="di-dropdown-menu">
							<li><a href="#editor-reviewer" onclick="jumpToTeam('editor'); return false;"><i class="fas fa-pen-nib" aria-hidden="true"></i><span>{if $isEn}Editors{else}Editor{/if}</span></a></li>
							<li><a href="#editor-reviewer" onclick="jumpToTeam('reviewer'); return false;"><i class="fas fa-microscope" aria-hidden="true"></i><span>Reviewer</span></a></li>
						</ul>
					</li>
				{/if}
				<li class="di-nav-item"><a href="{url page="reputableJournals"}">{if $isEn}Reputable Journals{else}Reputable Jurnal{/if}</a></li>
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
		<div class="di-hero-backgrounds" aria-hidden="true">
			<div class="di-hero-background active"></div>
			<div class="di-hero-background"></div>
		</div>
		<div class="di-hero-overlay"></div>
		<div class="di-container di-hero-inner">
			<div class="di-hero-left">
				<div class="di-badge-academic">
					<i class="fas fa-book-open"></i> {if $isEn}{$portalConfig.heroBadge_en|escape}{else}{$portalConfig.heroBadge_id|escape}{/if}
				</div>
				<h1 class="di-hero-title">
					{$portalConfig.heroTitle|escape}
				</h1>
				<p class="di-hero-subtitle">
					{if $isEn}{$portalConfig.heroSubtitle_en|escape}{else}{$portalConfig.heroSubtitle_id|escape}{/if}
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
					{if $isEn}{$portalConfig.heroNote_en|escape}{else}{$portalConfig.heroNote_id|escape}{/if}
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
				{assign var="jid" value=$journal->getId()}
				{assign var="thumbUrl" value=$portalJournalThumbs[$jid]|default:"`$baseUrl`/public/site/images/featured-cover.jpg"}
				{assign var="desc" value=$portalJournalDescs[$jid]|default:$journal->getLocalizedName()}
				{assign var="acronym" value=$journal->getLocalizedData('acronym')}
				{assign var="onlineIssn" value=$journal->getData('onlineIssn')}
				{assign var="cat" value=$portalConfig.journalCategories[$jid]|default:'lain'}

				<div class="di-journal-card" data-category="{$cat|escape}" data-title="{$journal->getLocalizedName()|escape|lower}" data-acronym="{$acronym|default:$journal->getPath()|lower}" data-issn="{$onlineIssn|default:''}">
					<div class="di-card-thumb">
						<a href="{$url}">
							<img src="{$thumbUrl|escape}" alt="{$journal->getLocalizedName()|escape}">
						</a>
					</div>
					<div class="di-card-body">
						<div class="di-card-tags">
							<span class="di-card-acronym">{$acronym|default:$journal->getPath()|upper|truncate:8:""}</span>
							{if $onlineIssn}
								<span class="di-card-issn">E-ISSN: {$onlineIssn|escape}</span>
							{else}
								<span class="di-card-issn">OJS Portal</span>
							{/if}
						</div>
						<h3 class="di-card-title">
							<a href="{$url}" title="{$journal->getLocalizedName()|escape}">
								{$journal->getLocalizedName()|escape}
							</a>
						</h3>
						<div class="di-card-desc">
							{$desc|escape}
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
	{if $portalConfig.showTeamSection}
	<section class="di-team-section" id="editor-reviewer">
		<div class="di-container">
			<div class="di-team-header">
				<div>
					<div class="di-team-badge">
						<i class="fas fa-users-cog"></i> {if $isEn}JOURNAL MANAGEMENT{else}JURNAL MANAJEMEN{/if}
					</div>
					<h2 class="di-team-title">{if $isEn}{$portalConfig.teamTitle_en|escape}{else}{$portalConfig.teamTitle_id|escape}{/if}</h2>
					<p class="di-team-sub">
						{if $isEn}{$portalConfig.teamSubtitle_en|escape}{else}{$portalConfig.teamSubtitle_id|escape}{/if}
					</p>
				</div>
				{assign var="editorCount" value=0}
				{assign var="reviewerCount" value=0}
				{foreach from=$portalTeamMembers item=mCount}
					{if $mCount.role == 'editor'}
						{assign var="editorCount" value=$editorCount+1}
					{else}
						{assign var="reviewerCount" value=$reviewerCount+1}
					{/if}
				{/foreach}
				<div class="di-team-controls">
					<button class="di-team-tab active" data-role="all" onclick="filterTeam('all', this)">
						<i class="fas fa-users"></i> {if $isEn}All{else}Semua{/if} ({$portalTeamMembers|@count})
					</button>
					<button class="di-team-tab" data-role="editor" onclick="filterTeam('editor', this)">
						<i class="fas fa-user-tie"></i> Editor ({$editorCount})
					</button>
					<button class="di-team-tab" data-role="reviewer" onclick="filterTeam('reviewer', this)">
						<i class="fas fa-user-check"></i> Reviewer ({$reviewerCount})
					</button>
					<button type="button" class="di-btn-gform" onclick="openGFormModal()">
						<i class="fas fa-file-alt"></i> {if $isEn}MANAGER FORM{else}FORM PENGELOLA{/if}
					</button>
				</div>
			</div>

			<div class="di-team-grid" id="teamGrid">
				{foreach from=$portalTeamMembers item=member}
					<div class="di-team-card" data-role="{$member.role|escape}">
						<div class="di-team-avatar-wrap">
							<img class="di-team-avatar" src="{$member.avatarUrl}" alt="{$member.name|escape}">
							<span class="di-team-role-icon {$member.role|escape}" title="{if $member.role == 'editor'}Editor{else}Reviewer{/if}">
								<i class="fas {if $member.role == 'editor'}fa-user-tie{else}fa-user-check{/if}"></i>
							</span>
						</div>
						<span class="di-team-role-pill {$member.role|escape}">
							<i class="fas {if $member.role == 'editor'}fa-pen-nib{else}fa-microscope{/if}"></i>
							{if $member.role == 'editor'}Editor{else}Reviewer{/if}
						</span>
						<h3 class="di-team-name">{$member.name|escape}</h3>
						<div class="di-team-meta"><i class="fas fa-university"></i> {$member.affiliation|escape}</div>
						{if $member.journalsLabel}
							<div class="di-team-meta"><i class="fas fa-book-open"></i> {$member.journalsLabel|escape}</div>
						{/if}
					</div>
				{foreachelse}
					<p style="grid-column: 1 / -1; text-align: center; color: #64748b;">
						{if $isEn}No editorial board or reviewer data available yet.{else}Belum ada data Dewan Editor maupun Reviewer yang tersedia.{/if}
					</p>
				{/foreach}
			</div>
		</div>
	</section>
	{/if}

	<!-- NATIVE JOURNAL MANAGER FORM MODAL -->
	<div class="di-modal-backdrop" id="gformModal" onclick="if(event.target===this) closeGFormModal();">
		<div class="di-modal-box di-modal-form-box">
			<div class="di-modal-head">
				<h3><i class="fas fa-file-alt"></i> {if $isEn}Journal Manager Application Form{else}Formulir Pendaftaran Pengelola Jurnal{/if}</h3>
				<button type="button" class="di-modal-close" onclick="closeGFormModal()" title="{if $isEn}Close{else}Tutup{/if}"><i class="fas fa-times"></i></button>
			</div>
			<div class="di-modal-body" id="gformModalBody">
				<div class="di-jmf-wrap">
					<div class="di-jmf-banner">
						<img src="{$baseUrl}/public/site/images/form-header-banner.png" alt="Header Form Pengelola Jurnal Denpasar Institute">
					</div>

					<div class="di-jmf-intro-card">
						<h4>FORM PENGELOLA JURNAL</h4>
						<div class="di-jmf-intro-body">
							<p>Jurnal ilmiah terbitan Denpasar Institute dikelola oleh <em>journal managers</em>, <em>editors</em>, <em>reviewers</em> dan staf admin dengan latar keilmuan sesuai <em>journal scope</em>. Ini dilakukan untuk menjaga mutu dan profesionalisme terbitan jurnal agar sesuai dengan aturan dan standar etika kepenulisan dan bebas dari konflik kepentingan.</p>
							<p>Kami menyampaikan terima kasih banyak atas kesediaan dan kepercayaan Bapak/Ibu yang bergabung bersama kami untuk mengelola jurnal ilmiah terbitan Denpasar Institute, Lembaga Riset &amp; Pengembangan SDM.</p>
							<p>Kami memberi kesempatan kepada calon <em>editors</em> dan <em>reviewers</em> yang sesuai dengan bidang ilmu dan skup jurnal untuk bergabung di Jurnal Ilmiah Denpasar Institute.</p>
							<p class="di-jmf-intro-sub">Denpasar Institute memberikan <em>benefits</em> kepada <em>editors</em> dan <em>reviewers</em> berupa:</p>
							<ul class="di-jmf-benefits">
								<li>- SK Editor dan/atau Reviewer</li>
								<li>- Sertifikat Editors dan/atau Reviewers</li>
								<li>- Jejaring Periset berlatar Akademisi dan Praktisi</li>
								<li>- Ruang Ekspresi dan Kreatifitas Ilmiah</li>
							</ul>
							<p class="di-jmf-intro-sub">Berikut daftar jurnal yang dikelola via OJS Denpasar Institute:</p>
							<ul class="di-jmf-journal-bullets">
								<li>Jurnal SDM dan Ekonomi Terapan (JSET)</li>
								<li>Jurnal Pendidikan dan Teknologi Pembelajaran (JPTP)</li>
								<li>Jurnal Sains Ekonomi dan Akutansi (JSEA)</li>
								<li>Jurnal Sains Pariwisata dan Perhotelan (JSPP)</li>
								<li>Jurnal Neraca Keadilan (JNK)</li>
								<li>Jurnal Aplikasi dan Inovasi IPTEK (JASINTEK)</li>
								<li>Jurnal Sains Data dan Kecerdasan Artifisial (JSDKA)</li>
								<li>Jurnal Komputasi Terapan dan Sistem Aplikasi (JKTSA)</li>
								<li>Journal of Health Promotion and Service Management (JHPSM)</li>
								<li>Journal of Creative Design and Digital Communication (JCDDC)</li>
								<li>International Journal of Linguistics and Discourse Analytics (IJOLIDA)</li>
								<li>International Journal of Art and Socio-Cultural Studies (IJAS)</li>
							</ul>
							<p class="di-jmf-closing">Salam literasi ilmiah dan berjejaring riset</p>
						</div>
						<p class="di-jmf-req-note"><span class="di-jmf-req">*</span> Menunjukkan pertanyaan yang wajib diisi</p>
					</div>

					<div id="jmfAlertError" class="di-jmf-alert error" style="display:none;"></div>

					<div id="jmfSuccessView" class="di-jmf-success-card" style="display:none;">
						<div class="di-jmf-success-icon"><i class="fas fa-check-circle"></i></div>
						<h4>Pendaftaran Berhasil Dikirim</h4>
						<p id="jmfSuccessMsg">Data pendaftaran Pengelola Jurnal Anda telah tersimpan dan dapat ditinjau oleh admin di Backoffice Portal.</p>
						<div class="di-jmf-success-actions">
							<button type="button" class="di-jmf-btn-primary" onclick="resetJmfSuccess()">Kirim Pendaftaran Lain</button>
							<button type="button" class="di-jmf-btn-ghost" onclick="closeGFormModal()">Tutup</button>
						</div>
					</div>

					<form id="journalManagerForm" class="di-jmf-form" method="post" action="{url page="index" op="submitManagerForm"}" enctype="multipart/form-data" onsubmit="return submitManagerApplication(event);">
						<input type="hidden" name="csrfToken" value="{$portalCsrfToken|escape}">

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_fullName">Nama Lengkap dengan Gelar <span class="di-jmf-req">*</span></label>
							<input type="text" id="jmf_fullName" name="fullName" class="di-jmf-input" placeholder="Jawaban Anda" required>
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_phone">HP/ Whatsapp <span class="di-jmf-req">*</span></label>
							<input type="text" id="jmf_phone" name="phoneWhatsapp" class="di-jmf-input di-jmf-input-sm" placeholder="Jawaban Anda" required>
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_affiliation">Afiliasi/Institusi</label>
							<input type="text" id="jmf_affiliation" name="affiliation" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_email">E-MAIL</label>
							<input type="email" id="jmf_email" name="email" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_address">Alamat</label>
							<input type="text" id="jmf_address" name="address" class="di-jmf-input" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_expertise">Bidang Ilmu</label>
							<input type="text" id="jmf_expertise" name="expertiseField" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<div class="di-jmf-label">Memiliki Pengalaman sebagai Editor atau Reviewer</div>
							<div class="di-jmf-choice-list">
								<label class="di-jmf-choice">
									<input type="radio" name="hasExperience" value="Ya">
									<span>Ya</span>
								</label>
								<label class="di-jmf-choice">
									<input type="radio" name="hasExperience" value="Tidak">
									<span>Tidak</span>
								</label>
							</div>
						</div>

						<div class="di-jmf-card">
							<div class="di-jmf-label">Daftar Sebagai (boleh pilih lebih dari satu)</div>
							<div class="di-jmf-choice-list">
								{foreach from=$managerFormRoles item=roleOpt}
									<label class="di-jmf-choice">
										<input type="checkbox" name="roles[]" value="{$roleOpt|escape}">
										<span>{$roleOpt|escape}</span>
									</label>
								{/foreach}
							</div>
						</div>

						<div class="di-jmf-card">
							<div class="di-jmf-label">Daftar pada Jurnal (boleh pilih lebih dari satu)</div>
							<div class="di-jmf-choice-list">
								{foreach from=$managerFormJournals item=jOpt}
									<label class="di-jmf-choice">
										<input type="checkbox" name="journals[]" value="{$jOpt|escape}">
										<span>{$jOpt|escape}</span>
									</label>
								{/foreach}
							</div>
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_shortProfile">
								Tuliskan Profil Singkat (contoh profil singkat bisa dilihat di
								<a href="https://www.konsultan.denpasarinstitute.com" target="_blank" rel="noopener noreferrer">www.konsultan.denpasarinstitute.com</a>):
							</label>
							<textarea id="jmf_shortProfile" name="shortProfile" class="di-jmf-textarea" rows="3" placeholder="Jawaban Anda"></textarea>
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_photoFile">Unggah Foto Setengah Badan untuk dimuat di web Jurnal Denpasar Institute (JPEG Max. 9 MB)</label>
							<p class="di-jmf-help">Upload 1 file gambar yang didukung (JPEG/PNG/WEBP). Maks 9 MB.</p>
							<label class="di-jmf-file-btn">
								<i class="fas fa-upload"></i>
								<span>Pilih Foto</span>
								<input type="file" id="jmf_photoFile" name="photoFile" accept="image/jpeg,image/png,image/webp" onchange="updateJmfFileName(this, 'jmf_photoName')">
							</label>
							<span class="di-jmf-file-name" id="jmf_photoName">Belum ada file dipilih</span>
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_orcid">ORCID ID</label>
							<input type="text" id="jmf_orcid" name="orcidId" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_sinta">SINTA ID</label>
							<input type="text" id="jmf_sinta" name="sintaId" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_scopus">SCOPUS ID</label>
							<input type="text" id="jmf_scopus" name="scopusId" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<label class="di-jmf-label" for="jmf_scholar">Google Scholar ID</label>
							<input type="text" id="jmf_scholar" name="scholarId" class="di-jmf-input di-jmf-input-md" placeholder="Jawaban Anda">
						</div>

						<div class="di-jmf-card">
							<div class="di-jmf-label">
								Saya bersedia menjadi anggota tim editors dan/atau reviewers. Foto &amp; Profil singkat diri saya boleh dicantumkan di website Denpasar Institute.
								<span class="di-jmf-req">*</span>
							</div>
							<div class="di-jmf-choice-list">
								<label class="di-jmf-choice">
									<input type="radio" name="consentPublic" value="Ya" required>
									<span>Ya</span>
								</label>
								<label class="di-jmf-choice">
									<input type="radio" name="consentPublic" value="Tidak" required>
									<span>Tidak</span>
								</label>
							</div>
						</div>

						<div class="di-jmf-card">
							<div class="di-jmf-label">Unggah Surat Pernyataan</div>
							<p class="di-jmf-help">
								*template tersedia pada:
								<a href="{$managerFormTemplateUrl|escape}" target="_blank" rel="noopener noreferrer">{$managerFormTemplateUrl|escape}</a><br>
								Upload 1 file yang didukung (PDF, DOC, DOCX, JPG, PNG). Maks 10 MB.
							</p>
							<label class="di-jmf-file-btn">
								<i class="fas fa-upload"></i>
								<span>Pilih Surat Pernyataan</span>
								<input type="file" id="jmf_statementFile" name="statementFile" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" onchange="updateJmfFileName(this, 'jmf_statementName')">
							</label>
							<span class="di-jmf-file-name" id="jmf_statementName">Belum ada file dipilih</span>
						</div>

						<div class="di-jmf-card">
							<div class="di-jmf-label">Unggah CV</div>
							<p class="di-jmf-help">Upload 1 file yang didukung (PDF, DOC, DOCX, JPG, PNG). Maks 10 MB.</p>
							<label class="di-jmf-file-btn">
								<i class="fas fa-upload"></i>
								<span>Pilih CV</span>
								<input type="file" id="jmf_cvFile" name="cvFile" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" onchange="updateJmfFileName(this, 'jmf_cvName')">
							</label>
							<span class="di-jmf-file-name" id="jmf_cvName">Belum ada file dipilih</span>
						</div>

						<div class="di-jmf-footer-actions">
							<button type="submit" id="jmfSubmitBtn" class="di-jmf-btn-primary">
								<i class="fas fa-paper-plane"></i> Kirim Pendaftaran
							</button>
							<button type="button" class="di-jmf-btn-clear" onclick="clearManagerApplicationForm()">
								Kosongkan Formulir
							</button>
						</div>
					</form>
				</div>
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
					{if $isEn}{$portalConfig.footerDesc_en|escape}{else}{$portalConfig.footerDesc_id|escape}{/if}
				</p>
				<div class="di-footer-contact">
					<div class="di-footer-contact-item">
						<i class="fas fa-map-marker-alt"></i>
						<span>{$portalConfig.locationText|default:'Denpasar, Bali 80239, Indonesia'|escape}</span>
					</div>
					<div class="di-footer-contact-item">
						<i class="fas fa-envelope"></i>
						<span>{$portalConfig.contactEmail|default:'info@denpasarinstitute.id'|escape}</span>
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
					{if $isEn}{$portalConfig.footerNote_en|escape}{else}{$portalConfig.footerNote_id|escape}{/if}
				</p>
			</div>
		</div>

		<!-- Copyright Bottom Bar -->
		<div class="di-copyright-bar">
			<div class="di-container">
				{if $isEn}&copy; {$portalConfig.copyrightYear|default:'2026'|escape} Denpasar Institute. All Rights Reserved.{else}&copy; {$portalConfig.copyrightYear|default:'2026'|escape} Denpasar Institute. Semua Hak Cipta Dilindungi.{/if}
			</div>
		</div>
	</footer>

	<!-- Interactive Client-side Script -->
	<script>
		var heroBackgrounds = {$portalHeroImages|@json_encode};
		if (!Array.isArray(heroBackgrounds) || !heroBackgrounds.length) {
			heroBackgrounds = ['{$baseUrl}/public/site/images/hero-perfect.png'];
		}
		var lastHeroBackgroundIndex = -1;
		var activeHeroBackgroundLayer = 0;
		var heroBackgroundLayers = document.querySelectorAll('.di-hero-background');
		var prefersReducedMotion = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

		heroBackgrounds.forEach(function(imageUrl) {
			var image = new Image();
			image.src = imageUrl;
		});

		function setRandomHeroBackground() {
			var nextIndex = Math.floor(Math.random() * heroBackgrounds.length);
			if (heroBackgrounds.length > 1 && nextIndex === lastHeroBackgroundIndex) {
				nextIndex = (nextIndex + 1 + Math.floor(Math.random() * (heroBackgrounds.length - 1))) % heroBackgrounds.length;
			}
			lastHeroBackgroundIndex = nextIndex;
			var nextLayer = 1 - activeHeroBackgroundLayer;
			heroBackgroundLayers[nextLayer].style.backgroundImage = 'url("' + heroBackgrounds[nextIndex] + '")';
			heroBackgroundLayers[nextLayer].classList.add('active');
			heroBackgroundLayers[activeHeroBackgroundLayer].classList.remove('active');
			activeHeroBackgroundLayer = nextLayer;
		}

		setRandomHeroBackground();
		if (heroBackgrounds.length > 1 && !prefersReducedMotion) window.setInterval(setRandomHeroBackground, 5000);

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

		// Endpoint form pendaftaran Pengelola Jurnal langsung di website
		var MANAGER_FORM_SUBMIT_URL = '{url page="index" op="submitManagerForm"}';

		function toggleMobileMenu() {
			var menu = document.getElementById('diNavMenu');
			if (menu) menu.classList.toggle('mobile-open');
		}

		function scrollToPortalSection(id) {
			if (id === 'beranda') {
				window.scrollTo({ top: 0, behavior: 'smooth' });
			} else {
				var target = document.getElementById(id);
				if (target) target.scrollIntoView({ behavior: 'smooth', block: 'start' });
			}
			var navItems = document.querySelectorAll('#diNavMenu > .di-nav-item');
			navItems.forEach(function(item) { item.classList.remove('active'); });
			var activeLink = document.querySelector('#diNavMenu > .di-nav-item > a[onclick*="' + id + '"]');
			if (activeLink && activeLink.parentElement) activeLink.parentElement.classList.add('active');
			var menu = document.getElementById('diNavMenu');
			if (menu) menu.classList.remove('mobile-open');
			var dropdown = document.getElementById('navManajemen');
			if (dropdown) dropdown.classList.remove('open');
		}

		function toggleNavDropdown(e) {
			if (e) e.preventDefault();
			var dd = document.getElementById('navManajemen');
			if (dd) {
				var isOpen = dd.classList.toggle('open');
				var link = dd.querySelector('a[aria-haspopup]');
				if (link) link.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
			}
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
			if (dd) {
				dd.classList.remove('open');
				document.querySelectorAll('#diNavMenu > .di-nav-item').forEach(function(item) { item.classList.remove('active'); });
				dd.classList.add('active');
			}
			var menu = document.getElementById('diNavMenu');
			if (menu) menu.classList.remove('mobile-open');
			var btn = document.querySelector('.di-team-tab[data-role="' + role + '"]');
			filterTeam(role, btn);
			var sec = document.getElementById('editor-reviewer');
			if (sec) sec.scrollIntoView({ behavior: 'smooth', block: 'start' });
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
			if (modal) modal.classList.add('open');
		}

		function closeGFormModal() {
			var modal = document.getElementById('gformModal');
			if (modal) modal.classList.remove('open');
		}

		function updateJmfFileName(input, labelId) {
			var lbl = document.getElementById(labelId);
			if (!lbl) return;
			if (input.files && input.files.length > 0) {
				lbl.textContent = input.files[0].name;
			} else {
				lbl.textContent = 'Belum ada file dipilih';
			}
		}

		function clearManagerApplicationForm() {
			var form = document.getElementById('journalManagerForm');
			if (form) form.reset();
			['jmf_photoName', 'jmf_statementName', 'jmf_cvName'].forEach(function(id) {
				var el = document.getElementById(id);
				if (el) el.textContent = 'Belum ada file dipilih';
			});
			var errBox = document.getElementById('jmfAlertError');
			if (errBox) {
				errBox.style.display = 'none';
				errBox.innerHTML = '';
			}
		}

		function resetJmfSuccess() {
			clearManagerApplicationForm();
			var form = document.getElementById('journalManagerForm');
			var okBox = document.getElementById('jmfSuccessView');
			if (okBox) okBox.style.display = 'none';
			if (form) form.style.display = 'flex';
		}

		function submitManagerApplication(e) {
			if (e) e.preventDefault();
			var form = document.getElementById('journalManagerForm');
			var btn = document.getElementById('jmfSubmitBtn');
			var errBox = document.getElementById('jmfAlertError');
			var okBox = document.getElementById('jmfSuccessView');
			var okMsg = document.getElementById('jmfSuccessMsg');
			var bodyWrap = document.getElementById('gformModalBody');
			if (!form || !btn) return false;

			errBox.style.display = 'none';
			errBox.innerHTML = '';
			btn.disabled = true;
			var origBtnHtml = btn.innerHTML;
			btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Mengirim...';

			fetch(MANAGER_FORM_SUBMIT_URL, {
				method: 'POST',
				body: new FormData(form),
				credentials: 'same-origin'
			})
			.then(function(res) { return res.json(); })
			.then(function(data) {
				btn.disabled = false;
				btn.innerHTML = origBtnHtml;
				if (data && data.status) {
					form.style.display = 'none';
					if (okMsg && data.content && data.content.message) {
						okMsg.textContent = data.content.message;
					}
					if (okBox) okBox.style.display = 'block';
					if (bodyWrap) bodyWrap.scrollTop = 0;
				} else {
					var errs = (data && data.content && Array.isArray(data.content.errors))
						? data.content.errors
						: ['Gagal mengirim formulir. Pastikan isian wajib sudah lengkap.'];
					errBox.innerHTML = '<strong><i class="fas fa-exclamation-triangle"></i> Periksa isian berikut:</strong><ul>' +
						errs.map(function(msg) { return '<li>' + String(msg).replace(/</g, '&lt;') + '</li>'; }).join('') +
						'</ul>';
					errBox.style.display = 'block';
					if (bodyWrap) bodyWrap.scrollTop = 0;
				}
			})
			.catch(function() {
				btn.disabled = false;
				btn.innerHTML = origBtnHtml;
				errBox.textContent = 'Terjadi gangguan koneksi saat mengirim data. Silakan coba lagi.';
				errBox.style.display = 'block';
				if (bodyWrap) bodyWrap.scrollTop = 0;
			});
			return false;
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
			if ('scrollRestoration' in history) history.scrollRestoration = 'manual';
			window.scrollTo(0, 0);
			var navItems = document.querySelectorAll('#diNavMenu > .di-nav-item');
			navItems.forEach(function(item) { item.classList.remove('active'); });
			var homeItem = document.querySelector('#diNavMenu > .di-nav-item:first-child');
			if (homeItem) homeItem.classList.add('active');
			applyThemeIcon(document.documentElement.getAttribute('data-theme') === 'dark' ? 'dark' : 'light');
			updateNavbarScroll();
			window.addEventListener('scroll', updateNavbarScroll, { passive: true });
			filterJournals();
		});
	</script>
</body>
</html>
