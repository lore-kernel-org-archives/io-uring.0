Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023740;
	b=RsEqHZZ+vZfWlunSRzEE/BwWCTV9OVOJbWYTIUDu91vWUztnFvJL4wg8rPQIvwEcmkoA
	 MJCuhifNTM94+LE0jFQtGZrv7JEmEAnE0kpTwqhiLVn99QBT0NbyGEtCFt3RBo9BmpQIa
	 1HfXIYILvmcMCxwzVpi3cYEf1vuVjBf2knn1j1MXMgbgCzM+qAadtp/5UYnLPcgwOLHFV
	 DYaiBoKo9gT0K1XmoDcQ8hgS/zqz+t4gTFOrRPIgWnl7JwDVcwi+hQEsseiWQpElv3n+d
	 QTslQRj0FsUZtAR3h2sEMnbPay5HzMc1Em5a1VcYuhH9wxsV4qtAOfGpyeVbXrqdssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gUt07cD3hFGLuU4nIej70WZineX6NCKl45nXXQnVeFg=;
	b=iBeboF2ZKdSdj9gcZkcep4/SxinyUWkxGFAHTtOpSaT/fQp8ikGIIpRBk0b3b88Ke2vV
	 7i4UPMTwyXlKdHFAimnTPJAAaPnE1hqaqmBg93hCkaMNO1P5kSlyrNz3McUyeiTZueWwq
	 vlVCGEOqcgAovrCjd/jkgmNGq1tiMUFUiOS9O2HqzesPsG4CLejRaqMiKUVulcb0iUV09
	 ltTkr0uKgn+0E5l39LYFh3W2lLwZ5Pa+/j6Wx1gEjAzf5LIB9yDGW5Kw7sJtZSDrrhMsb
	 n5Vq2Q2Qk/mx+Ik5vFCp1Nc//1Zf5WwochCcD2uUlHLptNur74LR0SeZZdmwbQec7Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAisffG0;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A6A606A320
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 07:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A6A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAisffG0
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso6635545a12.2
        for <io-uring@vger.kernel.org>; Sun, 29 Nov 2026 23:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023739; x=1796628539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gUt07cD3hFGLuU4nIej70WZineX6NCKl45nXXQnVeFg=;
        b=KAisffG0elKyXUUtMfg5xoKdE98q4iMYAEnKQLRx6AQPW1fIl1f288Aasf5g/o2XSi
         YM2QxxCCoRNGknCCoXoR3r4Buib3ZCGeCP2e1XrzeO+qj/7guxejGZZeEXvWraSJOyTw
         zEomi9z0MU2LAf/7of/P74mazzAG8Upyg1dhyYfR4alwSRQMf7O6MzJtiWA8N2KprOJD
         vwdpK69QjZr75blQ6R+BGN4eyJcaPzRqe/rgCKOpWBsdICjotkRTS5odVAgh4wRI0PBM
         GPH+lT+rMR1ePg8ErksEl3wrKhT6KjE/pzsMILmRAGYXHlLN1GPAWMqc4UbUgf/aFbNG
         qjAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023739; x=1796628539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUt07cD3hFGLuU4nIej70WZineX6NCKl45nXXQnVeFg=;
        b=oReyiOC1RCHnsyDlItJErfUUdYtQx/0UMjCYAxX6S0HZLbBp8t3Rf2PzhziG5XZ/AJ
         1xixopNTu8wNWXtmbo6R7lSGYMztzd9oc2sFuo96g8CZk3KM4j2HaN6yhqKXQLOLhWKy
         ZG3XC00uPRJx9c7JEvydBGZ29/oaxIY6+bfVX9JBCbj8E3iY8sIMF40Kl8oQLyLlA6R+
         TqaRJM+cMIyj9cslL3APg+6yMM3BTm5y5HOivUohrURZ4gtsqyG8egNOOPgr16hOji+d
         xNBJEKvKTSXWk8ZOoLX6f2Vdw2s30nCBeTCXwo/deYvsIFV4TwC7ohHRL1NmrrcpS4uP
         yhtg==
X-Gm-Message-State: APuU4Z8zV8tre/t5H4TPLsWteO9Ujx2ViGxdWImesigozxS1BTx03hR9
	E7848MGrevZ1RP2uhMP849OjNTL9/bfC68xyb8oLbPr6Ca+pqm1EWJfGTl7qRZY8e+CYRw==
X-Gm-Gg: AZFdTZfsrHfYm0+mKzR2Z8pXnkHVH94d33nJaODI2hDgKjR+kYBk5JhLUsh6mz/O7i9
	zErWOgTdT0ntQqCmnjVP6EzNUWMEKlbzp9m2f0+Bqnx75HFzXBtlbKdbGqaMigk8DhrgxwD0IXJ
	whdJOzbm008W/5X0GLpFJSUtJcuD6d1IQgv9udK8m7Z7Bbi6th4CmAB8rUyilctjxSV2i59SEm7
	+tRkbmdLBDfsCep0+URX3luHwVUYmAg9TPTohzBlTavdO0ck/HWXedDAjarVf4FNxqReQjwNPX8
	yINj9jN/QkOIzYSzK+3k4jw5n9bXRVNvORDHmkqJRd8+m5zmvq4Z0UkuXSGlNzWkpzCjf/S9x8D
	CJzz6RVbMw/8SkAYrWYXPP05Y6UlE59VzM90JyjFtUxsygQl032okAN3Kf5JgiQyYtq1hn1ZFYs
	o/CxWxbApuETYqgwpiYUFJuBFZCdIBM/mCRSQoauBB5N9wvJ4Qix15IIVlXwgtKg+j+/3Gp3MUt
	+JTBaBESnzkV/ZwMvAsLUFikEXdhdM4qddWftmOSeEzCny4KlKinnF8SBTJ1Lp6CuZVdynJ3NCL
	prrP33DdinyZuc5Ab4JzI9cyYqWoUik=
X-Received: by 2002:a17:90b:2e49:b0:3b4:625:3d2f with SMTP id 98e67ed59e1d1-3b41cb212bfmr29506454a91.55.1796023739379;
        Sun, 29 Nov 2026 23:28:59 -0800 (PST)
Received: from n37-098-250 ([121.30.148.187])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm31757437a91.17.2026.11.29.23.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:28:58 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: axboe@kernel.dk,
	asml.silence@gmail.com
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 1/2] io_uring/dma-buf: release the I/O context before the target file
Date: Mon, 30 Nov 2026 15:28:36 +0800
Message-Id: <20261130072837.4191677-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Diangang Li <lidiangang@bytedance.com>

io_release_dmabuf() drops the target file before destroying the I/O
context. If the final file release runs via delayed_fput_work, it can
drop the importer's module reference before the ->unmap() and ->release()
callbacks have completed.

Release the context first so the target file pins the module throughout
teardown.

Fixes: 62e4bf5b25d4 ("io_uring/rsrc: add dmabuf backed registered buffers")
Assisted-by: LLM
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 io_uring/dma-buf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
index 61825d59e384..255767cdb1ca 100644
--- a/io_uring/dma-buf.c
+++ b/io_uring/dma-buf.c
@@ -4,8 +4,9 @@ static inline void io_release_dmabuf(void *priv)
 {
 	struct io_buf_dma *bd = priv;
 
-	fput(bd->target_file);
+	/* the open target file keeps the importer's module loaded */
 	dma_buf_io_ctx_release(bd->ctx);
+	fput(bd->target_file);
 	kfree(bd);
 }
 
-- 
2.39.5


