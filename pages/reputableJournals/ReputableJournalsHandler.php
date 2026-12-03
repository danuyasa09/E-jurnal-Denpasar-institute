<?php

namespace APP\pages\reputableJournals;

use APP\journal\JournalDAO;
use APP\template\TemplateManager;
use PKP\config\Config;
use PKP\db\DAORegistry;
use APP\handler\Handler;

class ReputableJournalsHandler extends Handler
{
    public function index($args, $request)
    {
        $this->setupTemplate($request);

        $journalDao = DAORegistry::getDAO('JournalDAO');
        $journals = $journalDao->getAll(true)->toArray();
        $templateManager = TemplateManager::getManager($request);

        $templateManager->assign([
            'pageTitleTranslated' => 'Reputable Journals | Denpasar Institute',
            'journals' => $journals,
            'journalFilesPath' => $request->getBaseUrl() . '/' . Config::getVar('files', 'public_files_dir') . '/journals/',
            'site' => $request->getSite(),
        ]);
        $templateManager->setCacheability(TemplateManager::CACHEABILITY_PUBLIC);
        $templateManager->display('frontend/pages/reputableJournals.tpl');
    }
}
