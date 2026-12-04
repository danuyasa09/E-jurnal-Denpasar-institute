<?php

/**
 * @file classes/site/JournalManagerApplication.php
 *
 * Manages native Journal Manager (Editor & Reviewer) application form submissions
 * stored in db_ejurnal and displayed in the OJS Portal Backoffice.
 */

namespace APP\site;

use Illuminate\Support\Facades\DB;

class JournalManagerApplication
{
    public const TABLE = 'portal_journal_manager_applications';

    public const STATEMENT_TEMPLATE_URL = 'https://docs.google.com/document/d/1SMMbp39mQ8rf4j1NELgw3yoQpWS8frmo/edit?usp=sharing&ouid=116710474912686535066&rtpof=true&sd=true';

    public const ROLE_OPTIONS = [
        'Editorial Board',
        'Editor',
        'Journal Manager',
        'Reviewer',
        'Section Editor',
        'Editor-in-Chief',
    ];

    public const JOURNAL_OPTIONS = [
        '1. Jurnal SDM dan Ekonomi Terapan (JSET)',
        '2. Jurnal Pendidikan dan Teknologi Pembelajaran (JPTP)',
        '3. Jurnal Sains Ekonomi dan Akutansi (JSEA)',
        '4. Jurnal Sains Pariwisata dan Perhotelan (JSPP)',
        '5. Jurnal Neraca Keadilan (JUNEK)',
        '6. Jurnal Aplikasi dan Inovasi IPTEK (JASINTEK)',
        '7. Jurnal Sains Data dan Kecerdasan Artifisial (JSDKA)',
        '8. Jurnal of Komputasi Terapan dan Sistem Aplikasi (JKTSA)',
        '9. Journal of Health Promotion and Service Management (JHPSM)',
        '10. Journal of Creative Design and Digital Communication (JCDDC)',
        '11. International Journal of Linguistics and Discourse Analytics (IJOLIDA)',
        '12. International Journal of Art and Socio-Cultural Studies (IJAS)',
    ];

    public const STATUS_OPTIONS = [
        'pending' => 'Menunggu',
        'approved' => 'Diterima',
        'rejected' => 'Ditolak',
    ];

    private static bool $schemaChecked = false;

    /**
     * Ensure backing table exists safely without affecting OJS core migrations.
     */
    public static function ensureSchema(): void
    {
        if (self::$schemaChecked) {
            return;
        }

        DB::statement(
            'CREATE TABLE IF NOT EXISTS `' . self::TABLE . '` (
                `application_id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
                `full_name` VARCHAR(255) NOT NULL,
                `phone_whatsapp` VARCHAR(60) NOT NULL,
                `affiliation` VARCHAR(255) NULL,
                `email` VARCHAR(190) NULL,
                `address` TEXT NULL,
                `expertise_field` VARCHAR(255) NULL,
                `has_experience` VARCHAR(20) NULL,
                `roles_json` TEXT NULL,
                `journals_json` TEXT NULL,
                `short_profile` TEXT NULL,
                `photo_path` VARCHAR(255) NULL,
                `orcid_id` VARCHAR(120) NULL,
                `sinta_id` VARCHAR(120) NULL,
                `scopus_id` VARCHAR(120) NULL,
                `scholar_id` VARCHAR(120) NULL,
                `consent_public` VARCHAR(20) NOT NULL,
                `statement_path` VARCHAR(255) NULL,
                `cv_path` VARCHAR(255) NULL,
                `status` VARCHAR(30) NOT NULL DEFAULT \'pending\',
                `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                PRIMARY KEY (`application_id`),
                KEY `idx_pjma_status_created` (`status`, `created_at`)
            ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci'
        );

        self::$schemaChecked = true;
    }

