Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254976;
	b=iSHpcbfyPagl6qO31yHpxNSYvwNXKo2A3zeAxvaiLsUJdAUnRTA4zj/x0vlvuASm4qo6
	 Hg+awcCnBJpUSmpnjSWagr8LkgBdPcEU8eTaiBGqReW3XOsTeUgoPGKtpwU72yW61cs7K
	 6soFg3vY88ftwyooUGdtilqu8F21q6LudHlaJYEtZOEgzEmZD0XPWCMqPNRDNe/qGhCRy
	 5rlCyFrSofV8np0Hab6be+XYr6JA5yt57xMkanp9VCPzNB/t380p0StSkriPftq8T5UVV
	 1EoFnLQpUH8lIwwJ1mBYtReV9AdgpNcpbmuWrSk1pRUuOQSdk8lVrbIrw27egIA42Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oasU+6dKz36lRxJHCzNl4vC9rcm2mSS2cQOnpuQ/3rs=;
	b=w2LAQP+qFYn3kMIfeAbHXfOUXdDKYB+LEOZIuYKpuzFqolKviV8Mk2K4yp6g6LkX0pRO
	 +SAswq1GGrvvHZ3ghRv29Ss8v5ray0vvffkC9/67nKKqrVZ5hi1uvpn1EC1IdWTBwJR0+
	 yiR4hsMwlqVVhV6qT02ZjzXHeP0ih2e3HyqdE4Xk4ZeJSfaNPAvOWe9GEHlclHxQk1tHA
	 nz2t5USAzMxLOq7PWSs19lzSvP7pnU0PQOfpBowmY6TYrfTOvyQFoKNgJhpZ72I1lGS56
	 VzdyZ/c9/zifXoBWPyj4ppUa06oE+3Zz2XSRPSGs0N+cNuktvwYfEioMTemBwPLi9Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vogw7exG;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8621606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8621606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vogw7exG
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-86672d0adb5so2472755a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254975; x=1798859775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oasU+6dKz36lRxJHCzNl4vC9rcm2mSS2cQOnpuQ/3rs=;
        b=Vogw7exGmt7SPI4yhqJs1/9MkVnBA1gpoJXwfB+y90ZPc/VW5XDugVhdt2QB6fUduF
         JrLrzjTfwOc8gS3DElK+wMV6FN/1apb2F+wWC36QRW/Q5t+NIkAffY2C6PhCiB9eqbXp
         JRStij0tzUc1Wrf16tUhbU4EW5yBmj4hTd3PLfKDoagWkAydwSNFDT0qYNg8k+Nk9h4O
         ehVCxiLiZt5KRKcWqxR3qcNsv5xMBcbgxh7pgqvviCVt8/wwD3h/0+lyraqeeZ93dls5
         NxAVnEBw1dZ8J4HDvF1a9VTAtHBlYFI5BumRVZS1aLojo0eDLrJ+wIIuJRvpgJ5kFaVW
         ydzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254975; x=1798859775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oasU+6dKz36lRxJHCzNl4vC9rcm2mSS2cQOnpuQ/3rs=;
        b=msiVeGZuCIYId3iD31oH+8ytzy7dm0vfBkfM8HvQf2PsPmRwnujm+QOyDDrCitHOXw
         ejXuUrXlv8onHwICGBe60jVpu5HgWXYtjO+Xy8pRZi5GpCFT+Cz31xpuDgZEez5IFNCJ
         9sjgRqX7XczrSAKWUNA0OfuIZ0HVaUdzcFIiqyr4CDNHlc3IMEpY5J6DkmRm38yYZH0I
         vslivcfXSYA5Dx8ECojul7w2xEAmWxu1FCq2+1EMbOBapHgDWIUnD0bIxYdbo3ucLM2m
         3ep9xzTCN9TQ/3lNSDdYnVqpoy+Yfdpck+pFPUcFtt1cQFFrGb0fMpIoPNlYCYIt6kw0
         9FLg==
