Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613116;
	b=eWhpZqZQbt/igEoVvaFwzYQni9vOXQDDlxavmbmGm1IBRdG/0kGh/BKlTzY/c9dIgzuy
	 4Sn6Qa/Z19UQP6G+NzrWTftRKc3Xi7PUD0QkQYa5IkDcifwMrmutrcbuXNXVRlJW05JXz
	 GU63viGTuRPQeaKXv0Z5/RgHmfPfMnYpRmJ8NCw0HHNUu3EXyEQQ3/A4k8g2Wh/osyiO+
	 UK7XjN8ErLC+9wGmM+jcaqrFUpYGzdfNV5E6AfZaMO+9022dQ6M2hdm/1DBIDugGBHlr7
	 2tLiMogVh+W2fh3S5DpnTCfkfpHuxiFi0M4C1olBCCSjsjT2TtpA/EaKmAhFS59RJHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
	b=0knqBnI+G/uAu9JT64moVzMyJoq5oRkPqD0mNQxgHYv1hk4v84+n2i77TfS5hPhFsSq/
	 omQctfqTVlasZH+1IUJvWD1DMQ8BpD07e7XB1WuHIVghtRQ6u0PRv4DGI321CkyHES8ZO
	 CQmAnDB09U1RWo6DS906Fn94+PxclsNI+fHYlPC3HiCg7TiLB6nhJSOsZTLNvica1R8In
	 QBWRsl7S8vwi0Cwb/HBHMPVRiHwIt6yTsMRUoSsWp2WHPGgK/krhhTljcKjv+aM/HjjrV
	 IslXj6RYvtQMmRNYgc/R8iTQrvzomSRSu443tTC/0zI3Ta5yKpLEq62afa/kBwIreAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j7KukU3R;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C02A606A332
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C02A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=j7KukU3R
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8451a619da7so1631819a34.1
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613114; x=1798217914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
        b=j7KukU3Rw/ljbemmC06ekh3QPF5KnY0tr6QylkXoSyImpxxdkDJVQIPLpYDap0iWth
         Ce2MjhbF+HEztmqcR04XYz0+tmefpncwayNziQ2bflzUByDudqa7gYBaanHuwn5x36/8
         SWMnSCegrgTYrU/QBuHdBMcvev4S0yMyuj90Vjyuj6SLExAN1RAeK1omd7mVyW8Y+d2Y
         Ndsj1Wgf04rG/9WpDF5AMCBfXuByJ6tNScsoXsl5VDDPdJGLQhLvKAk5FgA+sRAlz9SR
         AyOcK4gB3EXoVBSCoHo3NhSmA4mx9rU0xEJ73W5BHgdq/nEvryBZ9fxeYJEwzz7XafjM
         fcYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613114; x=1798217914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+plIulRKrZZ78jSXPG1Vpj5ChcWhwTRKSg/dhGcZOig=;
        b=yKG2szJb8FTOeikoGuC76uT86TkAREddymXJeiot5LwszraG+pZjuSD3qiZ6ArdY/m
         RQUUdnv+A3ufYnUzHhP+rJvXcTlhYoqrR+1GELukowTFui40GgZEwfMcm0qmVx7c1icI
         KwGG2x+pjGZr+r2aw/2hkyNZpTDHZaLoooDWlxVSsRncbFRJfkpmRESEZ6APG1OZ2BAG
         gO2ZYFH0xClvrRPz6E9/jr41HS7DXg/2TrCgMdVpdOrvqSEpfoBIKF7q3AGfn8mkl5d3
         FxX+gQnDkQvOJ122RkMvJsKQt1Epg1U9tUtNPO3ztTP82R/UHYKwUWNl3C+np9efYAK8
         8jaQ==
X-Gm-Message-State: AB4q+uH5ah92Dyd9vA8yGB+Wyqbu6auaS6KgjBeAhwkESuhPIKPMKcN8
	KnZoxWlklzxthPrhBFvH+6jQLxtCIR4mppx1caJmFCFY9o3YI06JtGzcC0TGa/Sk6JjzYiYdyAe
	AJY2mz3c=
