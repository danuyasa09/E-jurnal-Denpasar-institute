<?php

/**
 * @file plugins/themes/denpasarJournal/DenpasarJournalPlugin.php
 *
 * Unified 3-column Child Theme for all Denpasar Institute journals (OJS 3.5).
 * Enforces the 60% White, 30% Blue, 10% Red brand palette and dynamic DB-driven headers.
 */

namespace APP\plugins\themes\denpasarJournal;

use APP\core\Application;
use APP\file\PublicFileManager;
use APP\template\TemplateManager;
use PKP\context\Context;
use PKP\plugins\Hook;
use PKP\plugins\ThemePlugin;

class DenpasarJournalPlugin extends ThemePlugin
{
    /**
     * Initialize the child theme, styles, scripts, and template hooks.
     */
    public function init(): void
    {
        $this->setParent('defaultthemeplugin');

        // Align parent DefaultThemePlugin LESS base colour with warm amber-orange palette
        $this->modifyStyle('stylesheet', [
            'addLessVariables' => '@bg-base: #c2410c;@bg-shade: #fffbeb;@bg-border-color: #fed7aa;',
        ]);

        // Load Poppins font (consistent with the main portal)
        $this->addStyle(
            'poppins',
            'https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700;800&display=swap',
            ['baseUrl' => '']
        );

        // Load unified 60-30-10 stylesheet after parent & context stylesheets
        $this->addStyle(
            'denpasarJournalStyle',
            'styles/journal-theme.css',
            ['priority' => TemplateManager::STYLE_SEQUENCE_LAST]
        );

        // Per-journal Indexing URL fields in Settings -> Website -> Appearance -> Theme
        foreach ($this->getIndexingDefinitions() as $def) {
            $this->addOption($def['key'], 'FieldText', [
                'label' => __($def['localeKey']),
                'description' => __('plugins.themes.denpasarJournal.option.indexingUrlDesc'),
                'default' => '',
            ]);
        }

        // Assign dynamic journal metadata consistently across all pages
        Hook::add('TemplateManager::display', $this->assignJournalThemeData(...));
    }

    /**
     * Populate standardized journal variables for the dynamic header, left/right sidebars, and index page.
     */
    public function assignJournalThemeData(string $hookName, array $args): bool
    {
        /** @var TemplateManager $templateMgr */
        $templateMgr = $args[0];
        $request = Application::get()->getRequest();
        $context = $request->getContext();

        if (!$context instanceof Context) {
            return false;
        }

        $publicFileManager = new PublicFileManager();
        $baseUrl = $request->getBaseUrl();
        $publicFilesDir = $baseUrl . '/' . $publicFileManager->getContextFilesPath($context->getId());

        $journalName = (string) $context->getLocalizedName();
        $englishName = (string) ($context->getData('name', 'en') ?? '');
        $acronym = (string) ($context->getLocalizedData('acronym') ?? '');

        $subtitle = '';
        if ($englishName !== '' && strcasecmp(trim($englishName), trim($journalName)) !== 0) {
            $subtitle = $englishName;
        } elseif ($acronym !== '') {
            $subtitle = $acronym;
        }

        $thumbnail = $this->resolveLocalizedAsset($context->getLocalizedData('journalThumbnail'), $context->getData('journalThumbnail'));
        $thumbnailUrl = $thumbnail && !empty($thumbnail['uploadName'])
            ? $publicFilesDir . '/' . rawurlencode($thumbnail['uploadName'])
            : $baseUrl . '/public/site/images/featured-cover.jpg';

        $headerLogo = $this->resolveLocalizedAsset($context->getLocalizedData('pageHeaderLogoImage'), $context->getData('pageHeaderLogoImage'));
        $headerLogoUrl = $headerLogo && !empty($headerLogo['uploadName'])
            ? $publicFilesDir . '/' . rawurlencode($headerLogo['uploadName'])
            : '';
        $headerLogoAlt = $headerLogo && !empty($headerLogo['altText'])
            ? (string) $headerLogo['altText']
            : $journalName;

        $description = (string) ($context->getLocalizedData('description') ?? '');
        if (trim(strip_tags($description)) === '') {
            $allDescriptions = $context->getData('description');
            if (is_array($allDescriptions)) {
                foreach ($allDescriptions as $candidate) {
                    if (is_string($candidate) && trim(strip_tags($candidate)) !== '') {
                        $description = $candidate;
                        break;
                    }
                }
            }
        }

        $templateMgr->assign([
            'djPortalJournalLogoUrl' => $baseUrl . '/plugins/themes/denpasarJournal/images/logo-jurnal-ilmiah.png',
            'djSiteLogoUrl' => $baseUrl . '/plugins/themes/denpasarJournal/images/logo-denpasar-institute.png',
            'djHeaderLogoUrl' => $headerLogoUrl,
            'djHeaderLogoAlt' => $headerLogoAlt,
            'djFallbackCoverUrl' => $baseUrl . '/public/site/images/featured-cover.jpg',
            'djJournalName' => $journalName,
            'djJournalSubtitle' => $subtitle,
            'djJournalAcronym' => $acronym,
            'djOnlineIssn' => trim((string) ($context->getData('onlineIssn') ?? '')),
            'djPrintIssn' => trim((string) ($context->getData('printIssn') ?? '')),
            'djJournalThumbnailUrl' => $thumbnailUrl,
            'djJournalDescription' => $description,
            'djIndexingLinks' => $this->resolveIndexingLinks((int) $context->getId(), $baseUrl),
        ]);

        return false;
    }

