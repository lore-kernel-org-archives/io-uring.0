Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512337;
	b=rUibIFNlTemwjGbFuNrL54tJvj3ZK5HcL/7pv8Yjsbv1V9EcK70j5Vt6QzONBn7owerg
	 h8uWdUhS145ktOvx1AqH1JjomnXN2SXciqto0CE1U1HD92/FRs7eTRiAt8GC8iVVYF7Nn
	 GNINyCH/ea8B0rhT5DX/Ys+NzywsEBXq3eujInjxChHCC2Sf5hH6m5/94O80u6AKiOXRi
	 B4zSvRjMbDK7SLXTrIf3n9U9S5meqYnITQCefS9QQVg3DMTjZhv6H0UbvtOmzjtwWErul
	 4Wus9ycERIyHEMNpv3NlP4joKvkVmCHuS6FKc6wI512Yn6IYmcLLU3IEMrWnoXCh/+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4WzaiHSOsry5f+hBkqU4cUIIqj5ZbE3GidDXeOaEaY0=;
	b=uVzj5O/8I6MjXTR3ce4058uOcjS5cM+lzfPY44bDePldeDAaWp3dY6rm0aXEd+kKdrHI
	 RhbORS94uvTwGGDif/rAn56dwXap1AXfQg42/twYjc7NkU3pSwX2bkyU8PNss3g77mxQk
	 s8H0qtl2KtoUpfr/BVPG/HkipXaBzxNBx4lx6icx4h9MWUvQSgTWlJNKKyopq5xnw70LJ
	 Uk2OPDDRwsHAS+xCBygNBsDKr4agAJLPsCRIjKd4nzQsqTUERIXwKuBXT5lHFWfq+aiTX
	 n7n6kjsOCVOi6fVu+wYmH3a9mn0XXQLdSWyIZsJNeGsEDRm94K+euFMOxnXJF+2deCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=avSqvGUn;
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBEA0606A333
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBEA0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=avSqvGUn
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4b28d7c729fso1719872b6e.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512336; x=1797117136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4WzaiHSOsry5f+hBkqU4cUIIqj5ZbE3GidDXeOaEaY0=;
        b=avSqvGUnDHyggmLVoyU5Al6W5EBisgXKhaGoeqYlQtaGbR7/Dc6x1HGt5QBCSCL6iT
         DBu6wjnQ7PDgkTCv4w182795arvNCO1X5zWQ+oES6CoelF23Yms23jLX+IWNYZg7LGpr
         Bk4ddfA4r/+i+V4nCOfsM3q2luEkv3vUpNPkX2ifSCI+MjEL8xRPiSUUdLwMOF8oH9LY
         fu07L4Lfob0XYaeSWtMDvlKHi+2dyiNbjkjBZ80Zjgp1t8UOdmxcrsEw020Afk8r2Zcc
         Cm4comJF9AoLr4wWlljsM26Kct/AuE1+K7UNh1V0Dr2LtBRrbSPcp+caI4xgk97VbENu
         BxDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512336; x=1797117136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4WzaiHSOsry5f+hBkqU4cUIIqj5ZbE3GidDXeOaEaY0=;
        b=JjmzyTh9QRjcsiGKe6VKc+ABkD5/Tfc+5t6TGAVrTfHLzLxDBtKLgCb8ggDZMuQLKn
         RTU3oBmEMizs4utxpcbqksvj9HY0fUHPFQU/GpQiwzK54LfPQSQlUHcLlpBzapCS6g2H
         Yqnchyht/+a+hDj9hr3Xy19CztcTrCdT88BKkRe/Mmo5/yGK2mN754OYNp0L5YJ/0zAE
         ueI6AyOCo+X0XLU7NS/WyhYWtmricKqXg+KMuTvVq8lw5Gyc84uaml9yfmz+qfzNppP8
         uXILnIUziggYcHqutIm0QTJ3jTnUAAf0zHwLG1Ziy1TdgPoI5kGizbYsACVKQJwbewgm
         kO5w==
X-Gm-Message-State: APuU4Z9rODMwvWq+cGBNfuR3QMHPpJRs7+A5z1cbQ4lzR0AKhmQ4yYEh
	EWcHph0f9iyni/JG2VvirB4YJKjJqGAG0xfxJ9tnyaZStnQ9bdMGt1ebJeDaiOiGiME=
