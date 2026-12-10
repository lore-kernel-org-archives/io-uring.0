Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861218;
	b=j+KqVdMRVRbFcaQhhXs3WrcQafqKLPw1gF5byfCtIxM7p+ospvQ8jXDSf5rrv/poqK1y
	 6hyk0uNe0P+7ny4oSnW+8iofJU0ToZzUFS1Zm13MbPCONADLfSMUTJKe91mW3VN3+cSZg
	 IMQTkJYbxXy9VJ0Irv1pdg253Wuh3SN29P9t7qdgdgoObItIPb10b7XeYYapU8LKsOUOH
	 /hWeB8rWCk1S8SWCuAHVxCSHE5Y+XRJmB2jIgIy7dPDbZby/sWpuhSegTCRF8/zqJ63+6
	 5dWDwycfLoxVoQ4xCHDmjtOERS3ombO0BBje04JaWesWBnLOsmY3A2VhIOLbhY3Rbbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=pdBBMHux5DgasUOyAp6aCyywFPpW+YRcNokW2+PiNe4=;
	b=h5QneKpFJ/PeDg3SNalI+gTlxp0gTyVGzvPR+8VVeXitWUKlpRhfqVcFKY0Wcd6GSmGy
	 I6KdqOSGE/0wjRDv2IvoA2LppUZs/iBocNBOsXkR+JkVUBc4pgcWP7dk7bOucwt+ntOtj
	 mO4LtmI1Oobt6mtqkMDsSzQ2yI1yOS9h68D0+9uePowPJAINbAYC6Cbb88PtAvkeUpp7e
	 qLun5cVAWdHzF/sM1+uCa3Gn5xiwuX+AL3La6ueREIwKMPyVzh8ypgptPAMfbLCtnEGGH
	 snLGrKSDlpKj+Xai+6EftkHz6MNIueTUpgv0Svhy2C+lye0MVe3SaeePmTIJB28c/iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qTnzqrTy;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D66606A329
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 00:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D66606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qTnzqrTy
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-18818daa3e7so234062c88.0
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 16:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796861217; x=1797466017; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pdBBMHux5DgasUOyAp6aCyywFPpW+YRcNokW2+PiNe4=;
        b=qTnzqrTy3MCqfRpmck/VDC0nUqlALBx84e0HRT3Ck1MtP/1qoj+JTqTz54fFVCUa5p
         tqX+5VHP0GfWudKz3w+W2bHPmVzEFpaiLp0pAEs3xYTJLTVEcAe1aD6FSP+SUVZPR2ft
         PzbamZzMHu2ddVrwSG/4iL/y65VLQiezXw1ggj/bQODcrryzXhiYxMBmt7VYv0ZQkWsY
         xBg4uteGwJs9FKj+8594nqKea/4KKf8m6BjYD/BxT4EcYdFhf7GQ9kBVolXB2ayNHrsf
         cK66RzGmITiAVMob7hpiqpQ+BTZTUZhDEIU1pTSvbNlQJHA9xvrIa/qQedDhCeoixs4T
         eqGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861217; x=1797466017;
        h=content-transfer-encoding:content-type:cc:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdBBMHux5DgasUOyAp6aCyywFPpW+YRcNokW2+PiNe4=;
        b=bP4EX61bq5YjnzihrTCTwQaLxDxmV/Fi4bQxB1OLJf9+3RUKf57yhTXv8INonoyGYS
         9icVUgSXvypeunAkvryzWMamJvE5L5z4/BgzAGm59HDYJxcSkbfBfRVDUOPQeoa1EoVZ
         u3YcbB5Pb5xAL3OODF+4kK+rWcNuzd3n3YBvkpeCtpvzMET1xJ2SA3dla4+dDiMoVMNs
         Ge5Iu8j6w75lnUEsQDgUmT6kpotS6XX++aOJfT3NQJbQ7uOTLOJvrvi9Ac6tuPw5kI/k
         S/BBEfkzV+ypJvaEsRoju5NUgm9eh5ngPMj+TR0x/QfoA6nef3vVq/9OamLpMIGdORAc
         J71Q==
X-Gm-Message-State: APuU4Z8UrVAge5PPKGEH6DLZkrf2dUBkMIHb7Tsjs3cKWbsvKG5CFKBw
	2S8gJ5OQfISGVMpNqJ7Fcd1OKBC4GlVFmzGVOI83buTXmZNr+FFAh6gMUrYIMpJoOgvh2NtYbIN
	s08j+ovzCEQ==
