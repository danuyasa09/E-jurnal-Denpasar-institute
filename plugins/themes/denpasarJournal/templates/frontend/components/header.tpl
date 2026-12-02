{**
 * plugins/themes/denpasarJournal/templates/frontend/components/header.tpl
 *
 * Unified 3-column journal header with dynamic DB-driven banner,
 * top utility bar, full-width blue navbar, and left sidebar (Login, Navigation, Author Guideline).
 *}
{strip}
	{assign var="showingLogo" value=true}
	{if !$displayPageHeaderLogo}
		{assign var="showingLogo" value=false}
	{/if}
{/strip}
<!DOCTYPE html>
<html lang="{$currentLocale|replace:"_":"-"}" xml:lang="{$currentLocale|replace:"_":"-"}">
{if !$pageTitleTranslated}{capture assign="pageTitleTranslated"}{translate key=$pageTitle}{/capture}{/if}
{include file="frontend/components/headerHead.tpl"}
<body class="pkp_page_{$requestedPage|escape|default:"index"} pkp_op_{$requestedOp|escape|default:"index"}{if $showingLogo} has_site_logo{/if} dj-journal-theme" dir="{$currentLocaleLangDir|escape|default:"ltr"}">

	<div class="pkp_structure_page">

		<header class="pkp_structure_head dj-header" id="headerNavigationContainer" role="banner">
			{include file="frontend/components/skipLinks.tpl"}

			{* 1. Top Utility Bar (Portal Back Link + Daftar / Masuk / User Profile) *}
			<div class="dj-top-utility">
				<div class="dj-shell dj-top-utility-inner">
					<a href="{$baseUrl}" class="dj-portal-back">
						<span class="fa fa-arrow-left" aria-hidden="true"></span>
						<span>{translate key="plugins.themes.denpasarJournal.portalBack"}</span>
					</a>
					<div class="pkp_navigation_user_wrapper dj-user-nav" id="navigationUserWrapper">
						{load_menu name="user" id="navigationUser" ulClass="pkp_navigation_user" liClass="profile"}
					</div>
				</div>
			</div>

			{* 2. Dynamic Journal Header Banner *}
			<div class="pkp_head_wrapper dj-head-wrapper">
				<div class="dj-header-banner">
					<div class="dj-wing dj-wing-left" aria-hidden="true"></div>
					<div class="dj-wing dj-wing-right" aria-hidden="true"></div>

					<div class="dj-header-center">
						{capture assign="homeUrl"}
							{url page="index" router=PKP\core\PKPApplication::ROUTE_PAGE}
						{/capture}

						<div class="dj-header-logos">
							<a href="{$baseUrl}" class="dj-logo-link" title="Jurnal Ilmiah Denpasar Institute">
								<img src="{$djPortalJournalLogoUrl|default:"`$baseUrl`/plugins/themes/denpasarJournal/images/logo-jurnal-ilmiah.png"}" alt="Jurnal Ilmiah Denpasar Institute" class="dj-inst-logo dj-jurnal-ilmiah-logo">
							</a>
							<a href="{$baseUrl}" class="dj-logo-link" title="Denpasar Institute">
								<img src="{$djSiteLogoUrl|default:"`$baseUrl`/plugins/themes/denpasarJournal/images/logo-denpasar-institute.png"}" alt="Denpasar Institute" class="dj-inst-logo">
							</a>
							{if $djHeaderLogoUrl}
								<a href="{$homeUrl}" class="dj-logo-link" title="{$djJournalName|default:$displayPageHeaderTitle|escape}">
									<img src="{$djHeaderLogoUrl|escape}" alt="{$djHeaderLogoAlt|default:$djJournalName|default:$displayPageHeaderTitle|escape}" class="dj-ctx-logo">
								</a>
							{elseif $displayPageHeaderLogo}
								<a href="{$homeUrl}" class="dj-logo-link" title="{$djJournalName|default:$displayPageHeaderTitle|escape}">
									<img src="{$publicFilesDir}/{$displayPageHeaderLogo.uploadName|escape:"url"}" {if $displayPageHeaderLogo.altText != ''}alt="{$displayPageHeaderLogo.altText|escape}"{else}alt="{$djJournalName|default:$displayPageHeaderTitle|escape}"{/if} class="dj-ctx-logo">
								</a>
							{/if}
						</div>

						{if !$requestedPage || $requestedPage === 'index'}
							<h1 class="dj-header-title">
								<a href="{$homeUrl}">{$djJournalName|default:$displayPageHeaderTitle|escape}</a>
							</h1>
						{else}
							<div class="dj-header-title">
								<a href="{$homeUrl}">{$djJournalName|default:$displayPageHeaderTitle|escape}</a>
							</div>
						{/if}

						{if $djJournalSubtitle}
							<p class="dj-header-subtitle">{$djJournalSubtitle|escape}</p>
						{/if}

						{if $djOnlineIssn || $djPrintIssn}
							<div class="dj-header-issn">
								{if $djOnlineIssn}
									<span>E-ISSN: {$djOnlineIssn|escape}</span>
								{/if}
								{if $djOnlineIssn && $djPrintIssn}
									<span class="dj-issn-sep">|</span>
								{/if}
								{if $djPrintIssn}
									<span>P-ISSN: {$djPrintIssn|escape}</span>
								{/if}
							</div>
						{/if}
					</div>
				</div>

				{* Mobile Navigation Toggle & Journal Name Fallback *}
				<div class="pkp_site_name_wrapper dj-mobile-bar">
					<button class="pkp_site_nav_toggle" type="button" aria-label="Toggle Menu">
						<span>Open Menu</span>
					</button>
					<span class="dj-mobile-brand">{$djJournalAcronym|default:$djJournalName|default:$displayPageHeaderTitle|escape}</span>
				</div>

				{* 3. Primary Full-Width Navigation Bar *}
				{capture assign="primaryMenu"}
					{load_menu name="primary" id="navigationPrimary" ulClass="pkp_navigation_primary"}
				{/capture}

				<nav class="pkp_site_nav_menu dj-site-nav" aria-label="{translate|escape key="common.navigation.site"}">
					<a id="siteNav"></a>
					<div class="pkp_navigation_primary_row dj-nav-row">
						<div class="pkp_navigation_primary_wrapper dj-shell dj-nav-inner">
							{$primaryMenu}

							{if $currentContext && $requestedPage !== 'search'}
								<div class="pkp_navigation_search_wrapper dj-nav-search">
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="search"}" class="pkp_search pkp_search_desktop">
										<span class="fa fa-search" aria-hidden="true"></span>
										<span>{translate key="common.search"}</span>
									</a>
								</div>
							{/if}
						</div>
					</div>
				</nav>
			</div>
		</header>

		{* 4. Main Content & 3-Column Layout *}
		{if $isFullWidth}
			{assign var=hasSidebar value=0}
		{/if}

		{if $currentContext && empty($isFullWidth)}
			<div class="pkp_structure_content dj-shell dj-layout-3col">

				{* LEFT SIDEBAR: Login, Navigation Menu, Author Guideline *}
				<aside class="pkp_structure_sidebar dj-sidebar-left" role="complementary" aria-label="Menu Jurnal">

					{* Box 1: LOGIN / ACCOUNT *}
					<div class="dj-side-box dj-login-box">
						<h2 class="dj-side-title">
							{if $isUserLoggedIn}
								{translate key="plugins.themes.denpasarJournal.sidebar.account"}
							{else}
								{translate key="plugins.themes.denpasarJournal.sidebar.login"}
							{/if}
						</h2>
						<div class="dj-side-content">
							{if $isUserLoggedIn}
								<div class="dj-logged-in-card">
									<div class="dj-logged-user">
										<span class="fa fa-user-circle" aria-hidden="true"></span>
										<strong>{$loggedInUsername|escape}</strong>
									</div>
									<ul class="dj-side-links">
										<li>
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="submissions"}">
												<span class="fa fa-tachometer" aria-hidden="true"></span>
												{translate key="navigation.dashboard"}
											</a>
										</li>
										<li>
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="profile"}">
												<span class="fa fa-id-card-o" aria-hidden="true"></span>
												{translate key="user.profile"}
											</a>
										</li>
										<li>
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="submission"}">
												<span class="fa fa-paper-plane" aria-hidden="true"></span>
												{translate key="plugins.themes.denpasarJournal.sidebar.submitArticle"}
											</a>
										</li>
										<li>
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="login" op="signOut"}" class="dj-logout-link">
												<span class="fa fa-sign-out" aria-hidden="true"></span>
												{translate key="user.logOut"}
											</a>
										</li>
									</ul>
								</div>
							{else}
								<form class="dj-login-form" method="post" action="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="login" op="signIn"}" role="form">
									{csrf}
									<div class="dj-form-group">
										<label for="djSidebarUsername">
											{translate key="user.usernameOrEmail"} <span class="dj-req">*</span>
										</label>
										<input type="text" name="username" id="djSidebarUsername" required autocomplete="username">
									</div>
									<div class="dj-form-group">
										<label for="djSidebarPassword">
											{translate key="user.password"} <span class="dj-req">*</span>
										</label>
										<input type="password" name="password" id="djSidebarPassword" maxlength="32" required autocomplete="current-password">
									</div>
									<div class="dj-forgot-wrap">
										<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="login" op="lostPassword"}">
											{translate key="user.login.forgotPassword"}
										</a>
									</div>
									<div class="dj-remember-wrap">
										<label for="djSidebarRemember">
											<input type="checkbox" name="remember" id="djSidebarRemember" value="1" checked="checked">
											<span>{translate key="user.login.rememberUsernameAndPassword"}</span>
										</label>
									</div>
									<div class="dj-login-actions">
										{if !$disableUserReg}
											<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="user" op="register"}" class="dj-link-register">
												{translate key="user.register"}
											</a>
										{/if}
										<button type="submit" class="dj-btn-primary">
											{translate key="user.login"}
										</button>
									</div>
								</form>
							{/if}
						</div>
					</div>

					{* Box 2: NAVIGATION MENU *}
					<div class="dj-side-box">
						<h2 class="dj-side-title">{translate key="plugins.themes.denpasarJournal.sidebar.navigationMenu"}</h2>
						<div class="dj-side-content">
							<ul class="dj-side-links">
								<li>
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about"}">
										<span class="fa fa-angle-right" aria-hidden="true"></span>
										Focus and Scope
									</a>
								</li>
								<li>
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="editorialMasthead"}">
										<span class="fa fa-angle-right" aria-hidden="true"></span>
										{translate key="common.editorialMasthead"}
									</a>
								</li>
								<li>
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}">
										<span class="fa fa-angle-right" aria-hidden="true"></span>
										{translate key="about.submissions"}
									</a>
								</li>
								<li>
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="current"}">
										<span class="fa fa-angle-right" aria-hidden="true"></span>
										{translate key="navigation.current"}
									</a>
								</li>
								<li>
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}">
										<span class="fa fa-angle-right" aria-hidden="true"></span>
										{translate key="navigation.archives"}
									</a>
								</li>
								<li>
									<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="contact"}">
										<span class="fa fa-angle-right" aria-hidden="true"></span>
										{translate key="about.contact"}
									</a>
								</li>
							</ul>
						</div>
					</div>

					{* Box 3: AUTHOR GUIDELINE *}
					<div class="dj-side-box dj-guideline-box">
						<h2 class="dj-side-title">{translate key="plugins.themes.denpasarJournal.sidebar.authorGuideline"}</h2>
						<div class="dj-side-content dj-guideline-content">
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}" class="dj-guideline-card" title="{translate|escape key="plugins.themes.denpasarJournal.sidebar.viewGuidelines"}">
								<div class="dj-guideline-icon" aria-hidden="true">
									<span class="fa fa-file-text-o"></span>
								</div>
								<div class="dj-guideline-label">
									<strong>ARTICLE TEMPLATE &amp;</strong>
									<span>AUTHOR GUIDELINE</span>
								</div>
							</a>
							<p class="dj-guideline-desc">
								{translate key="plugins.themes.denpasarJournal.sidebar.authorGuidelineDesc"}
							</p>
							<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="submissions"}" class="dj-btn-outline-full">
								{translate key="plugins.themes.denpasarJournal.sidebar.viewGuidelines"}
							</a>
						</div>
					</div>

					{* Box 4: INDEXING *}
					<div class="dj-side-box dj-indexing-box">
						<h2 class="dj-side-title">{translate key="plugins.themes.denpasarJournal.sidebar.indexing"}</h2>
						<div class="dj-side-content dj-indexing-content">
							{if !empty($djIndexingLinks)}
								<ul class="dj-indexing-list">
									{foreach from=$djIndexingLinks item="djIndex"}
										<li>
											<a href="{$djIndex.url|escape}" target="_blank" rel="noopener noreferrer" class="dj-indexing-logo-link" title="{$djIndex.label|escape}" aria-label="{$djIndex.label|escape}">
												<img src="{$djIndex.logoUrl|escape}" alt="{$djIndex.label|escape}" class="dj-indexing-logo-img" loading="lazy">
											</a>
										</li>
									{/foreach}
								</ul>
							{else}
								<p class="dj-indexing-empty">
									{translate key="plugins.themes.denpasarJournal.sidebar.indexingEmpty"}
								</p>
							{/if}
						</div>
					</div>

				</aside>

				<div class="pkp_structure_main dj-main-col" role="main">
					<a id="pkp_content_main"></a>
		{else}
			<div class="pkp_structure_content dj-shell{if $hasSidebar} has_sidebar{/if}">
				<div class="pkp_structure_main dj-main-col" role="main">
					<a id="pkp_content_main"></a>
		{/if}
