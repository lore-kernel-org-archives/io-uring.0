Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254928;
	b=AudFwR1uq1Wyq9RQv/S5fiG7ss0UD1xx9WM/Pu1ndwBVnNiDkyyfyX3Hqr9wQ3pDBugE
	 vvRLBHWCp6l1iwzFNBm/kar1i0I3GHcF3yfv3sJMyLnCd3cCiisk+mlMAht9rVGbSkMsW
	 csxk8Gk6xUx9NLBRoIzruSxz5GeAa5ftqNOUnwvYXQzcsQw0oOGEPjpKFMokoY86Fsnzs
	 GEizP/DTxFPVs5kKz1BlU6Sdb7BwVfIau43bAqJObjP0YuTZH+TmZ61aHtW1hUbm4w2hn
	 w7C1sFdFMEfISE/BzUaCReZTozwQBLiOkwU3DVmw1YNrNJPkWGYGBYgE8mifP5YXhDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2WK+6SX9jHyboMFhnftM60/GIras31TFxNXRNFM3C/E=;
	b=18WmVCaUC5z86C19VzJngJtgKyVFDJobN+JfwLJdgV3OGIpADovmzCL16vWvP2Z6Qf2h
	 oe6JHeNs4IPlkx3R3wLLas69UhqPNH0vIwyONBxQCmfhruqG4Gap8a8s0SYyZ4+QHdAX/
	 F0cKhPtALF97DsuCw1QTkgCbxeWC+o4HMMQQmiFrNw9BJwQDpjz1Kjpu7zfECfVoBQCHD
	 qzvwrXREp0IdidoE4/mf5MHdsQvBNEUoBIt8qK341MDbgQLTXvTfrEd7nBUOh20vaU2u5
	 Qklw9d8onFMtPbEmb1NiIK3rVQL8p3b+tQxOvSR6CXdETCoT1nXacDVlE+z8h8PV8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jJoJIHDQ;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8414C606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8414C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jJoJIHDQ
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-734e9f2ab98so2333651eaf.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254927; x=1798859727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2WK+6SX9jHyboMFhnftM60/GIras31TFxNXRNFM3C/E=;
        b=jJoJIHDQYlIJfV7k0G5tuJUDIJ3LJaV9RIV9W8ec1dj4tXNfu+9N5Fx78LrYAZkF3N
         mviHIwnNL1he1htFqiAUl0F8+ishV+Hv/LNMen34lo3sMqLDko3ErC7OJKIBFK/HFko4
         BrRvUok5RIhC0zQwFLOuOvKWi5HvStvJh86113zsUO2hi9fXiEXuzkib/D5WxaqAb1GZ
         GrxCiYTpwZSogVND+QxR7YwVf7WXMVRKqCZeGWz0FiA+gjBK/IH+mZdHI+57onu4efKM
         ZGNmQTXgRck4S95dGfovOsKPWlBcd4rSrGk+f4G9vzUTxPEVM3ePTUbbCTeXkNgv/wVc
         xa3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254927; x=1798859727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2WK+6SX9jHyboMFhnftM60/GIras31TFxNXRNFM3C/E=;
        b=tg/Ted9VDoa9RPfVtfRVj+XmugFDXT+J1xDW1Tt+6YxXxmrffiEPMbIE6DSNeXpYJR
         36f6tn2govlJzJISVnYS2JxAnP5vh6FWO03PP6lX8n31l9RhV4zfhWXx13qxwG26r92D
         vSaFdYtppo9IMGqVBUuOT1yiI3OUGkCj7hgs8SJFlcYWO6bIdIJenz9xeWi/QhCRbZHR
         8pzeZFtIjDkOVxO9cC9Fs1uN+9DJVT6m1nC0bLMwsvCk7TP/4lWs0GpcRCh7H04IMhAD
         Q8L3gcT2DGb0KPouhJLXPw5bZHK1pJJX/XTA0GatvVqy7PFsiv+KN/sltbI9xUvYh7Bl
         w8GA==
X-Gm-Message-State: AB4q+uGFw09kT3KAiKo3WMPfpkYnoy1ufPciqvOadrdOSAZc2iqHKkyT
	4M9/Esp923jFc4HjGfCdv3ItYRH6/xGJEyTkEjXLvOgREVILw0EplBpwthmI+B67ziiyLAbuBqO
	GMFQu1XM=
X-Gm-Gg: AZFdTZc+w/tRwyFEgdqpChu9WI8napbhtnZkFiNll/gK6v7g/4PaPSA7MHX/OiYlCBB
	lt6db+TFWc9QfXl9axs7RUPfb/W1XPOSZWWBF9NBsBdxeIQ8cN53o702oDWwW+MxVF3EUFFNSse
	JSJfXJ78puj5r037LPNZ2ka0C+EHNUmInzPHAsPKzwU/5CiCJpj5pM3adHEUSDPb2vsuWfseOBA
	rMq5VMaQGqaK4hMC3wIt3irCg5TVnDyfdMUraQNjpI/CXZPz4SQ7ZzgZxaObY7qz1m+3xxL78YK
	StDzMZb8mEz1YPwcNZnk2NyTrmpirTfKbNjx2Suf/lOA0S4+oMITWAv/PZBYaBE/nFGQN0QPXee
	I2illgDZyfOSb+Md/06qg1vnav0kgysz3vOBaLO+EBEzjgYGlpm+eowbhQ0s5R5b1NI7SqTTMKH
	QxCzpnVrFyqC8MXTPqnT9w4gcHudrB5xNuR2Wg87DO/DuHiz/soSTf+6dkYSyHpiNeWdNLAKJOO
	FiIeWpIfbKQ1FsqqSIytsTC9rx4gaEAU3BbeGgKOqd0P6MxmBgHvEBKs5IzKImH1X6+e43idBcI
	0R1WUXxztfkTQGVaLJfKhh8Dq+ch28Pid8N1N27CQPNDpjn0DsgpKBimC8YFRNWDWVX4PDlx40w
	u1Sf/02Mekhrbj/LxXsfmYBcr5yraOt43mwv+ymqY9FGDqV0NwkSkOIDd+w==
X-Received: by 2002:a05:6820:6ac3:b0:71b:8dd:7e8c with SMTP id 006d021491bc7-73ac3e101ebmr10600947eaf.28.1798254927582;
        Fri, 25 Dec 2026 19:15:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 02/17] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:15:04 +0000
Message-ID: <20261226031519.3145372-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
[axboe: 6.18 has io_sendmsg_zc() as a separate function, restore
msg_controllen there]
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 3336b3a08501..a0be9d52ad0a 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -567,6 +567,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -585,8 +586,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1607,6 +1611,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	if (req->flags & REQ_F_IMPORT_BUFFER) {
@@ -1640,7 +1645,10 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_control_user = sr->msg_control;
 	kmsg->msg.msg_ubuf = &io_notif_to_data(sr->notif)->uarg;
+	controllen = kmsg->msg.msg_controllen;
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (unlikely(ret < min_ret)) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
-- 
2.55.0