X-Gm-Gg: AZFdTZeue4vlT4I6ImME/LJncZ6Cl0M3wbDDVPd+FexsQfjgFXq26AiJR3bzKyWwWFj
	PG4B9FkydNJV4PWoCyMOU9/QqjgJcPb4NU3a4rh50YurisHufs/WTb5u7LGo4qoLgLfteidj83u
	vW+ITw2Li/WTy1AMsGOFekVC5uiuOMBri588AyqesK3zYF8VUQDoTs1zbmtoFjBAdaQ4fonjHjk
	0uTa3Vuc3jRWpPcA02Fs61CVXfzNdVpIE/hddnZbDtLijjCGb9gkM/AZ3ywKKXpdPVNeNR0Ons+
	8QbxkeX7fXu97+YKI3BIE4dY3VpI/PJula5Mtm3KOfHyU/Wzu/QLQ1KZ6fgjPa3gmwqT7Qpbocx
	FDrOMutHh8DqXczZbaerh4cOb232FsgkP29ssbsSz0cWGIH4bAeAOpDXnyDKMwAI92LwiFgCT/g
	gN4Oar5bR+Esw8cw3ktEEx2FrvEWXdnRGWtawckcYUEtLIOD5CD4lvT/A2v+2uzlnMIztAnhdmZ
	rUmudWKanBxGIwKbfXXM4RLYwFlr7V9ARctUmCx6nJGNeHbyhYyvItALdhnfF0FP4++Pn45ovpd
	MWQEryDGa7IuwTigkDNje7zp8StIilk3/cH0lhjR/XgcDV1qhxk2qEWPEEFGz7/5gETOd2OfQmm
	RQMW8pU0+uZ90JFy7r7lHpWkhZpuVtMRoTBcT
X-Received: by 2002:a05:6808:4f67:b0:525:184c:7952 with SMTP id 5614622812f47-57f20791140mr5926560b6e.16.1796512335762;
        Sat, 05 Dec 2026 15:12:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 13/14] io_uring/zcrx: cache fallback availability in zcrx ctx
Date: Sat,  5 Dec 2026 23:11:46 +0000
Message-ID: <20261205231147.4095031-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 5c727ce042988df45232cfdb6599bb46116fd69c upstream.

Store a flag in struct io_zcrx_ifq telling if the backing memory is
normal page or dmabuf based. It was looking it up from the area, however
it logically allocates from the zcrx ctx and not a particular area, and
once we add more than one area it'll become a mess.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/65e75408a7758fe7e60fae89b7a8d5ae4857f515.1774261953.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has no ZCRX_REG_NODEV or zcrx_register_netdev(), set
kern_readable before the netdev lookup in io_register_zcrx_ifq(), and
its io_zcrx_append_area() has no WARN_ON_ONCE() on ifq->area]
---
 io_uring/zcrx.c | 9 ++++++++-
 io_uring/zcrx.h | 1 +
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index b725dab91732..385e6d793d17 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -409,8 +409,13 @@ static void io_zcrx_free_area(struct io_zcrx_area *area)
 static int io_zcrx_append_area(struct io_zcrx_ifq *ifq,
 				struct io_zcrx_area *area)
 {
+	bool kern_readable = !area->mem.is_dmabuf;
+
 	if (ifq->area)
 		return -EINVAL;
+	if (WARN_ON_ONCE(ifq->kern_readable != kern_readable))
+		return -EINVAL;
+
 	ifq->area = area;
 	return 0;
 }
@@ -608,6 +613,8 @@ int io_register_zcrx_ifq(struct io_ring_ctx *ctx,
 	if (ret)
 		goto err;
 
+	ifq->kern_readable = !(area.flags & IORING_ZCRX_AREA_DMABUF);
+
 	ifq->netdev = netdev_get_by_index_lock(current->nsproxy->net_ns, reg.if_idx);
 	if (!ifq->netdev) {
 		ret = -ENODEV;
@@ -974,7 +981,7 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
 	struct io_zcrx_area *area = ifq->area;
 	struct net_iov *niov = NULL;
 
-	if (area->mem.is_dmabuf)
+	if (!ifq->kern_readable)
 		return NULL;
 
 	scoped_guard(spinlock_bh, &area->freelist_lock) {
diff --git a/io_uring/zcrx.h b/io_uring/zcrx.h
index a48871b5adad..e1174fa957a2 100644
--- a/io_uring/zcrx.h
+++ b/io_uring/zcrx.h
@@ -42,6 +42,7 @@ struct io_zcrx_ifq {
 	struct io_ring_ctx		*ctx;
 	struct io_zcrx_area		*area;
 	unsigned			niov_shift;
+	bool				kern_readable;
 
 	spinlock_t			rq_lock ____cacheline_aligned_in_smp;
 	struct io_uring			*rq_ring;
-- 
2.55.0

