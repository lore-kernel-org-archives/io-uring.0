Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993502;
	b=vr5wuWiiULCnxz0RyPiX8URRuK2+qrxJHFtE5o2i54rMdHFf93Y1xFEApXwTQXebDyXb
	 pZUYFjG5790rzUYVhfcQUySPd+iQOm5ahS4Csk6K8NIovOiBmmrkHunUJsA5e83OZ3Eo4
	 LAIMzpiRoTxU9FPSheMLVlVJ0pWMCITtQ3XRHUDqZwWs2H1MZPGV4KakZMHMXOa8PF0TG
	 KPpv25A8MuiPxtbR0qHcXsL+7d+sY7zTYfMVfN6WJlahb8icM/lxIMEj21jysWlzzXstv
	 jLSPjSdLF+XxGUSXGTlBGEAD/stKQLUDmciBpjSLIKb9OPIizm7Mf0F/r7N5MFZWqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bWPZViBrK1109TqKespIiED5jgPw63r5QMNCtbTi/y4=;
	b=wtoGPsN2TBodRoCTPPSnvMwrCE/ps5zljMZ2/Zz8chMCEzKHef2fzcHEN8mFNoaof6xj
	 cMdg6k4XhA+3tYrl1v4HSaVqnWTumMUYMcYArxkbV5QRDHWnFvzPyucJiMLEDBgJBYZGy
	 0nKUQ8xyzpplh7ZkWFcqiDN4nJHE4rFRifTWVg87IKl6q7C3boMWOnqfu3JbQntbQ6Hh0
	 C6BpqGtZGdEeYELmVQEqn2X9ZmEkH0KibnkMWXATCN0eNwz5XFL74yJH998F9QlhpGYj8
	 SdpkMF8IT6eNaewtJUp9MAos3wUvLqo/Ih01FCVYAZDE1O7wQ9LNvnUnzPjW5xNsSXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im1BehSF;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECF75606A31A
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 12:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECF75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Im1BehSF
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo423744f8f.0
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 04:51:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993500; x=1797598300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bWPZViBrK1109TqKespIiED5jgPw63r5QMNCtbTi/y4=;
        b=Im1BehSFJqZTpILSc5vMYbyD8tlQpZt1KwztoDfDDipiPlG9qwYq6UBWxjgBdf7faA
         fbtw6X2vdo53Tr9wIx7mewaKZAm9W10ZOZWOn+ku+EuzUGUYxwyob2w8S1kKXwNmiQR1
         MwcxLTJd7vkDEOjFRuLIdrslQsOHS/gZep3+kwJ5eV89FSup5MOHHQ66FN4YPf3BsZtn
         VAR6BkmOCzQLICKotQa/aP5Q+uvqIfl06YhUfW2qyPcZHapRv1T1EbZgYw5EKEBAUKFa
         XU7raeiAj5leOvvDWzhXV3Ko3FgddU9e6KzAGmuLi3nmQS/m6NK4nvk8ZhD0bC0XHw9h
         W8tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993500; x=1797598300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWPZViBrK1109TqKespIiED5jgPw63r5QMNCtbTi/y4=;
        b=QlxR8l55+Pk7RkSpV4dbxFEliW08bfmUNiK1Mqh8CY8YHAb/Ame4GhQlQJiP1BWAgP
         wRynUlNrsvEx5p5n1LtTjDq9TQNv9ddatVUXJJnTJgq7gUEwIck9mStoCLa+aj6cOiRE
         vY2KrVInQv1TI1oaPVIr4Fmd+mVUOwSJ/kw/Ve/e4f7ZOvVl/AyuWNNahepc3MESDjPh
         ZfyFuu/z+jH+gQaURanhm2qF500x93WnKJ6xmLWsh5FoJF8KgZKW2qbfVgHtd9RiuTpm
         5/HAFJHV3dPeyZo7HhqqVZpUoQlYd2r5yPwhUYjKQHqm4pModE3/8jT+2nEdM5XCebt2
         HHjA==
X-Gm-Message-State: AB4q+uELUZk5a4UA0XgXevbsefQ7b2d08126rqXZr2LJgdSWwrCJt5kw
	LWQ15YRU7FBoxrAy8yVkXyXTWyxE1fCEfPMfyevo5bI/ihr8+BaQwTwDVsm20g==
