Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443739;
	b=WrWwXioaP2pywo7up9fbhmFbPCNTdTJZSHUnliainxWrtc/Vl1nAuuf37ZH13+93xevj
	 +pXtI7COsRkp7sM1c0mJqaDyv+pGHxAv3a1lRGP896kZ+URKZ0d2hjX4RCKzy6NGviqc5
	 +wt90ECkVa5v3SJmoYejvOj11jgHL9aqSyPvPf6llvLr93aLgK9A4IFW/FHDlP73xzela
	 XZwtTD8ZBsKOurR1Vv1XNe63yxa47blbktRAX+ec4MAchW64NS7ulYbLMqyb/9dR+xlBn
	 54CPuiR2aBh0sH1ECh5og0e5XKaP7cTWSOMGeEA6hF1BdbPhTtcBHf7OHC8hHqdVo+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443739;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=r5HKR88JS6B1ky788Y1PISctRPC+K2x5eh1daLJq5O8=;
	b=j+utQmyScRBMKE/MCyAyGYCWZazajWbY3Nx1VBin/9GadubkPdRmtSDG8JATC31lpzBK
	 SBEGFitBxf3Ue8IBrt3eZ4ieOKihN+JzxScTgaZWOXmd++KXOiNvHBvkGIZjRSdKUP+Qe
	 C9MBD3QxIjfAKw2/kSvXKnNZnv6VmBmp/iwyPrQJJWqYyJXiX0opiKid46y/CD3DJbu8H
	 P9sVtb3ipyuCN/RpRCr0wg+qG+wPatyffYwgk7gqx54CeG6QmzSrj5T2lBc0TWt7U3bL0
	 pTDwsG/Jmn1YneSo+Y240N7oz+r4CipR9xKjIIU1hdiauT9ZiuPAVlGwbnzueTA7C9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="hs89V/br";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6027E606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 04:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6027E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hs89V/br
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=r5
	HKR88JS6B1ky788Y1PISctRPC+K2x5eh1daLJq5O8=; b=hs89V/brz5hUW43vd/
	7Iol/7GNE0oUun2GRtMwDQqUEIoV9ftMDLPFJZaKXmv/0lPdpYZXqje0JaSgR+mH
	vz+/VFbjUAacfCoWk9BoD6UgkAnit7OHVBAkknO2LpDageykrkA7CjwBioZbCvco
	o4pZ8Pax0xT082LXcAmtK88+o=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBn6pVNjhNryzUUKA--.26329S2;
	Sat, 05 Dec 2026 12:08:45 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: io-uring@vger.kernel.org
Cc: axboe@kernel.dk
Subject: [PATCH] io_uring: enforce task restrictions on blind MSG_RING
Date: Sat,  5 Dec 2026 04:08:43 +0000
Message-Id: <20261205040843.2911303-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgBn6pVNjhNryzUUKA--.26329S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF48Ar43Xr1fAF4xCryDKFg_yoWrtry7p3
	yFk3W5tFyq934xWa1kJF4DC3y3CF4Fyr4xJrWfuw1Fyry2vFnagFn7tFy3Xa45trykAr1a
	qrsaqrs8uw1DAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U4CJdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8g5WZGsTjk7N0QAA3q

IORING_REGISTER_SEND_MSG_RING executes an embedded MSG_RING SQE
without going through normal submission. This bypasses per-task SQE
opcode restrictions and BPF filters.

Apply the same checks to the embedded request before sending the message.

Tested on x86-64 QEMU with CONFIG_IO_URING_BPF=y.

Fixes: ed82f35b926b ("io_uring: allow registration of per-task restrictions")
Link: https://gist.github.com/shaos26/5175f691637a55377f1ce5c1e4b57dba
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 io_uring/io_uring.c | 28 ++--------------------------
 io_uring/io_uring.h | 21 +++++++++++++++++++++
 io_uring/register.c | 21 +++++++++++++++++++++
 3 files changed, 44 insertions(+), 26 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index be5a4f9505e09..b37a6e20d84f1 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1824,31 +1824,6 @@ static void io_queue_sqe_fallback(struct io_kiocb *req)
 	}
 }
 
