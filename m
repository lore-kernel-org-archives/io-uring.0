Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512295;
	b=vqDh6wgrqHgSKIaBN8K7Bwt+VphQ1ojyP0SWlKK3fac+qAxBfRXR/qdJ8sn7kX2FXm1z
	 0wWFTcsd0Sce0NyihdCLf1J06fVnsBpoojZgS949UIcmOKHxnIwHtVe0w72c+L5pItWDN
	 o2qJNtQZtxaEf+2GpoxkenYYKIdFXbTTPjw9d/HWt3ud7hl7jBGZj2J1BvPTJ6/zDaix9
	 qK2l5l2HE/TZMmC+J9H6TGcYslnB0ro1/ULAEZYPKaJlFd7kmGrrFNuxKjzRHdZRJoaEN
	 1VS1BIfjk4hPUQSjcKyS9HVPctX8ipOWTSiVlpLHgFQdolHW/JNrHiGLA9AtNkWmxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nStBgBYr+mAssPIZoGpXmXE1YzU83MXHtn2gF0PDzCE=;
	b=KC37eAG3sHIv/QHlVR3EF5s8N7XE34RkwXJxImM7lvHU5GDRed/Y5b4xJOGObFOHHjYp
	 sFYCr61L/SPE/5Zo8mVeBUO/hx2FbFXMNzPsSpiW/6kl4JwNi7+oEiSW1sTB5vphN569j
	 xRkGJRrVHePye+L+fp307jrNe06INykfT/sE2h2faXFbDLscgicetr9fbNQBk771quBCt
	 IXJy8rmWtgmfu08DvzyJrJLZTvCYHXhjzaLUc/B0KVbvSFsZSA/PL1/S2NbAmQb1em4B0
	 LsRgD7w+/LHV26s5Sd8o/frt/zwqllX7iXFyxScSx/Cl2bq4Mm05i91cUZ/hWHRNKhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Cjkt5Lp6;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71ABF606A31F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71ABF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Cjkt5Lp6
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8470d7d430fso1088999a34.3
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512294; x=1797117094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nStBgBYr+mAssPIZoGpXmXE1YzU83MXHtn2gF0PDzCE=;
        b=Cjkt5Lp6LHtFtsTkxq8BCGrUqWXjbl2DWA+rG4Hq7mN7Q5d40Z/zRkXsLe7Sxgdbt5
         /WNDGv8giIvgobQRg6qPFdtgPnjQotlh3RW09YsFTIjn9WzFfbeteSrZrQJW2mE1mNN8
         olUHpH2y+wkD2cOKRY23kR2XOB0E/zOIOCu8pIU5YuRubBcN44o6Jq48Hz80oiHiwW3W
         rLTEqg9rKfcLCaglpkGcaK8a99nVKzheAd07DNyy2kI24KUSAuPtUSYJ4m3WeTNJ7MH/
         zj8jt4GlF8dmUMvdgtZT19X0rKmttQKnx4+LIGDtH9yLzrTum20heq6Qsaosm1itixUK
         GJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512294; x=1797117094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nStBgBYr+mAssPIZoGpXmXE1YzU83MXHtn2gF0PDzCE=;
        b=CYZlc1nIDbzPb77NeLT5k6YlI+GwkgHMU0wbeGTOnJueM60ZlaIdHueFk+LjCNAdjU
         99kR1w+deGFCxKssvGZUaVWmFpvA9eyfHczzby0UzlN4evpmn6D3lNyzHdT5nPMqL6dr
         EEBIC0Iix9CPNh2ef5z5n7wDXcnoFuw/f3lX8aZak7/MqECpzWtW48FR7zLlEfetXXpC
         9+VbkYlf5cipK+20ZXeE+EsWM+IVqUiSZG5XdtUVdRIfH+rFPDMF2y1AzRylQMToAnhM
         YPJHmUgUfsWAhMVsPqAw8FYgMCt8bHae9StlSRcsHNR867wNu5YlvzV+w0rC2Gt8swok
         XasQ==
