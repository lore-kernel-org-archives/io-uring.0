Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124123;
	b=GVaDCV7PR056SUmKgUm5MBnDXiDvX975vdpeWnuekK44pBi8eH/H+bx6CXaJlMnzyXOy
	 jTJpsjhj6hXygBuzhHTQ0gG37K5Zl3AQAnhuFpchiTWc/TLtU28bHrEwGDe1n0kw4FNsv
	 FUQuFIWgutGLBcQdg4/kK2i1WBTFKbOpyTDN5s7BCzBmse/sxGVmC2U5E+dkd2+Q3u17z
	 591Z9koi4Uj79lU1a1qRIzWB+J7O6SbKf+TeAA/2TEJQjPbD5DyQyVNuJ7qfe/A9l7FLm
	 gJpSSAw7MoVGcl+Gpf1OYgaBqwW5R82ebWWDNPDEo0gg9je/wDLzd8spuXlv0eOFTrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
	b=WtXrhIgzoQ9wZ1PjoSQem6RiVOxXjN8lAtMKZl1B4qo140cDfDHRCn24ONCSdpb/bPea
	 bxlhtoBjMXNH4p4J1/vewtwQqq0rUL2DtvuHzpM1/VkqKKpdaepbSyq7IKpWfpXxeW/Uf
	 u5qebk3LDsTIgDK1PNZxocnUAFAUu6BOxBzvTuSVgpI5oSWYybmlcmBKzcvEQpcpY44Fw
	 NPP9v1EwHCgfoGCOrCqQ9Y0Bd1tqAv+xPWQxNuAymD3W7sZeZKzRqvn62q4q2VwG8Uica
	 kdjFXKtdCrzEONaE9gL1KwhaAYz9bzPqNaC03eBPG2am37Dc/iCd61db0LSFcwuvIyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EPzjgMy3;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FAB606A33A
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 11:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13FAB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EPzjgMy3
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5163896f8f.2
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 03:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124121; x=1796728921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=EPzjgMy3RiPShdHjE1wdb3+6LFNtiid9AElNGd/KWwReyouG7moP9/fBQiaURxRo/O
         Pi0CX5FaP4Cow5yxpS8p6OkPkU40Oa29t6WKwFKa/KXi30l3rD4Udzgte7fSWd2isAFY
         zrqaxbcMP+7D2QT03upk6bRH2Wip7cLkIno6GezwWEBSiDz+MVCCJ3wI2vxsntQEMCZc
         jVLCzkEOY9MiY0wjkIMqiT6n8bmfO8xXh1KxFvMB7JcnUcoWSWIAhVaD7FLG6U9GufTX
         Q8zTzX1TcSJUOEH6HpLIRtCmhPF3OtraAz7ZyipLMPw1PvUtDnV5cOKhqftjy62sLgV1
         a45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124121; x=1796728921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HL4ginYW9KFpoW5NY2ItieHgBAbV0ZcTjCNvbtXq5UY=;
        b=RggbbOBWBBuxf2lCqTEBoOb2XYOOzB5VvMibLt0xyFSL7O6YlHpJ/e1z6BPQcx7o33
         TKR85HvvZXzRWbJV5NDfAYZsJbqoIcaMTsY01u8xgLiPUAxD9mU4ohPeVZ0wyNdFOxNj
         mv6yGf3Pe0P7JC79bAgAHltmSLRJr7BU4VHDseOnYlSjJTvru9N6gDhTDOQJlRiAw/8w
         dUtBzukz5mASrmNOGcvRGJtA5MjIumAYeVlnwdQsvF8Xn7fBbvbgoeV4W6DxHdEelid0
         g42TEW/rIAvrCqmnWM1+j7ClwtqeMDwwFCCAGsOFA3K5zIrTMoqnyYyLZSPFmTRkdbna
         J1Rw==
X-Forwarded-Encrypted: i=1; AL+hErG+cGDf3GRq9kSiLKryZ0Jd/6jRE7tKtVTS0eHtoGFuKWEQq3/wg1ZGy7o+nJqC3Bq7+5wsc2tRjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/df0B6bgS1wXjGRJlwTl/dTtAO1Jv8i9KiAMNOKPP8sShxNk3s
	ok06wOZAHUd5mR2q+7DXKCTokV+meVhjMRuxttqhe3j9MLl1CfzlHZlYUpYBGYMp3Sc=
