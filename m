Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844046;
	b=bxUUYge+pDESg1Z2oHKQId/okJ+rPTp/YDlwrvcIHfhVHxbK0XklYuyYJ1DoZVIhNVAY
	 aWq3lf1bHlSOaSqnkarstUxxJRabW3afWrAXptQ84/XH5VsgTdY9Xxidi2vI2adCbGIgd
	 GwANtJM/xudn7hncowmOFp/XzO/+JU7RA4Es7+xkRCqF8cbnTatIJxRlbCAQjPIMM77eq
	 CO2FvVSF/lV4VEBDkphGEB7C8E1f5wC/uUuoGRX2k9TkXFGK8/tbA7nEdcBKCJyEMnwvh
	 KT46kuEMvHy6FKXkMyUsN5HGKmxoexo9F/PU+5hFv9HqS5hDpSJTyItiVor++18G5NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xmDckoFHMMrE2qWhTP7GOQv6EorBVG0pOel0LnbL6po=;
	b=TlWOyUFirnO6RDNc5Ts6Wl/s+rx4170GrbNx3Yi7bFLdRkALiw2cuqBK5Ri8XtPDmbDR
	 KfHXhIiNebznXY9znPB4g1h2r3xe1qHVS71YDJHNcrKnXP9HIx7MvSfNqBagxP5V8vQXR
	 TRmuzbKSy/cC5vRwriXYDD3LdHeOiH3Hz5jWOi5+TYW/u5T3mRCPoiglw4NLeiP+7o/5g
	 ayjTFznPYi5L02oTL/QGnRN4i6xIooXVDXi4BIgUdKfXnad2wlnXApMFmY7KCNi5D5yv3
	 XSIUS5AWMV9TeFxxqEtTCmifyztWBn1xQIuEeVA9ufOPNNaEihzzCus3Op3jQFweJqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vt8JXVrM;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3209A606A31A
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 19:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3209A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Vt8JXVrM
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-6df5e315bd1so1191873eaf.2
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 11:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796844044; x=1797448844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xmDckoFHMMrE2qWhTP7GOQv6EorBVG0pOel0LnbL6po=;
        b=Vt8JXVrMmSLiri92eJbY/O1jHBFxhpY6DUDJNAxk6b+dJukotHsjf1jPcFR9kAqXba
         /s1TUSrj+2PGhLpq+RQoGtisGL/Eux43UlGXO42VRlMKsI75/LHUmw0FKQzj+zEz5wlW
         ycgqc278x9lgwF/2oNRAs3gle28MMqQV5It5lprulV61uuau3x4i0Yb8Zxe+QwtSrXUO
         noV+71E7c2MVdMJtVTJJiLt8gQRRe8z9flPm+c3bzhU0Z/AxIHHipMwogE6OksyrY13s
         7HvxsAP2ObTeFguFqfOOdGfG6RaWgO/faqeq0odVV1r9VlcXrcNc9ucJjiw643qadZMy
         XlHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844044; x=1797448844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xmDckoFHMMrE2qWhTP7GOQv6EorBVG0pOel0LnbL6po=;
        b=qAIB3uo+pP6x9yEKNKbVaEbLC1RP0B3D+s0AkEN3VJb/s6bnTEnwmGVtZx2haPWtaT
         WiEEK/qgt2OyoXhrGJn9M69TKhVq1Q/pgquKRqLTUzURgeVXrv9SbG/YPIipFrMnof7i
         YW3OZMoKMP/slkkagvRc3mX3SEeMKjngJjB9/bg81V/zgFGOtsUdmMj4PWVvdBEVCCcF
         uAvBELTKqY28BNgrj6rZK7QOzQP6FIF5qqNFN1zSWmvevChkaBkmdg9NSrLgtdEg5UPe
         ziSsjFx8BcGA+SezxiwRNZ9IOoVVZTf9iztnCArRuhAMqwOsWONmbZ5F3HCN5ebS/Pdr
         cZfQ==
X-Forwarded-Encrypted: i=1; AL+hErEW0tfb6PP5mvio22YpuuVjpXjDIoeYSH+krK/3Q/gydsOh6iXPQgrGDBBhE3LUmqe0fQZwHP55Og==@vger.kernel.org
X-Gm-Message-State: APuU4Z8PXbFV04zGPbOZsZPHfGQS5vB2fGrtrBILqpNsVLDZukbiPQfE
	+09tf1EWR2PbqMY5Clp4H7+5QuWBn+xtkdRsauKEjiHw/Q8IMKcdD5Lfuybd2Ym+/kI=
