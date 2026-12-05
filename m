Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512338;
	b=4e1JKIWVWkZZh9KLXfhA6KE506ZkO2RbfSeEUrVF9ex6xwdT/NZ9UC/y0cHonF78/GpG
	 2ZMCkQ7nGhgq8/O6Ogq3AHvykH4LNZSqXIEVDstZjYEDd+36O55gkp0RmN/XrzkFAdkx7
	 jplaJyDuDYudRLgRrMc5vgod4WSiuSIVC0S+DkBA2ou6ZC76xm7icGmuyUoMVyp6IdnVG
	 e8G78b7rUG6YLnIFgIMoFioz1Hb6gy0ZyAp87oyJUj1EhIrhheMpG6n+W3+u1T9Fu+waf
	 Fui47V2HBAjU3iRlvoW0WClItn2zrF1ic3+EoKB8CkiwQNCJnwDNg7SgPTUnekvaumA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YiKLP89FdWc64KV6n3MCUmlkDquPAVFDpYcoCZ7dMyk=;
	b=v3v4j5rtS7mZmnGPDAOFJVKsRmNpcYv15hszKPpx03VdAx5ZA9j3QOZzXs1SJ8RF/bsq
	 iYo0lpugfsYDVVBTvtdbcXvxysIdAUi1B3q9LkW1umnNDyEopuvgP1Mq94FfxV7b98HXl
	 GQkREQ+K4WjJhMRQk6V2kK5Txi3gj8ZlpakYp32zBhHu7A2QApTKsLxMV0/bTWG0VQWf1
	 OMFDEpKNkEFWEQ6aYCgTTAlEpKKGwBsTWmo7gfLuYLGiTVNt6D07mcPKodZ4gFrm8I5rA
	 JrqxOEliJlxlUVBPdoYPye2kat8ZObPnGhaBA+DQw7DnR0L3KfkUmfp+XVJx/HnVxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drWZuXWj;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664B7606A335
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664B7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=drWZuXWj
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-55650fe1f0dso1237422b6e.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512337; x=1797117137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YiKLP89FdWc64KV6n3MCUmlkDquPAVFDpYcoCZ7dMyk=;
        b=drWZuXWjtE95fKkJ9hW8IL385G1kYAKam8qtvmN5RCkJ113GQUrUPh64W7J34KnGKY
         SNlNkQjLGFgeWuFTKVDt+91bmPk8e0qtTLdEDJybX4JlCI7mEKbrAlA0knjTxWXSzrYN
         3egC5vOx6UxC6XM9chgeudxA4vq9Mdz04t0p9TAgcBFHJD5i1GHBYuf2M9wzIUdzYcaP
         c6bklR7j/wy99KnaA0hSFnSCv/2/T8TiRJfobCkCq6RPRu/jjbI4caD+cjRMLGydjdui
         diz9mYGhbrMnbEWeBRtwomixdRgwSCvEilbtgJvueG8WyAkQBgYfmFdBjgEy+SEQlFeb
         Ba5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512337; x=1797117137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YiKLP89FdWc64KV6n3MCUmlkDquPAVFDpYcoCZ7dMyk=;
        b=egLW55+n7/d8WE/mcRO9fbbeCOJIXMoXdKNMc1MM7beWsxJLxCBmtd3jfSCWzXfqYX
         vigCMgc49OmfDBsChZ0yQgpWGiwLqEP1T3AnmKqPVvhJohaqM3Llxc+JD8p/Dzws3Mch
         0FEWvV+J7Xls+omHkpWU/73sxmra8YaGPcgFb/vWtZLL+xxbquJ8d09DLfs4lGfWSYmt
         KUaV7hDPm97RFs49ojgq+x3IMRItPSngecdJkuxxWbBKPCObNJu6wS2rZZM2F2ZgS9ps
         sJK+u+y+AI/qRlhq7EGh7hR59mKdwXHnuxSTxSvyUitA4QtOspH46iWQOJc4Nn8htHlM
         ToFQ==
