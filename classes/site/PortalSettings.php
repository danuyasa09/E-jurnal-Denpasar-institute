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
            'heroImages' => [
                'public/site/images/hero-perfect.png',
                'public/site/images/hero-building-clean2.png',
                'public/site/images/hero-building-clean.png',
                'public/site/images/hero-bg2.png',
                'public/site/images/hero-bg.png',
                'public/site/images/hero-banner.jpg',
                'public/site/images/hero-banner-clean.png',
            ],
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

        if (isset($decoded['heroImages']) && is_array($decoded['heroImages'])) {
            $cleanImages = [];
            foreach ($decoded['heroImages'] as $img) {
                $sanitized = self::sanitizeImagePath((string) $img);
                if ($sanitized !== '' && !in_array($sanitized, $cleanImages, true)) {
                    $cleanImages[] = $sanitized;
                }
            }
            $merged['heroImages'] = !empty($cleanImages) ? $cleanImages : $defaults['heroImages'];
        }

        return $merged;
    }

    /**
     * Validate, sanitize, persist settings (including hero images) to site_settings, and clear portal cache.
     *
     * @param int[] $validJournalIds
     * @param string[] $uploadErrors
     */
    public static function saveConfig(array $postData, array $validJournalIds, array $files = [], array &$uploadErrors = []): array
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

        if (!empty($postData['resetHeroImages'])) {
            $heroImages = $defaults['heroImages'];
        } else {
            $heroImages = [];
            $existingRaw = is_array($postData['heroImages'] ?? null) ? $postData['heroImages'] : [];
            $replaceFiles = self::normalizeFilesArray($files['heroImageReplace'] ?? null);

            foreach ($existingRaw as $slotKey => $rawPath) {
                $chosenPath = '';
                if (isset($replaceFiles[$slotKey]) && (int) ($replaceFiles[$slotKey]['error'] ?? UPLOAD_ERR_NO_FILE) !== UPLOAD_ERR_NO_FILE) {
                    $uploaded = self::processHeroImageUpload($replaceFiles[$slotKey], $uploadErrors);
                    if ($uploaded !== null) {
                        $chosenPath = $uploaded;
                    }
                }
                if ($chosenPath === '') {
                    $chosenPath = self::sanitizeImagePath((string) $rawPath);
                }
                if ($chosenPath !== '' && !in_array($chosenPath, $heroImages, true)) {
                    $heroImages[] = $chosenPath;
                }
            }

            $extraUrl = self::sanitizeImagePath((string) ($postData['heroImageUrlExtra'] ?? ''));
            if ($extraUrl !== '' && !in_array($extraUrl, $heroImages, true)) {
                $heroImages[] = $extraUrl;
            }

            foreach (self::normalizeFilesArray($files['heroImageUpload'] ?? null) as $fileEntry) {
                if ((int) ($fileEntry['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
                    continue;
                }
                $uploaded = self::processHeroImageUpload($fileEntry, $uploadErrors);
                if ($uploaded !== null && !in_array($uploaded, $heroImages, true)) {
                    $heroImages[] = $uploaded;
                }
            }

            if (empty($heroImages)) {
                $heroImages = $defaults['heroImages'];
            }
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
            'heroImages' => $heroImages,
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

    /**
     * Build previewable hero image URLs for the frontend portal homepage.
     *
     * @return string[]
     */
    public static function resolveHeroImageUrls(array $config, string $baseUrl): array
    {
        return array_map(fn (array $item): string => $item['previewUrl'], self::buildHeroImageItems($config, $baseUrl));
    }

    /**
     * Build stored raw value + resolved preview URL pairs for the Backoffice editor.
     *
     * @return array<int, array{raw: string, previewUrl: string}>
     */
    public static function buildHeroImageItems(array $config, string $baseUrl): array
    {
        $defaults = self::getDefaults()['heroImages'];
        $rawList = is_array($config['heroImages'] ?? null) && !empty($config['heroImages'])
            ? $config['heroImages']
            : $defaults;

        $normalizedBase = rtrim($baseUrl, '/');
        $items = [];
        foreach ($rawList as $raw) {
            $clean = self::sanitizeImagePath((string) $raw);
            if ($clean === '') {
                continue;
            }
            if (preg_match('#^https?://#i', $clean)) {
                $preview = $clean;
            } elseif (str_starts_with($clean, '/')) {
                $preview = $clean;
            } else {
                $preview = $normalizedBase . '/' . ltrim($clean, '/');
            }
            $items[] = [
                'raw' => $clean,
                'previewUrl' => $preview,
            ];
        }

        if (empty($items)) {
            foreach ($defaults as $def) {
                $items[] = [
                    'raw' => $def,
                    'previewUrl' => $normalizedBase . '/' . ltrim($def, '/'),
                ];
            }
        }

        return $items;
    }

    /**
     * Sanitize a hero background image URL or relative public path.
     */
    private static function sanitizeImagePath(string $raw): string
    {
        $trimmed = str_replace('\\', '/', trim($raw));
        if ($trimmed === '' || str_contains($trimmed, "\0") || str_contains($trimmed, '..')) {
            return '';
        }
        if (preg_match('#^https?://#i', $trimmed)) {
            $validated = filter_var($trimmed, FILTER_VALIDATE_URL);
            return $validated !== false ? $validated : '';
        }
        if (str_starts_with($trimmed, '/')) {
            return preg_match('#^/[A-Za-z0-9_./~%-]+$#', $trimmed) ? $trimmed : '';
        }
        $cleanRel = ltrim($trimmed, './');
        if (str_starts_with($cleanRel, 'public/') && preg_match('#^public/[A-Za-z0-9_./~%-]+$#', $cleanRel)) {
            return $cleanRel;
        }
        return '';
    }

    /**
     * Normalize single/multi-field $_FILES entry into [key => fileEntry].
     *
     * @return array<int|string, array<string, mixed>>
     */
    private static function normalizeFilesArray(?array $group): array
    {
        if (!is_array($group) || !isset($group['name'])) {
            return [];
        }
        if (!is_array($group['name'])) {
            return [$group];
        }
        $out = [];
        foreach ($group['name'] as $k => $name) {
            $out[$k] = [
                'name' => $name,
                'type' => $group['type'][$k] ?? '',
                'tmp_name' => $group['tmp_name'][$k] ?? '',
                'error' => $group['error'][$k] ?? UPLOAD_ERR_NO_FILE,
                'size' => $group['size'][$k] ?? 0,
            ];
        }
        return $out;
    }

    /**
     * Validate and move an uploaded hero image into public/site/images/hero/.
     *
     * @param string[] $errors
     */
    private static function processHeroImageUpload(array $fileEntry, array &$errors): ?string
    {
        $name = (string) ($fileEntry['name'] ?? 'file');
        $errCode = (int) ($fileEntry['error'] ?? UPLOAD_ERR_NO_FILE);
        if ($errCode === UPLOAD_ERR_NO_FILE) {
            return null;
        }
        if ($errCode !== UPLOAD_ERR_OK) {
            $errors[] = "Upload '$name' gagal (kode $errCode).";
            return null;
        }

        $size = (int) ($fileEntry['size'] ?? 0);
        if ($size <= 0 || $size > 5 * 1024 * 1024) {
            $errors[] = "Ukuran gambar '$name' harus antara 1B hingga 5MB.";
            return null;
        }

        $tmpPath = (string) ($fileEntry['tmp_name'] ?? '');
        if ($tmpPath === '' || !is_uploaded_file($tmpPath)) {
            $errors[] = "File upload '$name' tidak valid.";
            return null;
        }

        $imgInfo = @getimagesize($tmpPath);
        $extMap = [
            IMAGETYPE_JPEG => 'jpg',
            IMAGETYPE_PNG => 'png',
            IMAGETYPE_GIF => 'gif',
            IMAGETYPE_WEBP => 'webp',
        ];
        if (!is_array($imgInfo) || !isset($extMap[$imgInfo[2]])) {
            $errors[] = "File '$name' bukan gambar valid (JPG, PNG, WEBP, atau GIF).";
            return null;
        }

        $targetDir = dirname(__DIR__, 2) . '/public/site/images/hero';
        if (!is_dir($targetDir) && !@mkdir($targetDir, 0755, true)) {
            $errors[] = 'Gagal membuat direktori penyimpanan public/site/images/hero.';
            return null;
        }

        try {
            $rand = bin2hex(random_bytes(4));
        } catch (\Throwable $e) {
            $rand = substr(md5((string) microtime(true)), 0, 8);
        }
        $filename = 'hero-' . date('Ymd-His') . '-' . $rand . '.' . $extMap[$imgInfo[2]];
        $destPath = $targetDir . '/' . $filename;

        if (!@move_uploaded_file($tmpPath, $destPath)) {
            $errors[] = "Gagal menyimpan file '$name' ke server.";
            return null;
        }

        return 'public/site/images/hero/' . $filename;
    }
}
