Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796604723;
	b=fhR3J5aS47x0pja1/Kd5rV70mlGFel2sAqjj6LRb0A20F7+8VF7vW2IZqM7qnxyU7TH3
	 ub1oDOKxHolspzPKRugvjKQv64kdloM7dHliaCSsecn56Lgu3gHY1dZFcR7+XMFVRhMjS
	 CSAVzksCZuzYSyY1MMervw2U/OdE+rxqtw2BMQZObTgA/aF4d3b95taBXroL+kGZDHv6Q
	 0O8XgJlxFUeGu62BerwyQ4IZj9YJrpT801z3TYcmplZ0u8TPvUDGVeJy5l2k/s78tEpb5
	 pgepAA/QCekOju7VMn7jRSlZr4Ckby3kV4FblWVI3ScW5I0SYRMtJtPaxkhg94TmVqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796604723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
	b=wqgHUnJkgeDPN9FsiS1uSerTA5mysWfRXnm0AhDOnUmFr8yeSbmjvMDh87FRTlHGuqVS
	 5ZnpX7jqQZ+rex93XPjpyDabW5XmR1SeTK+nSO16oFBLrJR9qxR1jSvp+V6Hms6NPoARL
	 u1N/98cEFSR+NKO3q7mcj1m4xeLdr5q159nsPvqX3mgDrhQigYxKRi57yr8fCdS1u8okH
	 nRbczTHqn0fKX2wkHGrdKc9ziLkeif+jAzT9/5pBXUl8MwjKALvNCUGlcyaljBcWrlhZe
	 rzGngZNqbBbiMfND/8wwCR6oy9iAG6WQUax4Dyc8uJW/JhtBVLF1vzIh0kjKTk8rFTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DSa9/J47";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FD5606A321
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 00:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FD5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSa9/J47
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5df1f13so3339624c88.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 16:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796604722; x=1797209522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
        b=DSa9/J47JNUxwu/yphmVXAj+IX7T712BSWGhA5+rZ17+AX1vWzX57jv04af8gr2GJo
         J01cxw5X+qybEvCtlRfE8TobS1iv5p9MNnPsGCM+eDiShpx5hqA0c2IZbQt3urxT1Tuy
         aCZy0LZr2yiYS+TOhW7BNBZWVNAR2+aifsWW/th/UEEPH6po5OCARhlEoQEjPC1zNXx3
         7n5+rgwrO93zN9T5vOZ0tEiPXVB4QQAClio29f7cWPMQxxorNMTYVO1TuLGceEZAlAk0
         g2GovHJMiar9+10cw835kEFp7Pw0forknaxD/72gNjN+QOqoYRUVTdGwQOQwz1x6RBgG
         7hFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796604722; x=1797209522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TPSvnesoQMtG08L/NWYI6uoOW4kViah+3VpgHEQhq5E=;
        b=FjrYmdIl8EM202mkL6pXYCI4/exSIJRUMZiVWRYK1W5G5mqaCkjLdDS4mN7PCo2SPn
         wNjP4L8C+5F6I/hYZ3izMI78vjgFfCg58280XMFDoZwsZWur7HQFUuhhazZBXiCsmnP5
         dsXJrSdAPcqNuc4gHMGhhBVB37xnzEoW49S/cI9OgrE3SJNfumQyrBcj8CD1iQ43fere
         igeFPVJhGwyFeb/Ri5Vg3WNOq+UzSli5KL7Q2ecWlP1CuSwM6hU6lflSHl/zqUKEmXVH
         wulzQ4u2jgaKfymk5hsfl1aD6Vi8XzWsaSVtfloVUktYz2Qo4d2S0nzGWp6ezgZz+TxX
         VhLA==
X-Forwarded-Encrypted: i=1; AL+hErEZThkRytHXGYQaBUfTeKC3mhnm3MyL40MwSVAeen8lVPSBZ/VWbeV36O4B2xvoImSY0M/lPQEItw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+DIG4sITefINRb2Q4acyz/jrmRKwHvPwPyjJUjL7kzmUWsgmf+
	Q+Tvl8tyHIPOQe9t27N17j1FPZr3D7rzTs6sswccXa4U7Nq2Au0Oo8rW
X-Gm-Gg: AZFdTZe7Mj51XS5Q8VZt5ObK76Lc9hv+A1+UjIIQUMF02iveaVTq/baJSSopgJt1nBQ
	x8FOzEPeDsfFG5NMSBGtnzIm+CN5MNHe+RsGdtOVWnN7GHnZN7hsN5mLkGXd+48d9WmpNCeTNYO
	pVpcmIh6TroYSEVs4oChh61LhTi+cpHVY23ivmkNVArcVOmp4K+lBtiFkLyrEQIkYNr3Jq0kATQ
	6tzgpGHFHV64c98ul/QzYCLkwYynF4tfXpEY3+qbc1ElHL7qAG0I323GxLoXTEaX81YigwZYRvT
	S68VGFTzvPLGml3McZq0o3O8ONYUPilOFULaxJLHSxVkXpuncx72nejYQFk5L6aQKtZYc8ECtSd
	JN5xRTmUlv9P9lA0h+1FzCCFYvtRy6Yfo8SGKlsmsjyLBAyino9H4udQ5D2FSuhh7oKiJz1l1Uz
	PlkLd6wYaspdjuKyBNdDa3XjS/GQGkua+IpBdB4cItxIfBaiu3mI1aTPGJ7Rm1achqVs/QCtEDa
	VuZwzwC9qzkB+9oKcvywqe5nWbE9Q/YSJ21doYzNYCS8FjOY0ukCUlqs4bLXMRblLPtsN6HacVk
	0ODpfa5reEx3ku8zin5pSSstcv+ggK1rOw/kIrq9Ae3YMTZc8jqF/jerbjstNno0Yg==
X-Received: by 2002:a05:7022:150a:b0:1b0:430d:d81c with SMTP id a92af1059eb24-1b5d7139cc3mr11277340c88.25.1796604721961;
        Sun, 06 Dec 2026 16:52:01 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm30595600c88.4.2026.12.06.16.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 16:52:01 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring/zcrx: check the DMA address alignment of large rx buffers
Date: Mon,  7 Dec 2026 00:51:57 +0000
Message-ID: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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
---
Tested in a QEMU VM without a vIOMMU, with an emulated e1000e. The NIC
has no memory provider support, so an area that passes the area checks
fails later, with -EOPNOTSUPP, when the queue is opened. 1MB areas,
both user memory in a 2MB huge page and a udmabuf made from a hugetlb
memfd:

  area offset  rx_buf_len  before        after
  0            128K        -EOPNOTSUPP   -EOPNOTSUPP
  64K          128K        -EOPNOTSUPP   -ERANGE
  4K           128K        -EOPNOTSUPP   -ERANGE
  64K          64K         -EOPNOTSUPP   -EOPNOTSUPP

I don't have mlx5 hardware to show what the NIC does with a misaligned
page.

 io_uring/zcrx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 9ee53a458dbf..48007b88f794 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -92,7 +92,7 @@ static int io_area_max_shift(struct io_zcrx_mem *mem)
 	unsigned i;
 
 	for_each_sgtable_dma_sg(sgt, sg, i)
-		shift = min(shift, __ffs(sg_dma_len(sg)));
+		shift = min(shift, __ffs(sg_dma_len(sg) | sg_dma_address(sg)));
 	return shift;
 }
 

base-commit: fc66b07da5f49aed1740b2007bf69e8774e17a1b
-- 
2.53.0