    /**
     * Validate, store uploaded attachments, and insert a new application record.
     *
     * @return array{ok: bool, id?: int, errors?: string[]}
     */
    public static function submitFromRequest(array $post, array $files): array
    {
        self::ensureSchema();

        $clean = fn (string $key, int $maxLen = 255): string => mb_substr(
            trim((string) ($post[$key] ?? '')),
            0,
            $maxLen,
            'UTF-8'
        );

        $fullName = $clean('fullName', 255);
        $phoneWhatsapp = $clean('phoneWhatsapp', 60);
        $affiliation = $clean('affiliation', 255);
        $email = $clean('email', 190);
        $address = $clean('address', 1500);
        $expertiseField = $clean('expertiseField', 255);
        $hasExperienceRaw = $clean('hasExperience', 20);
        $shortProfile = $clean('shortProfile', 4000);
        $orcidId = $clean('orcidId', 120);
        $sintaId = $clean('sintaId', 120);
        $scopusId = $clean('scopusId', 120);
        $scholarId = $clean('scholarId', 120);
        $consentPublic = $clean('consentPublic', 20);

        $errors = [];

        if ($fullName === '') {
            $errors[] = 'Nama Lengkap dengan Gelar wajib diisi.';
        }
        if ($phoneWhatsapp === '') {
            $errors[] = 'HP/ Whatsapp wajib diisi.';
        }
        if ($email !== '' && filter_var($email, FILTER_VALIDATE_EMAIL) === false) {
            $errors[] = 'Format E-MAIL tidak valid.';
        }
        if (!in_array($consentPublic, ['Ya', 'Tidak'], true)) {
            $errors[] = 'Pertanyaan kesediaan menjadi anggota tim editors dan/atau reviewers wajib dipilih (Ya / Tidak).';
        }

        $hasExperience = in_array($hasExperienceRaw, ['Ya', 'Tidak'], true) ? $hasExperienceRaw : '';

        $roles = [];
        if (is_array($post['roles'] ?? null)) {
            foreach ($post['roles'] as $r) {
                $val = trim((string) $r);
                if (in_array($val, self::ROLE_OPTIONS, true) && !in_array($val, $roles, true)) {
                    $roles[] = $val;
                }
            }
        }

        $journals = [];
        if (is_array($post['journals'] ?? null)) {
            foreach ($post['journals'] as $j) {
                $val = trim((string) $j);
                if (in_array($val, self::JOURNAL_OPTIONS, true) && !in_array($val, $journals, true)) {
                    $journals[] = $val;
                }
            }
        }

        $savedPaths = [];

        $photoPath = self::handlePhotoUpload($files['photoFile'] ?? null, $errors);
        if ($photoPath !== null) {
            $savedPaths[] = $photoPath;
        }

        $statementPath = self::handleDocumentUpload($files['statementFile'] ?? null, 'statements', 'Surat Pernyataan', $errors);
        if ($statementPath !== null) {
            $savedPaths[] = $statementPath;
        }

        $cvPath = self::handleDocumentUpload($files['cvFile'] ?? null, 'cv', 'CV', $errors);
        if ($cvPath !== null) {
            $savedPaths[] = $cvPath;
        }

        if (!empty($errors)) {
            // Clean up any partial uploads from this rejected submission
            $rootDir = dirname(__DIR__, 2) . '/';
            foreach ($savedPaths as $relPath) {
                @unlink($rootDir . $relPath);
            }
            return ['ok' => false, 'errors' => $errors];
        }

        $id = DB::table(self::TABLE)->insertGetId([
            'full_name' => $fullName,
            'phone_whatsapp' => $phoneWhatsapp,
            'affiliation' => $affiliation,
            'email' => $email,
            'address' => $address,
            'expertise_field' => $expertiseField,
            'has_experience' => $hasExperience,
            'roles_json' => json_encode($roles, JSON_UNESCAPED_UNICODE),
            'journals_json' => json_encode($journals, JSON_UNESCAPED_UNICODE),
            'short_profile' => $shortProfile,
            'photo_path' => $photoPath ?? '',
            'orcid_id' => $orcidId,
            'sinta_id' => $sintaId,
            'scopus_id' => $scopusId,
            'scholar_id' => $scholarId,
            'consent_public' => $consentPublic,
            'statement_path' => $statementPath ?? '',
            'cv_path' => $cvPath ?? '',
            'status' => 'pending',
        ]);

        return ['ok' => true, 'id' => (int) $id];
    }

