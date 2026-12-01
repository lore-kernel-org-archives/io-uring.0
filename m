Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107167;
	b=IV7XJFHiaIy3e2qp8r7AtPRg8XZoY8An7IWHAKs9O1NrsZhmJdRDC1KHFsGXhpE5Sx2P
	 +EfZYuV1oVCGRZEvGzzvdhigaNupU/ar00UMoRIaxKayKEGQJgTDjvQ8fway4Rga1qZcq
	 rgxhfvGthgbGCaqnPBP3OkXXWFkDVxtGb45U4/sEReyfrXIKNHcg/4q4I3YGYsUMuCA7B
	 XUVK6X1oHhV1TQG2COqVcLKPw5vP4dCaiGjKTJEeWWHoFMeYLgoosHbb019NO9hnNbzzQ
	 p9WZZiuc5AS8/czlDERRMQKW5UWyb9b9vDpRUe2AcmE8pF4U5FEC278Gw0sn/nlD9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107167;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=0BBGF/AYZuvMdFTePKnVMdv6OrI5eW2I5Lkig/MIi28=;
	b=ZxfC3CNhkJ/N8lPdj3WDjx3fycB5y3KELMKhxaFjlUFpXTYwzN8fL5WFo3qrW25yw8Jo
	 KKyltyJnAwwYCdkmAtgdZI5wg50Dl+JI2k6ADkUeDZpbdKzY+k7e22icfXpksJQe/Uz4Z
	 MaHLKmizX8JRuySS/FBKhfJQTz4uEWqz1ZKvqhPoCp9FpaysjCkxoRGnWnImo+kutv1UK
	 LwuvE1B/eSgR+nxM65TEMswKj0TjIY35plDOp5pkc1ppJ6067j1adUm0KrIQVXNeOimP7
	 /1SmqpwA5gs4fxUC7kej5q8T0OD2le13gYXJxu//yyURQC753bTVUVBnC2OaCkLlE4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=KRGb+4+w;
	arc=none smtp.remote-ip=117.135.210.7
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC606606A31A;
	Tue,  1 Dec 2026 06:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC606606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=KRGb+4+w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=0BBGF/AYZuvMdFTePKnVMdv6OrI5eW2I5Lkig/MIi28=;
	b=KRGb+4+wwNffs30AIe76JLhOCWHrsk9caTmtVFt6SVb2PF7/0GLiCndxSIm8xQ
	U/Yrn1ZadLmmlx9E7/5HEn9uDjy/pU5V8hVWxUhEF1k+lCOgwbpr5RMlSSqEreGF
	A/alTX6N7sre0etZfhMmgrsOmANSMqSc9zuIN44jgUPNU=
From: Bilal Hashim <AeeSec@126.com>
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring/dma-buf: reject dma-bufs larger than UINT_MAX
Date: Tue, 01 Dec 2026 14:39:09 +0800
Message-ID: <179610714926.42980.6300011710027404841@126.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnxwSMaw5r4ER3EQ--.25738S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Cr1DGr45ur1DWry8KryUJrb_yoW8Xr4xpr
	98Gw13KFyFgr15Ca1kAFs7Ga4YkrWfArW8WrZ8CrZxJrW5KF18XayDKryjkw1DGr1kCFyS
	qFWvyw4Du34UXaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UUWrZUUUUU=
X-CM-SenderInfo: 5dhh2vbf6rjloofrz/xtbBnw1c9msOa40oswAA3g

__io_register_dmabuf() currently validates dmabuf->size using
io_validate_user_buf_range(0, dmabuf->size), which permits buffers up to
SZ_1T (1 TiB) on 64-bit systems.

However, when dma-buf I/O is submitted to the block layer,
bio_iov_iter_set() assigns the 64-bit iter->iov_offset directly into
bio->bi_iter.bi_offset, which is a 32-bit unsigned int in struct
bvec_iter. Similarly, nvme_rq_setup_dmabuf_map() computes the DMA page
index from the 32-bit bi_offset, and bio splitting/advancement performs
32-bit arithmetic on bi_offset.

If userspace registers a dma-buf larger than 4 GiB and submits fixed
read/write requests at an offset >= 4 GiB (or crossing the 4 GiB
boundary), bi_offset silently truncates modulo 4 GiB, causing NVMe DMA
to access the wrong region of the dma-buf and corrupt data.

Reject dma-bufs whose size exceeds UINT_MAX during registration in
__io_register_dmabuf().

Found by manual code inspection.

Signed-off-by: Bilal Hashim <AeeSec@126.com>
---
 io_uring/dma-buf.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
index 61825d5..06c223f 100644
--- a/io_uring/dma-buf.c
+++ b/io_uring/dma-buf.c
@@ -43,6 +43,10 @@ int __io_register_dmabuf(struct io_ring_ctx *ctx,
 		dmabuf = NULL;
 		goto err;
 	}
+	if (dmabuf->size > UINT_MAX) {
+		ret = -EOVERFLOW;
+		goto err;
+	}
 	ret = io_validate_user_buf_range(0, dmabuf->size);
 	if (ret)
 		goto err;