    /**
     * Supported indexing platforms configurable per journal in Appearance -> Theme.
     *
     * @return array<int, array{key: string, label: string, logoPath: string, localeKey: string}>
     */
    private function getIndexingDefinitions(): array
    {
        return [
            [
                'key' => 'indexingGoogleScholar',
                'label' => 'Google Scholar',
                'logoPath' => 'public/site/images/admin/gschoolar.png',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingGoogleScholar',
            ],
            [
                'key' => 'indexingGaruda',
                'label' => 'GARUDA',
                'logoPath' => 'public/site/images/admin/garudda.png',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingGaruda',
            ],
            [
                'key' => 'indexingSinta',
                'label' => 'SINTA',
                'logoPath' => 'plugins/themes/denpasarJournal/images/indexing/sinta.svg',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingSinta',
            ],
            [
                'key' => 'indexingDimensions',
                'label' => 'Dimensions',
                'logoPath' => 'plugins/themes/denpasarJournal/images/indexing/dimensions.svg',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingDimensions',
            ],
            [
                'key' => 'indexingCopernicus',
                'label' => 'Index Copernicus',
                'logoPath' => 'plugins/themes/denpasarJournal/images/indexing/copernicus.svg',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingCopernicus',
            ],
            [
                'key' => 'indexingCrossref',
                'label' => 'Crossref',
                'logoPath' => 'plugins/themes/denpasarJournal/images/indexing/crossref.svg',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingCrossref',
            ],
            [
                'key' => 'indexingScopus',
                'label' => 'Scopus',
                'logoPath' => 'plugins/themes/denpasarJournal/images/indexing/scopus.svg',
                'localeKey' => 'plugins.themes.denpasarJournal.option.indexingScopus',
            ],
        ];
    }

    /**
     * Collect sanitized HTTP/HTTPS indexing links and logo URLs configured for the given journal context.
     *
     * @return array<int, array{key: string, label: string, logoUrl: string, url: string}>
     */
    private function resolveIndexingLinks(int $contextId, string $baseUrl): array
    {
        $optionValues = $this->getOptionValues($contextId);
        $base = rtrim($baseUrl, '/');
        $links = [];
        foreach ($this->getIndexingDefinitions() as $def) {
            $rawUrl = trim((string) ($optionValues[$def['key']] ?? ''));
            if ($rawUrl === '') {
                continue;
            }
            $validated = filter_var($rawUrl, FILTER_VALIDATE_URL);
            if ($validated === false) {
                continue;
            }
            $scheme = strtolower((string) parse_url($validated, PHP_URL_SCHEME));
            if (!in_array($scheme, ['http', 'https'], true)) {
                continue;
            }
            $links[] = [
                'key' => $def['key'],
                'label' => $def['label'],
                'logoUrl' => $base . '/' . ltrim($def['logoPath'], '/'),
                'url' => $validated,
            ];
        }

        return $links;
    }

    /**
     * Resolve a localized file setting with fallback to any populated locale when missing for the current locale.
     */
    private function resolveLocalizedAsset(mixed $localizedValue, mixed $allLocaleValues): ?array
    {
        if (is_array($localizedValue) && !empty($localizedValue['uploadName'])) {
            return $localizedValue;
        }

        if (is_array($allLocaleValues)) {
            foreach ($allLocaleValues as $candidate) {
                if (is_array($candidate) && !empty($candidate['uploadName'])) {
                    return $candidate;
                }
            }
        }

        return null;
    }

    /**
     * Get the name of the settings file to be installed on new journal creation.
     */
    public function getContextSpecificPluginSettingsFile(): string
    {
        return $this->getPluginPath() . '/settings.xml';
    }

    /**
     * Get the name of the settings file to be installed site-wide when OJS is installed.
     */
    public function getInstallSitePluginSettingsFile(): string
    {
        return $this->getPluginPath() . '/settings.xml';
    }

    /**
     * @copydoc Plugin::getDisplayName()
     */
    public function getDisplayName(): string
    {
        return __('plugins.themes.denpasarJournal.name');
    }

    /**
     * @copydoc Plugin::getDescription()
     */
    public function getDescription(): string
    {
        return __('plugins.themes.denpasarJournal.description');
    }
}
