Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254884;
	b=ElsE59uYmt9bYgiXVEwMMV583trrdTame/XxNNq5eOozFm8BPZPu/Fr/UMahqk73p4dM
	 +J9qNVAqUfd9ULC11Dy0MJi4HcM5hPMxQttYU0ODSMn1BIE/KJzIpTwDkEO3bpyLdfOl5
	 yIcEAs+/mFXLzxTouW9b5a+DbMpsjQP+hkz355T/Z+ucP7NpD5AOnz8AwlniTR+pvvrGQ
	 IOrA3zlE8yX8S7K2KCovedt8cXN9lVNW9/nGPgiGTjN2XVP4Wytek90w0e0PXrnl/pwvE
	 DJr0BJpe3J0JOYsmxF/nI2VUXYtzzz7iRtElcla1kEZVD6vayRr5W7tLID72pv9/ybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aw8Qu6BcfJzoofy9w7Yd87GlHGESlfY2FBT+yapsqg4=;
	b=Cm8wiNOpj1dwbBbattlLCzJcII8o2TJMHWCfnwxv8u/2rMG/f5AHMmz8Ohmi8EB8Te4L
	 maBPVSIwUStbJsgP+DM5lqjG7t3+It8ivcAVwgeSTgbyiDvCSduyBlt/trGTChtGUAYSp
	 XpeUB2oEyEpLcw5Ey1PL9/y/xFkNQXIJzhAzhUVcwAMcMJK0pBApbHmE4KwTJDz5YamRx
	 InTO7joea3rS285lsWhth3SrB38brG4P1ffNPm4kDplrONw8S6fU5NUXdkAPYgyPwTSs9
	 EdbHSa71mF5LGtXrJrIhiRww++Lj52xi9b+Ch2iXlADxembJsu+lwjkuKfUZw/4lfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pKY2+qX6;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36116606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36116606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pKY2+qX6
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-866d2f23036so511552a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254883; x=1798859683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aw8Qu6BcfJzoofy9w7Yd87GlHGESlfY2FBT+yapsqg4=;
        b=pKY2+qX61tODEdYl99p8nkKQT9G/pNirc4KX0jK5o9wGb7z7KY+dtpdMBhwTANsip2
         CdCYzbGz5ccgdwi5dK9CFUecrY+KD1CW94MXaS1pLEc3F5gUmPfevieNUGAR42IOVI8G
         OEf59zLeyDM4sghv8jBOMwWoXa87ZfPQm2JZ3fxChcmC+xTHQZXiGZy+sSTkNP64c5Cd
         rx8wy7BHu7bUqy2hBIg40eTHbnBOdEddxKhrNSlNrHlkl6q8pu30dkK4mgukFBwsfLDt
         O4hjCcPUsljO5JRU5SuU99n+d0wBdqhEWsObJ+Z32PdrYOb1TU28E5C+NIONbJrLDTj7
         vIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254883; x=1798859683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aw8Qu6BcfJzoofy9w7Yd87GlHGESlfY2FBT+yapsqg4=;
        b=xfWe5roKV3JKDJV3DfHkiYeI4dLhjHTXUxi4iFSKPsgkJwmGzZQgnuRiFKBUFnyzC5
         5r+GVuJRMbeIkB7A0B5xr6p80heoO2uVjMdmr4kj5q1BinFlgc8zYmJX5GakMDmd18Uy
         JP+cCU9T2mRT7QMtKor1vFgY4FiIHfYphV/B1qlOF49/Uq77OHN2VyYWa2lkXKofjmud
         4nEEnbJLPWt9dDH3Xeo6x5aKp2vF4dDEyFejDOP8aYNq7udTRRmKtByTi54H8804+AAX
         6zEU4AKWmMAMK783n1CHoNiUKMHWzPnTT26ZfxpGWWqP1KhoNfHnEr2/i5TH/fEqj7gT
         7X2A==
X-Gm-Message-State: AB4q+uG649mB61ADmJlTlPVbMPbXthzW6cOV6GFQD+m+auT/YYfStnyO
	QXTfi99+RLuZGF5UPwHeWXvfKLIADbTDmYN7DkeEpSCnWzkb3aKOTL4pk9xmTKzs4iXyPEBKqpf
	7WMZ82bs=
X-Gm-Gg: AZFdTZc1dDXF+/T83/srES8/DiZ32t8139/o8YZNHSw1fAnlIABJ9SI3s79z9017XVF
	ZQEE3pWwrLo4IfhC4T869vvTmKKktMsX/dwbxvyYDeG4+RROIq6XctDcxAqzDR3EQGElvjM17Ik
	XHe2u1T5+cqmOzQNGILzCdqh2MQv56yR/f7wWwyKxe2b1FHVJ6LDfYW5CPebzNGkKUhNuDzGz+1
	PGasL6qzY05ZDfnpHY0CrHDnkjqaFnzobh4b6GTPWOY6XDVKVr2rMos1TGPeKZy1mnKf/IIc7de
	aaOztS2seeByoz/VcQWKNDk8du1td4Dse6SpOynzYKBKPfsj0g3vRmtwThrCpq59dvt3ODHJXrH
	Ne/Cb73/h4oX3WVE7uM61qAHEBmw+yV11EYk7szFzako628KPFBOlxtERALy52lN5R6V9j0yBwO
	DYWD1OxB4sEk7I5oC2M8jmKvhI0kHp3Z+Nbt1H18SHZLu0kG22+T4bnFoMmn7E0HXvFb3trdVYc
	kujHbQ7QPxm+FfuiuI9x55sTk/fQIcROKCTBBH1LGp1nTbmPn/htxjYor8lVOiba1+zBXNXYGgZ
	5v3nfMa7Dhj+qeHTYq2+F6YfyOjKSrc+kGbqhQ5oTMygKZZRAI0EBZWF3t8HyyT5IQ3ox6R8WlT
	etT7niofs2I4gZlAVpT66MeXeIkpsqDCvKKrZ/bkmhMm2ssmfl7B+a3ZFiw==
X-Received: by 2002:a05:6830:2b28:b0:862:cac9:8ed5 with SMTP id 46e09a7af769-86683eefd93mr7894179a34.2.1798254883224;
        Fri, 25 Dec 2026 19:14:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 03/21] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat, 26 Dec 2026 03:14:15 +0000
Message-ID: <20261226031434.3144574-4-axboe@kernel.dk>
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

Commit 16f74d61bdf2293e61a482e9599d4d3f051af579 upstream.

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-3-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 30027fd46045..fd8703d9503c 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.55.0