X-Gm-Gg: AZFdTZeUe6afJVwVwCuc91p37Ewi6sescx9fc/zp3TUeR7VVwv5w7mid8uhbxhwPgud
	fSDuo6GM7L3SUXAIAewzAdSwb7WsPd1y69BJ3U/2ysNg2fA4LJHWxXGZ0VJGSwyLNACQM42nu2c
	yWgIn6H5V8gsGr6Biwe8KyNNDctAoPjIjzma3YVFx+2EXnt2/bjYproagdGJ0shkGRxK39p11T6
	Gz7P129cRGscW537B+aVgkY2Re1jfGxh9RjbULpopuR/2rGq73r19gJ5Tfn/jHGh/xuWwjGaom+
	FSenPRv4U0tkiPQnvK3TBzPJ6tDxne71+hGYpi8qFdhGTNxThg35MjrUWTgQHufM3j2WY/pT2de
	2NvBMIdYCWy3rs9Wm9/57by3H4Exf5zEPz8vYNWojHRkI/NpKYPO3+dclr7eH4AcPDkuT2a9Ksh
	HwImPGnndDkrGAMJ84xvn1JXelOZQtlW2XH6z4LzMtXrinUG+k0CEj4EOgq3dubVMOrwRFBNVKO
	RLwfOvz0EByDug3HyGX9PwUdapfArH0d80xhEdkH+mUZRqFk2IzVwN+1pMv4kzxK5J9oK/rfdw+
	heaS/bnKAuY/DOgSljOLHReck9+ABFKCUDpv9r0BLsUgEmisEztdoRPa2a+FVLSBtrvoWh3dMXx
	MKa+LbaZq+hJwbXKyNzFrxe2RfMQ78vSQ/oKB6uZOU23I5Ko=
X-Received: by 2002:a05:701b:4249:20b0:1b5:a8b5:37e with SMTP id a92af1059eb24-1b606e3c271mr987749c88.11.1796861216530;
        Wed, 09 Dec 2026 16:06:56 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm10985271c88.13.2026.12.09.16.06.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 16:06:56 -0800 (PST)
Message-ID: <5765124d-ff7d-4de9-9564-949f2bbc1542@kernel.dk>
Date: Wed, 9 Dec 2026 17:06:55 -0700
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
Subject: [PATCH] io_uring/bpf-ops: only let the registering link unregister
Cc: Pavel Begunkov <asml.silence@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A struct_ops link stays attached to its map after the ring it was
registered with has gone away, as ring teardown only clears ops->priv.
The BPF core doesn't stop a second link from being created for the same
map, and bpf_io_reg() looks up ops->ring_fd again each time. If the fd
number has been reused for a new ring by then, the map gets registered
with that ring through the new link.

Store the registering link in the ops, and let bpf_io_unreg() only undo
a registration that was made by the link it's called for. Registrations
that aren't link based pass in a NULL link for both, and ring teardown
still ejects unconditionally.

Cc: stable@vger.kernel.org
Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Reported-and-Tested-by: Tuan Phong <phongforwork06@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index dfa93144b090..419a515a3a0d 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -180,7 +180,8 @@ static int bpf_io_init_member(const struct btf_type *t,
 	return 0;
 }
 
-static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
+static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
+			  struct bpf_link *link)
 {
 	if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
 		return -EOPNOTSUPP;
@@ -195,6 +196,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
 		return -EINVAL;
 
 	ops->priv = ctx;
+	ops->link = link;
 	ctx->bpf_ops = ops;
 	ctx->loop_step = ops->loop_step;
 	return 0;
@@ -214,7 +216,7 @@ static int bpf_io_reg(void *kdata, struct bpf_link *link)
 
 	scoped_guard(mutex, &io_bpf_ctrl_mutex) {
 		guard(mutex)(&ctx->uring_lock);
-		ret = io_install_bpf(ctx, ops);
+		ret = io_install_bpf(ctx, ops, link);
 	}
 
 	fput(file);
@@ -231,6 +233,7 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 		return;
 
 	ops->priv = NULL;
+	ops->link = NULL;
 	ctx->bpf_ops = NULL;
 	ctx->loop_step = NULL;
 }
@@ -241,6 +244,8 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	struct io_ring_ctx *ctx;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
+	if (ops->link != link)
+		return;
 	ctx = ops->priv;
 	if (ctx) {
 		guard(mutex)(&ctx->uring_lock);
diff --git a/io_uring/bpf-ops.h b/io_uring/bpf-ops.h
index 0b6d7894915e..0e27927ac860 100644
--- a/io_uring/bpf-ops.h
+++ b/io_uring/bpf-ops.h
@@ -10,11 +10,15 @@ enum {
 	IOU_REGION_SQ,
 };
 
+struct bpf_link;
+
 struct io_uring_bpf_ops {
 	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
 
 	__u32 ring_fd;
 	void *priv;
+	/* link that made the registration in ->priv, NULL if not link based */
+	struct bpf_link *link;
 };
 
 #ifdef CONFIG_IO_URING_BPF_OPS

-- 
Jens Axboe

