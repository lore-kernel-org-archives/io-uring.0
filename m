Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714643;
	b=1LcWUHlR1deH6uXsL1xzgnXFlHEo7wd2/g6MTZHnpBd9sPz2dF7PJ21fj/XNkqPgxor3
	 Wyi9LPJ93vBZFwAxArfqlMwT9sxihlCCvG2BdYlMNSnplMolUrLduETIf6r5D5t/zNSsD
	 tr8W1hyYZsoaOkP0J6rOrYgvx4O04JFvli/NCz1VIdTMJrVqdvSJOWE7ZrhIxPlWZTmmf
	 97Nl1WMjH0EJ5piMnxFHRYB7oECfrf9JdbV2Uc8pLexbYvoPIWD75xC01XmOMVJaN1ekN
	 ziVCClvQaOfWoJN34LzKW6cj5IH7IvvcicysYAn/TU0Mq04cggwSVXUBH/cqJBChANw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PBLHgrAnEX6DbjuXJJ6qOGMK4Keb59z+eEbeXfHj4TQ=;
	b=IHMy68AP3wgWqIs3pHYxUfTdFIHgWwSsclRNhF+fcLKLikREE7zq7EaqwonSYGMyVphT
	 AjnzulaR7Si59w+u/4SMMtjXp0nCCUwJcM8L0Z8+RiQYSUOCvrWqucojz8ukPzhedbdhF
	 5RsxR82IXLMqqREAi6OYSQHDm4pd8C89S+RlNTfXPSSKHpw0BY+MoZ8hUV3w4nOQrHVGK
	 fAblBMvLnVs+Zoxn6TUm7wyDw3bU1z9VV583EPTu0ETQ5eGHtCeYgwMtxcNu44FUMFAjj
	 92T6J+EdoZ9dC1vkcok9hSlOAgpxnaQLjUNYFB3RaBNxh4yPn9VdC66N4KS1fI29LdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBzOiO3i;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B170606A31F
	for <io-uring@vger.kernel.org>; Thu, 31 Dec 2026 10:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B170606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBzOiO3i
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-731aea7597eso6201356eaf.1
        for <io-uring@vger.kernel.org>; Thu, 31 Dec 2026 02:57:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714642; x=1799319442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PBLHgrAnEX6DbjuXJJ6qOGMK4Keb59z+eEbeXfHj4TQ=;
        b=CBzOiO3ivMg8IHGWwr9hklXp8WKnET87d8w1UidygiyVz4ytpYv62P1wH+6RATT4CU
         /fisq90t91H3rUzV39tbvuvkuX3SlUnyNz94NJ0sJAsSBCeKuEWGSXxbPyvOZK6cmB1X
         RRD9e6Q8RmDmHrojoPJfPlbMeezR+aUjagNQKwe5vBxhXGSzWVJPuY1mujjV4vFl4T+M
         OcCRP0y/pkngltbmtJJ9yVyNh2cpKxjZ3O157GSe0hT1lvcxjvcarW//PPwHCIAfnCsG
         FhdrxBgsb9wtlnMiDo5dSMwQ5qOMEHCRASvYVcSoPnxS5K7ko7nR47sIm8NbyvZvcO8c
         N9PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714642; x=1799319442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBLHgrAnEX6DbjuXJJ6qOGMK4Keb59z+eEbeXfHj4TQ=;
        b=h2s22DKkE0JusZ2BooLUNk1qRtmSvBEXqQTxNw6GvXzB26OSykRlY8H15OfLOsSJ4s
         /8MrWux8rcRhi4/vhJOZ4AUptD//ZKYT1evnTyz3G4RbnP/0/J0rW8tVqPCzCApzrwDN
         7kHsOMVXT5weOO31O11C55nGHDYA4QQIGNAiXbdO95vYQd/9LcvIiKJtKT6O0yUZBc/o
         rb3eV/aL7trirfgS6Gp2Oijh4rGzBNCcPT72KDrCE7u4aRyQq7+D6QwA5ciljHk3HSXb
         wVe5LY5Va7XfQoLPJcmNoEeNxxMmBnlYWwnGpyZl3CNzYAZFfgao5VOF1XHplHnpe4AK
         B5kw==
X-Forwarded-Encrypted: i=1; AL+hErHmrXjdep+ayYt4uiOBRJOglRxZA53p8dw7Rea6dOCCUHn738QRrCidMWoIUAU8HsZou8efTstyjA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFVKLUKZmMweMdDBJlfGoyACnue6gBRa5ckcb6gIypb9E9IIc5S
	TBYlpzO6B0JDC17MvjTgaiMW9wKoePIhX/PD2gy6DZOGWr69A5OjPMM/cGoli4ysIiY=
