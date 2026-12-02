{**
 * plugins/themes/denpasarJournal/templates/frontend/pages/indexJournal.tpl
 *
 * Unified journal homepage template:
 * - Blue pill title header
 * - Always displays journal description if populated
 * - Announcements & Current Issue TOC
 *}
{include file="frontend/components/header.tpl" pageTitleTranslated=$currentJournal->getLocalizedName()}

<div class="page_index_journal dj-index-journal">

	<div class="dj-journal-pill-title">
		{$currentJournal->getLocalizedName()|escape}
	</div>

	{call_hook name="Templates::Index::journal"}

	{if $highlights && $highlights->count()}
		{include file="frontend/components/highlights.tpl" highlights=$highlights}
	{/if}

	{* Always display journal summary consistently across all journals *}
	{assign var="effectiveDescription" value=$djJournalDescription|default:$journalDescription}
	{if $effectiveDescription}
		<section class="homepage_about dj-homepage-about">
			<a id="homepageAbout"></a>
			{$effectiveDescription}
		</section>
	{/if}

	{include file="frontend/objects/announcements_list.tpl" numAnnouncements=$numAnnouncementsHomepage}

	{* Latest Issue *}
	{if $issue}
		<section class="current_issue dj-current-issue">
			<a id="homepageIssue"></a>
			<h2>
				{translate key="journal.currentIssue"}
			</h2>
			<div class="current_issue_title">
				{$issue->getIssueIdentification()|escape}
			</div>
			{include file="frontend/objects/issue_toc.tpl" heading="h3"}
			<a href="{url router=PKP\core\PKPApplication::ROUTE_PAGE page="issue" op="archive"}" class="read_more">
				{translate key="journal.viewAllIssues"}
			</a>
		</section>
	{/if}

	{* Additional Homepage Content *}
	{if $additionalHomeContent}
		<div class="additional_content dj-additional-content">
			{$additionalHomeContent}
		</div>
	{/if}
</div>

{include file="frontend/components/footer.tpl"}
