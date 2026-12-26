Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254892;
	b=g6YIjCa85zs761nzlFtHTNInhMH7HectEq7LD8f5HpNU0ITtiL/cLaUE5C4gQAMpW0sP
	 ClL5jb/lQzq/aA4TCnGUggOhfCkkMdIwvJbOpDf6JZg5GC8Dg4jV74rbNNbkwT32AU9Nr
	 l9Pcg85lQKPf/s0XsaqUAbpzf7hMc4A3FaXAHD6DBLn4oPjrBd8rcxsAsiK0JLPSJa5Yk
	 127F0cm0PYA3UpCdgwaCaf91vkU7+FbT07b28zDW/kLySpxEEW2pR4QPzTos6mUwsBLj/
	 ny3OKsrcMcCOeGPivvkF5l7W6JPdWe3HRnYxFIWNwyaRIu+yj4viCTb51wXQHd/2nCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J1+IOqXRojhIHZ6qgsYlvD+EDmyemOWEKMhyY4T5SY8=;
	b=Ir3k383gUByh+Y+h1LTNTOoIHDiV8uw47xWKu0KQ4ORXuyi9xggoft6TjHmBYAule615
	 OsrDYuULF4EXmWnkUNYmuppLyKwjLuad2tWkpc5PD00Vh4bskIGOGiBhiiUwR9yrYCXZX
	 /isuk5dXXU7ykLqqabq2r3XINAJTJhsN34vjYiHZpis9yAyHtGr461INovV5YFVKU01zo
	 vewaVEkW3Of/P77jqZLY3bJHmOa1dGQ1h98ZdjZaQVZZ7r/a48/Ep5UCAga4svDEkOI6x
	 wYuoqjRjbbrtWInOMeXuUhlGHO3/XYKzpPRYZIGXvUnEXAWS5CkY013v4lnMDXjtfxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wwEdks7j;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6063F606A322
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6063F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wwEdks7j
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-865be8e64d5so2452875a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254890; x=1798859690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J1+IOqXRojhIHZ6qgsYlvD+EDmyemOWEKMhyY4T5SY8=;
        b=wwEdks7j2NtVn4S9GYRv4OcZ3tm/SrSLuCJ7aAQAqrqxeb+I1UrHGJ0oyDqRKdFLKe
         IFA1j16xYoUuaNAERYQZpNOiG9ljX5VP1bBcSxLQ6Sh010Zjq2Ebhl8Ilh1/gOkM85fc
         Pr9Pqx4KX9Ulr4ymluasom5q+lIznhZyD/eNJJzGoCuvhnVmPCgf8vO+/xxvBF1JGwEr
         HRyxPLctohQqPRNBLD5aA5adB4NtHROf21GWE4/uzRbPHtz6NrpHfQl0CWAHfL4NVnrZ
         uoW88qv7GySRMINwJzjdgTV1nD25kdhFmU+3CSf6GbQhzCGJStjRBuES/JXfHSLbESnO
         0Atg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254890; x=1798859690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J1+IOqXRojhIHZ6qgsYlvD+EDmyemOWEKMhyY4T5SY8=;
        b=JDiUhKGNjzJRdotNixvPtcVutD98KWtBSIUj4f+91VgNnNtQ+EJ8qLlztaxXHysC7j
         f4k2Wei1jVpaCvPKILXfzWxNDio7QSJDQqbBkAm+ZPkPwpG9vWeOt3comLhRuom5G85L
         mbXzDAkOgtcAJCUOLi1/wVipAeEObcIBL6e09CvEjO5mG0Zkwx3KLMhvIylweHAX02nN
         aApHUlLIp8BXHxU2acenjPMjMENZH1PlTqFy3d4cUvCTtYhkzSEjovhE72mg6gXgFPem
         PbsOt1E+qo8FMznCxv5b2Sy0eikoUbva6FfrjKE/diPSbRzf4ulJUsw+bqk/agf8WHmS
         IKmw==
X-Gm-Message-State: AB4q+uEdAjjAZJZBuuUoF7hqK7Itwd29/DFTx4bxsbHzpM4apIgN9iWy
	TcrpLJpupR+SApU+cgc6WUikOae3JckdM7qL2vBSGXCwboxmiks5Wafax9aYJUVefYRIj14manO
	c/JCJiUw=
