Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654640;
	b=tPNa4N9tt1SurGna5Tkf66pcqSMQd5tKE+i9zoZnQP5UNDdOricUsONtRQmfI8Ady0NV
	 Snn2U+KsB6AMGNrRptdt/OI/fIJyPzoHRtYulwhIAT5JS9lAQHjFUfyZ49WGaUh+gLAOY
	 UPd6b/1dHN0diq0Dm49/YdKz5RnIJOmN1B5VcNN1N9jfhcN9LL/qpPgqWM8LIFnG95nTf
	 J6gyubhto5DxU+E6xEVc0ZgPCKyMTE4gYiSUpFCWprE0j+p0XZNTOTbPGHep0tllNocrp
	 0Q7bnxbtrwOVA88j6VJFq1maQQL7WWSVFrNZihtqFqQpxwkZBSvc0pyHbcuaW6iQEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XQs2eQWsvn5RIYYf+4Oh/j+eq/CekKHmwsqr+BREnSM=;
	b=rXM/LkWV3ARfzadd8YWAOYTBEZTuy0PNUa91coO6VV8+qdeZ74q+vx+cDood/Ll/Iy/j
	 6oyQ4ak8Ze/zdhpruRpm1ulO6wYq1v+/tCA7cEu2/87WurpEGtLPxFH1pylSSK+y1Wo18
	 DOKBWpXFkmb3GD3/vxcbjgtyrtLC6YxyBY2wqdNm7r8z0OBvhylmQPEqWCYs4sv/77i9s
	 SJD23ajhUDPwMNcBacEtwEYP4+1YLSB8ygjG0oDE3TnLsBm2EvtjXQnJChCMnb1XZTCOE
	 No7LZL90703oapiI1Nh1/6umyDxemu0iQCmTiNi1wpVFrUN1fXi64H4W1jA7WMt602g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F4Vct5od;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07402606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 14:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07402606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=F4Vct5od
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=XQ
	s2eQWsvn5RIYYf+4Oh/j+eq/CekKHmwsqr+BREnSM=; b=F4Vct5oduLHFfjUfdt
	tt5Rn4fLaeee2HuaVg9FCoVMZg6EDT34H3acGkDMUMyKMPkQ2UsaVu8CeVAHjuuL
	SjNx8oCvzJonUBWhdPdXVdD2jY+ARrE2/tEDCbDo1obLJQqZXGI9ukfptA0MF9KD
	G5B5g4RL14A1E9Itmm3rqm6hk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v8glxhZrR_pWNA--.9276S2;
	Mon, 07 Dec 2026 22:43:50 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [PATCH] io_uring: apply worker limits to existing task contexts
Date: Mon,  7 Dec 2026 14:43:49 +0000
Message-Id: <20261207144349.4092830-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3v8glxhZrR_pWNA--.9276S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr1UuFWkCr4kJrWfGF1DGFg_yoW5Zr4fpr
	WSyrWYy3yFqasrJa4DKFyxuFW5W392ka1UJry5WF1UAa1DWF1a9r4xKrW7GF12grykArWY
	vrsYqasxCa1DZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UloGdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AYbKWsWxiaLnQAA3v

Hello,

__io_uring_add_tctx_node() applies a ring's registered io-wq limits only when
it allocates a new io_uring_task. If the task already has a context from
another ring, attaching it to a ring with registered limits skips the update
and leaves the shared io-wq at its previous worker limits.

Apply the destination ring's saved limits when attaching an existing task
context as well. Read the flag and limits under ctx->uring_lock, as the
registration path updates them under that lock.

The reproducer registers a {1, 1} limit on a victim ring and compares an
unprivileged task that attaches directly with one that first creates a decoy
ring. On two baseline boots the control creates one worker and the positive
case creates twelve. On two patched boots both create one worker. Both child
arms run as uid/gid 65534 with no effective capabilities. The patched
vulnerability-only harness exits nonzero because its positive assertion
requires more than one worker; the observed 1/1 counts are the expected result.

The Gist contains the reproducer, initramfs builder, kernel configuration, and
baseline/patched output.

HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
git tree:       e278a1c710c228a94d5da930ac0404597987c57e
source version: Linux 7.4.0-rc5
architecture:   x86-64
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           QEMU emulator version 6.2.0

Gist: https://gist.github.com/shaos26/fb14c58124ce1b809165c1059350a103
PoC: https://gist.githubusercontent.com/shaos26/fb14c58124ce1b809165c1059350a103/raw/3a5279412c279d7258f35fdf4b652c888b6b0063/poc.c
Console output: https://gist.githubusercontent.com/shaos26/fb14c58124ce1b809165c1059350a103/raw/27d2b8c705ac6389a659b3171760dd58d95ad710/console-output.txt
Kernel config: https://gist.githubusercontent.com/shaos26/fb14c58124ce1b809165c1059350a103/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt

Thanks,
Shawn Shao

Fixes: e139a1ec92f8 ("io_uring: apply max_workers limit to all future users")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
io_uring/tctx.c |   16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index 508a72fdfc1b5..110bef21e1d68 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -153,15 +153,19 @@ int __io_uring_add_tctx_node(struct io_ring_ctx *ctx)
 		if (IS_ERR(tctx))
 			return PTR_ERR(tctx);
 		new_tctx = true;
+	}
 
-		if (data_race(ctx->int_flags) & IO_RING_F_IOWQ_LIMITS_SET) {
-			unsigned int limits[2];
+	if (tctx->io_wq) {
+		unsigned int limits[2];
+		bool limits_set;
 
-			mutex_lock(&ctx->uring_lock);
-			limits[0] = ctx->iowq_limits[0];
-			limits[1] = ctx->iowq_limits[1];
-			mutex_unlock(&ctx->uring_lock);
+		mutex_lock(&ctx->uring_lock);
+		limits_set = ctx->int_flags & IO_RING_F_IOWQ_LIMITS_SET;
+		limits[0] = ctx->iowq_limits[0];
+		limits[1] = ctx->iowq_limits[1];
+		mutex_unlock(&ctx->uring_lock);
 
+		if (limits_set) {
 			ret = io_wq_max_workers(tctx->io_wq, limits);
 			if (ret)
 				goto err_free;
-- 
2.34.1

