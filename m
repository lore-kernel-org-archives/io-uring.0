Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199417;
	b=J6qtQ8Nj9adbQpvN/aETIzJxKiiSU6j0EmuFuyIuUEzUjJrrzbNGGjRFQf5EMUNKMCDP
	 1TS6oL/qPWeKwgT3BoKN867nnAodcaRWfM4uZETRaC2rpU8TrMFzbqSVDlmJlZo9QPIso
	 VjncEMpoA9Q5zT5OgsXY3Fwtpwb2nreX6gvvCw17WFY031JACMD3Dokm3CPgq/lPc/grP
	 9N2+dZWAz7rQj4hb8nZ292SIlhZHSPVU4+lsvcYscA0W8GFWVAQt2UMGNrcih8GddTy1O
	 zIkUvQ9luPxz7LfE7/pJjmp4NcpesnS1ZiW9iO/PWRAGAa7c9A8Qaek8PCebOfyWNSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ErGRyGmeiiTyLh1M78DA5G3fEVfK0lhAV35h7JoFzww=;
	b=m/fxE6H/2B/yvjkC+K2JS59wdRs7b2V6XdoLi7n2S7eg1vR+EwWiLkmYKlN+wuUn2d77
	 QzHEnd9nggwCKZx4jcdbTDvj8ZoDA7F56+KWTdBRiYQaAqw+CXlVHxA0dzheeOPw6CgqM
	 oDSfCtO+Vdi+7UYXrHzo7GwUzdH97eHOCD3dOUA7qOHgX38ruOmomMHzHXjrRNwFB0x8K
	 DLrA1cPXpMH3XuW75pngGV+/WsmksBVNuGrtQZqFZcth+4t0EMNwLhVnJ/9604AYy4Y8c
	 8bPFKxxIxSXSI4hROy2JWlDMexPwCN5Sod9JIyZXYgd8Ak+c6wkAY64H0zkLjGHP0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=r2gkn01n;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B664606A327
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B664606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=r2gkn01n
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so3567743eaf.2
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199416; x=1797804216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErGRyGmeiiTyLh1M78DA5G3fEVfK0lhAV35h7JoFzww=;
        b=r2gkn01nDH5/TNRrhPB5GZZepMcTfbLngce+6Ca/ZSrQxeAbJ3qj2XeXqHWQlEDTp4
         R5giOxjWJlCViMCwld73yM7thePdsvCGKMSBstl+BjnTBMTXH6VnlRikMYhdJRfSncnT
         JfYUn4TCKwUGx9zHuF23jR2nTXQOUmu1JGcJy54KfgBIokICOKEsrX7JCua8pomVL+Uj
         ZkrVc6XZFTT0YuY9H61No5WtetxeFPkwmx7XRwfkAM2SCcoVPkxkZaQlyNsp+PaqzAka
         012BNQ/yXojCQBMuLn9VOIjDqGpTk74aLsaXqvlTFTMMbDi1OpCCIW/G6D4a7+avw4Ui
         AZpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199416; x=1797804216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErGRyGmeiiTyLh1M78DA5G3fEVfK0lhAV35h7JoFzww=;
        b=W6txYH/yPyYWDZO176s97AMahYmnduQ1yJsC1ueqRWMYqjsWJ4MPjaeemZZci66C7C
         wlwtCCYe3aF/eUaSZeVTa/dPIq5DdLn6jg9OLeXdgGX/b1r5/7gSqqX30eooYPRQOqzq
         WtniZBPiQt7NpheZGV+jOhxSc1nIjPpYKV/p2tezNdHt0VEnp65/v0UYgTdZCzOmOZTe
         o/iwH75NU92tYfyurfZsLJ3v48elIdc0tARbrrTLH1KgVH1vu/GwzPddwcTMtn3EbgnR
         y6nD9M5wQtqk6EcPlqGV5agX3Xv3D64b/2tMI01mZCcGY0x4je1kqN//OaHDM5X4P3Lg
         ogCA==
X-Gm-Message-State: APuU4Z8IS2FaLdBeY5NCG58cIxIienkdbxfh0zP+Ud06ZTccaJTdmpjn
	7aBpGm/USC17pVGPfpDZBpAqdcW+H6uak7z0pDocCqbxvrh+72g0f9WFnOueb52Wke27yDVDPMK
	LeNDLTqI=
X-Gm-Gg: AZFdTZcFIzjYeL6UkG+xn6DOvfMMCt/d2zEZLlrp9Bv5tcmIHhaXBYEXPIvpgki5ITy
	g5pLGcdiN3uRtxw6AOXfvEfhWvrYxM4OySIPjO5/dA4t7QP0HY7KPLmaONxz78TxxmGbVuiDaoD
	jTguHuxULSe64Pgloi5ssVwbLFpjtxzRnKZnJHlTuJEmD9z/PSvy6kJWSDU9EtE7ndKxLtOS01c
	XBrIgDD0J9QtSM1OnmPGRlXOfdfENFs3Pq1YIuJN5uk7NyCoLq06Ga7YA7Nioal+Ay41JgDpxoF
	VLatzUWnWtSfEOKwJ53OOL8Hz/Apt7OIzEo4pNgA6V0i79BTAEO9WrQqS6+/E8l8UwyOq+LBqXC
	R1WEdkNSKpRaWCjNnBujKcc7s+P+Ksh+3odWvXYpZcMvy6jF3rayaP+r2CbWpLokIaAPnNy/1OW
	z4x2PrOxb0rfxAQchCgx9aio12tNdK6QeHZFVIJFY1wfxk/W2U9DQ6OZyhYb8UyFG6LGFm9VTsr
	sqymfjpmaBrak4Lb3nyOWLO0JQNdW4x3Czq9kIbyTcddsygPTkNO2mH0ELPcszOd+HJwkUrpsSj
	OlwrhyBGjK6ThhT+18AqVCGT0joKGZ3LEseokUgXlOe+Z9fG+LGhXNSa2xFNv3fXaYoKg1lZ9Ya
	niXTyu8SJPquup4gNZT9sP6yFCLMTUYyfOXbT