X-Gm-Gg: AZFdTZeuWZSG9/jPpwlTRHphXvNE8yoaLD172EMK6Sfheb9wt6Qfh0yV/XqB8Q03PAI
	IcrPHmFzozUFGLHEKzPLftjvYDqeRXvRxk8JPaH+P6MC3E6S/dD6DywzrnRbdobeP+OTgGZ3fda
	odzCproHTOBYEp6KJ2jq0f4v9PnWrpufFe9DRH4zmeMW75mHnS4JDG7e6pmjQJ3HHgdoMpIYgK0
	BKG2ZiYE00OkDO1Enc1LeA6e/dn/dgnKwYOUB29/x81PT73QZblbUTq/pkIM1YfnDqbMPjt+XKd
	zFJXVbfY7Vo6iqEDxBiAYFaFRj6jfinilL0Rh9d0vaaD5mPN+Rh55aSdU/pVU36NJC7saVBenz8
	iHbLmyaX1zHrj4AcWd8EBrwdaNZp29u67tv5sqHdc8zdqxVDcf8MQ4caXPUWkR/Ei6VYNovJ+yr
	R6wqf9wBvUQxbIZax1q11QHWASLJUZQVvH9lguVAUaPw8rTEqanz7fyd0LTaQ3MdirKx2oi850B
	h6pFWq+AXKdeOXw82OpZSJxhqW85FUYmh0pQZAt5SXfp9aACBd4hkHREwub1iqvonB346G0Zkf3
	9rX80gSRm59WM+ML+/XseOevCpkRml1/x07oGqST6SeUg5M1/+M+I/fTT3zFnIRD21up+z5nv30
	Cz+JJoIqhDUPaN2lUAmxTQlufrrjpN0JpJUG3m9E+aw0ugQvZxnGxz+cqvQ==
X-Received: by 2002:a05:6830:b14:b0:866:3709:c57 with SMTP id 46e09a7af769-86683ee8102mr11240257a34.4.1798254890409;
        Fri, 25 Dec 2026 19:14:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 07/21] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
Date: Sat, 26 Dec 2026 03:14:19 +0000
Message-ID: <20261226031434.3144574-8-axboe@kernel.dk>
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

From: Juanlu Herrero <juanlu@fastmail.com>

Commit 86c489ce358876d47110174b2e5f637adfc0f5b5 upstream.

Copy fallback can return `-ENOMEM` with an empty freelist even when
reusable buffers are queued in the refill ring.

Drain pending returns on an allocation miss and retry once. Drop
`alloc_lock` before draining so buffer returns can acquire it.

Link: https://github.com/jlhe97/liburing/commit/0509277390db1e25a340b7b5bf5dedb158c702f3
Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
Cc: stable@vger.kernel.org
Suggested-by: Yedidya Feldblum <yfeldblum@meta.com>
Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
Link: https://patch.msgid.link/20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 9ee53a458dbf..a15d13d2a326 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -1521,17 +1521,12 @@ static void zcrx_return_buffers(netmem_ref *netmems, unsigned nr)
 	}
 }
 
-static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
-			 struct zcrx_ctrl *ctrl)
+static void io_zcrx_flush_rq(struct io_zcrx_ifq *zcrx)
 {
-	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
 	netmem_ref netmems[ZCRX_FLUSH_BATCH];
 	unsigned total = 0;
 	unsigned nr;
 
-	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
-		return -EINVAL;
-
 	do {
 		struct zcrx_rq *rq = &zcrx->rq;
 
@@ -1546,7 +1541,17 @@ static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
 			break;
 		cond_resched();
 	} while (nr == ZCRX_FLUSH_BATCH && total < zcrx->rq.nr_entries);
+}
+
+static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
+			 struct zcrx_ctrl *ctrl)
+{
+	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
+
+	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
+		return -EINVAL;
 
+	io_zcrx_flush_rq(zcrx);
 	return 0;
 }
 
@@ -1660,20 +1665,28 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
 {
 	struct net_iov *niov = NULL;
 	unsigned area_idx;
+	bool reclaimed = false;
 
 	if (!ifq->kern_readable)
 		return NULL;
 
-	guard(spinlock_bh)(&ifq->alloc_lock);
-
-	for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
-		niov = zcrx_get_free_niov(ifq->areas[area_idx]);
-		if (niov) {
-			page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
-			return niov;
+retry:
+	scoped_guard(spinlock_bh, &ifq->alloc_lock) {
+		for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
+			niov = zcrx_get_free_niov(ifq->areas[area_idx]);
+			if (niov) {
+				page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
+				return niov;
+			}
 		}
 	}
 
+	if (!reclaimed) {
+		io_zcrx_flush_rq(ifq);
+		reclaimed = true;
+		goto retry;
+	}
+
 	return NULL;
 }
 
-- 
2.55.0

