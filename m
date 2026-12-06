Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551499;
	b=C3PaBl+wDpoAqmrSGhLJcjooN++5AhUj793ZMzSmH+v3U/LEPM3y0PSK6c1CZgLmwfkh
	 93bT1XkyUnRWmAwW9dpv8uYZPSEvMBNPN3E/A3KYLkPGxW5Nir1wl6BEESebOabykinJb
	 MLRr31/CoaPqOy3hflf3ORdiQl1CTsXVh7nTBUaQaLe/OlPorT2JGsbL6uE8qAi+xXHQj
	 y3dL6XyUaDnMSemFEXmO7XTA5rh9aeGKTv2e9QRUi/pLJFT19RamGekVYN4a7yPbn+fIs
	 N/wyadib9BWjOh275WfgCrh/3UdkDuM1T2DXb5il/ICar44IX9slqoQgWFctzpI3zsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cgrB+hG4azoIPu0U1urETw0cS9IrEtzCSIXQqMkMskk=;
	b=NEH4iGVDbAvbkv7z9qefrwv9HoJ6zEaCE94w6Yrj9OYGxnv4qhsGFuio3NR4DgAkuDk3
	 NERad9ga1bw5c252MpzB0iTAMEeBMkAECrQFtmpo5bb883jgqB/VQTGPsJxamYl6uknXj
	 rPEM1uIqAX9Cvuf7XsHkoIdQUDEK4Qtf7Rd1+sEKy+Fe+nDjJN/0SnQXqq8Za2Rj24W7K
	 xgQdk5SQs1h2RsL45loeGRM3uH5ktt629t+0xXg7JV1NFb0DLA0vaNd9Bpcl70ThUp4xx
	 U5rAmH/34GrTWmpDfddq6Vd2BMS38+7d6RdGm1y76ZM3NfSFDS91yCAa0usW0Zesceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gz/Tmcbc";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48D8606A33E
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 10:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48D8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gz/Tmcbc
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so5475566c88.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 02:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551498; x=1797156298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cgrB+hG4azoIPu0U1urETw0cS9IrEtzCSIXQqMkMskk=;
        b=gz/Tmcbcqmlw6Dhy/zpSefM0LSuKpwQhNDeds8Mj9S3DVsHdF2hpPE50IaPLkFDUZ9
         77k3XO2utIfWP2KxUBp+PSm49Mxih/Is2emJ/sq8EpO8IvZEjHHUSeF58wHfr0yPh/k4
         Mj9pA6qYNRAWXjNhgOE8EiUJuaFduTFxoE5z7qBudzCEx/aCcHUUl0KPZ3AKh9mogCS9
         WLY7x7xjfVQqo/KSeiKTSPubFAdykMH2F76S0jHqmoYNvQTUU4D1mHRaVD3oMK4/vx0S
         YSHz/lAi1FYFg2UozwsjuIwkQC8stIyNm9B+NKvMzQlmDobgGqR4OSXlE2QcIZbdBbDC
         hJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551498; x=1797156298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cgrB+hG4azoIPu0U1urETw0cS9IrEtzCSIXQqMkMskk=;
        b=J0ri7DWSrEuh6vD27vQSKyjrmN2ZT/GoL+IpLA9TL8Vr4Sm4oM232nuBi2DMXoHnD/
         al37ZfEiAcUaMMNwpFMUNXmIlrqSgRc94/MsYjcffLkmzDJs/CvjP6G3teJR5PKGmMl6
         XK+jIDP0fKNegFsRxV52EygKV8WVFUgjaQQTPnT+zoZepLa1PCh1YA7/6zBSIsQLFJJK
         9Tg+w5endJ+kRWgDwXaLHo8He6v/Dy8Swn0VoxLtN6W7MwjsVVB3MKeRu13jB1YZU1R7
         bPtn7DhtpYk7eSnB0+UKuWqW9yEnvU71JeEpjulAu3y5A2Ho40v9Ruf5DeK4pAWd4/Ml
         CzuA==
X-Forwarded-Encrypted: i=1; AL+hErEbZpZK8lt0WKkfcrGfEHuApTvNwdBU3NdUfeUl2BZAxu5CujIhw7RiBs35yeU2NkN+3uzAG/3h3g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KD4pfbXvULsvZw2U4+HEKQ4svqDdVHr7jQql/6ebz6GniVFQW
	y7iQwhjN26S0JTe8o5VaaBJ+Wu1m08dS7+YMK3k2713HqvXjel0a1hO8OiO5srEhrrMrLg==
