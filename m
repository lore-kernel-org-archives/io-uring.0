Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255005;
	b=KDyeH4ew3AbB2Oxiv1BF/sXx4z9iHd0e6nIUBLkI9gh3R3FVPeb/ZKBmwqMgR4I6DVic
	 RUpfedxxTdT2dhLY31UvsYSvtCuIeyBEXEkj2w7FB6mPzwC7zeV+gCPG/9Dd+y91uP2g2
	 PAyQvzLLFq/ATQDvkH94sXUAsc+lAMa0xpLwX4WoUXTVM1MbdcR1JTC41zKeILHYIfMoW
	 /W0qLA1HrNsjSMo4mEceemKOSCmvY+sjLzw0DuV1V5DzoWzqbwXcYAf+qd8vu32meelEI
	 5BiSe+VjkwlB/ba1sO7l7lx0zqDd1ym4Y0OqSqwERHGLyi5U7qtdXAiPdwoRLXEz22w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EeaTuCG34dG+lsHmFlldJUjqungYst7yzVT6sJqbcig=;
	b=A9p+5gr1GreudEle/Qs3Cu3iRBmhJndwHqxvvanzkkaKC5wIPdUIc8fNxqCtXK+zAfNZ
	 2INTUI8QSUHMV0GZPA46CHPq29te01vmyUJ0gWApB0XklEuEQgo6jpKsonNMfCxAussKh
	 GMthiN8KIk/ZoSAkT3IEYmjMpyODrUs019hfTuXEqP1+rdLOOP7nSWA3PgtifOnmQjGSR
	 LnFNDfqg3Hv6QIGbuDRI+CotSp710VDAAeEpjPZER51uyNEOvYNyyVxonTRl0ftb1VefD
	 t8HNQOv6KdQ8mFJ26hD1FQgsmRvlJv/WLM14hYc32QnlPpRLPygR6jV4PI5RyVECrgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QYDLvCpG;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC13606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC13606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QYDLvCpG
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57309bd40b1so2179632b6e.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255004; x=1798859804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeaTuCG34dG+lsHmFlldJUjqungYst7yzVT6sJqbcig=;
        b=QYDLvCpGJDwO4lLcq2mDr0vCqKCenJcdqJlnGCK+uYuTpg54etUjR5ebmu34SwE7Uz
         +LITxZ6v1IQvRFJjrHLgkN0OpKnBwscnKwe3zDW+nmWWS18M7TSK6AIovJ0WRhJvlWtN
         1WiFEA2Su/2wcSF3etfG1/lIo/iYiO0ZjFX9zbstDup/vkZaGJYIIGFyp06eci8q8pcT
         860JP01wjXDR/4HIR7Lsd1es7MVX9O2afQVvtF8dR9TV2tz1NdhA4Jztl5MaZyWlb7rr
         uRNNYewhId6MU200AD1RlnWj9MxUg1AQu7De42vHzhFbtDbLVxbAOdgJnTj2asodcP3U
         Ahsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255004; x=1798859804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EeaTuCG34dG+lsHmFlldJUjqungYst7yzVT6sJqbcig=;
        b=V6rmWQ7ChTccWumT/WYOXc7V6gYeof2pBPRcSznikoyEX2YEKADbJb11TykIcyinRj
         I3zMrwpYwbqvp72ILV2SGxCDuCwACNemZS7LkTbWuf/iMCQJlZv4LC8aiovP8O+XVsIH
         qk6rdf0jB6Rh/pi2lXhq4peAJ6mdcPZzvIEQUs2Uf44vH6Qfe5BD+nT6I2XLLjvwoz4F
         B18M3bcSwiyjTA2xpcYwfY2wdT/Xkpxvnm/jP+3FFiqErKegK94LpILnQWIQflqRe/BG
         R5WIdHfio6Vkwf5PsSXSOSON8G0kcDGgmgJ9DA2oHI1AJcL9z7hqeG7K34v05UeCdigM
         dEUA==