X-Gm-Message-State: APuU4Z9DfrDR1T07t5WQ15Xo2Wh8sfcI3NkPpMeCOJU6KRZGMlcC49ee
	BQQbJzDKm84otLZP8KIJsHBGYd2zVgJrz+lF0kmm8VlYWLkCrbDeF4Sl1/VfjLa/oHA=
X-Gm-Gg: AZFdTZd3xFWN+Xkh0I8zAQta4akR043uHs3CuGJmZHi+hwDWZIzXWyMDZqv0W9WXzM9
	B52YuZ/vhzB2zPghk6HEDL977yil8a33Xg+rF4s7RMWmXTBohh1f2VSIo2VJWZKdHXjh0K2uIkt
	dJbBAkX+ym8q8EGlkqa4pVE/SAxXmLdY+tENCwXc/D+qruFHefTn1NzCnEJV6+2JOhdyCtZIy51
	SdJvBTug6BJgxZTPczGNTC0RQY3Moe0j6NIrOMBZvW2IW9eQj//CJogtp99BhXzgNRPQjcmyI9Z
	VfxIBDqw3AC4JAXRC/iy8iEeAxxGMw8YqO+rF7Gvn0/zsOfPCHVAnKbPzpQmiVAzelJTLIpfZg5
	sEzNWVRANhnm2cZGeYClxZct8RIcBX05KocdK5QuWYIWz/ANfaqpYWH3y6uF9RcpDXUxTf982BJ
	0QJLuf/4fQmL0YX2iocncAvZ9GlueMkkc5sJfg41vyVobqyqT5MzsEybNkZK2bqtpwHli1eRHER
	qonWbA+5ZtIzMKUUnDn553xibRJC2N628y0oF21ESA7xD7jJleEOV8nGRngGXGq3v1xJhupGxLA
	0ASGBi4EBziO63lrBvwULpn33uUGY99FRndCw7mhYrIACe7WyLELSN3wzt+PY2BnUMl7zm4EOS3
	tCxuHAf3CTRg9N4mSu0+BdePy5CtgP3xsXl4w
X-Received: by 2002:a05:6808:2219:b0:57b:cfef:5844 with SMTP id 5614622812f47-57f2082b755mr6161616b6e.40.1796512337448;
        Sat, 05 Dec 2026 15:12:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 14/14] io_uring/zcrx: don't sync dma-bufs
Date: Sat,  5 Dec 2026 23:11:47 +0000
Message-ID: <20261205231147.4095031-15-axboe@kernel.dk>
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

Commit 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb upstream.

dma-bufs follow different synchronisation rules comparing to normal
memory, the user accessing it must use proper API like
DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
dma_sync_*() family of helpers.

Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Link: https://patch.msgid.link/8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 syncs one niov at a time in io_zcrx_sync_for_device(),
which gets the ifq from io_pp_to_ifq(), and io_pp_zc_init() takes a
ctx ref rather than an ifq ref]
---
 io_uring/zcrx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 385e6d793d17..133c0ca0a559 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -299,14 +299,15 @@ static void io_zcrx_sync_for_device(struct page_pool *pool,
 				    struct net_iov *niov)
 {
 #if defined(CONFIG_HAS_DMA) && defined(CONFIG_DMA_NEED_SYNC)
+	struct io_zcrx_ifq *ifq = io_pp_to_ifq(pool);
 	dma_addr_t dma_addr;
 
 	unsigned niov_size;
 
-	if (!dma_dev_need_sync(pool->p.dev))
+	if (!ifq->kern_readable || !dma_dev_need_sync(pool->p.dev))
 		return;
 
-	niov_size = 1U << io_pp_to_ifq(pool)->niov_shift;
+	niov_size = 1U << ifq->niov_shift;
 	dma_addr = page_pool_get_dma_addr_netmem(net_iov_to_netmem(niov));
 	__dma_sync_single_for_device(pool->p.dev, dma_addr + pool->p.offset,
 				     niov_size, pool->p.dma_dir);
@@ -902,6 +903,10 @@ static int io_pp_zc_init(struct page_pool *pp)
 	if (ret)
 		return ret;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	percpu_ref_get(&ifq->ctx->refs);
 	return 0;
 }
-- 
2.55.0