X-Gm-Gg: AZFdTZf7bTiyLmpOM0BZcQiy5t3GjBdTUvff4gwBPPK2r/K+2WnceQOWQ6Uc9joPEq6
	c/nmc4wzM+on35gscMA3oZCSdKTe57ZRTJmLTXXu/zskLI9zKcYm24j5L48lGhJixpem5Oikic3
	tMijBdpjoTAUStchKBCYbij6UnSQFop2LPXyETn+nI5gNxjvMORVZnntCRXIpQw2hT1MtrJ9KLg
	MBqAiYZNk5NXkXkNiNZgXoMarCDg6Mn4kwLESGOmtu+HRTsnu4tcMF450JQTRXP7+aHkkw8HBlw
	uxoJ9pVSpRmb7eLa1tEBCcmHVs0t3z+HPfeaMvALco58wAzVmFBSdJx/LWiH+gr3ipYCaLQhQ3m
	RyqLmf2u4kW52axVwR4WCUWbaGIBmc2AK/IuB33446NoungcadwWPlwp0i4QYEU9Do251r2iGjb
	+ZnsS2ZMNyRxKyc8TWF5rl4kFkdY6hQT98ioeMfK4ngyTdAdnIpbSv1zsEL/Jybr0NoK3YPLQKX
	dB8tdpFCv/IF5HjN0erD0NYmSEawR+9zRFdtOV5V2q1OUU7e9Db0rY5XUVkGtKM3XGolUzPyWMd
	pKtI61ZhJ+cPbdY2vZeFOC0BPbHKCsxeqSVAQAGOqT57+XoYlaWf2b8uYty3ikHM8A==
X-Received: by 2002:a05:7022:b1d1:20b0:1b5:8a69:cc65 with SMTP id a92af1059eb24-1b5d705c400mr6961621c88.4.1796551497690;
        Sun, 06 Dec 2026 02:04:57 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm24295789c88.13.2026.12.06.02.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:04:57 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Tao Cui <cui.tao@linux.dev>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] io_uring: charge imported iovec arrays to memcg
Date: Sun,  6 Dec 2026 10:04:49 +0000
Message-ID: <20261206100449.2060856-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
References: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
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

Vectored reads and writes, sendmsg, recvmsg and sends with
IORING_SEND_VECTORIZED import their iovecs with __import_iovec(). If the
array in the async data is too small, it allocates a new one with plain
GFP_KERNEL, and the request keeps it in the async data while it waits.
Without this series, 40000 readv requests of 1024 iovecs each, waiting
on an empty pipe, took 648MiB of unreclaimable slab with about 10MiB
charged, in a cgroup with memory.max at 64MiB.

Before the import, grow the array in the async data with
io_vec_realloc(), which charges it, so that __import_iovec() uses it
instead of allocating one. io_prep_reg_iovec() already does this for
registered buffers.

Found, fixed and tested by Claude Code, I handled the review process.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 io_uring/net.c  |  4 ++++
 io_uring/rsrc.h | 12 ++++++++++++
 io_uring/rw.c   |  4 ++++
 3 files changed, 20 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 994f6aadbda1..3dcc1de0539f 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -217,7 +217,11 @@ static int io_net_import_vec(struct io_kiocb *req, struct io_async_msghdr *iomsg
 	struct iovec *iov;
 	int ret, nr_segs;
 
+	ret = io_vec_reserve(&iomsg->vec, uvec_seg);
+	if (unlikely(ret))
+		return ret;
 	if (iomsg->vec.iovec) {
+		io_req_set_flags(req, REQ_F_NEED_CLEANUP);
 		nr_segs = iomsg->vec.nr;
 		iov = iomsg->vec.iovec;
 	} else {
diff --git a/io_uring/rsrc.h b/io_uring/rsrc.h
index edbfe8174f6c..67d1acc8a6fc 100644
--- a/io_uring/rsrc.h
+++ b/io_uring/rsrc.h
@@ -169,6 +169,18 @@ static inline void io_vec_reset_iovec(struct iou_vec *iv,
 	iv->nr = nr;
 }
 
+/*
+ * Make room for @nr_segs iovecs in @iv, so that __import_iovec() uses it
+ * instead of allocating an array that isn't charged to memcg and that we
+ * would then keep cached.
+ */
+static inline int io_vec_reserve(struct iou_vec *iv, unsigned int nr_segs)
+{
+	if (nr_segs <= 1 || nr_segs <= iv->nr || nr_segs > UIO_MAXIOV)
+		return 0;
+	return io_vec_realloc(iv, nr_segs);
+}
+
 static inline void io_alloc_cache_vec_kasan(struct iou_vec *iv)
 {
 	if (IS_ENABLED(CONFIG_KASAN))
diff --git a/io_uring/rw.c b/io_uring/rw.c
index 3ecb842147a4..df30bcb2cac8 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -76,7 +76,11 @@ static int io_import_vec(int ddir, struct io_kiocb *req,
 	int ret, nr_segs;
 	struct iovec *iov;
 
+	ret = io_vec_reserve(&io->vec, uvec_segs);
+	if (unlikely(ret))
+		return ret;
 	if (io->vec.iovec) {
+		io_req_set_flags(req, REQ_F_NEED_CLEANUP);
 		nr_segs = io->vec.nr;
 		iov = io->vec.iovec;
 	} else {
-- 
2.53.0