    /**
     * List all applications newest-first for the Backoffice table.
     *
     * @return array<int, array<string, mixed>>
     */
    public static function listAll(string $baseUrl): array
    {
        self::ensureSchema();
        $normalizedBase = rtrim($baseUrl, '/');
        $rows = DB::table(self::TABLE)
            ->orderByDesc('application_id')
            ->get();

        $out = [];
        foreach ($rows as $row) {
            $roles = json_decode((string) ($row->roles_json ?? '[]'), true);
            $journals = json_decode((string) ($row->journals_json ?? '[]'), true);

            $out[] = [
                'id' => (int) $row->application_id,
                'fullName' => (string) $row->full_name,
                'phoneWhatsapp' => (string) $row->phone_whatsapp,
                'affiliation' => (string) ($row->affiliation ?? ''),
                'email' => (string) ($row->email ?? ''),
                'address' => (string) ($row->address ?? ''),
                'expertiseField' => (string) ($row->expertise_field ?? ''),
                'hasExperience' => (string) ($row->has_experience ?? ''),
                'roles' => is_array($roles) ? $roles : [],
                'journals' => is_array($journals) ? $journals : [],
                'shortProfile' => (string) ($row->short_profile ?? ''),
                'photoUrl' => !empty($row->photo_path) ? $normalizedBase . '/' . ltrim((string) $row->photo_path, '/') : '',
                'orcidId' => (string) ($row->orcid_id ?? ''),
                'sintaId' => (string) ($row->sinta_id ?? ''),
                'scopusId' => (string) ($row->scopus_id ?? ''),
                'scholarId' => (string) ($row->scholar_id ?? ''),
                'consentPublic' => (string) ($row->consent_public ?? ''),
                'statementUrl' => !empty($row->statement_path) ? $normalizedBase . '/' . ltrim((string) $row->statement_path, '/') : '',
                'cvUrl' => !empty($row->cv_path) ? $normalizedBase . '/' . ltrim((string) $row->cv_path, '/') : '',
                'status' => isset(self::STATUS_OPTIONS[(string) $row->status]) ? (string) $row->status : 'pending',
                'createdAt' => (string) ($row->created_at ?? ''),
            ];
        }

        return $out;
    }

    public static function updateStatus(int $id, string $status): void
    {
        if ($id <= 0 || !isset(self::STATUS_OPTIONS[$status])) {
            return;
        }
        self::ensureSchema();
        DB::table(self::TABLE)
            ->where('application_id', $id)
            ->update(['status' => $status]);
    }

    public static function deleteById(int $id): void
    {
        if ($id <= 0) {
            return;
        }
        self::ensureSchema();
        $row = DB::table(self::TABLE)->where('application_id', $id)->first();
        if (!$row) {
            return;
        }

        $rootDir = dirname(__DIR__, 2) . '/';
        foreach (['photo_path', 'statement_path', 'cv_path'] as $col) {
            $rel = trim((string) ($row->{$col} ?? ''));
            if ($rel !== '' && str_starts_with($rel, 'public/site/uploads/manager-forms/')) {
                @unlink($rootDir . $rel);
            }
        }

        DB::table(self::TABLE)->where('application_id', $id)->delete();
    }

