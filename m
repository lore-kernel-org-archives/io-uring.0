Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254893;
	b=HOgX6837uMd2ldnlLbKHEtLOA9WKazkjyaIxxJwawYbk/Y9wSWVUHEgizOyWKO2izaV0
	 AihDhxhyVutS/L5H7PPBvFVkCDRzRfpM/BkSVf8BUovIUD+mBCrVBwwJXZBrC9XfugP8v
	 RQLC/OWX5dNvbwvlnd+8IQCieH/U0eWBvKV9QFkGpNdTxbZPXxESDtEl3n502XNkj65d0
	 lsXKzQoWJVch/Zaof53JD+Mbylpexi1qyZkKA2EjzNa1T1uKQWCR3PjnBALp9JzH6Oyit
	 1Om69P75hgzZyWw3tKhR9VmDQB2knieC/oaYxUXiZz4zTlqGulcaoKttWDu2Z0Cb0lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g59JiV0a9uLDK7Ao3O9YHP0Ba3TiSYeN7i65Lz+RpsA=;
	b=AEHrJD5EqRgik4XMcjldU8DplLdf9eMVpWTJvPofCQqdGbnB5iI+PP0mSjgKY+ZmdUBo
	 VvG6VDUxNy6HaF0MsEoqZPp4uwql4uHdWmEOcrLB2zkgEq291pr57AlJQS1SRUOHp2nqK
	 jgR3iQNQp9V+Q4wkY4sp4f7c+p4JtJNyq3PWboFqVDTpwCXtQ2MR1WOIqQLrlJUezlCPN
	 0qFI0jgDJzs5+Q1tyyqX1gLTbysdt3CKaLcyqAJkyo+OxYcTfDA71AavFV9s6VC+G+YGP
	 q+u9s4YgsnlTGz8Q1d7gxwtJEqdyqWVgQd4SRl8nVxe9IAEZ5uukWS5HibfAHpi45Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XEc5UUi7;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A730606A32E
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A730606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XEc5UUi7
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7255d0d41ccso2008327eaf.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254892; x=1798859692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g59JiV0a9uLDK7Ao3O9YHP0Ba3TiSYeN7i65Lz+RpsA=;
        b=XEc5UUi798Q3iem28rdVb1++thko/mo0pB/MRtYD+6aYy2om3gYrMx5sqaqOo1PiJn
         rQRsePFAoRxgYx1JYo5Li+0QerhTjir9niJttsVnfctAjxj9qGf5l2s8vWVYrw38I3Dk
         mApcO40T7K2/k2+1L1/Lwq+WCIt7wfh95DaZ0YyjX4z8N7QJkCfxe3MitQo+rBpK3lJ8
         y19uXn+/1GgMBIGaqtFYurGbQjkNpiWiMbWDMAM09mFTqjB4o4imLFX2AN74iPNOaf4V
         SWM2eFm1NGKoZQeqkBwgFQ108JGH+g4R4MR9JU0QW42h5baUevTfMrPh5SLOt5XFkaKR
         LSig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254892; x=1798859692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g59JiV0a9uLDK7Ao3O9YHP0Ba3TiSYeN7i65Lz+RpsA=;
        b=1UxaiMLS0h9z0l1h0bqrZYMbD5YCChGOF4UYBFxAaFE9eFJQVpAeBxkgIJ/DoY4Qy6
         YiVBOQlI7RNfua0wRhqeOvbINEStDJdlI+QeIBzizvtFULAJ2yiQtSHN9T7BHEE/3//O
         mcrjfz68Q5IRQps/uCWxysFmemsMUC5WrdNpvyxrHLK1CofCw2yzkWTuF5UrFhfgMnTz
         NXgq9j/L66owmxxQSMO6EUFFOZqeKzsxPvL0bkTsN1a9yi/Id7hyAj5Hb/F306tlkpxb
         3Qtxhj/nSrK9QF4a+giYPAggu8crgPSEOl5aTU4qtHQnlXNUcW1sAW2RiwH6dGzpZr2m
         QVfw==
X-Gm-Message-State: AB4q+uEiC9auZKbzOIqTE6T4H6/etHyrPjJP6+AAjnATJ+VvwzadWjak
	GK88NyPx2laAr3w49RKeBSYT5aTfB4rs8JoBHJ3cAkv54ZA2j4YwuFaNKuQ4nI9aZSw=
X-Gm-Gg: AZFdTZcnrXI4CVQIXIr36Sc5i0G4Rncsfz8iRc6svLZZO00P/zU0wFb+QRoyw1eDmgs
	Kddw68UbrJjyX8k0orI3gmjBN/n6/MKd/BPQRL2UH9WgIg/fXG21sBgeoKvvNNT/NRtGEaLfXj7
	h1enPzQ94lo9Y7uV1Zujyp3CvL0IxeEeaEhTSgPooVb/l8s2ChqvaPUywuXrTgs12bK65yxAbrF
	zaYn7AVQt1R4Za67HEl2ObidE7+pflGctHCDCbsvDHao3BBqr9fWT+ObwpXCzS4pA1gzlrpIXf4
	6TXAOIlLzqNWqiK++vP+qyMKdnDbgLfPn3XOU2jxG+WWT8hfo+01Gjrs7ZuFWtbnz335VtHPG3j
	Va81hzZ3lMlf+MpHi5UWdCjP9l1tNAE1TUUucitxTIxM+DClPukyL8ObtXonwT/eOxHqJ7yX8TD
	I9UHcgSCw8yTN2O28J4HrlPWFV7hJEGFGaZk3bp+AimE6HN2hV4fhEeuGQitY6+n+y9/F7bqtJu
	Nfm0zPVqfJ0RFuG+1yqwDQwdkl1l/AQjBeSdjei5ilz5Wk+LItD6KlUDsJSsrhLByQeO4XNQvp+
	FuKIUk3cHg25Q/Bpo3mpFUSfc0S0bWNQVCBA5H2mJrArNBSEl06678pMgkc1wbeJ94HLkUtsflX
	H0QbLtKOCuqatXnZ1cLJVWnxC6mLyZAMV6p12/bmc6AC130pPV3raN+XXGw==
X-Received: by 2002:a05:6820:160b:b0:71c:86cd:d830 with SMTP id 006d021491bc7-73ac3c21a16mr9970437eaf.27.1798254892509;
        Fri, 25 Dec 2026 19:14:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 08/21] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Sat, 26 Dec 2026 03:14:20 +0000
Message-ID: <20261226031434.3144574-9-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 84f45d800ab21560491377806de81f9b3a0abcdb upstream.

With rx_buf_len set, io_area_max_shift() checks that every DMA segment
of the area is a multiple of the buffer size, but not that it starts
aligned to it. io_populate_area_dma() cuts niovs from the segment
start, so they all inherit the misalignment. For example, without an
IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
segment. It is accepted with an rx_buf_len of 128K, and its niovs are
only 64K aligned. A dma-buf can have the same layout.

Page pool pages of the rx page order are always aligned to their size.
mlx5 relies on that: it maps rx pages with MTT entries of the rx page
size, a mode it uses only for naturally aligned mappings. devmem
rejects such sg entries when binding a dma-buf with a large rx page
size.

Check the segment address too, so a misaligned area fails registration
with -ERANGE, as a misaligned segment length does.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 795663b4d160 ("io_uring/zcrx: implement large rx buffer support")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261207005157.2228682-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index a15d13d2a326..907494c8e02a 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 
-- 
2.55.0

