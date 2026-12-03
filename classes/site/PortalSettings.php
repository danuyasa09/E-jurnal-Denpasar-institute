<?php

/**
 * @file classes/site/PortalSettings.php
 *
 * Manages backoffice configuration for the Denpasar Institute site homepage (indexSite.tpl).
 */

namespace APP\site;

use APP\core\Request;
use APP\journal\Journal;
use Illuminate\Support\Facades\DB;

class PortalSettings
{
    public const SETTING_NAME = 'portalBackofficeConfig';

    /**
     * Allowed journal filter category slugs and bilingual labels.
     *
     * @return array<string, array{id: string, en: string}>
     */
    public static function getCategoryOptions(): array
    {
        return [
            'ekonomi' => ['id' => 'Ekonomi & Bisnis', 'en' => 'Economics & Business'],
            'hukum' => ['id' => 'Ilmu Hukum', 'en' => 'Law'],
            'sosial' => ['id' => 'Sosial & Politik', 'en' => 'Social & Politics'],
            'kesehatan' => ['id' => 'Kedokteran & Kesehatan', 'en' => 'Medicine & Health'],
            'teknik' => ['id' => 'Teknik & Sains', 'en' => 'Engineering & Science'],
            'lain' => ['id' => 'Lain-lain', 'en' => 'Others'],
        ];
    }

    /**
     * Default portal backoffice configuration.
     */
    public static function getDefaults(): array
    {
        return [
            'locationText' => 'Denpasar, Bali Indonesia',
            'contactEmail' => 'info@denpasarinstitute.id',
            'facebookUrl' => 'https://facebook.com/denpasarinstitute',
            'instagramUrl' => 'https://instagram.com/denpasarinstitute',
            'youtubeUrl' => 'https://youtube.com/@denpasarinstitute',
            'linkedinUrl' => 'https://linkedin.com/company/denpasarinstitute',
            'showProceedingLink' => false,
            'proceedingLabel' => 'Prosiding',
            'proceedingUrl' => '',
            'showBookChapterLink' => false,
            'bookChapterLabel' => 'Book Chapter',
            'bookChapterUrl' => '',
            'heroBadge_id' => 'PORTAL AKADEMIK',
            'heroBadge_en' => 'ACADEMIC PORTAL',
            'heroTitle' => 'E-Journal Denpasar Institute',
            'heroSubtitle_id' => 'Portal Resmi Jurnal Ilmiah & Publikasi Akademik Denpasar Institute',
            'heroSubtitle_en' => 'Official Scientific Journal & Academic Publication Portal of Denpasar Institute',
            'heroNote_id' => 'Dikelola oleh akademisi, peneliti, dan mahasiswa seluruh Indonesia.',
            'heroNote_en' => 'Managed by academics, researchers, and students across Indonesia.',
            'showTeamSection' => true,
            'teamTitle_id' => 'Dewan Editor & Reviewer',
            'teamTitle_en' => 'Editorial Board & Reviewers',
            'teamSubtitle_id' => 'Jajaran Editor dan Reviewer profesional yang menjaga standar kualitas publikasi ilmiah di lingkungan Denpasar Institute.',
            'teamSubtitle_en' => 'Professional Editors and Reviewers maintaining scientific publication quality standards at Denpasar Institute.',
            'googleFormUrl' => 'https://docs.google.com/forms/d/e/1FAIpQLSfMOGt-4mKgHnCMDzR7bB4Q5WDh6SY4hyMGMkdc64pcZnya3Q/viewform',
            'footerDesc_id' => 'Portal Jurnal Ilmiah resmi dikelola oleh Lembaga Riset & Pengembangan SDM Denpasar Institute',
            'footerDesc_en' => 'Official Scientific Journal Portal managed by Denpasar Institute Research & HR Development',
            'footerNote_id' => 'Dikelola secara profesional untuk memajukan publikasi penelitian dan diseminasi ilmu pengetahuan.',
            'footerNote_en' => 'Professionally managed to advance research publication and knowledge dissemination.',
            'copyrightYear' => '2026',
            'featuredJournalIds' => [7, 1, 2, 4, 9],
            'journalCategories' => [
                1 => 'ekonomi',
                2 => 'ekonomi',
                3 => 'sosial',
                4 => 'sosial',
                5 => 'teknik',
                6 => 'teknik',
                7 => 'hukum',
                9 => 'teknik',
                10 => 'sosial',
                11 => 'kesehatan',
                12 => 'sosial',
                13 => 'teknik',
                14 => 'sosial',
            ],
        ];
    }