X-Gm-Message-State: AB4q+uFC4P++QDSDMqcBY7rFPZiRiT/4BEmAWGcmjpfknJFG8Iz4xyB3
	QNMIj8+g6Df50s3RgiraqWquDbMHYpl0Miv7Wm0p0dME3LTSSmOCylzkUb19qb10P5o=
X-Gm-Gg: AZFdTZfD1JwAsC04gTkHvpcwPDWqiy7/DXbVo+ZZgLlNbpYV9sMcsryCVO1b/0gPe/o
	+Xr8vR8VHhdTv/oIR7fCEvTMzK+djnKMvG/7zkG3OEYW/qNXj/U+mUZkQIxhlRCbltmE0Pz5a8o
	1i/OQBzr3e/oCM8WyPSXo3zzumJEbihyOJwtNyyNFOn6yQnv5dc8/O7YYgAF0UlJN2hOWLQ9pFJ
	cAkqqck3w6CBW+5Pei4A3rj5mW+gpJ7EAmxKGVnkIfahGZj46rZP3lGG/mvARONA73je8tQVDsR
	xf1ZADT/sEQEp/2ZjtO/O4gjFsPGCbCcHYfeaI1RA4/jg1N4DXzPpfe1CWp/S2lltST9qe1R0BA
	4DSeWr4R2pugxgOdFZlSU0Fg+VwSKz9Rlc64HR2SUxYPFOEY+2fvSmiEnL7DCTb3RRS41qf+/a5
	3BW7ytqj5wPrr10OQmTP/y00Gw10PUn3QR5KHkAaE8IOe0Tt0MItUA1SlW/DswkltVNWk0rksbi
	RxKCKcApThruY4JYSBZYjt9hiSZ1u9vvMQ84czZorYpmCASgoB5ekbwcR/Bsp9DXR0cTwm9AMgM
	IZyg60hXIgpLFy4vig585BMau9Q88X4z6IqwRLzeM+DfQXen5ABkD7TlHHnlscCBR2LqWH/Rl7F
	60z6v27wLsEsSCiLo/Xn0e5NdEeUckEFrJZDAuFZpr9ea3HbFsR+4nKbMSQ==
X-Received: by 2002:a05:6809:22d3:20b0:58b:eb53:cb79 with SMTP id 5614622812f47-58beb53d310mr4521250b6e.66.1798255004411;
        Fri, 25 Dec 2026 19:16:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 2/4] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:16:36 +0000
Message-ID: <20261226031638.3146773-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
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

Commit 3a3bc24f5a20461cf439a48310acc65b66dabf95 upstream.

On a compat ring, a retried IORING_OP_SENDMSG or IORING_OP_SENDMSG_ZC
with a control message can fail with -EINVAL.

The compat cmsg conversion in ____sys_sendmsg() replaces msg_controllen
with the native length, 24 instead of 16 for one SCM_RIGHTS fd. On a
retry, io_uring restores msg_control but not msg_controllen, so the
conversion runs past the end of the user's control buffer.

Save msg_controllen before each attempt and restore it after.

Fixes: cac9e4418f4c ("io_uring/net: save msghdr->msg_control for retries")
Fixes: 4fe82aedeb8a ("io_uring/net: restore msg_control on sendzc retry")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-2-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has a separate io_sendmsg_zc(), save and restore
msg_controllen there]
---
 io_uring/net.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 4f4a386d6a33..ce0627f3fdb0 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -413,6 +413,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -440,7 +441,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	if (flags & MSG_WAITALL)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
+	controllen = kmsg->msg.msg_controllen;
+
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1291,6 +1296,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	io_notif_set_extended(sr->notif);
@@ -1323,7 +1329,10 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_ubuf = &io_notif_to_data(sr->notif)->uarg;
 	kmsg->msg.sg_from_iter = io_sg_from_iter_iovec;
+	controllen = kmsg->msg.msg_controllen;
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (unlikely(ret < min_ret)) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
-- 
2.55.0

