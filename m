Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529463;
	b=r9RprhO4HxL//uHiBRwjmgSaj41WWhzJahM7O5JqHPPnY/BMaUOzQy2yx5NUALSsUF5i
	 3geml2YJuxqzm3Q4/55Do4FZn+aJVcIbRpFuoM7HLmkusDb9OutNUy8VeoF7SgplfR9h2
	 eJJavmMG3mQ0u7Okrm19sSzC6H/6ojXcwm7AhzUKn/u71iRxF17wPyBMxdS2k5lW+hbgP
	 i8gdMWpVyVjJFk5Rqt8CRQ8hDGj+p+jx7AzXq9ts/TXHQUaPkkzq8rkKoJifQVP4fTRdc
	 BiDADP6v630jfIBQCIn6DRtZnOEHzi+bNRJF8/VRLFKaXo5EYmYXJsGPw5sGb0GvURA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qICWNKi3bjEvU/gsEGsQYfwDfANsJht56jAKGsuyJtE=;
	b=qIVdAloIS2M3ZnVVd0xpLzcRbzQW6LojaozbGGgJKVHCkiqEnkA+sLPVY/Ti4iCyEwrV
	 2m6o6kEGL/F5wEMggumDUYlzJjCXBKWb5VnupJnk7RSbXSiovLFiSuoZXQBP6gzYLkHp+
	 nTyLcGwmLhWIGO7d/Xc4fq7Fnvg97EGA9+uIjnXkwALKPX93yVhRfiKie0pRRYtCz4f0S
	 zq2KaU8JrAWIYIsT7KLhCYcuDQZ2Zbu6vtYMjC929mByHE7s7K7mTjgsMrQ6pvuwbQpdQ
	 T6OQGlLhSfe2/10+NF4FwvAAgWCN3hvRuCjbQN6el0FSojAaUyBrkLuumDrIdq7oXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RhBDbjBH;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7BB606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 17:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RhBDbjBH
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57297329b3eso539275b6e.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 09:44:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797529461; x=1798134261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qICWNKi3bjEvU/gsEGsQYfwDfANsJht56jAKGsuyJtE=;
        b=RhBDbjBHjxFiPrDPdLo82HkYOL8MziKr0dd0/uxQpuDo3JOURIsXdk1fEP4ph4Dsec
         YrSAF5jT9s4PL+F/rvML+iTOQ6ScDX7LqWp4tn5kznXi+k8j24M4eEeMelAJBdJZlxIY
         HRozUSArushuZb8WuIppyHkosGx+uEmdUWDgGNyDz4UMUPcVcH4W9ZiWgw0c/XKGxxPg
         KHtdFwjUdG0xL1H84/h6q7/I+StSaQ8WwPx6nNyM2f3Is1aSbgLBjyONVQGiNReUjoHy
         C2H4yZJUdMTfB2EojbT/dQcXsBN3JbaoAf3wcoq8BB89R9T5gRmScOR/JvdxX5M6RF+Q
         n8tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529461; x=1798134261;
        h=content-transfer-encoding:content-type:cc:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qICWNKi3bjEvU/gsEGsQYfwDfANsJht56jAKGsuyJtE=;
        b=R1iONr24+E9noKSLTDVbEUf9NI9NOfzTj7cjhgLF37ojHqBig3Ca8u+iDREx0VPntl
         OT2f3nSlkA+L/HhUzPfxhevx4uGVJ5x0DPmYhvwn4bMW+nWUr1N9WBrCk9DEtPLt6COr
         2kiGwFr9ur7zFrkd8ECNVSZS6mKrooSR1LWFtUPTDyH8IVkO8ZoK+k2TLlwMolk2GMvX
         YZXMogl1LXXdxBLK/wVpkEdDSWoFyLlpdbxukwkjMFpQJVNpv0EbXp5gppSHlDUbKYtu
         FDs8weVVS8NVQyjzNtOUagLhlQkjnCcfMQw7dahWII1xfv14WBkeCzNWSq6QRt8VGGrR
         yYVA==
X-Gm-Message-State: AB4q+uFCjqloO/Y1Ba/gyRLmk1StJ+BtiPkdn8fTSHQu0+yuCIY7+qyO
	p0xyok5uEHvaZTGpJc/Qxm1/Zisj0Bnl4Seu8jkq//4CYq5OTWgaxmFjTrlPHJbm57wXG2EZL/2
	lMukm/zc=
