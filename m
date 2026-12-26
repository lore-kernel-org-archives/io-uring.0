Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254902;
	b=xM39UcdLQOp6QsYnN/pDo9vagMQLeMbEUkRWR5vheWIChXXppzt/JooALSaT896VzVM3
	 mCl15FRQblWXdk+GInGCTXkvf7cZMejw863l45iCTMoT9xmjueDXSCRfi1J6yPSDE7PRi
	 IpdOkFjafbQtBn4GJvB3nMmYpqBUKvk1iuBQAGVMVgMnyPaJRo3w9BcdKAKMAIG74q4SE
	 VHPBbe1pPVK/rvUAQqOCk80JcqxELVOKG/qJtRZlsTTPXuTIhBLB4KWBiZmeQRBFA7xQM
	 GukObowHGi6OwSwp9BtPqZmWg4jXMS5j6hBkFLicAGChXn2o4axRvYssoyAbaNIqpMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
	b=dMeuRY5O3SAbD5YH+UkHluT17IdNiNLIXSFy58hYdZQyXKXSUqs4K/jx4O56sqYPtaqK
	 ZZ1IrHPzMFlo4Bi2RjKurWSO1zoxMiQO4gfHx9vbAtDGiyGIjbVLM00ATW50+WcNDHnrK
	 1cv3vkCDrdlA0pI1gLhdmJKFDHJlprBs9bX8S+fDGduDU5hkWOvFduLQVHDUBvNIwRRtd
	 aQO407ZlTTuHf9LE317VUGSWMDKqSPv6CTnRrvEO4+7+BFyhDBjGMpIXsErbNdApmQWNO
	 XzEomMvHKicCSV7jA7252JgCNSTEf9+seZ0ThMuJyBTFkuOkdNqQ8X5Z/3Jze2HIsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ShijuKt8;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C5A606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C5A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ShijuKt8
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-865799869e1so2668394a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254901; x=1798859701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
        b=ShijuKt8V0RXq0+tEvPqg/2v0nvVAWwMbOiHgcfTf13V4lBfwoT/FnIhoOxRlMhkPC
         aKJrk9pqgS+54B1s0XqtOEbv2MIK4+z7NWdbW5MSvmr9UGdRubeHULysty9RUHVWWOzB
         2VZWPm98IurWyJ2LcJRbERMctVGl/u/55kLfOn9pyiWuiCJlvBVr+qIAzEm5Q8Dke+gJ
         BV2UXAXwQy7MvdTmgJul1KNPmViUbjQIZWMEt8twe5IiCSUzuEdu89QqhSCjYezFh12f
         jglSxdW+/r8W0u3t3R7AsLsmJarVwS55Kll027Jau23C6fsJ8v/L2ORlFtNavbZseUwR
         9r+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254901; x=1798859701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uaXV8ScPBDozXAOxljFUOabbAegYqQU5vhrP3434RVw=;
        b=ASI7b+F030Ar/qBjUd1cqGdHmvTmBWS6iZRD3ffW6FbOca3fIfJ0/DM2UtgKmbuAfO
         oZzNJDUPfmdlh34eqoHeDeWOiiaROvqfSiuU6cQBN7Wjm0FdS0JjUYeJOmk99ZtpyFl/
         vuz2XA6mdAKQy7oCMnIi7CTTjl2K/cy5mF7uPx3zppvtjFDndt2EUjogrnASV506ZbIM
         aHUeqDVN0TRheOp7JFHslUu0E7w7UG58CsLDyhJZz2XcHDPPSKK4PsGWvZ3T8NkPIf/n
         NeTeDabp5DmarLsfg3q3ebk8zVVa349YKQpHfbLkuDHC7yUtYLPJZcyISD2dYvLNvDIz
         MjbQ==
X-Gm-Message-State: AB4q+uEwCMwctD2cOCcOZqXtTpRm9ympULdWkcKgM+hAt0UM4XFqEF3p
	G1Mxx3dl0/T+saNbEEf7ZhzbA7/tLGff7zX9QOchSdJ9ipoFW5WjdTwZs0/0EYyG4d0=
