<?php

/**
 * @file pages/index/IndexHandler.php
 *
 * Copyright (c) 2014-2021 Simon Fraser University
 * Copyright (c) 2003-2021 John Willinsky
 * Distributed under the GNU GPL v3. For full terms see the file docs/COPYING.
 *
 * @class IndexHandler
 *
 * @ingroup pages_index
 *
 * @brief Handle site index requests.
 */

namespace APP\pages\index;

use APP\core\Application;
use APP\facades\Repo;
use APP\journal\JournalDAO;
use APP\observers\events\UsageEvent;
use APP\pages\issue\IssueHandler;
use APP\site\JournalManagerApplication;
use APP\site\PortalSettings;
use APP\template\TemplateManager;
use Illuminate\Support\Facades\DB;
use PKP\config\Config;
use PKP\core\JSONMessage;
use PKP\db\DAORegistry;
use PKP\facades\Locale;
use PKP\pages\index\PKPIndexHandler;
use PKP\security\Validation;

class IndexHandler extends PKPIndexHandler
{
    //
    // Public handler operations
    //
    /**
     * If no journal is selected, display list of journals.
     * Otherwise, display the index page for the selected journal.
     *
     * @param array $args
     * @param \APP\core\Request $request
     */
    public function index($args, $request)
    {
        $this->validate(null, $request);
        $journal = $request->getJournal();

        if (!$journal) {
            $hasNoContexts = null; // Avoid scrutinizer warnings
            $journal = $this->getTargetContext($request, $hasNoContexts);
            if ($journal) {
                // There's a target context but no journal in the current request. Redirect.
                $request->redirect($journal->getPath());
            }
            if ($hasNoContexts && Validation::isSiteAdmin()) {
                // No contexts created, and this is the admin.
                $request->redirect(null, 'admin', 'contexts');
            }
        }

        $this->setupTemplate($request);
        $router = $request->getRouter();
        $templateMgr = TemplateManager::getManager($request);
        $templateMgr->assign([
            'highlights' => $this->getHighlights($journal),
        ]);

        $this->_setupAnnouncements($journal ?? $request->getSite(), $templateMgr);
        if ($journal) {
            // Assign header and content for home page
            $templateMgr->assign([
                'additionalHomeContent' => $journal->getLocalizedData('additionalHomeContent'),
                'homepageImage' => $journal->getLocalizedData('homepageImage'),
                'homepageImageAltText' => $journal->getLocalizedData('homepageImageAltText'),
                'journalDescription' => $journal->getLocalizedData('description'),
            ]);

            $issue = Repo::issue()->getCurrent($journal->getId(), true);
            if (isset($issue) && $journal->getData('publishingMode') != \APP\journal\Journal::PUBLISHING_MODE_NONE) {
                // The current issue TOC/cover page should be displayed below the custom home page.
                IssueHandler::_setupIssueTemplate($request, $issue);
            }

            $templateMgr->display('frontend/pages/indexJournal.tpl');
            event(new UsageEvent(Application::ASSOC_TYPE_JOURNAL, $journal));
            return;
        } else {
            $journalDao = DAORegistry::getDAO('JournalDAO'); /** @var JournalDAO $journalDao */
            $site = $request->getSite();

            if ($site->getRedirect() && ($journal = $journalDao->getById($site->getRedirect())) != null) {
                $request->redirect($journal->getPath());
            }

            $journals = $journalDao->getAll(true)->toArray();
            $journalFilesPath = $request->getBaseUrl() . '/' . Config::getVar('files', 'public_files_dir') . '/journals/';
            $fallbackCoverUrl = $request->getBaseUrl() . '/public/site/images/featured-cover.jpg';
            $portalConfig = PortalSettings::getConfig();

            $journalThumbs = [];
            $journalDescs = [];
            foreach ($journals as $j) {
                $jid = (int) $j->getId();
                $journalThumbs[$jid] = PortalSettings::resolveJournalThumbnailUrl($j, $journalFilesPath, $fallbackCoverUrl);
                $journalDescs[$jid] = PortalSettings::resolveJournalDescription($j);
            }

            $templateMgr->assign([
                'pageTitleTranslated' => $site->getLocalizedTitle(),
                'about' => $site->getLocalizedAbout(),
                'journalFilesPath' => $journalFilesPath,
                'journals' => $journals,
                'portalConfig' => $portalConfig,
                'portalHeroImages' => PortalSettings::resolveHeroImageUrls($portalConfig, $request->getBaseUrl()),
                'portalFeaturedJournals' => PortalSettings::resolveFeaturedJournals(
                    $journals,
                    $portalConfig['featuredJournalIds'] ?? [],
                    $journalFilesPath,
                    $fallbackCoverUrl,
                    $request
                ),
                'portalJournalThumbs' => $journalThumbs,
                'portalJournalDescs' => $journalDescs,
                'portalTeamMembers' => $this->getPortalTeamMembers($journals, Locale::getLocale()),
                'portalCsrfToken' => $request->getSession()->token(),
                'managerFormRoles' => JournalManagerApplication::ROLE_OPTIONS,
                'managerFormJournals' => JournalManagerApplication::JOURNAL_OPTIONS,
                'managerFormTemplateUrl' => JournalManagerApplication::STATEMENT_TEMPLATE_URL,
                'site' => $site,
            ]);
            $templateMgr->setCacheability(TemplateManager::CACHEABILITY_NO_STORE);
            $templateMgr->display('frontend/pages/indexSite.tpl');
        }
    }

