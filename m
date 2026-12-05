Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467744;
	b=pfWURNxh2PHs9iHPmDGPC0RMtRmF0mxFSc3TccMSOjI4T0CsfpnTH6noLhbxAnqkh5aG
	 g9aV0lQ/9xcbGTmnMx1nat5O1FvRY2nE0QjkNw5h3XzhMRzDhwepY0vsGyz3Odt6m5j4i
	 UjDLqhQK68cjNoiJ/rRIPa3aMyUdheDyqiQPQd1xeSWFwkMyVJvlBM1Mj8q7Y4WK0LDHy
	 kgoxxGS/gMWptl58vZ1DsOCGemuK1D5ViIWd6Wq/NjC90X/gGY4DIQW0xTH3Q7Ry74j8S
	 yVRj59cP3gjJJnY/zSB/G+LHB/E14sXTYAWn3+wc/p+z9s5ROGY9cqX0ewRWeg8Bx4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
	b=Cr7hXPosioCg5gaJMsuROKQa0vfbTom7vrYdbK784Ozr+05s2NLAZvS/zInH3CvkuV47
	 qonWKLA6g9la04HXvKo9aupwI96ujq1XpAT2Vj1HqBw2lAmHIxrxdHYncbrGY/9wWbH1n
	 /9pQQy1l8W+15OcxQhJTB/gPbZdFaEPtnMWFMpF/4TTBCYNPrUfmxF9Gtps7+QEJsg2IZ
	 +JUHjpJsOFdmXKHr0wSwlDU5ChxzxSkonZ3ksa9FhKjxzNtvm3fTmHzXu2sabFhRpaTVr
	 /epx9mfTDSuvdMCTFbesQDBEu+PdFfOaW7vAUlfXnxMpuIXoPX1clURVMbLqHvtewLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfhwwjtB;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBE9606A685
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 10:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBE9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfhwwjtB
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so2469118eec.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 02:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467743; x=1797072543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
        b=yfhwwjtBHn+qVBQfr+coYFXj5UgMYSPvneFOJP32SwDg7o6c9MoF+JI+gdqclUkfqT
         l7mvbFbDzAwfKBsj1I+NlGpqvk6FtEhM1z50m7di6MD1pEHnG//SiIoWRSlD+s5jlX7V
         kfHpgoKfyf1GLGyjqNr0cqYdWvCy3OELBFwzG+Vekr6dayT8w9Kt9DfNvjvzQbz0J4YQ
         qYBnSKVGjtU0wfy8kZGvcZE2bKy5UfprfygMo2hReIy+Tp+n/1sT5n8TvdOYbVTOdLbx
         DDPKjBkws+X8r4OyqqQN8krKaUo/OJmUNvCQc+42kjPtbHbYW1nOEliqMgupoIyhNn4n
         ayvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467743; x=1797072543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
        b=uJ1fwNF2CEiz60Y0wyMM1RZ3BM0osv6TTVXuSRWUiTpGl2vCN+o9aQYMTQ9MfAXTAW
         cgknUrUS80HHBxxq5SrStHciY4CBSLQNQgt/jIMhpF8l91kxWKtxtAhsYA0MRfIBWTHt
         PWwB3PEuEUYdtlV5+Lfc7ZbWL60syppRLRYQe2yFOWNgiTa7xjZDsGg344dvNNddaRvH
         5Fb0mixKymPBpNSEjn5MdY7FwR3T0Mcmxy1uO/0XOwPkTnhDObKu1CsprI8kikS576jv
         d568R1hNhIbjZUAmIMMuhULenFdRud+cwuslBYmCHzPZuB4FAjRDz/M8210dNiQ9TEQO
         C+MA==
X-Forwarded-Encrypted: i=1; AL+hErGSSpe9U+2Dxp/md5JfQ5DlLhn27Pni9GfNKRtzwy5GrvlfcI6v9GT0FV0BqaS24D10Xmjy4pAiRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9ExYdcI/Nx8qNn9jirqRm6mV325s7UyYWeohY4Jir99Mu48WlP
	n5iQV4QbkiEEvApyvK8UNGNXvtykFNv5mj5O33Nr2CLsgCvNm0m2hAxT
X-Gm-Gg: AZFdTZem5DbNNe53z7K/V9VQ2YviMhkhGtmxnJgjIvR4C7w8ObxB/HbXPl8YlviGgsf
	L87WV/9tIrxw6a89uAc/LKCr1vwRkhdGiSdKRDcNXsdCXUso46w/iTf1UaudiD4Q41c1yGU6ORg
	8f2X1MsFuUKHW5Imwmw3qS1jSeR06F7p9nZznG4dKfAMBstnQDS2j6rm4ZnI1OBMm+HZ9vNcp/g
	MJ7C9gaz+P0wVR6dYMLoij9mq/PBy9et25KoFKyxsw+HdzISVs6w7/mqmbIi5ECIBLK3xBmRjbh
	0TWJMmdNHqpnva9G2rtk34yd1hECle7ggOY9nGzZoiwz1Ls2B5DVifWY0QVc0mO1mRy/P2YcEuD
	30wC2DucKlcxky5GfYzRxJVedEYhndIgpsVARNI/xxsj93hU2y+IgwgeV3aF82RmsEuNm5gH8D3
	G4g5YuD2uoaCJzZim3bOqg69Wsvqn+0Td9gQx1xOgf+M1RDA6umLWKP8bJvUVmV6L/D3tNzW0sP
	3JI9cMoESOeKU+Gkw1dUKnvCC+U6oDBiH8DfIuM+wEwmu8qfGgFGPgV5ndI3a7lKe2FA5s19zRS
	LVXTQiu3iiufpsubi3reIAYteLTHq2l78ZJrRdKuZ5yYfqLwQCYacUpVoUwYCcod0g==
X-Received: by 2002:a05:7301:d80e:10b0:386:c666:ec45 with SMTP id 5a478bee46e88-387520b0361mr4515274eec.12.1796467743225;
        Sat, 05 Dec 2026 02:49:03 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:02 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat,  5 Dec 2026 10:48:53 +0000
Message-ID: <20261205104854.1207958-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b772ce..0976e25b9d80 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -549,6 +549,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -567,8 +568,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1602,8 +1606,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		kmsg->msg.msg_flags = msg_flags;
 		ret = sock_sendmsg(sock, &kmsg->msg);
 	} else {
+		size_t controllen = kmsg->msg.msg_controllen;
+
 		kmsg->msg.msg_control_user = sr->msg_control;
 		ret = __sys_sendmsg_sock(sock, &kmsg->msg, msg_flags);
+		/* compat cmsg conversion changes it, restore it for a retry */
+		kmsg->msg.msg_controllen = controllen;
 	}
 
 	if (unlikely(ret < min_ret)) {
-- 
2.53.0