X-Gm-Gg: AZFdTZeTgEev9JiXR8Swtv0N4RRWGR9glzw/BBXI55HuW+Uzohj5k7B5G+xUYHJmd9H
	FIfMNMOnGt3oaQEQtUUaDb3ypGHR5NH2ZQtE8/bG4hVjSFDayauO3b9Gxazr9uebkreViGjGsTN
	H+zlh9LLIDdyDIjIbpdn4ryICmm3F4n9V0U45dA3gWGdmzXVuJhNmc0ARdwHyYG/N8ZxSMaZDM8
	CuQYePQIHFoVP39afABzuR5S5iIyI6NFZK4Z7C8xCYs1g07cw4utDtjN72+5Jlzx3Eqky54c4fY
	Op5PyYMPEVt/iQUPh+VhNJbRsucH88M6s+8lhCeahBN8rUduHbq05PlvJKzo47IctwmUXydYKM3
	J/mX892ZkoKz/Z10eT5A2yw2A/c3wCful/p12HzEAej0qQTGhqFkXs3tqYMVEBT2bMxJ/YtbYAg
	IxcQ645shfC5ysyqwCBtBXJ1S5jqLvOjj5nlkqG8o0ETmE91z5fGaKmAVuvjVpd1xf1Jj6T384k
	CVmgrdK6ks3roIhezPZaSM3URvL4qvlp/elO/3UYBkdfaSR3E0DpDugXTf+lnFlGdQ1SmVUpvC/
	y69Efvj/G4Fkhv8GXhwBP3tpaQGcK1W5ObMmtdRFykb/LLk9bEmB4Bja8bhWXQ/eCF4or8gcdsn
	QSVgLGMHAkUMnT5VMoGf4Ml3uDmRrmAoZ9UFf47ubKNpORc0dEneSNGKwUliD1E0mGsT0
X-Received: by 2002:a05:6808:1b14:b0:579:2ebf:822b with SMTP id 5614622812f47-582732bbd91mr1983539b6e.40.1797529461407;
        Thu, 17 Dec 2026 09:44:21 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043a1193csm7331733b6e.2.2026.12.17.09.44.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:44:18 -0800 (PST)
Message-ID: <3fb0a62f-321e-4ca6-ab84-0287c6f8ffc7@kernel.dk>
Date: Thu, 17 Dec 2026 10:44:17 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring/cancel: let io-wq finish bounded work on process
 exit
Cc: Josef Bacik <josef@bacik.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

When a whole thread group exits, all requests are now canceled, and that
includes work that is queued with io-wq but hasn't been started yet.
Before that change, io-wq workers would finish bounded work, like
regular file writes, before they went away. A program that queued
writes and then exited, or got killed, had them completed.

Bring that back by having the workers exit before the rest of the
requests are canceled. They finish bounded work and cancel unbound work
on their way out, as they always have.

Fixes: 044e5f30b3e0 ("io_uring/cancel: cancel and wait for all requests on process exit")
Reported-by: Josef Bacik <josef@bacik.io>
Link: https://lore.kernel.org/io-uring/1797523181.64276328b089fe67@bacik.io/
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index bab7f9f8a5e8..ae74d80a84e6 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -667,6 +667,12 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 	 * thread.
 	 */
 	group_exit = !cancel_all && io_task_group_exiting();
+	/*
+	 * Let io-wq finish bounded work first, like regular file writes that
+	 * are queued. It's gone before anything it may arm gets canceled.
+	 */
+	if (group_exit && tctx->io_wq)
+		io_wq_exit_workers(tctx->io_wq);
 	if (cancel_all)
 		flags = IO_CANCEL_ALL;
 	else if (group_exit)
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..eb2b13d6d4d4 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -1499,7 +1499,11 @@ static void io_wq_show_stuck_workers(struct io_wq *wq)
 	rcu_read_unlock();
 }
 
-static void io_wq_exit_workers(struct io_wq *wq)
+/*
+ * Workers finish the bounded work that is queued before they exit, and cancel
+ * the rest. May be called more than once.
+ */
+void io_wq_exit_workers(struct io_wq *wq)
 {
 	unsigned long timeout, warn_timeout;
 
diff --git a/io_uring/io-wq.h b/io_uring/io-wq.h
index 42f00a47a9c9..4103c6b46565 100644
--- a/io_uring/io-wq.h
+++ b/io_uring/io-wq.h
@@ -41,6 +41,7 @@ struct io_wq_data {
 
 struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data);
 void io_wq_exit_start(struct io_wq *wq);
+void io_wq_exit_workers(struct io_wq *wq);
 void io_wq_put_and_exit(struct io_wq *wq);
 void io_wq_set_exit_on_idle(struct io_wq *wq, bool enable);
 
-- 
Jens Axboe