X-Gm-Gg: AZFdTZf8dcQG4V4HT5BGK/29Fy/noxHjvcIyr60qg067xEV8UvgGOBwCVmj8AxgxHU6
	himDzlWCB8mqlaxSNSOZUF4QrFLXyhBBGRFkgjzq4s60tZkrp/H/bc5U+ZJSFJfD5yvbrff98sP
	hY2kaPMiRuQuADGG3FLVm+R7NZLPQXCRMhxwmZp/kboJl5Twg8AWPCMCrAR7ZIYyYCye6sebsng
	r+p78Dk/Ujk2qqxFfcg6D1u8MTm1RH83H7yjm3+KbtvBMxm7b8ZqDsRDvybLr1sDparVQxQGX5Z
	Dk6FYYqgzEApQII4BwKppdJ8kh2VQFL5PDM0vRgfKnENl4rv7qXAQEK4X8I+hnffxRtVz3FlF9b
	su9F7xh/GWkAnnIZjJt31lNjAxhxJmGkxC9LmtFHKOYnpHH5YCHcZFKZx15cveI4LcK2jRBQJS7
	37SDyLG6bh0nIPJc8PLCE9hLhscH9lVgZ/+jFb0SFCm45ASpopfTTOMksNJaHhvX/ymsy7oP79I
	cEnWEFK2XU/K4TQ59m+V6mj9SDm+8c9ymaWcOGSr6quMfMZxqiV02Flfj0kWHR7EIy4qh+f+Qg2
	OD9040jApKtszbusnEXv6QwO3Y/TPjrxE0VDdpQaAaXv+GHdVNJYFP0kaA==
X-Received: by 2002:a05:6000:26c9:b0:4bf:2f73:2b55 with SMTP id ffacd0b85a97d-4bf2f732cebmr27710599f8f.48.1796124121460;
        Tue, 01 Dec 2026 03:22:01 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:22:01 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v2 4/6] nfs: honour IOCB_NOWAIT in nfs_file_direct_write()
Date: Tue,  1 Dec 2026 12:37:17 +0200
Message-ID: <20261201103843.2855815-5-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

nfs_file_direct_write() ignored IOCB_NOWAIT and blocked unconditionally
in nfs_start_io_direct(), so it could not be advertised as a non-blocking
write path.  Use nfs_start_io_direct_nowait() instead, mirroring what the
read side already does.

If the mapping still holds pages, refuse with -EAGAIN: the invalidation
that follows the write cannot be done without blocking, and skipping it
would leave a stale page cache behind for buffered readers.

A synchronous kiocb with RWF_NOWAIT gets -EAGAIN as well, since there is
no way to report the result later.  This matches nfs_file_direct_read().

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 736af5cf2f6eb..e265faee5f824 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -1111,18 +1111,36 @@ ssize_t nfs_file_direct_write(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	dreq->l_ctx = l_ctx;
 	if (!is_sync_kiocb(iocb)) {
 		dreq->iocb = iocb;
 		nfs_direct_req_set_task(dreq, iocb);
+	} else if (iocb->ki_flags & IOCB_NOWAIT) {
+		/* A synchronous kiocb has no way to report completion later */
+		result = -EAGAIN;
+		nfs_direct_req_release(dreq);
+		goto out_release;
 	}
 	pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
 
 	if (swap) {
 		requested = nfs_direct_write_schedule_iovec(dreq, iter, pos,
 							    FLUSH_STABLE);
 	} else {
-		result = nfs_start_io_direct(inode);
+		if (iocb->ki_flags & IOCB_NOWAIT) {
+			result = nfs_start_io_direct_nowait(inode);
+			/*
+			 * The post-write invalidation below cannot be done
+			 * without blocking, so refuse the request rather than
+			 * skip it and leave a stale page cache behind.
+			 */
+			if (!result && mapping->nrpages) {
+				nfs_end_io_direct(inode);
+				result = -EAGAIN;
+			}
+		} else {
+			result = nfs_start_io_direct(inode);
+		}
 		if (result) {
 			/* release the reference that would usually be
 			 * consumed by nfs_direct_write_schedule_iovec()
 			 */
 			nfs_direct_req_release(dreq);
-- 
2.56.1

