Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255021;
	b=AF3Tbe+IpaQjyjKwodE3qErbD1yI1sksk19w4TNW27uFBd+QxaB+NDOvdl7fqyDxv7S0
	 6mcZItyZ3FxhXjdWUglnKNm9ZipmedsKLXPvUBITgr+2okU753TbeFgFeXxoXqUXWfyc0
	 2ziOG2TLp5kGjpjrFvMGc/IP99qd6dnolZBEMITMg0K87odvhMmp6Vl+Mj06Cb3Y8ea/w
	 d0ow9jqfCAf14ypJ+flMlz/lJBTuY8PDHPjsFv5vwr5kjyB39uqFhucWQJ5F13ercHKiq
	 jmql8FLE4Qd+Pr2mKLjP0E+GRnVse05+vcxh3Z4EWJS6C75cJ0gv+arz8f3wCkG7uQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yoXoMg0IypPDQBGU9iPlwMykduawwz+zAbh9XQmDjss=;
	b=0MtZtWan+sKYAItUSzK/Cmnx4GwqX4hWMYFMGO+NXz9ytZA3ksTkTY9D6POl3blSkCGJ
	 lRYRlIB+3uD1+NFVZ8R3Thx46mRoHF+lLb6+6xjW0rZeqP55mtByMXb6tcMz/3Nt/yGqM
	 IzUPO7IlKg8ybmQA20VeefOSHgTtfk7IJHMLmKcFW02IR/e0cmBU6rhw+SJ2zAfAiinaJ
	 NVOjM/BvtUNSosit0lPObCYj2lUZKHafFxqKf0m4/CPWNfQWSbhSthzJRRwB5sF0TMBz+
	 5yJY01zlq7QOQnGHBMvxAtaB1pnxM0dNSCXRLnxoJTWwlGkeTlXmAwU1pAWfd5MPloA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FaAdLGtl;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02B8F606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02B8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FaAdLGtl
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-586294eefacso1589916b6e.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255020; x=1798859820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoXoMg0IypPDQBGU9iPlwMykduawwz+zAbh9XQmDjss=;
        b=FaAdLGtl5UblOCmGt5Ev76oX2Md617XXjdi7v+6N/wDscnMMPFWsMBIzYP9uRyqMnp
         vxwKwJjM+wcyjKsrUpa0kQaQXRr7vYQ4ddL6fL0FUNjX8ZOyWVW22whpWLh2XlZgaeBe
         tVHWA8K8v9/Xvb5arzEDkhaJlF3rtlQY02ffm5xpuY1oedP+PbSz1hgwS+r+Z/KA/AN8
         dwvu7MckJBo5pIGD6hI6vIAkFx/3zr2b2caEO2LK6dsEQLDNNgy3fwtQAABj7AeeNJj7
         TS2x+cImyI/ihq6yUOvVw+gbEhKSzWD6w2jg4nbj5vWybKR7cI8Q25474fzYla3cWe6u
         FRoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255020; x=1798859820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yoXoMg0IypPDQBGU9iPlwMykduawwz+zAbh9XQmDjss=;
        b=jf14r3aCAJjQ28rGHyr4yzdNfWaQokL8F9CmGxMXYe2qUTQ5i5vwIEWSHbcy/PTt9G
         8ypiHThxDtUK7CU9fXUhppTbtZUbrIH0DDbTyrQpjm8ScO1TJLqRDZvVKG/zDSWhFMhp
         sZTv5N4oGcG0o8EfdN0XFDsyfHZK3lrldRvsR3F8yLJ7qkzpJYWiicSZP3OyoE9fYygV
         5OOnHyj5oN5vL8ya0h+ebaVTUQYtw+dPav2vvG728ZQPN11LxjmLuddMo3beV3DlBIf+
         cgVU5MO+bL4xlh21+TisKTKr8qq/j+QtwaT1pIHQAKXGNSzKvFCdh7cgElXgg98Taiu5
         D23g==
X-Gm-Message-State: AB4q+uFPQm5Bf5TQbH231o5RC4cqN1MWcDN8aqXUFjYE7eJKIIrCBfDX
	gwVQ8ULKEgQAU5jTZAUZdsD9I4rMjJNo/mGXlbiP3CzqzC3fplT7C6Uk73QH/vHOD0w=
X-Gm-Gg: AZFdTZcCUUCKI4bv2pq+qps0A4QBMqjncAr614OgofFE1ja6qTN6EHtIPNkOlhv913I
	0wViCORXw5QW9eS8Rwpb3cP2FJIYZJI6wnBovsdRr4+VEh8lpbkQuMjRVUbTlTFHqPdBi7Bd3L+
	0tS0L5xgJOLm2joxFTADqROEEw02t18fl+ftdjhHSFDm0PEh1I0oXoOzFau+Tk+kVhRtwocRyNd
	XE8xJZkm6LLApfbaEOA4GsnBEOHzrSIQsmoG+jYi/NSZfJXZ7meC0fXlB4nKdAKpW3bjPgi7hGr
	XvIplEraJH5cXyo9JeU7cy1IwS8nYrgwf6jNG7SA8HcUTYsYtWaCCPgyv1QE1aaz/VTQmdl4O7z
	Itg46l6fVoePcaJ4ZSfx8FEF66y7hb1u0AJRXyKi2iz+FKuHi6g4lBS7EMqBvFHS2VBZWgOMtxA
	AeMSqccuXhc8abSdqQdMdxuaNLWAoDHCq9J6tdefJVFQDCTRXN38PkVz86/ItY7JUmYefrGhiOG
	3GIU6uGJI1mvN5n23wsO4f7eY46HH1eAK5ERwiPmnPUcXAN+DGbmktKDtIQtCwFkz1RDcrl4+Ki
	umRoWp4n4VBiEw0sdXXgH90eOwCMdPvnZckP8wWIgvPEyOMFKJjWkhVKsSy/3rebvpDtnK58R7t
	ss9ma3XXqfBPS0mG1QzvEBPI/ms0iLiKEjojoeSh6eDJ1smpqXZWzuYuuzw==
X-Received: by 2002:a05:6809:102:20b0:58c:98eb:aa31 with SMTP id 5614622812f47-58c98ebad1amr3482506b6e.52.1798255020081;
        Fri, 25 Dec 2026 19:17:00 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cacf9dsm15522647b6e.4.2026.12.25.19.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 1/3] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:16:48 +0000
Message-ID: <20261226031650.3147419-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031650.3147419-1-axboe@kernel.dk>
References: <20261226031650.3147419-1-axboe@kernel.dk>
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
[axboe: 6.1 has a separate io_sendmsg_zc(), save and restore
msg_controllen there]
---
 io_uring/net.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 4e06ecbf00ac..8af35aaf2114 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -385,6 +385,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -412,7 +413,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	if (flags & MSG_WAITALL)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
+	controllen = kmsg->msg.msg_controllen;
+
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1236,6 +1241,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr iomsg, *kmsg;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	sock = sock_from_file(req->file);
@@ -1266,7 +1272,10 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 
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

