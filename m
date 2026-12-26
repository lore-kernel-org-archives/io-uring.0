Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256569;
	b=xk2gQ/ReeEJdEj5/lCGSGCuGP9dUSkHOrBFYqlXG/fmTNST8wATxUxOvjlhqq5OxXXfH
	 i0Y2t2aYMAXBpFk+QT7FixbUBDotrtpc8rcTKsNSE+tfw/QBmz2cgd9Qbev2oHbnue6ih
	 8SfjEF+bRGvbZCR7zkoSxRZPpbbc2LLaQ80XhHuCuqc32NILQEcdEOXkCPGMpDvA5BcW9
	 CFCn6h7cF4qhgGW4mOBbQUDuhYsMh9WBCpeKI2ebtlZN/NEa6K6lq4TN23gudVQk46EPB
	 4RIUlmyqFnFGwGa4bQ/6uxKpfVuaxsi33+LnfEvVxFKnmu++8lSaEQWDy9KsTK3906g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yVfQkFFfn8FiMx8h/ccaoEl2cDi5u69TN1fCfiziw84=;
	b=HMD59wDqcMtudE5r23FieTy9VeuLXvqbO7QHcXtHo5y/G+rigVrmhb0e3SUkw+S4n9QH
	 KfDr4t0WOGev/tiz6yXXvz+K52xteaxJJrw20KdI/7Lho9ri6TRmJGkUGcJqH4oW8KZdU
	 Qa6abt3JxPbqkMUq9X4W4PC1lPIzhU0qavhEbOsEpmngncKShXfyqhp9DyxABXjGi0s55
	 AkAI6P3r3fasK1MAR/bIY2JJb2gJMcB3Ud6iWRgDy5xK+6bTMKoonirwgMlBL+fheREMY
	 mSEh5GjjsO5IIePVm38L2TqkmuwQnPWyPrAblmD/JSeAL3xX8Pv2dOOm7Lu78IlUKpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jEmXR8Ab;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9243606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9243606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jEmXR8Ab
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-866530caba5so2615472a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256568; x=1798861368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVfQkFFfn8FiMx8h/ccaoEl2cDi5u69TN1fCfiziw84=;
        b=jEmXR8Ab/Ph3ZR7aybsyNVxURIgx6qIZ3aZ74LPJ6aq9pg5JASLrBCAherXIdcYbfk
         yHH3WEYwCL4PzksurCgbFj/8WmoO6Jt5wBTynNRKPpscA8oqOdj8om4E9jlRC2re3oG6
         CyOcVnwHjhywyewgTh4fIBXj5tQlP2IP6EUat9Of7+nrw0dcXsreYkgnPFVnULrpSRP6
         3IV2AMZpqYl7uR8RA2sTIrW8EazWpu6WklY0QZyxBz7H6EJtV3mXH6hJusHrhFDVKerW
         h4R6u4w2XfLmNKjW+n4LSiCEZj4czjI6kQehWq0wReNZgxdhYOXmlQbbDDKHDDO99D99
         tZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256568; x=1798861368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVfQkFFfn8FiMx8h/ccaoEl2cDi5u69TN1fCfiziw84=;
        b=SDMDzqm7hAZbbG6UxW3knJ8jCzDWT0w5mNlK0Xg6fAvIyHHzymDPN0YXsnKDcaLYM3
         oX+99gx/gD3WFi5W66IY4L6b9/JOAaLcusEMjeqErzqa28Jqqm2L6hBVYyw2LlAcx+5Y
         DAgp7I5rHVI2PknSpFl1TQ+RKImlKVB6j/BuN5hhMFUCK+lJiLRxW5OIYc9qs66EMS4Y
         IWPDqIJ3xvK5jK9phLVLo1aZMJf73MX0b8AtJnWD1q9/H3RCeb7H9kl398/sUH+nN7Jj
         Jqx4NTGr82Ri9rGD9SYnRfDVkxjFNvBm+tXQh/ccWzAWFzHMdX/gdbvsOZhsdXuMY37W
         HVUw==
X-Gm-Message-State: AB4q+uHpyQ4lAs4+nx7S1yTXAKFSbijJjK4ZddmFb6ACh0RCwTWCF4BT
	cAiaXxxh1IvFSL4U91JbfrkFtktMhcIUUuQlutjRlpOjZslpzwmE4QL8aTEIlY+vtuw=
X-Gm-Gg: AZFdTZfP5Ncs2x5fqk/FQvDIvk5pd12yxb+haycK9IS9Satnvj/u0eiHcdm9SzC5p5Y
	kfhOYws10uxS7Ez7gQ+9oGISnHO8KOBD5Duw0VpbLAPsU9gY0vPOQQKzEFKAEG4t4VZpNyH1WJd
	Xm7iAKTEUi0u8g0nIxZEizCPUmI/s2Iq+NVmB4pduvCO8LZQ+oewopjXjXx0BV6jpm9s1VlXSKS
	Lx/a0/KGddlJb1XLB/RaADmxD6PDFijjwvCAvzsSFlh9tSFubWMsJQ2yqJkmaPVLhQlFHBsd7J+
	iqMbZ0obxAp0jJqD1BbMWE12qSRfNB7scIo0igwUsSAJuxmMeXQ4/8a5pA4g1niOdzcKGRLQ3Jq
	x/v8v/3hkaePyA+aD6ggIbPUmx41Lnvo7ggo7u0MhF7Wplf0o65DmEQMRRntj1CUlaKPOLayYaA
	Eh0bYvOzpKvJW3RJ+pp7kZYSqACQU3MxiOCp9Vv8CpCksNYM5Vm7ysyRGavH0XnZiRR+5jRFPuy
	DcwA9abOXiP40Lu4atoys/B1QWTENM/cSARFOEvEjrZbYu+7y2xfytfFar+xcEHQuZpuVRW25t+
	V7num/nqjh/oIIbLLZk4rc2bJBUIjs0Tszrrj4AQluA/nQ4CGiVcFvHrxXZd7dZYNY7OdCZHIZA
	I1FZfNlbImFSyYX7CWRduJxjCXAXCUhXxthDtnJIy2UrvIKlfba2lIRPHvg==
X-Received: by 2002:a05:6830:640f:b0:866:86a6:3b53 with SMTP id 46e09a7af769-86686a63e5dmr10393845a34.15.1798256567769;
        Fri, 25 Dec 2026 19:42:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 07/24] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
Date: Sat, 26 Dec 2026 03:42:14 +0000
Message-ID: <20261226034232.3326424-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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
index ed5e81434bd9..b026e10c5003 100644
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

