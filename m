Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227890;
	b=k1V3bO59Hd0I4qQzeSsk2pbila7GX3xQj4ucNCXaaNgPexv8hlOTw0z5CrzieZHiDeoJ
	 Lss9ftMnjS3VZhwgovO8cWJuYT+RDbLEskKsAtDS7ZTVJwsBD8iD/rYRCvc1NZzkScpTi
	 E7iO2lLq6tQoiwUxOXSnpow/VstHpXY+qIcFFuuBg+7F18J4MFhtnemqKcsT7H7GHhDuK
	 oRQuqKRA0B4WABAkWvtlv8mKHCa5NA3ZztuxaxfO+IPtpPgufgH50YmWYA3u2jZtg95dA
	 nta2WsTHGpGycbyTwWAC+gmyhM3C7TS2qtM0j0TDDmhkXUV9gkVwkzLEQTWrGRVqk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227890;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PAdQgnU5xNHELLwhxEWeWulmn08/OuDKX5mUbrGwCLU=;
	b=ZuEPI2K2KFx6p9LkJ1ymX2AVUxOjwWebyxrTTjmbVMpsGRYjvIoAWoGSootbAnq8vIFF
	 3lXdLkPojBjiUUNKR2PkhnrkVWu7nYOxkOissdSEIHPkpCTRD+ek6aSMi3+K3xRi+Prng
	 CcHH/3cwjYKL4hb4GyzutjVan9DOb4+WrXAHr4yNX8ev0aEAPubdp9NsCLjdSoGv1IH/U
	 NzCcMaTxSMZAbhrEKKTdaeCmW1V/Kmsy5YP6M4rfb8SdOxya56Um7yNcT/aqB+x8eaTlJ
	 NuvTTaW9/Sz7ao+CksJX8+DYD9hYy4Dyo9fqStrsVI4rctfd5R0cifPOJ4zDpEzGGvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gQa8rJge;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541E9606A31D
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 05:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gQa8rJge
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=PA
	dQgnU5xNHELLwhxEWeWulmn08/OuDKX5mUbrGwCLU=; b=gQa8rJge+5BGuMOFTc
	6c3MSTrbQR3/H8b83dz2pUZem5FpfZCB+oZSXKXbYt1QDrJF6PeCeEIAB6TowZdZ
	1DICFoGJZxrt23XYEPaeUl0SeINiDwU1xLMeu/wCOIrO+46jjK+2CXpmn19VHhUo
	Ay9jdpzJBRgLLm8at4P82ya7s=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD3nxJkhR9rmMvbNg--.43260S2;
	Mon, 14 Dec 2026 13:57:57 +0800 (CST)
From: shaos <shawnq1@163.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [PATCH v2] io_uring: restore fixed files when pipe setup fails
Date: Mon, 14 Dec 2026 05:57:56 +0000
Message-Id: <20261214055756.835175-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3nxJkhR9rmMvbNg--.43260S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF1kZw1fAryUZryUtryrJFb_yoW5uFW5pF
	Waka4YqFyDJFW7KFn3tFWDJryfGFWrGrW8JrsF9Fyavw15Jry2gF1Ig34F9F1DKr4kAa1q
	qwnYg3s8Ww1UCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UpUDXUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8QUdK2sfhWVaxAAA3I

From: Shawn Shao <shawnq1@163.com>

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
---
Changes in v2:
- Explain the -EFAULT side effect and why restoring the old slots matters.
- Use the data alias consistently.
- Remove greetings, links, and unrelated environment detail.

Tested: QEMU on Linux 7.4-rc6; the baseline loses both old slots after
-EFAULT. The patch restores them; second-install failure and success controls
pass.

 io_uring/openclose.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index 29fe31f16a2b2..6f8a14f5ce59c 100644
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
2.34.1