-/*
- * Check SQE restrictions (opcode and flags).
- *
- * Returns 'true' if SQE is allowed, 'false' otherwise.
- */
-static inline bool io_check_restriction(struct io_ring_ctx *ctx,
-					struct io_kiocb *req,
-					unsigned int sqe_flags)
-{
-	if (!(ctx->int_flags & IO_RING_F_OP_RESTRICTED))
-		return true;
-	if (!test_bit(req->opcode, ctx->restrictions.sqe_op))
-		return false;
-
-	if ((sqe_flags & ctx->restrictions.sqe_flags_required) !=
-	    ctx->restrictions.sqe_flags_required)
-		return false;
-
-	if (sqe_flags & ~(ctx->restrictions.sqe_flags_allowed |
-			  ctx->restrictions.sqe_flags_required))
-		return false;
-
-	return true;
-}
-
 static void io_init_drain(struct io_ring_ctx *ctx)
 {
 	struct io_kiocb *head = ctx->submit_state.link.head;
@@ -1946,7 +1921,8 @@ static int io_init_req(struct io_ring_ctx *ctx, struct io_kiocb *req,
 		}
 	}
 	if (unlikely(ctx->int_flags & (IO_RING_F_OP_RESTRICTED | IO_RING_F_DRAIN_ACTIVE | IO_RING_F_DRAIN_NEXT))) {
-		if (!io_check_restriction(ctx, req, sqe_flags))
+		if (!io_check_restriction(&ctx->restrictions, req->opcode,
+					  sqe_flags))
 			return io_init_fail_req(req, -EACCES);
 		/* knock it to the slow queue path, will be drained there */
 		if (ctx->int_flags & IO_RING_F_DRAIN_ACTIVE)
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index c8592f4ef5108..8da1a2d030ea3 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -217,6 +217,27 @@ bool __io_alloc_req_refill(struct io_ring_ctx *ctx);
 
 void io_activate_pollwq(struct io_ring_ctx *ctx);
 void io_restriction_clone(struct io_restriction *dst, struct io_restriction *src);
+
+/* Check SQE restrictions (opcode and flags). */
+static inline bool io_check_restriction(const struct io_restriction *restrictions,
+					u8 opcode, unsigned int sqe_flags)
+{
+	if (!restrictions->op_registered)
+		return true;
+	if (!test_bit(opcode, restrictions->sqe_op))
+		return false;
+
+	if ((sqe_flags & restrictions->sqe_flags_required) !=
+	    restrictions->sqe_flags_required)
+		return false;
+
+	if (sqe_flags & ~(restrictions->sqe_flags_allowed |
+			  restrictions->sqe_flags_required))
+		return false;
+
+	return true;
+}
+
 void io_poison_req(struct io_kiocb *req);
 
 static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
diff --git a/io_uring/register.c b/io_uring/register.c
index 62f492e6472ff..6f491ba9c44cb 100644
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -1036,7 +1036,10 @@ static int __io_uring_register(struct io_ring_ctx *ctx, unsigned opcode,
 
 static int io_uring_register_send_msg_ring(void __user *arg, unsigned int nr_args)
 {
+	struct io_restriction *restrictions = current->io_uring_restrict;
 	struct io_uring_sqe sqe;
+	struct io_kiocb req = {};
+	int ret;
 
 	if (!arg || nr_args != 1)
 		return -EINVAL;
@@ -1048,6 +1051,24 @@ static int io_uring_register_send_msg_ring(void __user *arg, unsigned int nr_arg
 	if (sqe.opcode != IORING_OP_MSG_RING)
 		return -EINVAL;
 
+	if (restrictions) {
+		/* Apply per-task SQE policy to the embedded operation. */
+		if (!io_check_restriction(restrictions, sqe.opcode, sqe.flags))
+			return -EACCES;
+
+		req.opcode = sqe.opcode;
+		req.flags = (__force io_req_flags_t)sqe.flags;
+		req.cqe.user_data = sqe.user_data;
+		if (restrictions->bpf_filters) {
+			struct io_bpf_filter __rcu **filters =
+				restrictions->bpf_filters->filters;
+
+			ret = io_uring_run_bpf_filters(filters, &req);
+			if (ret)
+				return ret;
+		}
+	}
+
 	return io_uring_sync_msg_ring(&sqe);
 }
 