    /**
     * Handle native Journal Manager (Editor & Reviewer) application form submissions.
     *
     * @param array $args
     * @param \APP\core\Request $request
     */
    public function submitManagerForm($args, $request): JSONMessage
    {
        if (!$request->isPost()) {
            return new JSONMessage(false, ['errors' => ['Metode permintaan tidak valid.']]);
        }
        if (!$request->checkCSRF()) {
            return new JSONMessage(false, ['errors' => ['Sesi keamanan tidak valid. Muat ulang halaman lalu coba lagi.']]);
        }

        $result = JournalManagerApplication::submitFromRequest($_POST, $_FILES);
        if (!$result['ok']) {
            return new JSONMessage(false, ['errors' => $result['errors'] ?? ['Gagal menyimpan formulir.']]);
        }

        return new JSONMessage(true, [
            'applicationId' => $result['id'],
            'message' => 'Pendaftaran Pengelola Jurnal berhasil dikirim dan tersimpan di Backoffice.',
        ]);
    }

    /**
     * Load verified Editors and Reviewers across enabled journals for the portal homepage.
     *
     * @param \APP\journal\Journal[] $journals
     * @return array<int, array{userId: int, name: string, affiliation: string, role: string, journalsLabel: string, avatarUrl: string}>
     */
    private function getPortalTeamMembers(array $journals, string $locale): array
    {
        $journalLabels = [];
        $systemUsernames = ['admin', 'editor'];
        foreach ($journals as $journal) {
            $path = (string) $journal->getPath();
            $acronym = trim((string) ($journal->getLocalizedData('acronym') ?? ''));
            $journalLabels[(int) $journal->getId()] = $acronym !== '' ? $acronym : strtoupper($path);
            $systemUsernames[] = strtolower($path);
        }

        $rows = DB::table('users as u')
            ->join('user_user_groups as uug', 'uug.user_id', '=', 'u.user_id')
            ->join('user_groups as ug', 'ug.user_group_id', '=', 'uug.user_group_id')
            ->join('journals as j', function ($join) {
                $join->on('j.journal_id', '=', 'ug.context_id')
                    ->where('j.enabled', '=', 1);
            })
            ->where('u.disabled', '=', 0)
            ->whereIn('ug.role_id', [16, 17, 4096])
            ->select('u.user_id', 'u.username', 'ug.context_id', 'ug.role_id')
            ->get();

        if ($rows->isEmpty()) {
            return [];
        }

        $grouped = [];
        foreach ($rows as $row) {
            $usernameLower = strtolower(trim((string) $row->username));
            if (in_array($usernameLower, $systemUsernames, true)) {
                continue;
            }
            $uid = (int) $row->user_id;
            if (!isset($grouped[$uid])) {
                $grouped[$uid] = [
                    'username' => (string) $row->username,
                    'isEditor' => false,
                    'journals' => [],
                ];
            }
            if (in_array((int) $row->role_id, [16, 17], true)) {
                $grouped[$uid]['isEditor'] = true;
            }
            $cid = (int) $row->context_id;
            if (isset($journalLabels[$cid])) {
                $grouped[$uid]['journals'][$cid] = $journalLabels[$cid];
            }
        }

        if (empty($grouped)) {
            return [];
        }

        $settingsRows = DB::table('user_settings')
            ->whereIn('user_id', array_keys($grouped))
            ->whereIn('setting_name', ['givenName', 'familyName', 'affiliation'])
            ->select('user_id', 'locale', 'setting_name', 'setting_value')
            ->get();

        $userSettings = [];
        foreach ($settingsRows as $s) {
            $userSettings[(int) $s->user_id][(string) $s->setting_name][(string) $s->locale] = (string) $s->setting_value;
        }

        $members = [];
        foreach ($grouped as $uid => $info) {
            $formatted = $this->formatPortalTeamMember(
                $uid,
                $info['username'],
                $info['isEditor'] ? 'editor' : 'reviewer',
                array_values($info['journals']),
                $userSettings[$uid] ?? [],
                $locale
            );
            if ($formatted !== null) {
                $members[] = $formatted;
            }
        }

        usort($members, function (array $a, array $b): int {
            if ($a['role'] !== $b['role']) {
                return $a['role'] === 'editor' ? -1 : 1;
            }
            if ($a['journalCount'] !== $b['journalCount']) {
                return $b['journalCount'] <=> $a['journalCount'];
            }
            return $a['userId'] <=> $b['userId'];
        });

        return $members;
    }

