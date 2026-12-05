Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512417;
	b=zWvXt+r6t4YLf8aah83zY5MzVMWrjc/RACGTB1n7kEDQjmtQl1HHWMLn1qxw33WeO/1R
	 IOvhuTOj9rpT6yJlaU/pRNvOujz0tgAFVgytKbkPBE/Ot1bL6ubNxyJf3fasWgVKmbgr3
	 0weGm4lbMpggk6F4u3/+CVOYS5sVnf6qkUUJl4AD+eaYdZNylz6AqHryOnD+6pqlVAWMp
	 6HkxbIWk/Aw7zcZtOOMuw5tOVxBmHQs4IkqoiXAFjBxXnEt2boTG8s+atyjzVDHhXS7AW
	 OVwH54wBGlOx+bxDUT4bRVj8bXstqlxl2uyPBcVYg44HkV3jaTgRXw+aPQ5OonWWB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1nTGicBWD0cxj5d7QBYx+jZpY0loNeCYsfPBoL3OGyA=;
	b=GXc6JQhWxtLVCoQzdMwwSn3CiJ3YWFN4I5ZxyzlYagZ1yFwV6kTNfEB4Yfs3Pbx6chJ8
	 WLdkz6L/gZpgrAkoBPHARaj+XhAsRw0Mx3CeN388M4YxroPUMfbx0z/MUrV5oAwx0qOh7
	 iFnY9JrUqZVCSvQujJD2onEldbBhJ1oSgMsmQLgBe7+Y0KkB1pI40wogz4vuPD1KXnKO2
	 0HAvEj2pSpoFvrHtBxdvO+3nPTf0jldcJ8UnmdEDTBLdpoeuBc9a9gSZUjhUWwOjxK/ea
	 HiEFWNjaWBb1BPQrtZuKsqBdj8e4frQI7UqmEt5VegQpPs+C/uQRh0NgBhgBIpgq31A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZHWE158Y;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C65606A330
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C65606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZHWE158Y
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862bb0a189aso848682a34.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512416; x=1797117216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1nTGicBWD0cxj5d7QBYx+jZpY0loNeCYsfPBoL3OGyA=;
        b=ZHWE158Y0OXRCq8LBOa8KPmdUM3+uCs7ViI7pNRSSB83+zxJuwKtPsUUgxZFGwh86G
         +MjqMaSV/e4brrQaxf3/ObNSfJ54lIJvcDxP5Cupys+qp+WrepDw9RhfaOaYosDa4daq
         aJz4VyOrWf7f0+c3LCXRCmvAluId9UadhbzzICWc+Vgu9/oFrDKUFTKKeowkaBh1eEPO
         XGHxe1zygRjztDq7vdNqJJu0MFRZquiJzSrdVRFo81YWUDFQUoTKnz9XnsEM/FeTFeQ5
         9DFENjv+vjcuU5OGaGX2nEsucgH7jc3I4biwQxy8WzUtS9xOS86eB1wHkWVcqL4nIUid
         6B8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512416; x=1797117216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1nTGicBWD0cxj5d7QBYx+jZpY0loNeCYsfPBoL3OGyA=;
        b=NrdNn0djud9DymKWyxITjXJviRNjwXdvDeLtZ7s5CJrVtXnhdyPbXNsnL92EI2oQid
         JI3Z5DL7nPbjaRH0JFPa6h3NAgveh5qGrMFUaq0uLLHRKC2Ctx/VKMtg5TuuPtggeDZ8
         VIEMHJkTSmcctQBKeVXYfZulOP8OjcWBFZDTWm2KGjT15Lwomh8ogbybAK9lyoTahtx7
         Y7ZtenOIrdaakjM997MUnV3k135F4CMVtwtewHEdaa+MkLOhtnSDZUpMGZx0Z6GlEt9b
         ew38G0FJ9Y2+K89WiVGAFQMojhlE5fJoGYMEjZU2opTjkxreA52N8PHqJrv20TZdorLv
         SXmQ==
