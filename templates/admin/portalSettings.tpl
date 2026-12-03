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

		<form method="post" action="{url op="portalSettings"}">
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

			{* 2. Menu Navbar Tambahan *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">2</span>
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

			{* 3. Jurnal Unggulan & Pemetaan Kategori *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">3</span>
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

			{* 4. Seksi Dewan Editor & Reviewer + Google Form *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">4</span>
					<h2>Seksi Dewan Editor &amp; Reviewer + Google Form</h2>
				</div>
				<div class="dj-bo-card-body">
					<p class="dj-bo-card-desc">Kartu Editor &amp; Reviewer otomatis mengambil data nyata dari database pengguna OJS.</p>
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
						<div class="dj-bo-field full">
							<label for="bo_googleFormUrl">URL Google Form Pengelola Jurnal</label>
							<input type="url" id="bo_googleFormUrl" name="googleFormUrl" value="{$portalConfig.googleFormUrl|escape}">
						</div>
					</div>
				</div>
			</div>

			{* 5. Sosial Media & Footer *}
			<div class="dj-bo-card">
				<div class="dj-bo-card-head">
					<span class="dj-bo-step-num">5</span>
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
	</div>
{/block}