    /**
     * Format and filter a user record into a clean portal team card payload.
     */
    private function formatPortalTeamMember(
        int $userId,
        string $username,
        string $role,
        array $journals,
        array $settings,
        string $locale
    ): ?array {
        $given = $this->pickLocalizedUserSetting($settings['givenName'] ?? [], $locale);
        $family = $this->pickLocalizedUserSetting($settings['familyName'] ?? [], $locale);
        $affiliation = rtrim(trim($this->pickLocalizedUserSetting($settings['affiliation'] ?? [], $locale)), ',');

        if ($affiliation === '' || !str_contains($affiliation, ' ')) {
            return null;
        }

        $fullName = $this->normalizeMemberName($given, $family);
        if ($fullName === '' || strcasecmp($fullName, $affiliation) === 0 || strcasecmp($fullName, $username) === 0) {
            return null;
        }

        // Skip obvious dummy/spam self-registrations until cleaned in DB
        if (preg_match('/(rokok|slot|asdasd|safsf|dfgdef|genvuvus|kimak|tyty|universitas\s+b$|\btest\b)/i', $username . ' ' . $fullName . ' ' . $affiliation)) {
            return null;
        }

        $initials = $this->buildInitials($fullName);
        $palette = $role === 'editor'
            ? ['#b3161b', '#880e12', '#fee2e2']
            : ['#0b3b8c', '#082454', '#dbeafe'];
        $bgColor = $palette[($userId % 2)];
        $bodyTint = $palette[2];
        $avatarSvg = sprintf(
            "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 120 120'><rect width='120' height='120' fill='%s'/><circle cx='60' cy='46' r='22' fill='#ffffff'/><path d='M22 112c4-22 20-34 38-34s34 12 38 34z' fill='%s'/><text x='60' y='52' text-anchor='middle' font-family='Arial' font-weight='bold' font-size='16' fill='%s'>%s</text></svg>",
            $bgColor,
            $bodyTint,
            $bgColor,
            htmlspecialchars($initials, ENT_QUOTES, 'UTF-8')
        );

        $journalsLabel = count($journals) > 3
            ? implode(', ', array_slice($journals, 0, 3)) . ' +' . (count($journals) - 3)
            : implode(', ', $journals);

        return [
            'userId' => $userId,
            'name' => $fullName,
            'affiliation' => $affiliation,
            'role' => $role,
            'journalCount' => count($journals),
            'journalsLabel' => $journalsLabel,
            'avatarUrl' => 'data:image/svg+xml;utf8,' . rawurlencode($avatarSvg),
        ];
    }

    /**
     * Resolve a localized user setting value with fallback to other populated locales.
     */
    private function pickLocalizedUserSetting(array $valuesByLocale, string $preferredLocale): string
    {
        foreach ([$preferredLocale, 'en', 'id'] as $loc) {
            if (!empty($valuesByLocale[$loc]) && trim($valuesByLocale[$loc]) !== '') {
                return trim($valuesByLocale[$loc]);
            }
        }
        foreach ($valuesByLocale as $val) {
            if (trim((string) $val) !== '') {
                return trim((string) $val);
            }
        }
        return '';
    }

    /**
     * Deduplicate repeated consecutive name tokens and normalize all-caps/all-lowercase names.
     */
    private function normalizeMemberName(string $given, string $family): string
    {
        $given = trim($given);
        $family = trim($family);
        if ($given !== '' && strcasecmp($given, $family) === 0) {
            $family = '';
        }
        $raw = trim($given . ' ' . $family);
        if ($raw === '') {
            return '';
        }
        $tokens = preg_split('/\s+/', $raw) ?: [];
        $deduped = [];
        foreach ($tokens as $tok) {
            if (empty($deduped) || strcasecmp(end($deduped), $tok) !== 0) {
                $deduped[] = $tok;
            }
        }
        $clean = implode(' ', $deduped);
        if ($clean === mb_strtolower($clean, 'UTF-8') || $clean === mb_strtoupper($clean, 'UTF-8')) {
            return mb_convert_case($clean, MB_CASE_TITLE, 'UTF-8');
        }
        return $clean;
    }

    /**
     * Extract up to 2 uppercase initials from a display name.
     */
    private function buildInitials(string $name): string
    {
        $parts = preg_split('/\s+/', trim($name)) ?: [];
        if (count($parts) === 0) {
            return 'DI';
        }
        if (count($parts) === 1) {
            return mb_strtoupper(mb_substr($parts[0], 0, 2, 'UTF-8'), 'UTF-8');
        }
        $first = mb_substr($parts[0], 0, 1, 'UTF-8');
        $last = mb_substr(end($parts), 0, 1, 'UTF-8');
        return mb_strtoupper($first . $last, 'UTF-8');
    }
}
