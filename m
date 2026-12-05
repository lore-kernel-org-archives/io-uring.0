Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512416;
	b=EbQFXOHMqBi4qkmSk8k06TwR0CtzxY4mchnZcHbqJcay8BsRdUywCm5ZMELlgqWY904b
	 8tKAeidk6Ukp/N+SnhJzFv3o3gm5e3nk9MM5n7UlD1lmgpj3hOmZFLPwC9lkso4UMpDUR
	 tOXHGfX2neHM56mP4dE3F7mqDoGkTuCeIbL4QLZP9bZ5jbFLFuT3eat6pMwyCaZk+EknQ
	 hrlhRjIIXMB1ngVWHfVAIIqCSatnd1nbsCDtUuRPf+b6ug37XA18WglRPJrt2BmUMmqKm
	 FWQRNvkLRCmOMKw91CvowdIBy26pyIWuljnIQqGayxP4/73OmAL8/byIA3W2q4txIgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=liLGvBbRQk4yhLwKHoNSk9funrhBsyB+gIXVbN3fQZY=;
	b=Gd9ZaFPa0Q5Czik+U7xdW2mtKXu4sZoFk2rR0y/a4CsbTI8NDPvyFcEy96Z3Of4RS8/8
	 44q9KkvNbjvrSi3+iAoCVjHrrdMr+3CMDJOOhNIekxfVW05n3y1fttGClZuTBMuGBgd1v
	 bKIpItj5z3uzm+BXnve9SOxRMjn6FI99LRBFWz3DUnTbCtZIzMgl4Ilpc/OOm4WptOkAx
	 W4vk2MdWI1ckKbSB5Ob6QUPDM74beyzHBp8TSpLZl04A3r8oqpdwbo73pH1V24A6NNYVZ
	 rHuTRRD8VB8s1zK24broEhs/RewL6QQaDF9QSvGV/H3lrjN1+3hrojYe1FLQCjQdgtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NYVGe61r;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C571F606A337
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C571F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NYVGe61r
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71bec1453ddso1887569eaf.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512415; x=1797117215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=liLGvBbRQk4yhLwKHoNSk9funrhBsyB+gIXVbN3fQZY=;
        b=NYVGe61rTolg5HTkkEmPKHx4pq888RIjgcYzcCuexqh+lfgo8kFr0jQ6N+2Uz8tZha
         8Cv2Y3sH7X9PpPOLI76OF37FHI0VRwHSFbS78z2VUClLnc111NELMDz8EYjRiN/M8+vz
         9waDql+MAvhP4N/tm6A3nRdNQRkT5ci1wOTZzghJIvn1o8Mluxsxx8cOJcN6e82MepRD
         Z7Qv4fsFJIun7SYhnJKT5XwIxPjsjUsyO8twYjbvxtIKWVpSs7UKPcLFKGUOWUhc9jVB
         iMAGzbgpgn+iydjODgNkIfL+C4RkWNWUX9O9fJ4z6cwJb43U2uB18f2J6Dz3m+zB8AC+
         dqUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512415; x=1797117215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=liLGvBbRQk4yhLwKHoNSk9funrhBsyB+gIXVbN3fQZY=;
        b=F4zBF4IekQ0QjBLa73+LD3X73jcwXjRM4CuK9kU7xuA9IaF1uTZt9Z+vpcmWKcowT8
         umcvAlZIvf3qeLr2zB7D8xUV63UYhAQQQ5J9adX8pIiejre/nYQ0mHJYFANjtzDq/rxg
         PyF/qSPcDyobW6hAPRJ1lfNjfmJ4MUUKDx1BmObDgKENpNOuuLkGY7i9gjUmEIipA22I
         mfzuH2MdQuCn9l4MhoR4/L840zRTizJfJ7sir1dMKGYxsCD2Y2TpbjWGiTcM1kJru9iO
         atNqAonQXk4cY85K1WUxgwEN4cj+td4UOLd8sWJw/EGHBjfBswDIll9E100pbczx+WkT
         R0Cg==
X-Gm-Message-State: APuU4Z8Hx3LrRfiI7f6SUJ7HN9USfWPi9ZQ21ZYsExfllrgiRRAx3v4O
	2PNEd07L6Tww3AYSEluSQ401odPHRUByIV8U+SjYr6CDPmo82At0mIVC+o3v8dyQBTiu3PlkcaX
	77PSPlFo=
X-Gm-Gg: AZFdTZfem5e+NVqWuP3fOBI7y1182M5ZCT1MQdnZREnCCXOpvQfYusAmzhxsZooT4Nv
	0/QanE4aI/DXF8loAkS847VJfljtXC1IlQI50b78o6Phars95vTVZwd48zGcPPTuIy7BDJd/8tt
	IChT2sjSMCoES05OvzLvgu3POKvD0KGktVu6ZnkqiDvHf2cHLJYEZzLVN5HzI9HzMufr1C9oJui
	sHXb930j91xlm/rl4bHBzh+PH+fhj5iw9PLv8estvLgzEtH1/NC2C79GYfmceo/wb9r/ToWMfS8
	z505I7obpkakkgWsigTGm4muO3uQGiGthP1GUKp7qDozTmkh0n24bFH75Me4hbadopPlD5tIVXi
	8bFJq+EknyxOz3XW2OuYFnCrlTUGjloM1lW+JUXwiaPJNYZnxTknPZbJZu3ZIQMAT7FNN/5bbw+
	axufybwHvU8Pg+kTg6P8/7latUkAqgB3f7BkD6/iAzNhCpnAF5SkSycoodVJ8YMmJUrqNNEa4Cn
	NlQyi71jHvFx1O7OV0PdT7fuBwu+kJMYUnfOtiw0yPIdrEkGH92rnwHoHRrOombuV4DPgYcSooV
	DHdjWT6miQvnJ9CobWx1IGL8ejgZKcGeaFmNLGefGTdMngIdp0+lbyhj1y5ZTqZmK5WyhV2UjuW
	bVjZn7TrMPZbbut8yKUA1IADP9zDfQXpEYlbO
X-Received: by 2002:a05:6820:1356:b0:71a:f8c9:c6a1 with SMTP id 006d021491bc7-71bf20a0126mr5573359eaf.48.1796512414781;
        Sat, 05 Dec 2026 15:13:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 14/15] io_uring/zcrx: don't sync dma-bufs
Date: Sat,  5 Dec 2026 23:13:04 +0000
Message-ID: <20261205231305.4158103-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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
---
 io_uring/zcrx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 6d7abb1636e7..9ee53a458dbf 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
 	unsigned i, niov_size;
 	dma_addr_t dma_addr;
 
-	if (!dma_dev_need_sync(dev))
+	if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
 		return;
 	niov_size = 1U << zcrx->niov_shift;
 
@@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
 	if (pp->p.dma_dir != DMA_FROM_DEVICE)
 		return -EOPNOTSUPP;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	refcount_inc(&ifq->refs);
 	return 0;
 }
-- 
2.55.0

