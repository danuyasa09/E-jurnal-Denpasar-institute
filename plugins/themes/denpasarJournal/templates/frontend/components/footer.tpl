{**
 * plugins/themes/denpasarJournal/templates/frontend/components/footer.tpl
 *
 * Closes central content column, renders right sidebar (Our Journal + active OJS blocks),
 * and renders unified Denpasar Institute footer.
 *}

	</div><!-- .pkp_structure_main -->

	{if empty($isFullWidth)}
		{capture assign="sidebarCode"}{call_hook name="Templates::Common::Sidebar"}{/capture}
		{if $currentContext}
			<aside class="pkp_structure_sidebar dj-sidebar-right" role="complementary" aria-label="Informasi Jurnal">

				{* Automatic OUR JOURNAL box driven by OJS database *}
				<div class="dj-side-box dj-our-journal-box">
					<h2 class="dj-side-title dj-side-title-red">
						{translate key="plugins.themes.denpasarJournal.sidebar.ourJournal"}
					</h2>
					<div class="dj-side-content dj-our-journal-content">
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="index"}" class="dj-cover-link">
							<img src="{$djJournalThumbnailUrl|default:$djFallbackCoverUrl}" alt="{$djJournalName|default:$siteTitle|escape}" class="dj-cover-img">
						</a>
						{if $djJournalAcronym || $djOnlineIssn || $djPrintIssn}
							<div class="dj-our-journal-meta">
								{if $djJournalAcronym}
									<span class="dj-acronym-badge">{$djJournalAcronym|escape}</span>
								{/if}
								{if $djOnlineIssn}
									<span class="dj-issn-meta">E-ISSN: {$djOnlineIssn|escape}</span>
								{elseif $djPrintIssn}
									<span class="dj-issn-meta">P-ISSN: {$djPrintIssn|escape}</span>
								{/if}
							</div>
						{/if}
						<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="submission"}" class="dj-btn-submit-red">
							<span class="fa fa-paper-plane" aria-hidden="true"></span>
							<span>{translate key="plugins.themes.denpasarJournal.sidebar.submitArticle"}</span>
						</a>
					</div>
				</div>

				{* Existing journal blocks (Visitor, Information, Maps, WebFeed, etc.) *}
				{if $sidebarCode}
					<div class="dj-dynamic-blocks">
						{$sidebarCode}
					</div>
				{/if}

			</aside>
		{elseif $sidebarCode}
			<div class="pkp_structure_sidebar left" role="complementary">
				{$sidebarCode}
			</div>
		{/if}
	{/if}
</div><!-- .pkp_structure_content -->

<footer class="pkp_structure_footer_wrapper dj-footer-wrapper" role="contentinfo">
	<a id="pkp_content_footer"></a>

	<div class="pkp_structure_footer dj-shell dj-footer-inner">
		{if $pageFooter}
			<div class="pkp_footer_content dj-footer-custom">
				{$pageFooter}
			</div>
		{else}
			<div class="dj-footer-default">
				<strong>{$djJournalName|default:$siteTitle|escape}</strong>
				<span> &mdash; Portal Publikasi Ilmiah Denpasar Institute</span>
			</div>
		{/if}

		<div class="pkp_brand_footer dj-brand-footer">
			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="about" op="aboutThisPublishingSystem"}">
				<img alt="{translate key="about.aboutThisPublishingSystem"}" src="{$baseUrl}/{$brandImage}">
			</a>
		</div>
	</div>

	<div class="dj-copyright-bar">
		<div class="dj-shell">
			&copy; 2025 Denpasar Institute &bull; {$djJournalName|default:$siteTitle|escape}
		</div>
	</div>
</footer>

</div><!-- .pkp_structure_page -->

{load_script context="frontend"}

{call_hook name="Templates::Common::Footer::PageFooter"}
</body>
</html>