    private static function handlePhotoUpload(?array $file, array &$errors): ?string
    {
        if (!is_array($file) || (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
            return null;
        }
        $err = (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE);
        if ($err !== UPLOAD_ERR_OK) {
            $errors[] = "Upload Foto gagal (kode $err).";
            return null;
        }
        $size = (int) ($file['size'] ?? 0);
        if ($size <= 0 || $size > 9 * 1024 * 1024) {
            $errors[] = 'Ukuran Foto Setengah Badan maksimal 9 MB.';
            return null;
        }
        $tmp = (string) ($file['tmp_name'] ?? '');
        if ($tmp === '' || !is_uploaded_file($tmp)) {
            $errors[] = 'File Foto upload tidak valid.';
            return null;
        }
        $imgInfo = @getimagesize($tmp);
        $extMap = [
            IMAGETYPE_JPEG => 'jpg',
            IMAGETYPE_PNG => 'png',
            IMAGETYPE_WEBP => 'webp',
        ];
        if (!is_array($imgInfo) || !isset($extMap[$imgInfo[2]])) {
            $errors[] = 'Foto Setengah Badan harus berupa file gambar JPEG, PNG, atau WEBP.';
            return null;
        }

        return self::saveToUploadDir($tmp, 'photos', 'foto', $extMap[$imgInfo[2]], $errors);
    }

    private static function handleDocumentUpload(?array $file, string $subDir, string $label, array &$errors): ?string
    {
        if (!is_array($file) || (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE) === UPLOAD_ERR_NO_FILE) {
            return null;
        }
        $err = (int) ($file['error'] ?? UPLOAD_ERR_NO_FILE);
        if ($err !== UPLOAD_ERR_OK) {
            $errors[] = "Upload $label gagal (kode $err).";
            return null;
        }
        $size = (int) ($file['size'] ?? 0);
        if ($size <= 0 || $size > 10 * 1024 * 1024) {
            $errors[] = "Ukuran file $label maksimal 10 MB.";
            return null;
        }
        $tmp = (string) ($file['tmp_name'] ?? '');
        if ($tmp === '' || !is_uploaded_file($tmp)) {
            $errors[] = "File upload $label tidak valid.";
            return null;
        }

        $origExt = strtolower(pathinfo((string) ($file['name'] ?? ''), PATHINFO_EXTENSION));
        $allowedExts = ['pdf', 'doc', 'docx', 'jpg', 'jpeg', 'png'];
        if (!in_array($origExt, $allowedExts, true)) {
            $errors[] = "Format file $label harus PDF, DOC, DOCX, JPG, atau PNG.";
            return null;
        }

        if (function_exists('finfo_open')) {
            $finfo = @finfo_open(FILEINFO_MIME_TYPE);
            $mime = $finfo ? (string) @finfo_file($finfo, $tmp) : '';
            if ($finfo) {
                @finfo_close($finfo);
            }
            $blockedMimes = ['text/x-php', 'application/x-php', 'text/html', 'application/x-httpd-php'];
            if (in_array(strtolower($mime), $blockedMimes, true)) {
                $errors[] = "Tipe konten file $label tidak diizinkan.";
                return null;
            }
        }

        $prefix = $subDir === 'cv' ? 'cv' : 'surat';
        return self::saveToUploadDir($tmp, $subDir, $prefix, $origExt, $errors);
    }

    private static function saveToUploadDir(string $tmp, string $subDir, string $prefix, string $ext, array &$errors): ?string
    {
        $baseUploadDir = dirname(__DIR__, 2) . '/public/site/uploads/manager-forms';
        $targetDir = $baseUploadDir . '/' . $subDir;
        if (!is_dir($targetDir) && !@mkdir($targetDir, 0755, true)) {
            $errors[] = 'Gagal membuat direktori penyimpanan berkas.';
            return null;
        }

        $htaccessPath = $baseUploadDir . '/.htaccess';
        if (!file_exists($htaccessPath)) {
            @file_put_contents(
                $htaccessPath,
                "<FilesMatch \"\\.(php|phtml|php3|php4|php5|phar)$\">\n\tRequire all denied\n</FilesMatch>\n"
            );
        }

        try {
            $rand = bin2hex(random_bytes(4));
        } catch (\Throwable $e) {
            $rand = substr(md5((string) microtime(true)), 0, 8);
        }

        $filename = $prefix . '-' . date('Ymd-His') . '-' . $rand . '.' . $ext;
        if (!@move_uploaded_file($tmp, $targetDir . '/' . $filename)) {
            $errors[] = 'Gagal memindahkan file yang diunggah ke server.';
            return null;
        }

        return 'public/site/uploads/manager-forms/' . $subDir . '/' . $filename;
    }
}
