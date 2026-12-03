Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301509;
	b=400ZhGo8kkP7yCUmNAo+nxYncu3m497cEUcBmQa9yS9Sj1J/+hqX7i3bXNdATGc2hXOG
	 SP91yB9edsXEDanPhzGEXxJDT2zx3NAdaz2Xk7BviS/h1AVFB7fCjpBrJbQL3pIO5/Fvo
	 IKfxHzv6/n6zDYLmhHaPP+i37f/TG1ocDtXIUjvxib15KrK28CFcJwYB+WGA2rmgEN0im
	 f1GjDjg5XjJmRTsp5Pm8PKGxaQz/Mn+IQUptHE+EzaLt2ZNoYJZnR0O1ps3TKwNG7HQK+
	 ueI0Vy0EYqoPqKMO5R/zw97UWUgCrulS1LwhJfMq7Qby5VfMhVJAbuXdFujkzDsb+uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=EuIRIQT3yBsr6gK5pMm1fsrRHuUe5U5h1vmCoenfnSg=;
	b=CmBT9VBp83REMIHaRbcjGJgGNbt6wxI7k5eeIlyPOuHD7wuz7vYYxgwmig9ENFY0lUsT
	 ujNcfZx4fd68L4zATF0+ktzPkbAafJdU3WjoXiJhcDL3Z2RZDyBKNLgE4GMD8jAVjTgEG
	 Yg9eiO+mVFzDlaY5TbSrZQPrXZNOsQ4tokdER50eFSmJcnbzxmsjqMR6C84jjtn0CGHXc
	 q5E6LdYsDjPM8ghZAO6tcFP35OWHEMccy5Er3r+WYsWq1zacq1pb3aMM/o5GTk83ZcvSv
	 LfKyFm/UESFh/SMsW34E8MG+nvXAXnwVz5sIadG0+kCFgQ5yc8MJZg9BG5lmexAK0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03Ztd3QP;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBE2606A334
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 12:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CBE2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03Ztd3QP
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so75134285e9.2
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 04:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301508; x=1796906308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EuIRIQT3yBsr6gK5pMm1fsrRHuUe5U5h1vmCoenfnSg=;
        b=03Ztd3QPjee4A0Ss/AjydmJZ8JLonu6z7gvZL35CPW3dJDAx5HaPgDKtec094uMxb0
         0tOCnnq+eT5tYJBuRxN818WLVejQSMTXfFWWi8lVyp4nMcpDfnTj0x76f7OCwbK+axZZ
         KqGZGrpkI7jS0gVmMlocla946Oa5XMVJStzQGCyUQtbP8hEenoeY2ZGXX2WYyH5/RzLZ
         IegmsTMSuKFrSn4RqXcWPgHX5+7SVWY65pt+bEneTaJI0geq2Ty+tMvGXqn71aWja/zV
         ObdE3Wl3L5kbJnCEZRk3af7/0CsRFl35lirP4+IMef71a3rjfIkVP2JwQIj9YEA9Upij
         /fPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301508; x=1796906308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EuIRIQT3yBsr6gK5pMm1fsrRHuUe5U5h1vmCoenfnSg=;
        b=DPD9EEf6JbHXi2unMimwDnrJVqpj8ZnlBewfTi6ajX5Pgf5S9r9U423zYEQIJJYGRn
         UIhoeANUXZ53+dm3oidny4K0dhjYhrGVNjsl8/oqXhFZB+s8yB8UoNN2m0GLfP5ngskN
         JAZ+qoH1UFc8o5HqqklMKhlf9OxypELFzRh2FnqmZD+OOAMXDeT4M164hpGFBgZXWWB6
         3HTifjaSMmjEmyb0DjgSdm12iSCw7n5GNXQDYkgmv56yadFYLKWB2KLM/SkmZBcoehZb
         cCsoNBaw+NrrZOwH+MgZyXe2ty1iH6rvLryj1X0mUIoQzygG4yEIE1aTQeHfW/nJUprZ
         WGWA==
X-Gm-Message-State: APuU4Z9n55HZFH0A5B+8uohwPYvEq0LseJjC5TAQB4nIje7QesRSdSJI
	GSM1AlzmAMjyE6/SY0q7FVUdkHv/5X/f1oUb4G3kx+Ibul8h13IVqHSgD5QQQA==
X-Gm-Gg: AZFdTZc3ToX6ghaT+Ck8bgm89dWUW5VEURYdJ8gA74qIzk7FV0lPJRy264tNzLZ6XE1
	EDoalZVjKiqfie98J/wuEo756X5cjxRC87B9LJGXsnSfeB7Kzxy5f5O08+PAgszJiO+0ckRKR5U
	zjBd1oevgrKfphXIoYGEp+m0gbHN1oddC2FPRFxJHTvV+PA+prEBKQEbBkqgW8ralJqncaNkdRc
	C/yLBnz9UyXuCvu669OALrfMQ8aqB/P7JzX/XGSABFelr+Umj+7J38PqMBmDWbMiyzWzvFJbotT
	E20+3mIA47ZgWppbpfGqBsUxsqpygxfXHUxF3v9/0oX0wBu+GiHzwOv88sqvDKGAEUB7o3S7CvC
	jR3k9UNkpnvbVdzgMqNTy3iwZkonaPvgrZ1jcyPDe0orBz3RoLoWXxaLW5h9DQNZGvNVXUkbDWs
	wSkMxNmCGSJcYlyO5g3wQO8fgOJx6SqeUnOf4q2fiM8sFj90xNtQFKklv/npZKKRz18m006RURv
	ZoOrAFgO+34vPSMpB2FBDqPNc0IZgY7bgra48hQBfURmZw/CChv5jEPtG0t0u5tzTElgDEMjF2N
	AnzaISRQPF5xz+/uCvXResVGEPc+6V/N/S+PNlHl0s/5DYVB34uI9aVi+kH2yfqRcIFnYqEEOZV
	7HknfTo3Ckr49TSYH/kwcUmqm/yqJmqc=
X-Received: by 2002:a05:600c:3e0e:b0:4bb:6a5a:783d with SMTP id 5b1f17b1804b1-4bb88929c63mr776333275e9.18.1796301507748;
        Thu, 03 Dec 2026 04:38:27 -0800 (PST)
Received: from 127.mynet ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f4bdsm67411805e9.9.2026.12.03.04.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:38:27 -0800 (PST)
From: Pavel Begunkov <asml.silence@gmail.com>
To: io-uring@vger.kernel.org
Cc: asml.silence@gmail.com,
	axboe@kernel.dk,
	netdev@vger.kernel.org
Subject: [PATCH io_uring v2 1/1] io_uring/zcrx: don't sync dma-bufs
Date: Thu,  3 Dec 2026 12:38:24 +0000
Message-ID: <8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com>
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

dma-bufs follow different synchronisation rules comparing to normal
memory, the user accessing it must use proper API like
DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
dma_sync_*() family of helpers.

Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
---
 io_uring/zcrx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 21e042b3ccb9..ed5e81434bd9 100644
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
2.56.1

