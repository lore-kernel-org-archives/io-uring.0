Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512297;
	b=TC1z1PRgajHodOQkt5IioCfsGLVKIQoznmYnUISlpL54TpH/VgzUnz1ICrtqm6dca1XW
	 vZUfR+sPGPmq+89BgMN2CLotnPb+iu/2TUf/Xb7dIXLxUMVZaLjYksC9nxRtn7T/M1yKK
	 z67n3tbdR3xaBpaYeD6/luMhGxVnx3ZEf9sYDJj2DtBXObZLyWwT07z7n5tV7rxot+flg
	 exNoExnO42p2SVkm0BrNcff2Bt/REq1qM8u2QTgYyUqIartO+cx6gKRs4qt8ji+WF8OWV
	 kSNLJqn+Aa4Uvl/bF26/x0GJRQvZhs+b5YcwUyVlM2BfuBE6O+9UpgpLiOowVx9vsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ngGHs1rW18SDqgNc4UCw+i6O9H+1uJuXlZceePsdb/A=;
	b=2pk888EzQ81XubDRtykfpXU1/IjN1uMyDWXz0dnbuvp8sZEUIFlX14RQy1UG83OY2BWG
	 bmeYR4O7bGh7XBWmHpaW/XLVmvNR0j6PL1ghgwtkbpo5luOEXHV7Uc2ITuUxjNRXFupXj
	 XgJ6hbFBWLWOLNwLFF/mA4j6YITqN5oH7PU84a6PetLo5qOTU+Cs1mZImBUzPIDGsQG6i
	 R+N0YB2HQiq413Y4msYz/HfTD/urNZoRYOOXZXASOCDPa/4ybj5m2SFB4xVgELtMQI79H
	 7VMoSQvIRMPNI/Urm/1gu7A2g/R6Ik2fySPh35V6OcEoqgYyWHU7SRTuhGjYtV8O1NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L0z5qN2+;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D57D606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D57D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L0z5qN2+
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4ed6d69bdfaso1413040b6e.3
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512296; x=1797117096; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngGHs1rW18SDqgNc4UCw+i6O9H+1uJuXlZceePsdb/A=;
        b=L0z5qN2+UFyltQk5LZFvyJwEYRegJc7kUkw7z6egdzYM/NtO5Oqinm0CvYPYhJ6ghl
         0JZn5pX3HP6jPbNzYXRbIaOKY3RJslx6W+yT/xxsA9gtJ/KuVZL9PMIRbwgZVEeQigYt
         6/RjOl5xrCg3fSAEu16DdpCG9Qy6TfAdsguG/UxlzCEMZbq1h2JSctJmrL0LR1qh2SoB
         tM9q5myy9hvl9w0YQwG7jayHZOLZ2A2Sd0nixONz2wuUy+2bubd/wCi70G0brkUo/183
         LRA8h7Z35r7WrYCcANK3r/2Vw+0oTasZO5mzsBrqbxDW0TlclJgQT79odt3PWoWV1Oug
         n+Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512296; x=1797117096;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngGHs1rW18SDqgNc4UCw+i6O9H+1uJuXlZceePsdb/A=;
        b=MbKLHZmChFcUy2pCv6fZGQ8QbLl58K89RTibUqXYLezhR8MtahiCm8IBr5z2QmwM0k
         q+kZGQzm00uccQM0Lu+KUUTguhofnJzaUusCJ2XkQlft3UBwb6TQeojT5jG153UP1wNg
         KdcJ7yarbS/tXDkOyAHb6Wv29AuODTPXYAcB0p0rPbIZ+CdRiBlYW45kCP/FywWD4CYG
         NjjJgQORDy4FQJJTGHNI46qPxzvy3G1cdYBaM1gHNjbV1cDwzA2Jfpul1mpuzPWSfaKP
         +/Ho25vmdLqkH/Fu+fTxA15zJNey3mX23lVz19dE80Wmht0LUuzUu4hIqOYFVuHK0y9r
         xSFg==
X-Gm-Message-State: APuU4Z9d2MED0w8qx8Sf+mAFeexIz3xPorgIGN7wMD7Ys9agTZXtNk71
	ezfkA5PxZtIm0ndjv/JHfFWVGO82hIg/xFrNkZETXX+AYN75+h3xPYG3Z0wFnKGsqaEig4/y8z2
	n+P5TsPg=
X-Gm-Gg: AZFdTZf9T4MUs62mQT2amOl2mz+0fIhBt6HuaeVvzAKZQYVumpSvubBv3gGdlbMkJdY
	mvYa+c0BVBPqgKW2dfH2UCr4zSXNuYc6u7yLizJLMSiEGfX2kqsTd1M5rq6K59kMwDaV0gxnWM7
	O2y9Q+EUL2yc18GdUZOTBnsmlIqcADFY+RTo0B0Q7lCOCzAElc+3TCUBm7OdipMEdW/afLKgC8b
	XxlPqS2THToECm9WC2l5Oi8Ek3HED81G3nCNxQzQHt81f5cBzYJfQpSkePFOwP3bhFXqm/6kgVq
	sx+PxpAu1JmMbj1ckPjW+NomGOWvVa8woAGcQ6FcvHeh2cVe0piqB2vmLqDazWiX1RQHfXmiqc5
	0Alu95xzGtrsbbhu+VDs3nGWlNwMYLyQ386EDZQfp6DWHTFuBhtKU9AwTVPMsB0yEedvAMzdAX9
	MKE3wf96GYAUJiK42x5xqZVrrXXshOshY2k2mze5Ix6idllHvEt+sLXCCfVGOCw/bphi4Nc1IQ2
	JaPvas7IBnvfVJ8m6dpPkxi4QARmE2WSJbmtINMEgDROxBm+18T92kCD9TAIY7iA/rFeESVnbUo
	+P543Cu10BRsU6+d52KPYz/eRRz32R4Qyt2qrG9ezLuMexpsmYFHREGbYetCnqAoAXqL8U5PYan
	z/Pg7qOKE+zmEmn1yHE4Y7n1RlOSrh2pIyxyk
X-Received: by 2002:a05:6808:4fec:b0:4c3:7695:1177 with SMTP id 5614622812f47-57f203f15camr6478338b6e.6.1796512296401;
        Sat, 05 Dec 2026 15:11:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 14/15] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:11:06 +0000
Message-ID: <20261205231107.4023506-15-axboe@kernel.dk>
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
[axboe: 6.12 has ctx->poll_activated rather than
IO_RING_F_POLL_ACTIVATED in ctx->int_flags]
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 0ad03f222bf5..1f67e0596faf 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2910,13 +2910,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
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
 
 	if (!io_sqring_full(ctx))
 		mask |= EPOLLOUT | EPOLLWRNORM;
-- 
2.55.0

