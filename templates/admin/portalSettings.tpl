{**
 * templates/admin/portalSettings.tpl
 *
 * Dedicated Backoffice admin panel for managing the Denpasar Institute portal homepage.
 *}
{extends file="layouts/backend.tpl"}

{block name="page"}
	<div class="dj-bo-wrap">
		<div class="dj-bo-header-banner">
			<div>
				<h1>Backoffice Halaman Utama Portal</h1>
				<p class="dj-bo-header-sub">Atur konten Hero, Jurnal Unggulan, kategori, navigasi, dan footer halaman depan portal.</p>
			</div>
			<div class="dj-bo-header-actions">
				<a href="{$adminIndexUrl|escape}" class="dj-bo-btn-ghost">
					&larr; Administrasi
				</a>
				<a href="{$portalPreviewUrl|escape}" target="_blank" rel="noopener noreferrer" class="dj-bo-preview-btn">
					Lihat Halaman Utama Portal &nearr;
				</a>
			</div>
		</div>

		{if $portalSaved}
			<div class="dj-bo-alert-ok">
				<span>&#10004;</span>
				<span>Pengaturan halaman utama portal berhasil disimpan dan cache langsung diperbarui.</span>
			</div>
		{/if}

		{if $portalAppSaved}
			<div class="dj-bo-alert-ok">
				<span>&#10004;</span>
				<span>Data pendaftar Pengelola Jurnal berhasil diperbarui.</span>
			</div>
		{/if}

		{if $portalUploadErr}
			<div class="dj-bo-alert-warn">
				<span>&#9888;</span>
				<span>{$portalUploadErr|escape}</span>
			</div>
		{/if}

		<form method="post" action="{url op="portalSettings"}" enctype="multipart/form-data">
			{csrf}

			{* 1. Hero & Identitas Portal *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">1</span>
					<h2>Hero &amp; Identitas Portal</h2>
				</div>
				<div class="dj-bo-card-body">
					<p class="dj-bo-card-desc">Mengatur judul utama, subjudul, badge akademik (Indonesia &amp; Inggris), serta kontak pada bar paling atas portal.</p>
					<div class="dj-bo-grid">
						<div class="dj-bo-field full">
							<label for="bo_heroTitle">Judul Utama Hero</label>
							<input type="text" id="bo_heroTitle" name="heroTitle" value="{$portalConfig.heroTitle|escape}" required>
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroBadge_id">Badge Hero (Indonesia)</label>
							<input type="text" id="bo_heroBadge_id" name="heroBadge_id" value="{$portalConfig.heroBadge_id|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroBadge_en">Badge Hero (English)</label>
							<input type="text" id="bo_heroBadge_en" name="heroBadge_en" value="{$portalConfig.heroBadge_en|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroSubtitle_id">Subjudul Hero (Indonesia)</label>
							<textarea id="bo_heroSubtitle_id" name="heroSubtitle_id" rows="2">{$portalConfig.heroSubtitle_id|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroSubtitle_en">Subjudul Hero (English)</label>
							<textarea id="bo_heroSubtitle_en" name="heroSubtitle_en" rows="2">{$portalConfig.heroSubtitle_en|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroNote_id">Catatan Kaki Hero (Indonesia)</label>
							<input type="text" id="bo_heroNote_id" name="heroNote_id" value="{$portalConfig.heroNote_id|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroNote_en">Catatan Kaki Hero (English)</label>
							<input type="text" id="bo_heroNote_en" name="heroNote_en" value="{$portalConfig.heroNote_en|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_locationText">Alamat / Lokasi Topbar</label>
							<input type="text" id="bo_locationText" name="locationText" value="{$portalConfig.locationText|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_contactEmail">Email Kontak Topbar &amp; Footer</label>
							<input type="email" id="bo_contactEmail" name="contactEmail" value="{$portalConfig.contactEmail|escape}">
						</div>
					</div>
				</div>
			</div>

			{* 2. Gambar Background Hero Section *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">2</span>
					<h2>Gambar Background Hero Section</h2>
				</div>
				<div class="dj-bo-card-body">
					<p class="dj-bo-card-desc">Kelola gambar latar belakang pada Hero Section halaman depan portal. Jika terdapat lebih dari 1 gambar, portal akan menampilkannya bergantian secara otomatis setiap 5 detik.</p>

					<div class="dj-bo-hero-grid" id="djBoHeroGrid">
						{foreach from=$portalHeroImageItems key=idx item=hi}
							<div class="dj-bo-hero-card" data-slot="{$idx}">
								<div class="dj-bo-hero-thumb">
									<img src="{$hi.previewUrl|escape}" alt="Hero Image {$idx+1}" class="dj-bo-hero-preview-img">
									<span class="dj-bo-hero-idx">#{$idx+1}</span>
								</div>
								<div class="dj-bo-hero-meta">
									<input type="text" name="heroImages[{$idx}]" value="{$hi.raw|escape}" placeholder="public/site/images/... atau https://..." oninput="djSyncHeroPreview(this)">
									<div class="dj-bo-hero-actions">
										<label class="dj-bo-btn-sm">
											<span>Ganti File</span>
											<input type="file" name="heroImageReplace[{$idx}]" accept="image/jpeg,image/png,image/webp,image/gif" style="display:none;" onchange="djPreviewReplaceFile(this)">
										</label>
										<button type="button" class="dj-bo-btn-danger-sm" onclick="djRemoveHeroCard(this)">Hapus</button>
									</div>
								</div>
							</div>
						{/foreach}
					</div>

					<div class="dj-bo-upload-panel">
						<div class="dj-bo-field">
							<label for="bo_heroImageUpload">Upload Gambar Baru (JPG, PNG, WEBP, GIF &bull; Maks 5MB)</label>
							<input type="file" id="bo_heroImageUpload" name="heroImageUpload[]" accept="image/jpeg,image/png,image/webp,image/gif" multiple onchange="djShowSelectedFiles(this)">
							<div class="dj-bo-upload-hint" id="djBoUploadHint">Bisa memilih lebih dari satu file sekaligus.</div>
						</div>
						<div class="dj-bo-field">
							<label for="bo_heroImageUrlExtra">Atau Tambah Gambar via URL / Path Lokal</label>
							<div class="dj-bo-url-add-row">
								<input type="text" id="bo_heroImageUrlExtra" name="heroImageUrlExtra" value="" placeholder="https://... atau public/site/images/...">
								<button type="button" class="dj-bo-btn-sm" onclick="djAddHeroUrl()">+ Tambah</button>
								<button type="submit" name="resetHeroImages" value="1" class="dj-bo-btn-sm" onclick="return confirm('Kembalikan daftar gambar hero ke 7 gambar bawaan?')">Reset Default</button>
							</div>
							<div class="dj-bo-upload-hint">Klik &ldquo;+ Tambah&rdquo; untuk menambahkan lebih dari satu URL, lalu klik Simpan di bawah.</div>
						</div>
					</div>
				</div>
			</div>

			{* 3. Menu Navbar Tambahan *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">3</span>
					<h2>Tautan Tambahan Navbar Portal</h2>
				</div>
				<div class="dj-bo-card-body">
					<p class="dj-bo-card-desc">Aktifkan hanya jika tautan tujuan sudah siap agar tidak ada menu mati di navbar portal.</p>
					<div class="dj-bo-grid">
						<div class="dj-bo-subbox">
							<label class="dj-bo-check">
								<input type="checkbox" name="showProceedingLink" value="1" {if $portalConfig.showProceedingLink}checked{/if}>
								Tampilkan Menu Prosiding
							</label>
							<div class="dj-bo-field">
								<label for="bo_proceedingLabel">Label Menu</label>
								<input type="text" id="bo_proceedingLabel" name="proceedingLabel" value="{$portalConfig.proceedingLabel|escape}" placeholder="Label (mis. Prosiding)">
							</div>
							<div class="dj-bo-field">
								<label for="bo_proceedingUrl">URL Tujuan</label>
								<input type="text" id="bo_proceedingUrl" name="proceedingUrl" value="{$portalConfig.proceedingUrl|escape}" placeholder="https://... atau /...">
							</div>
						</div>
						<div class="dj-bo-subbox">
							<label class="dj-bo-check">
								<input type="checkbox" name="showBookChapterLink" value="1" {if $portalConfig.showBookChapterLink}checked{/if}>
								Tampilkan Menu Book Chapter
							</label>
							<div class="dj-bo-field">
								<label for="bo_bookChapterLabel">Label Menu</label>
								<input type="text" id="bo_bookChapterLabel" name="bookChapterLabel" value="{$portalConfig.bookChapterLabel|escape}" placeholder="Label (mis. Book Chapter)">
							</div>
							<div class="dj-bo-field">
								<label for="bo_bookChapterUrl">URL Tujuan</label>
								<input type="text" id="bo_bookChapterUrl" name="bookChapterUrl" value="{$portalConfig.bookChapterUrl|escape}" placeholder="https://... atau /...">
							</div>
						</div>
					</div>
				</div>
			</div>

			{* 4. Jurnal Unggulan & Pemetaan Kategori *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">4</span>
					<h2>Jurnal Unggulan &amp; Kategori Daftar Jurnal</h2>
				</div>
				<div class="dj-bo-card-body">
					<p class="dj-bo-card-desc">Centang jurnal yang ditampilkan pada kartu <strong>Jurnal Unggulan</strong> di Hero (judul, ISSN, deskripsi &amp; cover diambil otomatis dari database masing-masing jurnal) serta atur kategori filternya.</p>
					<div class="dj-bo-table-wrap">
						<table class="dj-bo-table">
							<thead>
								<tr>
									<th style="width:90px;">Unggulan</th>
									<th>Nama Jurnal</th>
									<th>E-ISSN</th>
									<th>Status</th>
									<th>Kategori Filter Portal</th>
									<th style="width:130px;">Dasbor Jurnal</th>
								</tr>
							</thead>
							<tbody>
								{foreach from=$portalJournals item=pj}
									{assign var="pjId" value=$pj.id}
									{assign var="curCat" value=$portalConfig.journalCategories[$pjId]|default:'lain'}
									<tr>
										<td>
											<input type="checkbox" name="featuredJournalIds[]" value="{$pj.id}"
												{if in_array($pj.id, $portalConfig.featuredJournalIds)}checked{/if}
												{if !$pj.enabled}disabled title="Aktifkan jurnal dulu di Hosted Journals"{/if}>
										</td>
										<td>
											<strong>{$pj.name|escape}</strong>
											<span class="dj-bo-journal-sub">{$pj.acronym|escape} &bull; /index.php/{$pj.path|escape}</span>
										</td>
										<td>{$pj.onlineIssn|default:'-'}</td>
										<td>
											{if $pj.enabled}
												<span class="dj-bo-badge on">Aktif</span>
											{else}
												<span class="dj-bo-badge off">Nonaktif</span>
											{/if}
										</td>
										<td>
											<select name="journalCategories[{$pj.id}]">
												{foreach from=$portalCategories key=catSlug item=catLabels}
													<option value="{$catSlug|escape}" {if $curCat == $catSlug}selected{/if}>{$catLabels.id|escape}</option>
												{/foreach}
											</select>
										</td>
										<td>
											<a href="{$pj.manageUrl|escape}" target="_blank" rel="noopener noreferrer" class="dj-bo-manage-link">Pengaturan &rarr;</a>
										</td>
									</tr>
								{/foreach}
							</tbody>
						</table>
					</div>
				</div>
			</div>

			{* 5. Seksi Dewan Editor & Reviewer *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">5</span>
					<h2>Seksi Dewan Editor &amp; Reviewer</h2>
				</div>
				<div class="dj-bo-card-body">
					<p class="dj-bo-card-desc">Kartu Editor &amp; Reviewer otomatis mengambil data dari pengguna OJS. Pendaftaran baru melalui tombol <strong>FORM PENGELOLA</strong> pada seksi ini langsung masuk ke tabel <strong>Data Pendaftar Pengelola Jurnal</strong> di bagian bawah halaman ini.</p>
					<div class="dj-bo-grid">
						<div class="dj-bo-field full">
							<label class="dj-bo-check">
								<input type="checkbox" name="showTeamSection" value="1" {if $portalConfig.showTeamSection}checked{/if}>
								Tampilkan Seksi Dewan Editor &amp; Reviewer di Halaman Utama
							</label>
						</div>
						<div class="dj-bo-field">
							<label for="bo_teamTitle_id">Judul Seksi (Indonesia)</label>
							<input type="text" id="bo_teamTitle_id" name="teamTitle_id" value="{$portalConfig.teamTitle_id|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_teamTitle_en">Judul Seksi (English)</label>
							<input type="text" id="bo_teamTitle_en" name="teamTitle_en" value="{$portalConfig.teamTitle_en|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_teamSubtitle_id">Subjudul Seksi (Indonesia)</label>
							<textarea id="bo_teamSubtitle_id" name="teamSubtitle_id" rows="2">{$portalConfig.teamSubtitle_id|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_teamSubtitle_en">Subjudul Seksi (English)</label>
							<textarea id="bo_teamSubtitle_en" name="teamSubtitle_en" rows="2">{$portalConfig.teamSubtitle_en|escape}</textarea>
						</div>
					</div>
				</div>
			</div>

			{* 6. Sosial Media & Footer *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">6</span>
					<h2>Sosial Media &amp; Footer Portal</h2>
				</div>
				<div class="dj-bo-card-body">
					<div class="dj-bo-grid">
						<div class="dj-bo-field">
							<label for="bo_facebookUrl">Facebook URL</label>
							<input type="url" id="bo_facebookUrl" name="facebookUrl" value="{$portalConfig.facebookUrl|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_instagramUrl">Instagram URL</label>
							<input type="url" id="bo_instagramUrl" name="instagramUrl" value="{$portalConfig.instagramUrl|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_youtubeUrl">YouTube URL</label>
							<input type="url" id="bo_youtubeUrl" name="youtubeUrl" value="{$portalConfig.youtubeUrl|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_linkedinUrl">LinkedIn URL</label>
							<input type="url" id="bo_linkedinUrl" name="linkedinUrl" value="{$portalConfig.linkedinUrl|escape}">
						</div>
						<div class="dj-bo-field">
							<label for="bo_footerDesc_id">Deskripsi Portal Footer (Indonesia)</label>
							<textarea id="bo_footerDesc_id" name="footerDesc_id" rows="2">{$portalConfig.footerDesc_id|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_footerDesc_en">Deskripsi Portal Footer (English)</label>
							<textarea id="bo_footerDesc_en" name="footerDesc_en" rows="2">{$portalConfig.footerDesc_en|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_footerNote_id">Catatan Kanan Footer (Indonesia)</label>
							<textarea id="bo_footerNote_id" name="footerNote_id" rows="2">{$portalConfig.footerNote_id|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_footerNote_en">Catatan Kanan Footer (English)</label>
							<textarea id="bo_footerNote_en" name="footerNote_en" rows="2">{$portalConfig.footerNote_en|escape}</textarea>
						</div>
						<div class="dj-bo-field">
							<label for="bo_copyrightYear">Tahun Copyright</label>
							<input type="text" id="bo_copyrightYear" name="copyrightYear" value="{$portalConfig.copyrightYear|escape}">
						</div>
					</div>
				</div>
			</div>

			<div class="dj-bo-actions-bar">
				<span class="dj-bo-actions-note">Perubahan yang disimpan akan langsung diterapkan ke halaman utama portal.</span>
				<button type="submit" class="dj-bo-save-btn">Simpan Pengaturan Portal</button>
			</div>
		</form>

		{* 7. Data Pendaftar Pengelola Jurnal (di luar form utama agar tidak nested form) *}
		<div class="dj-bo-card dj-bo-app-card" id="pendaftar-pengelola">
			<div class="dj-bo-card-head">
				<span class="dj-bo-step-num">7</span>
				<h2>Data Pendaftar Pengelola Jurnal ({$managerApplications|@count})</h2>
			</div>
			<div class="dj-bo-card-body">
				<p class="dj-bo-card-desc">Seluruh pendaftar yang mengisi formulir langsung di halaman utama portal otomatis tersimpan dan tampil di sini lengkap dengan lampiran Foto, Surat Pernyataan, dan CV.</p>

				{if !empty($managerApplications)}
					<div class="dj-bo-table-wrap">
						<table class="dj-bo-table dj-bo-app-table">
							<thead>
								<tr>
									<th style="width:64px;">Foto</th>
									<th>Identitas &amp; Kontak</th>
									<th>Peran, Pengalaman &amp; Jurnal</th>
									<th>Profil &amp; ID Riset</th>
									<th style="width:155px;">Lampiran</th>
									<th style="width:190px;">Status &amp; Aksi</th>
								</tr>
							</thead>
							<tbody>
								{foreach from=$managerApplications item=app}
									<tr>
										<td>
											{if $app.photoUrl}
												<a href="{$app.photoUrl|escape}" target="_blank" rel="noopener noreferrer" title="Lihat Foto Penuh">
													<img src="{$app.photoUrl|escape}" alt="{$app.fullName|escape}" class="dj-bo-app-photo">
												</a>
											{else}
												<div class="dj-bo-app-photo-empty">-</div>
											{/if}
										</td>
										<td>
											<strong>{$app.fullName|escape}</strong>
											<div class="dj-bo-app-meta">WA: {$app.phoneWhatsapp|escape}</div>
											{if $app.email}<div class="dj-bo-app-meta">Email: {$app.email|escape}</div>{/if}
											{if $app.affiliation}<div class="dj-bo-app-meta">Afiliasi: {$app.affiliation|escape}</div>{/if}
											{if $app.address}<div class="dj-bo-app-meta">Alamat: {$app.address|escape}</div>{/if}
											{if $app.expertiseField}<div class="dj-bo-app-meta">Bidang: {$app.expertiseField|escape}</div>{/if}
											<div class="dj-bo-app-meta">Dikirim: {$app.createdAt|escape}</div>
										</td>
										<td>
											<div class="dj-bo-app-meta">
												<strong>Pengalaman:</strong> {$app.hasExperience|default:'-'|escape}
												&bull; <strong>Kesediaan Web:</strong> {$app.consentPublic|escape}
											</div>
											{if !empty($app.roles)}
												<div class="dj-bo-tag-list">
													{foreach from=$app.roles item=r}
														<span class="dj-bo-tag role">{$r|escape}</span>
													{/foreach}
												</div>
											{/if}
											{if !empty($app.journals)}
												<div class="dj-bo-app-journals">
													{foreach from=$app.journals item=jn}
														<div>&bull; {$jn|escape}</div>
													{/foreach}
												</div>
											{/if}
										</td>
										<td>
											{if $app.shortProfile}
												<div class="dj-bo-app-profile">{$app.shortProfile|escape}</div>
											{/if}
											<div class="dj-bo-app-meta">
												{if $app.orcidId}<span>ORCID: {$app.orcidId|escape}</span><br>{/if}
												{if $app.sintaId}<span>SINTA: {$app.sintaId|escape}</span><br>{/if}
												{if $app.scopusId}<span>SCOPUS: {$app.scopusId|escape}</span><br>{/if}
												{if $app.scholarId}<span>Scholar: {$app.scholarId|escape}</span>{/if}
											</div>
										</td>
										<td>
											<div class="dj-bo-file-links">
												{if $app.photoUrl}
													<a href="{$app.photoUrl|escape}" target="_blank" rel="noopener noreferrer" class="dj-bo-file-link">Foto &nearr;</a>
												{/if}
												{if $app.statementUrl}
													<a href="{$app.statementUrl|escape}" target="_blank" rel="noopener noreferrer" class="dj-bo-file-link">Surat Pernyataan &nearr;</a>
												{/if}
												{if $app.cvUrl}
													<a href="{$app.cvUrl|escape}" target="_blank" rel="noopener noreferrer" class="dj-bo-file-link">CV &nearr;</a>
												{/if}
												{if !$app.photoUrl && !$app.statementUrl && !$app.cvUrl}
													<span class="dj-bo-app-meta">Tidak ada berkas</span>
												{/if}
											</div>
										</td>
										<td>
											<form method="post" action="{url op="portalSettings"}#pendaftar-pengelola" class="dj-bo-status-form">
												{csrf}
												<input type="hidden" name="managerAppAction" value="status">
												<input type="hidden" name="applicationId" value="{$app.id}">
												<select name="status">
													{foreach from=$managerAppStatusOptions key=stKey item=stLabel}
														<option value="{$stKey|escape}" {if $app.status == $stKey}selected{/if}>{$stLabel|escape}</option>
													{/foreach}
												</select>
												<button type="submit" class="dj-bo-btn-sm">Ubah Status</button>
											</form>
											<form method="post" action="{url op="portalSettings"}#pendaftar-pengelola" class="dj-bo-del-form" onsubmit="return confirm('Hapus data pendaftar {$app.fullName|escape:'javascript'}?');">
												{csrf}
												<input type="hidden" name="managerAppAction" value="delete">
												<input type="hidden" name="applicationId" value="{$app.id}">
												<button type="submit" class="dj-bo-btn-danger-sm">Hapus</button>
											</form>
										</td>
									</tr>
								{/foreach}
							</tbody>
						</table>
					</div>
				{else}
					<div class="dj-bo-empty-state">
						Belum ada data pendaftar Pengelola Jurnal yang masuk melalui formulir website.
					</div>
				{/if}
			</div>
		</div>
	</div>

	<script>
		(function() {
			var portalBaseUrl = {$portalBaseUrl|@json_encode};
			var nextExtraIdx = {$portalHeroImageItems|@count};

			function resolvePreviewUrl(raw) {
				var val = (raw || '').trim();
				if (!val) return '';
				if (/^https?:\/\//i.test(val) || val.charAt(0) === '/') return val;
				return portalBaseUrl.replace(/\/+$/, '') + '/' + val.replace(/^\/+/, '');
			}

			function renumberHeroCards() {
				var cards = document.querySelectorAll('#djBoHeroGrid .dj-bo-hero-card');
				cards.forEach(function(card, idx) {
					var badge = card.querySelector('.dj-bo-hero-idx');
					if (badge) badge.textContent = '#' + (idx + 1);
				});
			}

			window.djSyncHeroPreview = function(input) {
				var card = input.closest('.dj-bo-hero-card');
				var img = card ? card.querySelector('.dj-bo-hero-preview-img') : null;
				if (!img) return;
				var url = resolvePreviewUrl(input.value);
				if (url) img.src = url;
			};

			window.djPreviewReplaceFile = function(fileInput) {
				var file = fileInput.files && fileInput.files[0];
				if (!file) return;
				var card = fileInput.closest('.dj-bo-hero-card');
				var img = card ? card.querySelector('.dj-bo-hero-preview-img') : null;
				if (img && window.FileReader) {
					var reader = new FileReader();
					reader.onload = function(e) {
						img.src = e.target.result;
					};
					reader.readAsDataURL(file);
				}
			};

			window.djRemoveHeroCard = function(btn) {
				var grid = document.getElementById('djBoHeroGrid');
				var card = btn.closest('.dj-bo-hero-card');
				if (!grid || !card) return;
				if (grid.querySelectorAll('.dj-bo-hero-card').length <= 1) {
					alert('Minimal harus ada 1 gambar latar di Hero Section. Gunakan "Ganti File" atau tambahkan gambar lain terlebih dahulu sebelum menghapus yang terakhir.');
					return;
				}
				card.remove();
				renumberHeroCards();
			};

			window.djAddHeroUrl = function() {
				var urlInput = document.getElementById('bo_heroImageUrlExtra');
				var grid = document.getElementById('djBoHeroGrid');
				if (!urlInput || !grid) return;
				var val = urlInput.value.trim();
				if (!val) {
					urlInput.focus();
					return;
				}
				var slot = 'new_' + (++nextExtraIdx);
				var card = document.createElement('div');
				card.className = 'dj-bo-hero-card';
				card.setAttribute('data-slot', slot);

				var thumb = document.createElement('div');
				thumb.className = 'dj-bo-hero-thumb';
				var img = document.createElement('img');
				img.className = 'dj-bo-hero-preview-img';
				img.alt = 'Hero Image';
				img.src = resolvePreviewUrl(val);
				var badge = document.createElement('span');
				badge.className = 'dj-bo-hero-idx';
				badge.textContent = '#' + (grid.querySelectorAll('.dj-bo-hero-card').length + 1);
				thumb.appendChild(img);
				thumb.appendChild(badge);

				var meta = document.createElement('div');
				meta.className = 'dj-bo-hero-meta';
				var txt = document.createElement('input');
				txt.type = 'text';
				txt.name = 'heroImages[' + slot + ']';
				txt.value = val;
				txt.placeholder = 'public/site/images/... atau https://...';
				txt.oninput = function() { djSyncHeroPreview(this); };

				var actions = document.createElement('div');
				actions.className = 'dj-bo-hero-actions';
				var lbl = document.createElement('label');
				lbl.className = 'dj-bo-btn-sm';
				var span = document.createElement('span');
				span.textContent = 'Ganti File';
				var f = document.createElement('input');
				f.type = 'file';
				f.name = 'heroImageReplace[' + slot + ']';
				f.accept = 'image/jpeg,image/png,image/webp,image/gif';
				f.style.display = 'none';
				f.onchange = function() { djPreviewReplaceFile(this); };
				lbl.appendChild(span);
				lbl.appendChild(f);

				var del = document.createElement('button');
				del.type = 'button';
				del.className = 'dj-bo-btn-danger-sm';
				del.textContent = 'Hapus';
				del.onclick = function() { djRemoveHeroCard(this); };

				actions.appendChild(lbl);
				actions.appendChild(del);
				meta.appendChild(txt);
				meta.appendChild(actions);
				card.appendChild(thumb);
				card.appendChild(meta);
				grid.appendChild(card);

				urlInput.value = '';
				renumberHeroCards();
			};

			window.djShowSelectedFiles = function(input) {
				var hint = document.getElementById('djBoUploadHint');
				if (!hint) return;
				if (!input.files || !input.files.length) {
					hint.textContent = 'Bisa memilih lebih dari satu file sekaligus.';
					return;
				}
				var names = Array.prototype.map.call(input.files, function(f) { return f.name; });
				hint.textContent = input.files.length + ' file dipilih: ' + names.join(', ') + '. Klik Simpan untuk mengunggah.';
			};
		})();
	</script>
{/block}
