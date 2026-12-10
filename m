Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918781;
	b=U/hZG/dzZCqAJub+ktP/GUoZLfljU8RrBmuVYKDPwE0RbmqFlO+z2IITBhcsP42jLzLV
	 zrcLdoXSWDP8kz+KrfiY/dbFXgxlTnGgfQxxPELDKpq2/WyFv0FNtJDsr4icAzwykRna1
	 VcsFj5WVwj7ORu3TnK1F1z1Yk/5ZFlH+5qqKi6WBM2S1EgBmOi5s24BLk1wguVgKqcrfP
	 Ti+HmmNwrWAYFIR0LjLBYTkMdvOLXyq64cKwD5BNs3D92RFeqmRwLOgx+v1NBRl69a2C1
	 lEUsFZigcCEM6yRD6eTfbpz2V4CAILCPaMWMqb+MwqhB80Z0IAHEu0hXJpKnfTOxxQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918781;
	h=DMARC-Filter:DKIM-Signature:Content-Type:Date:Message-Id:
	 Mime-Version:X-Mailer:In-Reply-To:To:Cc:X-Original-From:
	 Content-Transfer-Encoding:References:From:Subject:X-Lms-Return-Path;
	bh=KZuETYvrTrhDyvT6UsPQCuEiPOfSPCVjwo6MmvObyY0=;
	b=3NnT2ertx/DItx8vgpkp1+yriDlmpaMzJvqRmhdHdiimrOUTtbj2wkmh0DlTps7+6Vvf
	 9U5KjpPjYsxi1s3FHEGUsWAj2z4XSNdlYIu/Zu+qQybsUcDQ6fj5eWYrhZXZNHh/QUziZ
	 Ljdy+Kb8xx68JTsTQmiCFotVtbDptJ5Q0Cuiy1K0fMzNOaA0pJdW56+q9RoNxVYK8m4CX
	 92X2L6M3U7UTH3WixQh6iztvvGH02MprszVg9d+X1xak1hSjXtc6NkHjSqgOpQUUWfHIr
	 yB90I0xOQ8Q2l8QJ6knaWSGkIaqxqEWKTPDICdDsjUWnSGMUlc+6Skg5JLc2HsCFQ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=SMam3p3o;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A2E606A325
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 16:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A2E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=SMam3p3o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796918776; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KZuETYvrTrhDyvT6UsPQCuEiPOfSPCVjwo6MmvObyY0=;
 b=SMam3p3oa+0UqtK/0kwVQDVVbmuq4jg2vM1jWb22lhb1rzOLB9rWXogu0FnX1ZvqgqJv8q
 c9+Ut5ZoO0RTnjtUHNd0bsBeRAk5uKA1aRgJ5B3FEmmk3vIvQWwGneWZ/rPNeB3YvdnBTk
 p/T4K2yRcoow2oW01YDhyQ633hJxzHmaQxmLUlGxW98g3on8tW8vobCua5MgprEhhguKFL
 CNPLnRDUhvTlRlmEfLa2LWsmHTbEBaxFunOxwEnUd6Z85p9u9YiSP952EgZPtCYSOR096D
 Ebd+BlXNExBc185lPweDeU7aImoCzB33o3eM37+ykVeM496B72Bsf8NnyqyJTg==
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 00:05:35 +0800
Message-Id: <20261210160535.54513-3-zhaogongyi@bytedance.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261210160535.54513-1-zhaogongyi@bytedance.com>
To: <axboe@kernel.dk>
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Subject: [PATCH 2/2] io_uring/cancel: skip SQPOLL in group-exit scan
X-Lms-Return-Path: <lba+26b1acdf6+41ecd6+vger.kernel.org+zhaogongyi@bytedance.com>

On group exit, tctx_inflight_exit() calls io_timeouts_armed() for every
ring the task touched. This takes ->uring_lock and can wait behind a
busy SQPOLL thread even though that thread owns the ring's requests.

Skip SQPOLL rings, as io_uring_cancel_generic() already does for tasks
other than the SQPOLL thread.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 io_uring/cancel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index e6be391..e96faca 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -621,6 +621,9 @@ static s64 tctx_inflight_exit(struct io_uring_task *tctx)
 
 	inflight = tctx_inflight(tctx, false);
 	xa_for_each(&tctx->xa, index, node) {
+		/* the sqpoll thread cancels its own requests */
+		if (node->ctx->sq_data)
+			continue;
 		/* unlocked read is fine, the caller re-evaluates until done */
 		inflight -= data_race(node->ctx->nr_notifs);
 		/* takes ->uring_lock, we hold nothing on the group exit path */
-- 
2.39.5 (Apple Git-154)