X-Gm-Gg: AZFdTZfY9QjB4Tqts0aEXlb8yez9eHfH6rmk/QgRmm3uIkkcFXjKMzMVDy9Za5EI6N9
	JaxdBgSdJqMwIyYc1xvHCbXioraaiijFiqO3jlkClSG+E4vdc5VpVIW8cm5goC+PdYJVSerGV0Z
	HKwvcIeD4iUpLgHDR2t1Ed+f5khZurW+LyknYVg+7HCHpVcFpENSgC7ACx4XvXf+FVOMJFNQ8vv
	4lWxLj41C2P6rHu3ZMGqDaj5DMcpLJZp2U2crEUGcWJ5IvWYAhDmIIv1N3iA6s3JsGLmY/h3Q7/
	K2DCgsVOllbmu99Vq22UCL0vornrv5S2ngT7cqJ3uW+NVIQrecchnim3/iT081sgRhZg2lMgH7d
	oVtM/0ww2TNPnvQ5EqXABKEK7dxpCwuIGTSAIP/qWj32kklFfbwwUtEw9SNZqVSaHsp41wBlX3m
	bETjCN0Z8DU+iP5cbDYIu79QGrvMSk6GEOTeWJcAhyXmtaDmNVEvFWJYpxQ3m9+745/uxzjWHXj
	aWf4HPz1+yeEqID6DfVoF6ee9BqgWmc7ZtFFpFQSRJXr3kq3/lNqiouxs6crfRoDSxNkvybAvMB
	JPORi3xYS3wmH2CLoNyZOyz/hW6/lRcvHUBVHHBTxkOxQoZKGavjsmwuXhqEF75TlDZFmhjdUJL
	A61tHSiiFwTtzs2G6jO+AF0VPMrP5NYXHtC9ZC7pCTD/kHxLgsHVaUlxiOAusQh+doek=
X-Received: by 2002:a05:6820:83c5:10b0:71b:d171:2803 with SMTP id 006d021491bc7-71c29bdb320mr2085356eaf.90.1796844043933;
        Wed, 09 Dec 2026 11:20:43 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0647f2bsm2628254fac.8.2026.12.09.11.20.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 11:20:43 -0800 (PST)
Message-ID: <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
Date: Wed, 9 Dec 2026 12:20:41 -0700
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
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>, io-uring@vger.kernel.org
Cc: bpf@vger.kernel.org, asml.silence@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 11:47 AM, Phong For Work wrote:
> Hi,
> 
> bpf_io_unreg() ignores its @link argument and ejects whatever ops->priv
> points at.  For a BPF_F_LINK struct_ops map the map value stores a numeric
> ring_fd, resolved with fget() on every .reg.  A caller can therefore:
> 
>   1. create ring A, put its fd number N into the map value, create link L1
>      -> ring A installed;
>   2. close ring A and let io_unregister_bpf_ops() clear ops->priv;
>   3. reuse fd number N for ring B and create link L2 -> ring B installed
>      (the same map is still READY);
>   4. close L1.  bpf_io_unreg() runs with link == L1 but reads
>      ops->priv == ring B and ejects ring B's registration.
> 
> The old link must not tear down a registration it never made.  I have a
> standalone reproducer (raw bpf()/io_uring syscalls, no libbpf) that
> demonstrates this on 7.3.8 (run in a KASAN lab).  The affected code is identical
> on current master (b83b037f934e), which only adds the later .validate hunk.
> 
> Observed output on 7.3.8:
> 
>   [+] L1 installed map1 on ring A (fd 200)
>   [*] link M2 while ring A busy: -EBUSY
>   [+] L2 installed map1 on ring B (fd 200 reused)
>   [*] link M2 while ring B busy: -EBUSY
>   [*] closed old link L1
>   [+] link M2 after closing L1: success
> 
> A possible fix is to remember the installing link in io_ring_ctx and make
> bpf_io_unreg() return early when it does not match; non-link registrations
> (.reg(kdata, NULL)) keep working because both sides are NULL, and ring
> teardown still ejects unconditionally via io_unregister_bpf_ops().  Patch
> and reproducer are attached; the patch is RFC/untested-build, the
> reproducer is tested.
> 
> Requires CAP_BPF + CAP_PERFMON (struct_ops prog load and struct_ops map
> creation).  Not a memory-safety issue; impact is a silently disabled BPF
> loop registration on the newer ring.
> 
> Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")

Looks like a bug, can you try the below? Caveat - I did not open your
binary attachment, always send plain text attachments.


diff --git i/io_uring/bpf-ops.c w/io_uring/bpf-ops.c
index dfa93144b090..419a515a3a0d 100644
--- i/io_uring/bpf-ops.c
+++ w/io_uring/bpf-ops.c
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
diff --git i/io_uring/bpf-ops.h w/io_uring/bpf-ops.h
index 0b6d7894915e..0e27927ac860 100644
--- i/io_uring/bpf-ops.h
+++ w/io_uring/bpf-ops.h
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