X-Gm-Gg: AZFdTZfSHcOEjscTJ6J+MP+dRTmfXX0BHlymC9EopO5b7xCyyhxdKbQa4bG017/UFRv
	Vhk+w1IFEjyzPNqZh13Jzi2fNJmWFLyMRe0M5aSPSHs0H8lnFYrI2P5z1LUfRrgzxEqKkAd16Sk
	Q6fRZONyuXB8hZJu8+LKz6k1GvwZxLl/TtLReWB8pH01PeocoRSi7VJQ+RRKy+3pyuG0dsaBQAb
	iUalIa/Twt9Pcj624KHarr2n9R2FU0kN1c1fwBVM+C7LcdLCu8HDqiLUnRmKXYEHefwG3WPxDf2
	YgyG8TqN+u9xSVr/Qg6AOzQiO5A0pIxr9nWctvruS2JcbeZi6/2i08AnRAVk0mfxrgjQSwrM0n3
	9i/JOHkY0/D8gJTekbKVAOe9+uTxrVFh/7ATM3pxpT3KMrqPYbCCPKaj+By1PfPtk2mfJUrOvGR
	kZgfTZa3BXlAH7lvOEvY+Y1gEqNCid84pi2GFujeSTS2fJW4BSsy8VFayywrS8EWfZbsxJcRu8W
	acuVAtE0dUCYVO99fg+RB4DoC1E0lIG+u3qEzf4/rl6RhHUWJSZigjUaH0rOpuqqTCgespvYYm3
	Mt2Mn3EfX7GyOFrWhtAbWz/Ec9tQQ2DoMPfuCfEBTulDK4OtgdX+twB+9uIms6LxRnYf2tBLSRP
	Xj+I9y9Rcengbatkj3Vx/0NHa6ON6FHywlC0ZUcGiPepJSxid2+hw
X-Received: by 2002:adf:ef91:0:b0:4a7:9630:7b36 with SMTP id ffacd0b85a97d-4e39af2ad63mr2533001f8f.21.1796993500272;
        Fri, 11 Dec 2026 04:51:40 -0800 (PST)
Received: from 127.mynet ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342534683sm5294595f8f.41.2026.12.11.04.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:51:39 -0800 (PST)
From: Pavel Begunkov <asml.silence@gmail.com>
To: io-uring@vger.kernel.org
Cc: asml.silence@gmail.com,
	axboe@kernel.dk,
	phongforwork06@gmail.com
Subject: [PATCH 1/1] io_uring/bpf-ops: don't allow program reuse
Date: Fri, 11 Dec 2026 12:51:32 +0000
Message-ID: <441205d0bc4fd8ea3951ad517315fd9405b07cb5.1796993292.git.asml.silence@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Attaching a struct ops to multiple rings is already explicitly rejected.
Tighten it up and don't allow reusing after unregistration until proper
sharing is implemented as it causes problems with links. I.e. closing a
link for an older ring unregisters the bpf-ops for a latter ring.

Cc: stable@vger.kernel.org
Reported-by: Tuan Phong <phongforwork06@gmail.com>
Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Link: https://lore.kernel.org/io-uring/2c7c4e57-a4b2-4149-9b18-b35efe906d30@gmail.com/T/#m0b48e639bcba144594021a3720b96b57acce4d14
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
---
 io_uring/bpf-ops.c | 3 +++
 io_uring/bpf-ops.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 5e1f948f9cad..4d12012f92fa 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -193,7 +193,10 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
 		return -EBUSY;
 	if (WARN_ON_ONCE(!ops->loop_step))
 		return -EINVAL;
+	if (ops->used)
+		return -EBUSY;
 
+	ops->used = true;
 	ops->priv = ctx;
 	ctx->bpf_ops = ops;
 	ctx->loop_step = ops->loop_step;
diff --git a/io_uring/bpf-ops.h b/io_uring/bpf-ops.h
index 0b6d7894915e..24fe534e2fc7 100644
--- a/io_uring/bpf-ops.h
+++ b/io_uring/bpf-ops.h
@@ -14,6 +14,7 @@ struct io_uring_bpf_ops {
 	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
 
 	__u32 ring_fd;
+	bool used;
 	void *priv;
 };
 
-- 
2.56.1