X-Received: by 2002:a4a:ee07:0:b0:71b:c1a8:c5b8 with SMTP id 006d021491bc7-71c623d494amr4357626eaf.49.1797199416149;
        Sun, 13 Dec 2026 14:03:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 3/5] io_uring/rsrc: export io_check_coalesce_buffer
Date: Sun, 13 Dec 2026 22:03:27 +0000
Message-ID: <20261213220329.2620146-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 7427b0b49ad51304c041ffb8c413f342e148cdea upstream.

io_try_coalesce_buffer() is a useful helper collecting useful info about
a set of pages, I want to reuse it for analysing ring/etc. mappings. I
don't need the entire thing and only interested if it can be coalesced
into a single page, but that's better than duplicating the parsing.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/353b447953cd5d34c454a7d909bb6024c391d6e2.1732886067.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/rsrc.c | 22 ++++++++++++----------
 io_uring/rsrc.h |  4 ++++
 2 files changed, 16 insertions(+), 10 deletions(-)

diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 5a3f3e4e3fa1..d9cddd162a8d 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -877,11 +877,12 @@ static int io_buffer_account_pin(struct io_ring_ctx *ctx, struct page **pages,
 	return ret;
 }
 
-static bool io_do_coalesce_buffer(struct page ***pages, int *nr_pages,
-				struct io_imu_folio_data *data, int nr_folios)
+static bool io_coalesce_buffer(struct page ***pages, int *nr_pages,
+				struct io_imu_folio_data *data)
 {
 	struct page **page_array = *pages, **new_array = NULL;
 	int nr_pages_left = *nr_pages, i, j;
+	int nr_folios = data->nr_folios;
 
 	/* Store head pages only*/
 	new_array = kvmalloc_array(nr_folios, sizeof(struct page *),
@@ -918,15 +919,14 @@ static bool io_do_coalesce_buffer(struct page ***pages, int *nr_pages,
 	return true;
 }
 
-static bool io_try_coalesce_buffer(struct page ***pages, int *nr_pages,
-					 struct io_imu_folio_data *data)
+bool io_check_coalesce_buffer(struct page **page_array, int nr_pages,
+			      struct io_imu_folio_data *data)
 {
-	struct page **page_array = *pages;
 	struct folio *folio = page_folio(page_array[0]);
 	unsigned int count = 1, nr_folios = 1;
 	int i;
 
-	if (*nr_pages <= 1)
+	if (nr_pages <= 1)
 		return false;
 
 	data->nr_pages_mid = folio_nr_pages(folio);
@@ -939,7 +939,7 @@ static bool io_try_coalesce_buffer(struct page ***pages, int *nr_pages,
 	 * Check if pages are contiguous inside a folio, and all folios have
 	 * the same page count except for the head and tail.
 	 */
-	for (i = 1; i < *nr_pages; i++) {
+	for (i = 1; i < nr_pages; i++) {
 		if (page_folio(page_array[i]) == folio &&
 			page_array[i] == page_array[i-1] + 1) {
 			count++;
@@ -967,7 +967,8 @@ static bool io_try_coalesce_buffer(struct page ***pages, int *nr_pages,
 	if (nr_folios == 1)
 		data->nr_pages_head = count;
 
-	return io_do_coalesce_buffer(pages, nr_pages, data, nr_folios);
+	data->nr_folios = nr_folios;
+	return true;
 }
 
 static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
@@ -980,7 +981,7 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 	size_t size;
 	int ret, nr_pages, i;
 	struct io_imu_folio_data data;
-	bool coalesced;
+	bool coalesced = false;
 
 	*pimu = (struct io_mapped_ubuf *)&dummy_ubuf;
 	if (!iov->iov_base)
@@ -996,7 +997,8 @@ static int io_sqe_buffer_register(struct io_ring_ctx *ctx, struct iovec *iov,
 	}
 
 	/* If it's huge page(s), try to coalesce them into fewer bvec entries */
-	coalesced = io_try_coalesce_buffer(&pages, &nr_pages, &data);
+	if (io_check_coalesce_buffer(pages, nr_pages, &data))
+		coalesced = io_coalesce_buffer(&pages, &nr_pages, &data);
 
 	imu = kvmalloc(struct_size(imu, bvec, nr_pages), GFP_KERNEL_ACCOUNT);
 	if (!imu)
diff --git a/io_uring/rsrc.h b/io_uring/rsrc.h
index 459cf4c6e856..b1c33adb8f90 100644
--- a/io_uring/rsrc.h
+++ b/io_uring/rsrc.h
@@ -56,6 +56,7 @@ struct io_imu_folio_data {
 	/* For non-head/tail folios, has to be fully included */
 	unsigned int	nr_pages_mid;
 	unsigned int	folio_shift;
+	unsigned int	nr_folios;
 	unsigned long	first_folio_page_idx;
 };
 
@@ -85,6 +86,9 @@ int io_register_rsrc_update(struct io_ring_ctx *ctx, void __user *arg,
 int io_register_rsrc(struct io_ring_ctx *ctx, void __user *arg,
 			unsigned int size, unsigned int type);
 
+bool io_check_coalesce_buffer(struct page **page_array, int nr_pages,
+			      struct io_imu_folio_data *data);
+
 static inline void io_put_rsrc_node(struct io_ring_ctx *ctx, struct io_rsrc_node *node)
 {
 	lockdep_assert_held(&ctx->uring_lock);
-- 
2.55.0