X-Gm-Gg: AZFdTZfEpNhmogxxGFD8S9Lfn/TCCdJLUToGxrkLxaxC1ZAO4Un/t0uheMEGnjk93Gv
	8ECLAQGCQj1Kjya1w+847c68ZGMAQ6ERJZ1v/9vlLrB4K6/9yE9jRxRX23HPlDrYJd7gE+JIEOX
	Otv43sgrXtkxyewfw5ABqUfeuFtZbJJRTkBnePpkbFWd1fh3u1uJVxvPbf7PrxakIl3c0/BNvlH
	iiAfq1kOD46RsVJ/VNYc2M7JNUOAO/N1SOtskjledjoG7imO3avqHgO7aolzwUpHGKrRLNEByvg
	LizthAEWoZxo1cpbmpHOlLk/1cpAyRwYWnbOL8Q16SybT0Kt7T/n2mXgIfR4KSTY2vQKmA7y4ZU
	gEB19rTyEfsCNtYT7Oe0orx5g+DKRwo4PlAJEZ5/TqplyyjQk87UVIelO0oahBlDZd4gHj3930j
	j1qY4b1PcaU63zFHA/9zdmhYR1oIrb0U/jNztShwOwmWsqN8oCgE+eJpfbpjsuzTT6SqiWzpBuc
	6qb1Nk3wxyVpUUT8NLv0BsZfQ0B3Fb3escAmI+3sbA+1+nJmctpVUaOcQnpHJFvS6dOumBaIivA
	Zb1TwotDd2CzYHZQHrteO+izq3Y7wi/5wGsFGvRhgtdXQ/0ey/a1T8p37ZnZMY6GJIPVtE3YG83
	WKeX8V/hNB/ad+kl6MgsJqZjcpEim2BHQ4/u32f9McnpYTUwwyZsUsyeUSA==
X-Received: by 2002:a05:6830:6410:b0:866:c99a:e2c9 with SMTP id 46e09a7af769-866c99ae707mr3690262a34.23.1798254901177;
        Fri, 25 Dec 2026 19:15:01 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:00 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 13/21] io_uring: restore fixed files when pipe setup fails
Date: Sat, 26 Dec 2026 03:14:25 +0000
Message-ID: <20261226031434.3144574-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Shawn Shao <shawnq1@163.com>

Commit de2d3e9987c79e8ba896ad99e94784a6a197165c upstream.

When IORING_OP_PIPE replaces fixed-file slots and the caller supplies an
invalid output pointer, the request returns -EFAULT after installing the
pipe endpoints. The rollback removes those endpoints but does not restore
the previous resource nodes, so subsequent operations on the old slots
fail with -EBADF. Failure to install the second endpoint has the same
partial-replacement problem.

Keep references to the old nodes until the operation commits. On failure,
remove installed endpoints and restore replaced nodes and the allocation
hint; on success, release the saved references.

Fixes: 53db8a71ecb4 ("io_uring: add support for IORING_OP_PIPE")
Signed-off-by: Shawn Shao <shawnq1@163.com>
Link: https://patch.msgid.link/20261214055756.835175-1-shawnq1@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/openclose.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index 29fe31f16a2b..6f8a14f5ce59 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -348,8 +348,13 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 {
 	struct io_pipe *p = io_kiocb_to_cmd(req, struct io_pipe);
 	struct io_ring_ctx *ctx = req->ctx;
+	struct io_rsrc_data *data = &ctx->file_table.data;
+	struct io_rsrc_node *old_nodes[2] = {};
+	unsigned int old_slots[2] = {};
+	unsigned long alloc_hint;
 	bool alloc_slot;
 	int ret, fds[2] = { -1, -1 };
+	unsigned int i;
 	int slot = p->file_slot;
 
 	if (p->flags & O_CLOEXEC)
@@ -358,6 +363,17 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	alloc_slot = slot == IORING_FILE_INDEX_ALLOC;
 
 	io_ring_submit_lock(ctx, issue_flags);
+	alloc_hint = ctx->file_table.alloc_hint;
+
+	if (!alloc_slot && slot > 0) {
+		old_slots[0] = slot - 1;
+		old_slots[1] = slot;
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			old_nodes[i] = io_rsrc_node_lookup(data, old_slots[i]);
+			if (old_nodes[i])
+				old_nodes[i]->refs++;
+		}
+	}
 
 	ret = __io_fixed_fd_install(ctx, files[0], slot);
 	if (ret < 0)
@@ -383,16 +399,29 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	 * they must still hold what was put there.
 	 */
 	if (!copy_to_user(p->fds, fds, sizeof(fds))) {
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			if (old_nodes[i])
+				io_put_rsrc_node(ctx, old_nodes[i]);
+		}
 		io_ring_submit_unlock(ctx, issue_flags);
 		return 0;
 	}
 
 	ret = -EFAULT;
 err:
-	if (fds[0] != -1)
-		io_fixed_fd_remove(ctx, fds[0]);
-	if (fds[1] != -1)
-		io_fixed_fd_remove(ctx, fds[1]);
+	for (i = 0; i < ARRAY_SIZE(fds); i++) {
+		if (fds[i] != -1) {
+			io_fixed_fd_remove(ctx, fds[i]);
+			if (old_nodes[i]) {
+				data->nodes[old_slots[i]] = old_nodes[i];
+				io_file_bitmap_set(&ctx->file_table, old_slots[i]);
+				old_nodes[i] = NULL;
+			}
+		}
+		if (old_nodes[i])
+			io_put_rsrc_node(ctx, old_nodes[i]);
+	}
+	ctx->file_table.alloc_hint = alloc_hint;
 	io_ring_submit_unlock(ctx, issue_flags);
 	return ret;
 }
-- 
2.55.0