X-Gm-Gg: AZFdTZe8wawbr89rgSPOzNI8Gpcrxf+2sjJ5TPvYrBO39xIGlKpsw0qSw5OqabCx4Uz
	DMWs0C/xHU3u7DSz8AjVTaopnUYC+Dy8RvNFsepBpUf0cgRtsKdlQWLTygK4V7URnwehBfficcb
	MwkGpIcHIWJEFGMz3JwSlwsUTTBE6/mHcy3Cl5D30sKsrfavJy0LmxbbsdOWxGWh6BeWlJQPwdE
	esFTpSBOKdwORYEX8jNoBPOHmB5r9I42cCNIW/66xj1uorPhXKgVKtssm7uPljRh+Dj202TUo3i
	2fXc+1U0IdELiUhx49JYSPuiEQLxqHHDPrZix448q90LVOk7H8kCdJRAR/YgENjncMJZk/qYvxI
	BQ0PCp0TWoPiRctxaM4z/nssbKHlgLfNqzR0HjMTFV/6MnTOb+1J9Jkkq6PjshYCCLdkZneyn6Q
	1fJsyuK5VPo2imdWCFMBocBP5oEUiIzrmE9EHQqphXEgJcLGYvqqbu25kaBL4aPAtlJBXq65nl+
	amhcNzs6OQYKPnKNdUoaGUcUOatvvC5rTGKlR9+eEXxzP+eN5XNgpAdRRQIX5jOLdxDNKoDQcih
	Ke10CsG62A6mNRM9rA1+dDSXDGr0c4L3H/S+qUSNJpfSJ5JgYlTJYX67xO9XOyHIjDAtOEmq8LY
	Lmq9GxC8Kqw4/8uvqeQ==
X-Received: by 2002:a05:6820:f033:b0:71b:8238:4e3d with SMTP id 006d021491bc7-73abcd6292cmr15555804eaf.1.1798714642439;
        Thu, 31 Dec 2026 02:57:22 -0800 (PST)
Received: from localhost.localdomain ([192.236.166.124])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm24883315eaf.8.2026.12.31.02.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:22 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org
Subject: [PATCH] io_uring/cancel: only cancel matching deferred requests
Date: Thu, 31 Dec 2026 10:57:03 +0000
Message-ID: <20261230185539.0fc87f79c12e-1-adet383@gmail.com>
X-Mailer: git-send-email 2.43.0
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

io_cancel_defer_files() looks for the last matching deferred request and
fails everything from the head of ->defer_list up to it with -ECANCELED.
On a shared ring, that includes requests of other tasks that happen to be
queued ahead, and they are never executed.

Since commit 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all
requests on process exit"), an exiting thread group matches all of its
requests, not just the ones on io_uring files. For example, a process
sets up a ring, has a write with IOSQE_IO_DRAIN waiting behind a poll,
and forks. The child submits a NOP on the same ring, which is deferred
behind the write, and exits. The parent's write then completes with
-ECANCELED and the data is never written. exec has done the same since
before that commit.

Fail only the requests that match and leave the others on the list. That
is fine for draining, which is based on the number of allocated requests
rather than on completion counts: each removed request is subtracted
from ->nr_drained, so it is waited for until it has been freed, and the
remaining entries are still issued in order. A canceled drain request no
longer acts as a barrier for what was queued behind it.

Before commit 8fb7aee05591 ("io_uring: drain based on allocates reqs"),
draining compared sequence numbers against CQ counts, so this change is
not safe to apply to kernels older than 6.16.

Found by LLM-assisted static review and reproduced in QEMU. With this
change the parent's write is executed after its poll completes, on child
exit, kill and exec, while the child's own deferred requests are still
canceled.

Fixes: b7ddce3cbf01 ("io_uring: fix cancel of deferred reqs with ->files")
Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Cc: stable@vger.kernel.org # 6.16+
Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
 io_uring/cancel.c | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index b20c37e9c8ae..488cd82aa57e 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -477,26 +477,23 @@ static __cold bool io_cancel_defer_files(struct io_ring_ctx *ctx,
 					 struct io_uring_task *tctx,
 					 bool cancel_all)
 {
-	struct io_defer_entry *de;
-	LIST_HEAD(list);
-
-	list_for_each_entry_reverse(de, &ctx->defer_list, list) {
-		if (io_match_task_safe(de->req, tctx, cancel_all)) {
-			list_cut_position(&list, &ctx->defer_list, &de->list);
-			break;
-		}
-	}
-	if (list_empty(&list))
-		return false;
+	struct io_defer_entry *de, *tmp;
+	bool found = false;
 
-	while (!list_empty(&list)) {
-		de = list_first_entry(&list, struct io_defer_entry, list);
-		list_del_init(&de->list);
+	/*
+	 * The ring may be shared, don't touch requests that don't match, even
+	 * if they are queued ahead of one that does.
+	 */
+	list_for_each_entry_safe(de, tmp, &ctx->defer_list, list) {
+		if (!io_match_task_safe(de->req, tctx, cancel_all))
+			continue;
+		list_del(&de->list);
 		ctx->nr_drained -= io_linked_nr(de->req);
 		io_req_task_queue_fail(de->req, -ECANCELED);
 		kfree(de);
+		found = true;
 	}
-	return true;
+	return found;
 }
 
 __cold bool io_cancel_ctx_cb(struct io_wq_work *work, void *data)

base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
-- 
2.43.0