X-Gm-Message-State: APuU4Z+xpUjJCipo6I/HTik3MCQ0WybdnTIOEYthlJn6X4KkbJlZgBOg
	iP4O7aMXkKdxHzbOYs6dViad+BTWIQa2D/Eu6kCKf4YUXbWUq/OW+YzKHhUkjMRvDOkUMG3rykc
	20hKAFUA=
X-Gm-Gg: AZFdTZcRP5lL87KkDILWuiuQA7rKY9apIJs44LW+zmMh/74hl2KyhTzeEjS/BoljrD2
	cLO0JyF2uuFd9zKwRJhJAVZZOlaAk9tTzY238DEiFUjNYU0cWIYS+aiur+hCzDDjAfK8f2+RoHr
	Gx16TTIks0462CmWAOvLaZt8Ra2NIDg8xVjRJufeAOXHPLw3/mMG+CgqCVzPafy/u/mBWwYhfjM
	gFieXBITg9qWExPrfY+kzYqSAAQOy4FRqZp1usMAQti8tj1mXG9zG8KlzoslykaxD48W2NBrtVQ
	a40EhoMl+opyxJvFY5EwZpTxCSo+miUQzqmPRIh8O4QZAxMsIyvinBvD8WeyLgVOljuVnEQrMSB
	WeRXAC6Y/wFCOg5qjkF1e3olKmvWmvFNdSpZNSwy2JsCgJZRPNG8GMTwIRv/UnLwJBvA6bZRDh2
	aAgq6TotehhQQ2XRlWWQ/uA0fhMsHAvMDx5Qhz8LKFI+UjigXf4d4xWgGYsS63vx5C1EADppvo0
	rvOGke0mBxlPWSjJy5fc6NjtZTQQp1I66K0PosdEWCEWLFO0VVq5HEqnd3NX5waq+W2Bxf7Xb0E
	QG6q/UWlq4x7qiYpGPUwTz4SLaH8H1hrnj46cF0LV1V8+gR/Gn42P60GtCXtKy+5+yBTSZHRGg2
	q9WoiOvfV10IcPHETlXeUdm4gRXdg0r+/2Aub
X-Received: by 2002:a05:6830:3114:b0:85b:c75:dc65 with SMTP id 46e09a7af769-863f89c5636mr6935647a34.7.1796512416513;
        Sat, 05 Dec 2026 15:13:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 15/15] io_uring: enforce task restrictions on blind MSG_RING
Date: Sat,  5 Dec 2026 23:13:05 +0000
Message-ID: <20261205231305.4158103-16-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

Commit fc66b07da5f49aed1740b2007bf69e8774e17a1b upstream.

IORING_REGISTER_SEND_MSG_RING executes an embedded MSG_RING SQE
without going through normal submission. This bypasses per-task SQE
opcode restrictions and BPF filters.

Apply the same checks to the embedded request before sending the message.

Fixes: ed82f35b926b ("io_uring: allow registration of per-task restrictions")
Link: https://gist.github.com/shaos26/5175f691637a55377f1ce5c1e4b57dba
Signed-off-by: Shawn Shao <shawnq1@163.com>
Link: https://patch.msgid.link/20261205040843.2911303-1-shawnq1@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 28 ++--------------------------
 io_uring/io_uring.h | 21 +++++++++++++++++++++
 io_uring/register.c | 21 +++++++++++++++++++++
 3 files changed, 44 insertions(+), 26 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e0a145071261..67afa59a1d40 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1777,31 +1777,6 @@ static void io_queue_sqe_fallback(struct io_kiocb *req)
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
@@ -1899,7 +1874,8 @@ static int io_init_req(struct io_ring_ctx *ctx, struct io_kiocb *req,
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
index 0cb053aabe4b..e9893135524e 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -216,6 +216,27 @@ bool __io_alloc_req_refill(struct io_ring_ctx *ctx);
 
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
index 62f492e6472f..6f491ba9c44c 100644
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
 
-- 
2.55.0