X-Gm-Message-State: APuU4Z/C5XKDCL0al+U7gcLFs8zlv+uGtEmjdC2LufxIIv/kzKCYYZAR
	NNN7meg3WxWLzblYbsxMHwXmk2bURq4zeeOQwDEVaYEmL2fUkCtb13TWJ2BLWnarLFD1lgprwXo
	A+0tc9BM=
X-Gm-Gg: AZFdTZcB6+9Njq+HiTDqveXNR5NumaZZeMf9Jl3thMWQUUtNhIDXEn3dqbxhBZFRmfZ
	OyPtREJW9W/XsgkgMjmu9Ogq5zpr+/EZ7av5FsNmxC8oz+XG31ZfM35ooOQAjHe6x+kRdiSuC/X
	E2bMxwE6cK5ORd9+4Vl4J0u5dotNEbQxQGf9qyxOk6F3/oMUXNa78+uMrU1oW9Qfv5PafDMZ1dD
	/fTMKVSGE3vRldVf3i0XNR9+0Mz4xNIaGfLbdmSv4ytNiEeJDaMZi54Fhg+KFH3LvsdIicfbwve
	bgiERBPZamE/AvarLTUfxXQD+U77oQXwNpHl3LI1XiUvtTV69NcCwhAGay1DQFX0eEzcOQyQdsi
	9f6sxGfOUpkuxbSr00Pd84NH/ez2iQIw+YFUmgCpq9wbbrSMP0ClgEZgKi6rmaJ9KaxRAZP5w4q
	WmyDSPD/UrnnrlNYZs2LkE2W/A6n9dQgclO9n5U1ALN41oD850hApa5qNRHEsV3gafEzg84kHv6
	43r0M/R+o8O/+dHj6yV+VO8220mTq0iWORCN0qLkgPIeyN2T3z2JnQsn/TUDqM1m2UCY5lWYQjV
	VeBWshV42n5e8YmytWrPJqlNds6BAxt6iicVJ6LlRyTiUAd+ZdEvQR/WsZKF7FIgC5PsRX0H8aR
	bT3aOTsF7BrSvddmsaOUIEs1zYFYexdCFzuunb7R/U+tpjJmaFtEH1LYG7A==
X-Received: by 2002:a05:6808:124e:b0:4f5:7723:4c9c with SMTP id 5614622812f47-57f207134b3mr5663821b6e.30.1796512294449;
        Sat, 05 Dec 2026 15:11:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 13/15] io_uring_poll: kill the no longer necessary barrier after poll_wait()
Date: Sat,  5 Dec 2026 23:11:05 +0000
Message-ID: <20261205231107.4023506-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

From: Oleg Nesterov <oleg@redhat.com>

Commit 4e15fa8305deecdf20233558ed9f7a8a62b708fd upstream.

Now that poll_wait() provides a full barrier we can remove smp_rmb() from
io_uring_poll().

In fact I don't think smp_rmb() was correct, it can't serialize LOADs and
STOREs.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
Link: https://lore.kernel.org/r/20250107162730.GA18940@redhat.com
Signed-off-by: Christian Brauner <brauner@kernel.org>
---
 io_uring/io_uring.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 98cba5672475..0ad03f222bf5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2912,13 +2912,12 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 
 	if (unlikely(!ctx->poll_activated))
 		io_activate_pollwq(ctx);
-
-	poll_wait(file, &ctx->poll_wq, wait);
 	/*
-	 * synchronizes with barrier from wq_has_sleeper call in
-	 * io_commit_cqring
+	 * provides mb() which pairs with barrier from wq_has_sleeper
+	 * call in io_commit_cqring
 	 */
-	smp_rmb();
+	poll_wait(file, &ctx->poll_wq, wait);
+
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
 
-- 
2.55.0