    /**
     * Load stored portal settings merged with safe defaults.
     */
    public static function getConfig(): array
    {
        $defaults = self::getDefaults();
        $row = DB::table('site_settings')
            ->where('setting_name', self::SETTING_NAME)
            ->where('locale', '')
            ->value('setting_value');

        if (!is_string($row) || trim($row) === '') {
            return $defaults;
        }

        $decoded = json_decode($row, true);
        if (!is_array($decoded)) {
            return $defaults;
        }

        $merged = array_merge($defaults, $decoded);

        if (isset($decoded['journalCategories']) && is_array($decoded['journalCategories'])) {
            $cats = $defaults['journalCategories'];
            foreach ($decoded['journalCategories'] as $jid => $catSlug) {
                $cats[(int) $jid] = (string) $catSlug;
            }
            $merged['journalCategories'] = $cats;
        }

        if (isset($decoded['featuredJournalIds']) && is_array($decoded['featuredJournalIds'])) {
            $merged['featuredJournalIds'] = array_values(array_unique(array_map('intval', $decoded['featuredJournalIds'])));
        }

        return $merged;
    }

    /**
     * Validate, sanitize, persist settings to site_settings, and clear portal template cache.
     *
     * @param int[] $validJournalIds
     */
    public static function saveConfig(array $postData, array $validJournalIds): array
    {
        $defaults = self::getDefaults();
        $allowedCategories = array_keys(self::getCategoryOptions());
        $validIdSet = array_flip(array_map('intval', $validJournalIds));

        $cleanText = fn (string $key, int $maxLen = 250): string => mb_substr(
            trim((string) ($postData[$key] ?? $defaults[$key])),
            0,
            $maxLen,
            'UTF-8'
        );

        $featuredRaw = is_array($postData['featuredJournalIds'] ?? null) ? $postData['featuredJournalIds'] : [];
        $featuredIds = [];
        foreach ($featuredRaw as $rawId) {
            $id = (int) $rawId;
            if (isset($validIdSet[$id]) && !in_array($id, $featuredIds, true)) {
                $featuredIds[] = $id;
            }
        }

        $categoriesRaw = is_array($postData['journalCategories'] ?? null) ? $postData['journalCategories'] : [];
        $journalCategories = $defaults['journalCategories'];
        foreach ($categoriesRaw as $rawJid => $rawCat) {
            $jid = (int) $rawJid;
            $cat = trim((string) $rawCat);
            if (isset($validIdSet[$jid]) && in_array($cat, $allowedCategories, true)) {
                $journalCategories[$jid] = $cat;
            }
        }

        $year = preg_replace('/\D/', '', (string) ($postData['copyrightYear'] ?? $defaults['copyrightYear']));
        if ($year === '') {
            $year = $defaults['copyrightYear'];
        }

        $config = [
            'locationText' => $cleanText('locationText', 120) ?: $defaults['locationText'],
            'contactEmail' => filter_var(trim((string) ($postData['contactEmail'] ?? '')), FILTER_VALIDATE_EMAIL) ?: $defaults['contactEmail'],
            'facebookUrl' => self::sanitizeUrl((string) ($postData['facebookUrl'] ?? ''), $defaults['facebookUrl']),
            'instagramUrl' => self::sanitizeUrl((string) ($postData['instagramUrl'] ?? ''), $defaults['instagramUrl']),
            'youtubeUrl' => self::sanitizeUrl((string) ($postData['youtubeUrl'] ?? ''), $defaults['youtubeUrl']),
            'linkedinUrl' => self::sanitizeUrl((string) ($postData['linkedinUrl'] ?? ''), $defaults['linkedinUrl']),
            'showProceedingLink' => !empty($postData['showProceedingLink']),
            'proceedingLabel' => $cleanText('proceedingLabel', 60) ?: $defaults['proceedingLabel'],
            'proceedingUrl' => self::sanitizeUrl((string) ($postData['proceedingUrl'] ?? ''), ''),
            'showBookChapterLink' => !empty($postData['showBookChapterLink']),
            'bookChapterLabel' => $cleanText('bookChapterLabel', 60) ?: $defaults['bookChapterLabel'],
            'bookChapterUrl' => self::sanitizeUrl((string) ($postData['bookChapterUrl'] ?? ''), ''),
            'heroBadge_id' => $cleanText('heroBadge_id', 80) ?: $defaults['heroBadge_id'],
            'heroBadge_en' => $cleanText('heroBadge_en', 80) ?: $defaults['heroBadge_en'],
            'heroTitle' => $cleanText('heroTitle', 120) ?: $defaults['heroTitle'],
            'heroSubtitle_id' => $cleanText('heroSubtitle_id', 260) ?: $defaults['heroSubtitle_id'],
            'heroSubtitle_en' => $cleanText('heroSubtitle_en', 260) ?: $defaults['heroSubtitle_en'],
            'heroNote_id' => $cleanText('heroNote_id', 260) ?: $defaults['heroNote_id'],
            'heroNote_en' => $cleanText('heroNote_en', 260) ?: $defaults['heroNote_en'],
            'showTeamSection' => !empty($postData['showTeamSection']),
            'teamTitle_id' => $cleanText('teamTitle_id', 120) ?: $defaults['teamTitle_id'],
            'teamTitle_en' => $cleanText('teamTitle_en', 120) ?: $defaults['teamTitle_en'],
            'teamSubtitle_id' => $cleanText('teamSubtitle_id', 320) ?: $defaults['teamSubtitle_id'],
            'teamSubtitle_en' => $cleanText('teamSubtitle_en', 320) ?: $defaults['teamSubtitle_en'],
            'googleFormUrl' => self::sanitizeUrl((string) ($postData['googleFormUrl'] ?? ''), $defaults['googleFormUrl']),
            'footerDesc_id' => $cleanText('footerDesc_id', 300) ?: $defaults['footerDesc_id'],
            'footerDesc_en' => $cleanText('footerDesc_en', 300) ?: $defaults['footerDesc_en'],
            'footerNote_id' => $cleanText('footerNote_id', 320) ?: $defaults['footerNote_id'],
            'footerNote_en' => $cleanText('footerNote_en', 320) ?: $defaults['footerNote_en'],
            'copyrightYear' => mb_substr($year, 0, 10, 'UTF-8'),
            'featuredJournalIds' => $featuredIds,
            'journalCategories' => $journalCategories,
        ];

        $payload = json_encode($config, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

        DB::table('site_settings')->updateOrInsert(
            [
                'setting_name' => self::SETTING_NAME,
                'locale' => '',
            ],
            [
                'setting_value' => $payload,
            ]
        );

        // Clear compiled indexSite template cache so updates reflect immediately
        foreach (glob(dirname(__DIR__, 2) . '/cache/t_compile/*indexSite*') ?: [] as $cachedFile) {
            @unlink($cachedFile);
        }

        return $config;
    }

    /**
     * Build live DB-backed Featured Journals array for the hero carousel.
     *
     * @param Journal[] $journals
     * @param int[] $featuredIds
     * @return array<int, array<string, string>>
     */
    public static function resolveFeaturedJournals(
        array $journals,
        array $featuredIds,
        string $journalFilesPath,
        string $fallbackCoverUrl,
        Request $request
    ): array {
        $byId = [];
        foreach ($journals as $j) {
            $byId[(int) $j->getId()] = $j;
        }

        $selected = [];
        foreach ($featuredIds as $id) {
            if (isset($byId[(int) $id])) {
                $selected[] = $byId[(int) $id];
            }
        }
        if (empty($selected)) {
            $selected = array_slice(array_values($byId), 0, 5);
        }

        $router = $request->getRouter();
        $result = [];
        foreach ($selected as $journal) {
            $jid = (int) $journal->getId();
            $path = (string) $journal->getPath();
            $title = trim((string) $journal->getLocalizedName());
            $acronym = trim((string) ($journal->getLocalizedData('acronym') ?? ''));
            if ($acronym === '') {
                $acronym = strtoupper($path);
            }

            $eissn = trim((string) ($journal->getData('onlineIssn') ?? ''));
            $pissn = trim((string) ($journal->getData('printIssn') ?? ''));

            $desc = self::resolveJournalDescription($journal);
            $coverUrl = self::resolveJournalThumbnailUrl($journal, $journalFilesPath, $fallbackCoverUrl);

            $visitUrl = $router->url($request, $path, 'index');
            $submitUrl = $router->url($request, $path, 'user', 'register');

            $result[] = [
                'title' => $title,
                'abbr' => $acronym,
                'eissn' => $eissn !== '' ? $eissn : '-',
                'pissn' => $pissn !== '' ? $pissn : '-',
                'desc' => $desc !== '' ? $desc : $title,
                'cover' => $coverUrl,
                'url' => $visitUrl,
                'submitUrl' => $submitUrl,
            ];
        }

        return $result;
    }

    /**
     * Resolve localized journal thumbnail URL with cross-locale fallback.
     */
    public static function resolveJournalThumbnailUrl(
        Journal $journal,
        string $journalFilesPath,
        string $fallbackCoverUrl
    ): string {
        $thumb = $journal->getLocalizedData('journalThumbnail');
        if (is_array($thumb) && !empty($thumb['uploadName'])) {
            return $journalFilesPath . $journal->getId() . '/' . rawurlencode($thumb['uploadName']);
        }
        $all = $journal->getData('journalThumbnail');
        if (is_array($all)) {
            foreach ($all as $candidate) {
                if (is_array($candidate) && !empty($candidate['uploadName'])) {
                    return $journalFilesPath . $journal->getId() . '/' . rawurlencode($candidate['uploadName']);
                }
            }
        }
        return $fallbackCoverUrl;
    }

    /**
     * Resolve plain-text journal description with cross-locale fallback.
     */
    public static function resolveJournalDescription(Journal $journal): string
    {
        $desc = trim(strip_tags((string) ($journal->getLocalizedDescription() ?? '')));
        if ($desc !== '') {
            return $desc;
        }
        $all = $journal->getData('description');
        if (is_array($all)) {
            foreach ($all as $candidate) {
                if (is_string($candidate)) {
                    $clean = trim(strip_tags($candidate));
                    if ($clean !== '') {
                        return $clean;
                    }
                }
            }
        }
        return '';
    }

    /**
     * Sanitize URLs to allow only safe HTTP/HTTPS or anchor/relative paths.
     */
    private static function sanitizeUrl(string $raw, string $fallback): string
    {
        $trimmed = trim($raw);
        if ($trimmed === '') {
            return '';
        }
        if (str_starts_with($trimmed, '#') || str_starts_with($trimmed, '/')) {
            return $trimmed;
        }
        $validated = filter_var($trimmed, FILTER_VALIDATE_URL);
        if ($validated === false) {
            return $fallback;
        }
        $scheme = strtolower((string) parse_url($validated, PHP_URL_SCHEME));
        return in_array($scheme, ['http', 'https'], true) ? $validated : $fallback;
    }
}
