Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512333;
	b=OTOUT3LycPEn0OVWvEVCjkOwExNiX0CuimXHIWGCgG8bWQv9u6LIYRGRDVuzJWYDGHhH
	 a0ylP4rVS2EPpWlauDHL84LBnruXgdb6NldZCiCemA/W9CxeRy7DF3A5iREqCDyYlAxAA
	 IZegr4KZ+Vg2p99pCOO0voYTSgHsBPgLraY2AzBHguPbDH3IYsEXB/XeA9L/FMRjWG/Ps
	 wIEG7xyiUsys8ivOQVbcEDrxz9S8ybX2WEPFhOqNbKWRAFALxr7B2Am/7/OhYhTxDWNlC
	 iQkWv6GBFM1yJAtTwmDKsd+sakXo5g+84gHnJmm0A1haffleNMy1uS9mxJzo9T9ogRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7oMY/0lwueHhTP6l9epHH6m+w/ij5NQwPIBPU3Lg1i0=;
	b=ibagc1kJSt9vJufKMTkFXlSWDLKaCH71tfurnt/Uio6OevN7wiHusr9PNlyiZRauTMaz
	 hIxY2hfuotHGSu7ynIhADs+Zv50zy2z8BN7qYoKnFC/wt8NMO6tC3kthlhHqCSXAJdymK
	 cAaRYWyyosZkFaucs5bPs/+UHiLQVN/mnIpcZG+at1uZ/fHSp8pFjOk6siQQdAYhJFiz3
	 flM91slStiwReK16Qvi3BI1GU5zeEyXBngTUi8lCAyVqyGpOOXRufzaQeujbp2fY8Uy99
	 dM819eir2uEAmUB8n1NFn5jtM2qO1/wVaddZKrptxgm+OEBCqPKYqc5+7WXtSojYLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MKqiM8oO;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF45F606A31F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF45F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MKqiM8oO
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-4d198f1a591so2428315b6e.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512332; x=1797117132; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7oMY/0lwueHhTP6l9epHH6m+w/ij5NQwPIBPU3Lg1i0=;
        b=MKqiM8oO7agF5PMTW9CsPpPmrqRJ2buXP2A05/SaVemffAXZuWvXDE1NEw+ifJ+fxI
         VykaQrTHOLYAyaqi3qh3RVtuFlsrwBj+Y8fJh54NarSAvYh60SA2FuUbMiuwdxQ7XXwM
         sBnPfxWEb64uNBa09Gfx2hT+lJ/l4o9A6L/vSSK7NK861rGO4PXDSJdLbjJX4h6Keqc0
         TCoPZDrYEb05BO8SnJldp/DSSQeGwqxQgXlEYLjRprZ2Vh3FRJJjUX4mZ2sPklzY6hpS
         VegzeoOt3ZPLvRuVjex6qmBb9QSssed2WGfsh9KTepawciGgE38IG3Pxvz+I3Sm8DpRz
         3wNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512332; x=1797117132;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oMY/0lwueHhTP6l9epHH6m+w/ij5NQwPIBPU3Lg1i0=;
        b=F9TAEEs8w/tbJiqBshE1QZxdrRxTc7/dBKhH+iTVO/1zRkTXZDaJemoMg04bDEoXe4
         yk0HRMTxTdFSWnRlLupFv2GZiNhYycRJHfBzn5cKotftEcA7IOhkjASZF0iqbxQq7Zt/
         ptWvV4KEbvmvspORHfquR/EFIWQBf9ukGefeGFsj1D3fS0lFIJvuFtBNzjRX0i7unD//
         aH2VM42LIHygs1Cs+dpj8wHs9huKw99BOpLOU5XmB9NZ9E4IBf/CRP2AKp3x3IR9jyVL
         f1RmAU+mpcY48hacQh0QMKZTKzszeqx282+i4jd/m6zJg48tHDEqcabFSJprksiejK8h
         +mOg==
X-Gm-Message-State: APuU4Z/mNSw8yy1G0+8CUm9e7pMYzAYVaizL3JVr7OtPc37l5mpsWVvk
	rRsWKWz6peNV0cc1oVUzb5QvaGFI5IkZOCeA9ZUOzKRtdQbDfI93rQyuGi2witiz1D4h4vs3e3A
	DIczSM5Y=
X-Gm-Gg: AZFdTZfKDOvIciwEZI0hZGjnZKUNSngPScLxMwnOh3gz4hWuzq+zg6WHeH8L3c7bi3X
	JVRwrc9Byi/Yz0d67AG2jhAldAveO3CtD2aLw15ugN+QHWUiP3ZF48AOj2P0APBzaO4Q18kPgH+
	zK1ApCEvllgoPQmFP9vCdIBv2Balot2jo/Oe0ryziCHr7lGqKj/YZ2xyYqX3IzHlG+ai1cXfp+B
	P85kp5Z9oI8FSNdzDSkvnmSIpCsjRSnlR5Bi+KWkc4hvJjWnrImlxfn9M4YT1pQMTI4Y0Vxtr7r
	crOgQww/ImyZiBimk4PgOMJM4nllTKZiVsBVr6/PB0YpxqdEVP6U4wW1OjtoDFAjZxb4Tuev61u
	lwX4CdaGLr/mFsFZ4a4sLu2E/VtsfFFqUktA9t4plgGiCIkeJKYu40AAdgCVY4ZFeRKaX5Gp5hC
	MXC9ZglQycp+ye/X9CXO+DHwj2OEVD+HFwPMqKVB4IZCpgJlZG3qDIfpDs2uFZkwh5Q7SQXdTwC
	mFgcufIClHyo0+PH0Fghjhv8B0HS2yx+pxq9mAD/2Gc08d9/XHK1h6BqUCD/C9CIHbR+aJieQre
	oH3wOOmwoZLJzk7tA0keWyTs/NEdoan4T8NLVHH6Wb4ZsBVIh7CrJEkRXFbriPOCJoGJDb7b6za
	UQLjYKt6CwjR7pBL99rae/2tQDO5A5l0Svl+edn+DJrhSAYyn6riADOkqQA==
X-Received: by 2002:a05:6808:13d6:b0:574:6f37:6727 with SMTP id 5614622812f47-57f203ec6a8mr5679003b6e.3.1796512331843;
        Sat, 05 Dec 2026 15:12:11 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.12.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 11/14] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:11:44 +0000
Message-ID: <20261205231147.4095031-12-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has ctx->poll_activated rather than
IO_RING_F_POLL_ACTIVATED in ctx->int_flags]
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d300026c74bf..2a8fb7a43c80 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3115,13 +3115,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!ctx->poll_activated))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!ctx->poll_activated))
+		io_activate_pollwq(ctx);
 
 	rcu_read_lock();
 
-- 
2.55.0