X-Gm-Message-State: AB4q+uEiyAoBoetsMmLhL9YtBCvluluKTVDLgGPoKf7ZA42EV2eGW0Do
	YN9vYpc4ab5rL1jeGp95ZU0M1DIxE/yqW9mCXzN5oWIw8izCakMgnr/jTrgtfGkJdlU=
X-Gm-Gg: AZFdTZfx59Ph5N/OSTC9eM2N30oG99KlJpcja2PCUAvmVd/JFZLlPhJnkem0idHSoCU
	nWsOaoq3+Sv33IDdBiAkkMHOoMkRq1EY0G56cPnph2+1LtR9sbj4cTU0DloOgd9wU4mc5TXDZDm
	eurPzqNXn9tk+NcfnTFik45cZYWF/I3BtJM9lq13+q3ugpWQAR0ReXw5thncvh6Igo5sMMKDk34
	NdwHgFg5yzS2YmmjKymZpK9wbR1cfvJ2SlsBba5k4RRAx9t7TL7poboTIaLzA+vCzGnKVypkkcb
	HfpXks6sOQ/SNX3G1Zj8sdfpODwOpyYXBv3nlSnc/z0aTstaEQNi+kh18EzVCKBqODe461mJtH1
	DWMq+LOBulu6SFVel5CjrK3zeXBeKXm1aXKSkJVoqKR3fpexy5hD/d5Y9J0jcFriTv8X8IEbSTV
	laU+djNsa6MEdR8qnYxi2v4FOPZ2n8Vdevh74waREX/FhT87oueoGVXPCmTyVCNp89haq5ECsPz
	x7JcpOAEEY863ORLKbjzvDZHJFEzkHVFJAS7HDUqJKRkpscFOtCI7v0eC1zHUGSsV/7rlFCi09n
	bcRtRHjHKA4wmPQw3d7/dnYpS/swMCrlRWXnDltVYVa/eHxjuSX3brkHpfkEh5CelppivNHWRz9
	3PgvKJdS1w0WKepj7fW81DzER43fbkOUnxOy9r7+NWdNGlryn40Mn5igepdOLdhPuYs2+zWGvXu
	O6TQ0=
X-Received: by 2002:a05:6820:c746:b0:71b:c1a8:c6eb with SMTP id 006d021491bc7-73ac6962288mr8685446eaf.69.1798254974864;
        Fri, 25 Dec 2026 19:16:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 02/13] io_uring: silence false positive warnings
Date: Sat, 26 Dec 2026 03:15:58 +0000
Message-ID: <20261226031609.3146085-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

Commit 60495b08cf7a6920035c5172a22655ca2001270b upstream.

If we kill a ring and then immediately exit the task, we'll get
cancellattion running by the task and a kthread in io_ring_exit_work.
For DEFER_TASKRUN, we do want to limit it to only one entity executing
it, however it's currently not an issue as it's protected by uring_lock.

Silence lockdep assertions for now, we'll return to it later.

Reported-by: syzbot+1bcb75613069ad4957fc@syzkaller.appspotmail.com
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://lore.kernel.org/r/7e5f68281acb0f081f65fde435833c68a3b7e02f.1736257837.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.h | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 730e32b06b6c..26f281997248 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -121,6 +121,9 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 #if defined(CONFIG_PROVE_LOCKING)
 	lockdep_assert(in_task());
 
+	if (ctx->flags & IORING_SETUP_DEFER_TASKRUN)
+		lockdep_assert_held(&ctx->uring_lock);
+
 	if (ctx->flags & IORING_SETUP_IOPOLL) {
 		lockdep_assert_held(&ctx->uring_lock);
 	} else if (!ctx->task_complete) {
@@ -132,9 +135,7 @@ static inline void io_lockdep_assert_cq_locked(struct io_ring_ctx *ctx)
 		 * Not from an SQE, as those cannot be submitted, but via
 		 * updating tagged resources.
 		 */
-		if (percpu_ref_is_dying(&ctx->refs))
-			lockdep_assert(current_work());
-		else
+		if (!percpu_ref_is_dying(&ctx->refs))
 			lockdep_assert(current == ctx->submitter_task);
 	}
 #endif
-- 
2.55.0