X-Gm-Gg: AZFdTZdIumNgr09x89rizR+RbXzAkiXPeOX/qWRTsnp0lkSKkX/i3Xn9oQ+052UW8hG
	J44DAfLQ9CovRL/f/WlIbYSrSyFKixyHCGWXez/CF+pfX2KKzeI+rnV7sGY7P5XrqIlG3UB1bS3
	4tK0lF6yI4DjZ9PeZndzm2Zw8GTccNU9dUgBr6GLWQu5RhhiK/VWEo8+jIOa5wyvvDVB3xm2YuK
	Py1MJjViHIMUbzdoOscUY/93uIUhGzepJYOTw5QPiJReHTfyAg/ENnhnNyf4FpkjcFHyB3bkNHa
	ykfbtgdddonCS8h2yGBP17DzGtYyy8gUCbrJBJpUQSm4jRwODB207IM8Q36B09q9T3CDExkJUu9
	RhIzrVjRq6gBOBzS0+d/SCHrITMw2I/LA8PyUThwmUjBJI4gG5xPoo45voLgupIxMOvJJdpMre9
	IMp0XW0vmuKFmy+jyj0H2HKBO7t1prHVoY7/HwmBIysQGN967OLylK0UxwZbEv/XOa20Pol5C3P
	KJ6qYEJv95JSvcV8MdPRf8L2zg6mGJAAarWZLxHH/WvKjmVTlysLEJYBKZ5blHQ0CuPQpjcaurj
	rXSSO1M4At8KlPl9E/JuDigZTNCGXGx3a5999JlrVqLB7Hv6bjCWQ4P9XHqg1oEUxwdsx/kk4Kp
	lbqdhv/aAr001eVL1xPH+ERa8437xfV/WCIfAHGPCD4d4ozk1tKRRytOT0Q==
X-Received: by 2002:a05:6808:2384:b0:4f4:d7:b15b with SMTP id 5614622812f47-5826f09f614mr4757520b6e.4.1797613114385;
        Fri, 18 Dec 2026 08:58:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 6/7] io_uring/waitid: return -EAGAIN for a non-blocking pidfd
Date: Fri, 18 Dec 2026 16:58:20 +0000
Message-ID: <20261218165821.1683067-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

Commit c82621eb2c9a00b514a459951609e04843d467bb upstream.

IORING_OP_WAITID on a pidfd opened with PIDFD_NONBLOCK completes at
once with res 0 and an all-zero siginfo when the child has not changed
state, although WNOHANG was not requested. waitid(2) with the same
arguments fails with -EAGAIN. An application that submits the same
request it would pass to waitid(2) and treats res 0 as "the child
changed state" sees si_signo 0 and si_pid 0 instead.

kernel_waitid_prepare() turns an O_NONBLOCK pidfd into WNOHANG in
wo->wo_flags. kernel_waitid() then maps the resulting 0 return to
-EAGAIN when the caller did not ask for WNOHANG itself, as added in
commit ba7d25f3dff6 ("exit: support non-blocking pidfds").
io_waitid() uses kernel_waitid_prepare() and __do_wait() directly and
does not do that mapping.

Do the same check in io_waitid() before completing the request. Only
the inline path needs it: with WNOHANG set, __do_wait() never returns
-ERESTARTSYS, so such a request is never armed on the wait queue.

Reproduced on x86_64 under QEMU: with a PIDFD_NONBLOCK pidfd of a
running child and options = WEXITED, waitid(2) fails with -EAGAIN and
IORING_OP_WAITID completed with res 0 before the change; it completes
with res -EAGAIN after it.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Assisted-by: LLM
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Link: https://patch.msgid.link/20261018025824.799245-1-nickolai@csail.mit.edu
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/waitid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 172cf770b29b..986fb46639e8 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -368,6 +369,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
-- 
2.55.0

