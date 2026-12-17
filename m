Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468252;
	b=y33CVaBRPFKzGTHBbapaY+UUNFYxv0RpUs6mFTfSCzu1UfWu8WW3GyaHzWo2Ds1FbrO9
	 Lf1r/zPfsVQyhKcnxQJd/DdjGSQB4nwUA7ecOvOBgpmI8ymrqZP0n8czoEKj9yi5mIfVw
	 V3tBvWXJEe0vkAbOaDsHW7eY9t0Go0/x9x4vAMdG8uVH3y3EAuXrW+Ov5IMCoCq6GXvMN
	 Ngr1G+IcpUeVAbsZr+bZ9jg/JcwDI2N9vqmhsbfNkbE3845xRQQvk4pYnSgUbz2USSDp7
	 GiJOgw+wTJGCOyRFNpFxpUIx9gD6cRBARCpp92p8ZjVLM+/2m+Ry0vefNEe5XNbYZKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=CIPMzxzdhGqPdgvRsIP5umbZqpB2OY6/LREKgJWNcL4=;
	b=aPQj93EXrC4KA4w5+N9XO9kBnhVx8I+7G4YUlTsR1NnBaLOjaMlgrlJAzO2AZ9czWpqX
	 i+HZZHJNSCn4CErSJtGu0lvaWM9rjwvYZo2Sb39z+EH8AlWo89zFcCdlSsrV6o92JWnc4
	 ooTyZ3dipNynbetaV99w7W9eSyxDVE66EVJUmegGu4id1a6YvZqOnTCX2/tRpAK304JKQ
	 DTJ0ICeI6kcdYGWXVy43hDZSTojtiNJ7b/elzkSEVK8rTNJluwngQ6LJXcmNg4Cs6f6Vz
	 dhFfjzZDQlq0aFa1QCqGqsW2so9WhXblJZ0tlS6LNMZTynuicDe6qnGD1tqBZVeSg6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rSWIxtwF;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC9C606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 00:44:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CC9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rSWIxtwF
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso192943c88.1
        for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 16:44:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797468250; x=1798073050; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CIPMzxzdhGqPdgvRsIP5umbZqpB2OY6/LREKgJWNcL4=;
        b=rSWIxtwFH5jSa6mHe1ziSdufhwB1n1C5IricIMyZkMjnrHRRAe9yj3j4uC8wf54U4g
         8RkjP5ntyWKylQ9E/267eGkmD98FLHlebu1EA5P0OgCaYL/0ImnYia5cOil0XsZh7bTk
         1ASifQinUDhKwP+gcsZrrZNIea8Gq1Lx4JsBAVOctqXr4Jhn75t5DQvB9QPPOqjp69ky
         l88DmnxY60ujXAb2fBja9Qb4R6gyx0WZUJn94zf/s1bUJZmhZihlHe2soVE49uN0JS2M
         i9bjPnv/ogy9RzHXqOSWQ3b1orPpDyLaD9n74382v/OLeCmrKO7fSC894jTDiHGQAv4Z
         ZFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797468250; x=1798073050;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CIPMzxzdhGqPdgvRsIP5umbZqpB2OY6/LREKgJWNcL4=;
        b=kJ20/hrwWs4aULRz9U1QIPM+XNQHJw2erG35EADfIMdxdwj652aMV2RWaaj9IqdkSU
         Cp4CExHaR+WLnHXPqe9K2AytMXvodQNaD0TSVsZDg0Acbo3UFKXhv2zFjsBhadNnh5Ty
         NM2jTE5I/JXwO3ningSQ51DLQDcICRl8hJUXEg68ORtur5epbCW1OiYdKYLMMMC6ibQ2
         VH0o12h6R3NcDecnHevtUbcPxfz1pxgzhZcUIQJJQg/bTiyGIrK1oGcCpbneXpq1qLW+
         qED6IlqvYfyv6Q/bBwxK23X9v3jFmPd7aNJD0SXsiHD5Lcpb8tzR2HI0CRG6o90cdyPz
         nO+A==
X-Forwarded-Encrypted: i=1; AL+hErHqMUKGLgccWtZAJ9rg+TSnstHDm340TqqXZGULRMl46SEhRImfZ1nNVAVh2C/pW5yE//P2p2AjKw==@vger.kernel.org
X-Gm-Message-State: AB4q+uElIgXk+KOEiW34ZPe0+JzJGXro9bPG0AlPcBJrvkdtxEnLEk9Z
	RW6T5yPYc+u4gw56neFOgScmQAncuk/bnBaTPKXCt/nuEM5qqItbIzO3OkUt3soc460=
X-Gm-Gg: AZFdTZcICF9Z8aKs0GnEzDwZRgWE7sGQmDy4igZH96mqnK8RS3UpXA71AFDFHsFi/Zc
	wwhX/NPbmVB5fzPzMWbr+Ok170y9rWdtatcf0jAxdTFQDA3oEX0q9VOBkzHi060fGKrVFbbID9E
	f8ULlMetNn1n6GWBSWbnQ/ipWc5Yiz+RL0dBqkfrYNXcxLFXTSmc47APqdjCK1pWTguuvdlOJ1e
	uVcmRx9tdCwLNgVna2CwDqsuTEV0JpVFyenXH1PW2yGbOdmvcnxYm0gIuSXXGy5+z7sBi04ncmq
	jL+jPsVpqJCwvYIRKCl4tR4o/FI4sQ9UesmIoA9VEYkK5bC3cMHhsef2H5Y2ZXbRTS+A++VDZhq
	KvQ0QJzsZeRTmotC2c0JkDsrFJcGA87FItR/GrjqFG3oRcZUzUjLJ3rLjub77/KVREHyzU+Y8sH
	4hPMmyDbm9BamjDztiWrRvRt9u198Riis5f0JwI6WNxzAFcarqOefa2vC/nbOEvMqEDqLxxVRaX
	Nvyle8BCVdh/XpYfo3h8nf0zKJQWPIGYc9wZF4XcDpbUrLjMbZ7TfkrOQBbppc7r1gP6ywmnXLx
	gXzg0yeAzyVY9RKZj+zp9v5s4UVHgGpL4HaD0S6NjmzApi1XNEY7TtyPCwApzcyM5H1KOcR9ObP
	V0Nln4VNlPNvB46YZmZBdT77qcneAMyfVKQrba6oCF6Ev8ubYtRdM5MyoKJ7fcDw/A9XVGQ==
X-Received: by 2002:a05:701b:464e:10b0:1b5:5159:d813 with SMTP id a92af1059eb24-1bc0aeb10ddmr91078c88.18.1797468250240;
        Wed, 16 Dec 2026 16:44:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm14304104c88.14.2026.12.16.16.44.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 16:44:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------4wHx05ADZEaadpAmtpXW5uhv"
Message-ID: <3451a250-fa00-46e6-b7d7-0de75172c93e@kernel.dk>
Date: Wed, 16 Dec 2026 17:44:08 -0700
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
Subject: Re: [PATCH 2/2] io_uring/napi: add IRQ suspension support
To: mkarsten@uwaterloo.ca
Cc: alireza.salamat@uwaterloo.ca, joe@dama.to, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261216230003.65545-1-mkarsten@uwaterloo.ca>
 <20261216230003.65545-3-mkarsten@uwaterloo.ca>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261216230003.65545-3-mkarsten@uwaterloo.ca>

This is a multi-part message in MIME format.
--------------4wHx05ADZEaadpAmtpXW5uhv
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Runtime tested in a VM (lockdep + DEBUG_ATOMIC_SLEEP, two e1000e NICs
on one hub, one in a netns sending UDP at 100 pkts/s). No splats on the
suspend, resume, static del, stale entry removal or unregister paths.

> @@ -368,8 +384,12 @@ int io_cqring_wait(struct io_ring_ctx *ctx, ...
>  	/* Common for submit-and-wait: don't set up wait state if we're done */
>  	rings = ctx->rings;
> -	if (READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head) >= min_events)
> +	events = READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head);
> +	if (events >= min_events) {
> +		if (events)
> +			io_napi_suspend_irqs(ctx);
>  		return 0;
> +	}

Two problems with this hunk, and with the same one at the top of
__io_cqring_wait().

1) Can this keep a NAPI instance suspended forever? (reproduced)

napi_suspend_irqs() restarts the irq_suspend_timeout timer. Here it is
restarted by an enter that did not poll the NAPI and is not going to:
the CQ ring already had min_events entries, so io_napi_busy_loop() is
never reached. The entries need not be new or network related. A CQE
the application has not reaped is enough:

    io_uring_enter(GETEVENTS, min_complete=1)    CQ ring has 1 old CQE
      io_cqring_wait()
        events >= min_events
          io_napi_suspend_irqs()     timer pushed out by 20ms
        return 0                     no busy poll, no resume

Repeat that more often than irq_suspend_timeout and the device IRQ
stays masked and nobody polls. With defer-hard-irqs 100,
gro-flush-timeout 200us, irq-suspend-timeout 20ms on the NAPI and one
enter per millisecond:

    irq-suspend-timeout 0:     pending recv completes after 10.4 ms
    irq-suspend-timeout 20ms:  recv did not complete in 5.0s
                               (4700 enters), then 0.3 ms once the CQ
                               ring is reaped and the task really waits

The ring does not need a socket on that NAPI, or any privilege.
IO_URING_NAPI_STATIC_ADD_ID takes any NAPI id. A task running as
nobody, with one timed out wait (to busy poll once with
prefer_busy_poll) followed by the loop above, on the NAPI id of the
NIC:

    ping while it runs:   4 transmitted, 0 received, 100% packet loss
    ping after it exits:  3 transmitted, 3 received

It only happens on a NAPI where the admin has set irq-suspend-timeout,
and with irq-suspend-timeout 0 the same test loses nothing. epoll also
refreshes the timer on every epoll_wait() that returns events, but it
only ever acts on a NAPI id it learned from a ready socket.

2) Fast path cost (from objdump and pahole on a non-debug build)

This is the submit-and-wait path where the completions were inline.
io_napi() reads ctx->napi_list, which is at offset 1240, cacheline 19
of io_ring_ctx. Nothing else on that path touches that cacheline
today. It is paid by every ring on a CONFIG_NET_RX_BUSY_POLL kernel,
NAPI registered or not. io_cqring_wait() grows by 27 bytes,
__io_cqring_wait() by 140.

Both go away if only a wait that got as far as busy polling refreshes
the timer, i.e. keep the io_napi_suspend_irqs() call at the end of
__io_cqring_wait() and drop the two in the early returns. If a ring
keeps finding enough CQEs without waiting, the timer then expires and
IRQ driven processing takes over, which is what the timer is for.
That is 0001-fixup-suspend-only-after-busy-poll.diff (attached, to
fold into this patch). With it:

    held CQE test:        recv completed after 20.2 ms
    unprivileged test:    4 transmitted, 4 received, 0% packet loss
    normal receive test:  unchanged (493-496 of 500 packets in 5s)

and io_cqring_wait() is back to what it is on for-next. A ring can
still refresh the timer with a wait that does not have enough events
yet, but that wait polls the NAPI first, as epoll does.

> +bool __io_napi_resume_irqs(struct io_ring_ctx *ctx)
> +{
[ ... ]
> +	scoped_guard(rcu) {
> +		list_for_each_entry_rcu(entry, &ctx->napi_list, list)
> +			napi_resume_irqs(entry->napi_id);
> +	}
> +	return true;
> +}

> +	if (io_napi_resume_irqs_wait(ctx, iowq))
> +		return 1;
> +	if (unlikely(task_sigpending(current)))
> +		return -EINTR;

This isn't a bug, but this returns true whether or not any NAPI has
irq_suspend_timeout set, so every sleeping wait on a prefer_busy_poll
ring now goes around the wait loop twice (re-arm, task_work, check_cq)
and walks the list with a napi_by_id() per entry, also for existing
users that have nothing to resume. Could it be skipped when nothing
was suspended, e.g. by remembering in the ctx that a suspend was done?
Not measured.

The rest looks correct to me: the resume happens before every sleep
and before -EINTR/-ETIME, napi_lock is never taken from softirq so
the spin_lock_bh in __io_napi_remove_stale() does not upset lockdep,
and io_napi_free() resumes while the old ids and prefer_busy_poll are
still there. Moving the io_should_wake() check ahead of the signal
check applies to all rings, and is harmless: with enough events and a
signal pending the wait returned 0 before as well.

Attachments:
  0001-fixup-suspend-only-after-busy-poll.diff  fixup for patch 2
  napi-suspend.c         test program (abi, recv, held, stall, dyn)
  guest.sh               VM side of the test
  guest-as-posted.log    output on the series as posted
  guest-with-fixup.log   output with the fixup applied

Placement: for-7.5/io_uring is right, this is a new feature.

-- 
Jens Axboe

--------------4wHx05ADZEaadpAmtpXW5uhv
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-fixup-suspend-only-after-busy-poll.diff"
Content-Disposition: attachment;
 filename="0001-fixup-suspend-only-after-busy-poll.diff"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2lvX3VyaW5nL3dhaXQuYyBiL2lvX3VyaW5nL3dhaXQuYwppbmRleCA4
NDFhZjkyZjZhYmYuLmY1OGI0ODZiYmQyMCAxMDA2NDQKLS0tIGEvaW9fdXJpbmcvd2FpdC5j
CisrKyBiL2lvX3VyaW5nL3dhaXQuYwpAQCAtMjIyLDE5ICsyMjIsMTQgQEAgc3RhdGljIG5v
aW5saW5lIGludCBfX2lvX2NxcmluZ193YWl0KHN0cnVjdCBpb19yaW5nX2N0eCAqY3R4LCBp
bnQgbWluX2V2ZW50cywKIAlzdHJ1Y3QgZXh0X2FyZyBleHRfYXJnID0geyAuYXJnc3ogPSBh
cmdzeiB9OwogCXN0cnVjdCBpb19yaW5ncyAqcmluZ3MgPSBjdHgtPnJpbmdzOwogCXN0cnVj
dCBpb193YWl0X3F1ZXVlIGlvd3E7Ci0JdW5zaWduZWQgaW50IGV2ZW50czsKIAlrdGltZV90
IHN0YXJ0X3RpbWU7CiAJaW50IHJldCwgbnJfd2FpdDsKIAogCXJldCA9IGlvX2dldF9leHRf
YXJnKGN0eCwgZmxhZ3MsIGFyZ3AsICZleHRfYXJnKTsKIAlpZiAodW5saWtlbHkocmV0KSkK
IAkJcmV0dXJuIHJldDsKLQlldmVudHMgPSBSRUFEX09OQ0UocmluZ3MtPmNxLnRhaWwpIC0g
UkVBRF9PTkNFKHJpbmdzLT5jcS5oZWFkKTsKLQlpZiAoZXZlbnRzID49IG1pbl9ldmVudHMp
IHsKLQkJaWYgKGV2ZW50cykKLQkJCWlvX25hcGlfc3VzcGVuZF9pcnFzKGN0eCk7CisJaWYg
KFJFQURfT05DRShyaW5ncy0+Y3EudGFpbCkgLSBSRUFEX09OQ0UocmluZ3MtPmNxLmhlYWQp
ID49IG1pbl9ldmVudHMpCiAJCXJldHVybiAwOwotCX0KIAogCWluaXRfd2FpdHF1ZXVlX2Z1
bmNfZW50cnkoJmlvd3Eud3EsIGlvX3dha2VfZnVuY3Rpb24pOwogCWlvd3Eud3EucHJpdmF0
ZSA9IGN1cnJlbnQ7CkBAIC0zNDgsNiArMzQzLDExIEBAIHN0YXRpYyBub2lubGluZSBpbnQg
X19pb19jcXJpbmdfd2FpdChzdHJ1Y3QgaW9fcmluZ19jdHggKmN0eCwgaW50IG1pbl9ldmVu
dHMsCiAKIAlpZiAoUkVBRF9PTkNFKHJpbmdzLT5jcS5oZWFkKSA9PSBSRUFEX09OQ0Uocmlu
Z3MtPmNxLnRhaWwpKQogCQlyZXR1cm4gcmV0OworCS8qCisJICogT25seSBhIHdhaXQgdGhh
dCBnb3QgYXMgZmFyIGFzIGJ1c3kgcG9sbGluZyB0aGUgTkFQSSBpbnN0YW5jZXMKKwkgKiBy
ZWZyZXNoZXMgdGhlIHN1c3BlbmQgdGltZXIuIElmIHRoZSBDUSByaW5nIGFscmVhZHkgaGFk
IGVub3VnaAorCSAqIGVudHJpZXMsIG5vYm9keSBwb2xsZWQsIGFuZCB0aGUgdGltZXIgbXVz
dCBiZSBhbGxvd2VkIHRvIGV4cGlyZS4KKwkgKi8KIAlpb19uYXBpX3N1c3BlbmRfaXJxcyhj
dHgpOwogCXJldHVybiAwOwogfQpAQCAtMzY0LDcgKzM2NCw2IEBAIGludCBpb19jcXJpbmdf
d2FpdChzdHJ1Y3QgaW9fcmluZ19jdHggKmN0eCwgdW5zaWduZWQgaW50IG1pbl9ldmVudHMs
IHUzMiBmbGFncywKIAkJICAgY29uc3Qgdm9pZCBfX3VzZXIgKmFyZ3AsIHNpemVfdCBhcmdz
eiwgYm9vbCB0d19yYW4pCiB7CiAJc3RydWN0IGlvX3JpbmdzICpyaW5nczsKLQl1bnNpZ25l
ZCBpbnQgZXZlbnRzOwogCiAJbWluX2V2ZW50cyA9IG1pbihtaW5fZXZlbnRzLCBjdHgtPmNx
X2VudHJpZXMpOwogCkBAIC0zODQsMTIgKzM4Myw4IEBAIGludCBpb19jcXJpbmdfd2FpdChz
dHJ1Y3QgaW9fcmluZ19jdHggKmN0eCwgdW5zaWduZWQgaW50IG1pbl9ldmVudHMsIHUzMiBm
bGFncywKIAogCS8qIENvbW1vbiBmb3Igc3VibWl0LWFuZC13YWl0OiBkb24ndCBzZXQgdXAg
d2FpdCBzdGF0ZSBpZiB3ZSdyZSBkb25lICovCiAJcmluZ3MgPSBjdHgtPnJpbmdzOwotCWV2
ZW50cyA9IFJFQURfT05DRShyaW5ncy0+Y3EudGFpbCkgLSBSRUFEX09OQ0UocmluZ3MtPmNx
LmhlYWQpOwotCWlmIChldmVudHMgPj0gbWluX2V2ZW50cykgewotCQlpZiAoZXZlbnRzKQot
CQkJaW9fbmFwaV9zdXNwZW5kX2lycXMoY3R4KTsKKwlpZiAoUkVBRF9PTkNFKHJpbmdzLT5j
cS50YWlsKSAtIFJFQURfT05DRShyaW5ncy0+Y3EuaGVhZCkgPj0gbWluX2V2ZW50cykKIAkJ
cmV0dXJuIDA7Ci0JfQogCiAJcmV0dXJuIF9faW9fY3FyaW5nX3dhaXQoY3R4LCBtaW5fZXZl
bnRzLCBmbGFncywgYXJncCwgYXJnc3opOwogfQoK
--------------4wHx05ADZEaadpAmtpXW5uhv
Content-Type: text/x-csrc; charset=UTF-8; name="napi-suspend.c"
Content-Disposition: attachment; filename="napi-suspend.c"
Content-Transfer-Encoding: base64

Ly8gU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IE1JVAovKgogKiBUZXN0cyBmb3IgImlvX3Vy
aW5nL25hcGk6IGNvbmZpZ3VyZSBwZXItcmluZyBidXN5LXBvbGwgYnVkZ2V0cyIgYW5kCiAq
ICJpb191cmluZy9uYXBpOiBhZGQgSVJRIHN1c3BlbnNpb24gc3VwcG9ydCIuCiAqCiAqICAg
bmFwaS1zdXNwZW5kIGFiaQogKiAgIG5hcGktc3VzcGVuZCBzZW5kIDxpcD4gPHBvcnQ+IDxp
bnRlcnZhbF91cz4gPHNlY3M+CiAqICAgbmFwaS1zdXNwZW5kIHJlY3YgPHBvcnQ+IDxuYXBp
X2lkPiA8ZGVmZXIgMHwxPiA8c2Vjcz4KICogICBuYXBpLXN1c3BlbmQgaGVsZCA8cG9ydD4g
PG5hcGlfaWQ+IDxkZWZlciAwfDE+IDxzZWNzPgogKiAgIG5hcGktc3VzcGVuZCBkeW4gIDxw
b3J0PiA8c2Vjc19hY3RpdmU+IDxzZWNzX2lkbGU+CiAqICAgbmFwaS1zdXNwZW5kIHN0YWxs
IDxuYXBpX2lkPiA8dWlkPiA8c2Vjcz4KICoKICogImhlbGQiIGxlYXZlcyBvbmUgQ1FFIHVu
cmVhcGVkIGFuZCBjYWxscyBpb191cmluZ19lbnRlcihHRVRFVkVOVFMsIDEpCiAqIG9uY2Ug
cGVyIG1pbGxpc2Vjb25kLCB0aGVuIHJlcG9ydHMgd2hlbiBhIHBlbmRpbmcgcmVjdiBjb21w
bGV0ZXMuCiAqICJzdGFsbCIgZG9lcyB0aGUgc2FtZSBhcyA8dWlkPiwgd2l0aCBubyBzb2Nr
ZXQgYXQgYWxsOiBvbmUgd2FpdCB0aGF0CiAqIGJ1c3kgcG9sbHMgdGhlIE5BUEksIHRoZW4g
ZW50ZXJzIHdpdGggYSBDUUUgbGVmdCBpbiB0aGUgcmluZy4KICovCiNkZWZpbmUgX0dOVV9T
T1VSQ0UKI2luY2x1ZGUgPGFycGEvaW5ldC5oPgojaW5jbHVkZSA8ZXJybm8uaD4KI2luY2x1
ZGUgPG5ldGluZXQvaW4uaD4KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIu
aD4KI2luY2x1ZGUgPHN0cmluZy5oPgojaW5jbHVkZSA8c3lzL3NvY2tldC5oPgojaW5jbHVk
ZSA8dGltZS5oPgojaW5jbHVkZSA8dW5pc3RkLmg+CiNpbmNsdWRlICJsaWJ1cmluZy5oIgoK
I2lmbmRlZiBJT1JJTkdfU0VUVVBfREVGRVJfVEFTS1JVTgojZXJyb3IgbGlidXJpbmcgdG9v
IG9sZAojZW5kaWYKCi8qIHRoZSBsaWJ1cmluZyBoZWFkZXJzIGF0IGhhbmQgcHJlZGF0ZSBz
dGF0aWMgdHJhY2tpbmcgKi8KI2RlZmluZSBJT19VUklOR19OQVBJX1JFR0lTVEVSX09QCTAK
I2RlZmluZSBJT19VUklOR19OQVBJX1NUQVRJQ19BRERfSUQJMQojZGVmaW5lIElPX1VSSU5H
X05BUElfU1RBVElDX0RFTF9JRAkyCiNkZWZpbmUgSU9fVVJJTkdfTkFQSV9UUkFDS0lOR19E
WU5BTUlDCTAKI2RlZmluZSBJT19VUklOR19OQVBJX1RSQUNLSU5HX1NUQVRJQwkxCgpzdHJ1
Y3QgbmFwaV9hcmcgewoJX191MzIJYnVzeV9wb2xsX3RvOwoJX191OAlwcmVmZXJfYnVzeV9w
b2xsOwoJX191OAlvcGNvZGU7CglfX3UxNglidXN5X3BvbGxfYnVkZ2V0OwoJX191MzIJb3Bf
cGFyYW07CglfX3UzMglyZXN2Owp9OwoKc3RhdGljIGRvdWJsZSBub3codm9pZCkKewoJc3Ry
dWN0IHRpbWVzcGVjIHRzOwoKCWNsb2NrX2dldHRpbWUoQ0xPQ0tfTU9OT1RPTklDLCAmdHMp
OwoJcmV0dXJuIHRzLnR2X3NlYyArIHRzLnR2X25zZWMgLyAxZTk7Cn0KCnN0YXRpYyBpbnQg
cmVnKHN0cnVjdCBpb191cmluZyAqcmluZywgc3RydWN0IG5hcGlfYXJnICphKQp7CglyZXR1
cm4gaW9fdXJpbmdfcmVnaXN0ZXJfbmFwaShyaW5nLCAoc3RydWN0IGlvX3VyaW5nX25hcGkg
KikgYSk7Cn0KCnN0YXRpYyBpbnQgZG9fYWJpKHZvaWQpCnsKCXN0cnVjdCBpb191cmluZyBy
aW5nOwoJc3RydWN0IG5hcGlfYXJnIGE7CglpbnQgcmV0LCBmYWlsID0gMDsKCglyZXQgPSBp
b191cmluZ19xdWV1ZV9pbml0KDgsICZyaW5nLCAwKTsKCWlmIChyZXQpIHsKCQlwcmludGYo
InF1ZXVlX2luaXQgJWRcbiIsIHJldCk7CgkJcmV0dXJuIDE7Cgl9CiNkZWZpbmUgVChkZXNj
LCBleHAsIC4uLikgZG8gewkJCQkJCVwKCWEgPSAoc3RydWN0IG5hcGlfYXJnKSB7IF9fVkFf
QVJHU19fIH07CQkJCVwKCXJldCA9IHJlZygmcmluZywgJmEpOwkJCQkJCVwKCXByaW50Zigi
JS00NHMgcmV0ICU0ZCAoZXhwZWN0ICU0ZCkgJXMgIGN1cnIgYnVkZ2V0ICV1XG4iLCBkZXNj
LAlcCgkgICAgICAgcmV0LCBleHAsIHJldCA9PSAoZXhwKSA/ICJvayIgOiAiRkFJTCIsIGEu
YnVzeV9wb2xsX2J1ZGdldCk7IFwKCWlmIChyZXQgIT0gKGV4cCkpCQkJCQkJXAoJCWZhaWwg
PSAxOwkJCQkJCVwKfSB3aGlsZSAoMCkKCglUKCJyZWdpc3RlciBzdGF0aWMsIGJ1ZGdldCAw
IiwgMCwgLmJ1c3lfcG9sbF90byA9IDEwMCwKCSAgLm9wY29kZSA9IElPX1VSSU5HX05BUElf
UkVHSVNURVJfT1AsCgkgIC5vcF9wYXJhbSA9IElPX1VSSU5HX05BUElfVFJBQ0tJTkdfU1RB
VElDKTsKCVQoInJlZ2lzdGVyIHN0YXRpYywgYnVkZ2V0IDY0IiwgMCwgLmJ1c3lfcG9sbF90
byA9IDEwMCwKCSAgLm9wY29kZSA9IElPX1VSSU5HX05BUElfUkVHSVNURVJfT1AsIC5idXN5
X3BvbGxfYnVkZ2V0ID0gNjQsCgkgIC5vcF9wYXJhbSA9IElPX1VSSU5HX05BUElfVFJBQ0tJ
TkdfU1RBVElDKTsKCVQoInJlZ2lzdGVyIHN0YXRpYywgYnVkZ2V0IDY1IChyb290KSIsIDAs
IC5idXN5X3BvbGxfdG8gPSAxMDAsCgkgIC5vcGNvZGUgPSBJT19VUklOR19OQVBJX1JFR0lT
VEVSX09QLCAuYnVzeV9wb2xsX2J1ZGdldCA9IDY1LAoJICAub3BfcGFyYW0gPSBJT19VUklO
R19OQVBJX1RSQUNLSU5HX1NUQVRJQyk7CglUKCJyZWdpc3RlciBzdGF0aWMsIGJ1ZGdldCA2
NTUzNSAocm9vdCkiLCAwLCAuYnVzeV9wb2xsX3RvID0gMTAwLAoJICAub3Bjb2RlID0gSU9f
VVJJTkdfTkFQSV9SRUdJU1RFUl9PUCwgLmJ1c3lfcG9sbF9idWRnZXQgPSA2NTUzNSwKCSAg
Lm9wX3BhcmFtID0gSU9fVVJJTkdfTkFQSV9UUkFDS0lOR19TVEFUSUMpOwoJVCgiYWRkIGlk
IHdpdGggYnVkZ2V0IDgiLCAtRUlOVkFMLAoJICAub3Bjb2RlID0gSU9fVVJJTkdfTkFQSV9T
VEFUSUNfQUREX0lELCAuYnVzeV9wb2xsX2J1ZGdldCA9IDgsCgkgIC5vcF9wYXJhbSA9IDEw
MDAwMCk7CglUKCJhZGQgaWQsIGJ1ZGdldCAwIiwgMCwKCSAgLm9wY29kZSA9IElPX1VSSU5H
X05BUElfU1RBVElDX0FERF9JRCwgLm9wX3BhcmFtID0gMTAwMDAwKTsKCVQoImRlbCBpZCB3
aXRoIGJ1ZGdldCA4IiwgLUVJTlZBTCwKCSAgLm9wY29kZSA9IElPX1VSSU5HX05BUElfU1RB
VElDX0RFTF9JRCwgLmJ1c3lfcG9sbF9idWRnZXQgPSA4LAoJICAub3BfcGFyYW0gPSAxMDAw
MDApOwoJVCgiZGVsIGlkLCBidWRnZXQgMCIsIDAsCgkgIC5vcGNvZGUgPSBJT19VUklOR19O
QVBJX1NUQVRJQ19ERUxfSUQsIC5vcF9wYXJhbSA9IDEwMDAwMCk7CgoJbWVtc2V0KCZhLCAw
eGZmLCBzaXplb2YoYSkpOwoJcmV0ID0gaW9fdXJpbmdfdW5yZWdpc3Rlcl9uYXBpKCZyaW5n
LCAoc3RydWN0IGlvX3VyaW5nX25hcGkgKikgJmEpOwoJcHJpbnRmKCIlLTQ0cyByZXQgJTRk
IGN1cnIgYnVkZ2V0ICV1IHRvICV1IHJlc3YgJXUgJXNcbiIsICJ1bnJlZ2lzdGVyIiwKCSAg
ICAgICByZXQsIGEuYnVzeV9wb2xsX2J1ZGdldCwgYS5idXN5X3BvbGxfdG8sIGEucmVzdiwK
CSAgICAgICBhLmJ1c3lfcG9sbF9idWRnZXQgPT0gNjU1MzUgJiYgIWEucmVzdiA/ICJvayIg
OiAiRkFJTCIpOwoJaWYgKGEuYnVzeV9wb2xsX2J1ZGdldCAhPSA2NTUzNSB8fCBhLnJlc3Yp
CgkJZmFpbCA9IDE7CgoJaWYgKHNldHJlc2dpZCg2NTUzNCwgNjU1MzQsIDY1NTM0KSB8fCBz
ZXRyZXN1aWQoNjU1MzQsIDY1NTM0LCA2NTUzNCkpIHsKCQlwZXJyb3IoInNldHJlc3VpZCIp
OwoJCXJldHVybiAxOwoJfQoJVCgicmVnaXN0ZXIgc3RhdGljLCBidWRnZXQgNjQgKG5vYm9k
eSkiLCAwLCAuYnVzeV9wb2xsX3RvID0gMTAwLAoJICAub3Bjb2RlID0gSU9fVVJJTkdfTkFQ
SV9SRUdJU1RFUl9PUCwgLmJ1c3lfcG9sbF9idWRnZXQgPSA2NCwKCSAgLm9wX3BhcmFtID0g
SU9fVVJJTkdfTkFQSV9UUkFDS0lOR19TVEFUSUMpOwoJVCgicmVnaXN0ZXIgc3RhdGljLCBi
dWRnZXQgNjUgKG5vYm9keSkiLCAtRVBFUk0sIC5idXN5X3BvbGxfdG8gPSAxMDAsCgkgIC5v
cGNvZGUgPSBJT19VUklOR19OQVBJX1JFR0lTVEVSX09QLCAuYnVzeV9wb2xsX2J1ZGdldCA9
IDY1LAoJICAub3BfcGFyYW0gPSBJT19VUklOR19OQVBJX1RSQUNLSU5HX1NUQVRJQyk7CglU
KCJyZWdpc3RlciBkeW5hbWljLCBidWRnZXQgMCAobm9ib2R5KSIsIDAsIC5idXN5X3BvbGxf
dG8gPSAxMDAsCgkgIC5vcGNvZGUgPSBJT19VUklOR19OQVBJX1JFR0lTVEVSX09QLAoJICAu
b3BfcGFyYW0gPSBJT19VUklOR19OQVBJX1RSQUNLSU5HX0RZTkFNSUMpOwoJaW9fdXJpbmdf
cXVldWVfZXhpdCgmcmluZyk7CglyZXR1cm4gZmFpbDsKfQoKc3RhdGljIGludCBkb19zZW5k
KGNoYXIgKiphcmd2KQp7CglzdHJ1Y3Qgc29ja2FkZHJfaW4gc2EgPSB7IC5zaW5fZmFtaWx5
ID0gQUZfSU5FVCB9OwoJbG9uZyBpbnRlcnZhbCA9IGF0b2woYXJndls0XSk7Cglkb3VibGUg
ZW5kID0gbm93KCkgKyBhdG9mKGFyZ3ZbNV0pOwoJY2hhciBidWZbNjRdID0gInBpbmciOwoJ
dW5zaWduZWQgbG9uZyBuID0gMDsKCWludCBmZDsKCglpbmV0X3B0b24oQUZfSU5FVCwgYXJn
dlsyXSwgJnNhLnNpbl9hZGRyKTsKCXNhLnNpbl9wb3J0ID0gaHRvbnMoYXRvaShhcmd2WzNd
KSk7CglmZCA9IHNvY2tldChBRl9JTkVULCBTT0NLX0RHUkFNLCAwKTsKCXdoaWxlIChub3co
KSA8IGVuZCkgewoJCWlmIChzZW5kdG8oZmQsIGJ1Ziwgc2l6ZW9mKGJ1ZiksIDAsICh2b2lk
ICopICZzYSwgc2l6ZW9mKHNhKSkgPiAwKQoJCQluKys7CgkJdXNsZWVwKGludGVydmFsKTsK
CX0KCXByaW50Zigic2VuZGVyOiAlbHUgcGFja2V0cyBzZW50XG4iLCBuKTsKCXJldHVybiAw
Owp9CgpzdGF0aWMgaW50IHVkcF9iaW5kKGludCBwb3J0KQp7CglzdHJ1Y3Qgc29ja2FkZHJf
aW4gc2EgPSB7IC5zaW5fZmFtaWx5ID0gQUZfSU5FVCB9OwoJaW50IGZkID0gc29ja2V0KEFG
X0lORVQsIFNPQ0tfREdSQU0sIDApOwoKCXNhLnNpbl9wb3J0ID0gaHRvbnMocG9ydCk7Cglz
YS5zaW5fYWRkci5zX2FkZHIgPSBodG9ubChJTkFERFJfQU5ZKTsKCWlmIChiaW5kKGZkLCAo
dm9pZCAqKSAmc2EsIHNpemVvZihzYSkpKSB7CgkJcGVycm9yKCJiaW5kIik7CgkJZXhpdCgx
KTsKCX0KCXJldHVybiBmZDsKfQoKc3RhdGljIHZvaWQgcmluZ19zZXR1cChzdHJ1Y3QgaW9f
dXJpbmcgKnJpbmcsIGludCBkZWZlciwgaW50IG1vZGUsCgkJICAgICAgIHVuc2lnbmVkIG5h
cGlfaWQpCnsKCXVuc2lnbmVkIGZsYWdzID0gZGVmZXIgPyBJT1JJTkdfU0VUVVBfREVGRVJf
VEFTS1JVTiB8CgkJCQkgSU9SSU5HX1NFVFVQX1NJTkdMRV9JU1NVRVIgOiAwOwoJc3RydWN0
IG5hcGlfYXJnIGE7CglpbnQgcmV0OwoKCXJldCA9IGlvX3VyaW5nX3F1ZXVlX2luaXQoNjQs
IHJpbmcsIGZsYWdzKTsKCWlmIChyZXQpIHsKCQlwcmludGYoInF1ZXVlX2luaXQgJWRcbiIs
IHJldCk7CgkJZXhpdCgxKTsKCX0KCWEgPSAoc3RydWN0IG5hcGlfYXJnKSB7IC5idXN5X3Bv
bGxfdG8gPSAyMDAsIC5wcmVmZXJfYnVzeV9wb2xsID0gMSwKCQkJCS5vcGNvZGUgPSBJT19V
UklOR19OQVBJX1JFR0lTVEVSX09QLAoJCQkJLmJ1c3lfcG9sbF9idWRnZXQgPSAzMiwgLm9w
X3BhcmFtID0gbW9kZSB9OwoJcmV0ID0gcmVnKHJpbmcsICZhKTsKCWlmIChyZXQpIHsKCQlw
cmludGYoInJlZ2lzdGVyIG5hcGkgJWRcbiIsIHJldCk7CgkJZXhpdCgxKTsKCX0KCWlmICht
b2RlICE9IElPX1VSSU5HX05BUElfVFJBQ0tJTkdfU1RBVElDKQoJCXJldHVybjsKCWEgPSAo
c3RydWN0IG5hcGlfYXJnKSB7IC5vcGNvZGUgPSBJT19VUklOR19OQVBJX1NUQVRJQ19BRERf
SUQsCgkJCQkub3BfcGFyYW0gPSBuYXBpX2lkIH07CglyZXQgPSByZWcocmluZywgJmEpOwoJ
aWYgKHJldCkgewoJCXByaW50ZigiYWRkIG5hcGkgaWQgJXU6ICVkXG4iLCBuYXBpX2lkLCBy
ZXQpOwoJCWV4aXQoMSk7Cgl9Cn0KCnN0YXRpYyB2b2lkIHF1ZXVlX3JlY3Yoc3RydWN0IGlv
X3VyaW5nICpyaW5nLCBpbnQgZmQsIGNoYXIgKmJ1Ziwgc2l6ZV90IGxlbikKewoJc3RydWN0
IGlvX3VyaW5nX3NxZSAqc3FlID0gaW9fdXJpbmdfZ2V0X3NxZShyaW5nKTsKCglpb191cmlu
Z19wcmVwX3JlY3Yoc3FlLCBmZCwgYnVmLCBsZW4sIDApOwoJc3FlLT51c2VyX2RhdGEgPSAx
Owp9CgpzdGF0aWMgdW5zaWduZWQgbG9uZyByZWFwKHN0cnVjdCBpb191cmluZyAqcmluZykK
ewoJc3RydWN0IGlvX3VyaW5nX2NxZSAqY3FlOwoJdW5zaWduZWQgbG9uZyBuID0gMDsKCXVu
c2lnbmVkIGhlYWQ7CgoJaW9fdXJpbmdfZm9yX2VhY2hfY3FlKHJpbmcsIGhlYWQsIGNxZSkg
ewoJCWlmIChjcWUtPnVzZXJfZGF0YSA9PSAxICYmIGNxZS0+cmVzID4gMCkKCQkJbisrOwoJ
fQoJaW9fdXJpbmdfY3FfYWR2YW5jZShyaW5nLCBpb191cmluZ19jcV9yZWFkeShyaW5nKSk7
CglyZXR1cm4gbjsKfQoKc3RhdGljIGludCBkb19yZWN2KGNoYXIgKiphcmd2KQp7CglpbnQg
ZmQgPSB1ZHBfYmluZChhdG9pKGFyZ3ZbMl0pKTsKCWRvdWJsZSBlbmQgPSBub3coKSArIGF0
b2YoYXJndls1XSk7CglzdHJ1Y3QgX19rZXJuZWxfdGltZXNwZWMgdHMgPSB7IC50dl9uc2Vj
ID0gMTAwMDAwMDAwIH07CglzdHJ1Y3QgaW9fdXJpbmdfY3FlICpjcWU7CglzdHJ1Y3QgaW9f
dXJpbmcgcmluZzsKCXVuc2lnbmVkIGxvbmcgbiA9IDA7CgljaGFyIGJ1ZlsyNTZdOwoJaW50
IHBlbmRpbmcgPSAwOwoKCXJpbmdfc2V0dXAoJnJpbmcsIGF0b2koYXJndls0XSksIElPX1VS
SU5HX05BUElfVFJBQ0tJTkdfU1RBVElDLAoJCSAgIGF0b2koYXJndlszXSkpOwoJd2hpbGUg
KG5vdygpIDwgZW5kKSB7CgkJaWYgKCFwZW5kaW5nKSB7CgkJCXF1ZXVlX3JlY3YoJnJpbmcs
IGZkLCBidWYsIHNpemVvZihidWYpKTsKCQkJcGVuZGluZyA9IDE7CgkJfQoJCWlvX3VyaW5n
X3N1Ym1pdF9hbmRfd2FpdF90aW1lb3V0KCZyaW5nLCAmY3FlLCAxLCAmdHMsIE5VTEwpOwoJ
CWlmIChpb191cmluZ19jcV9yZWFkeSgmcmluZykpIHsKCQkJbiArPSByZWFwKCZyaW5nKTsK
CQkJcGVuZGluZyA9IDA7CgkJfQoJfQoJcHJpbnRmKCJyZWN2IChkZWZlcj0lcyk6ICVsdSBw
YWNrZXRzIHJlY2VpdmVkXG4iLCBhcmd2WzRdLCBuKTsKCWlvX3VyaW5nX3F1ZXVlX2V4aXQo
JnJpbmcpOwoJcmV0dXJuIDA7Cn0KCnN0YXRpYyBpbnQgZG9faGVsZChjaGFyICoqYXJndikK
ewoJaW50IGZkID0gdWRwX2JpbmQoYXRvaShhcmd2WzJdKSk7Cglkb3VibGUgc2VjcyA9IGF0
b2YoYXJndls1XSksIHQwLCBmaXJzdCA9IC0xOwoJc3RydWN0IGlvX3VyaW5nX3NxZSAqc3Fl
OwoJc3RydWN0IGlvX3VyaW5nIHJpbmc7Cgl1bnNpZ25lZCBsb25nIGVudGVycyA9IDA7Cglj
aGFyIGJ1ZlsyNTZdOwoJaW50IGk7CgoJcmluZ19zZXR1cCgmcmluZywgYXRvaShhcmd2WzRd
KSwgSU9fVVJJTkdfTkFQSV9UUkFDS0lOR19TVEFUSUMsCgkJICAgYXRvaShhcmd2WzNdKSk7
CgoJLyogbm9ybWFsIG9wZXJhdGlvbiBmaXJzdDogYnVzeSBwb2xsLCBnZXQgZXZlbnRzLCBz
dXNwZW5kICovCglmb3IgKGkgPSAwOyBpIDwgMjA7IGkrKykgewoJCXF1ZXVlX3JlY3YoJnJp
bmcsIGZkLCBidWYsIHNpemVvZihidWYpKTsKCQlpb191cmluZ19zdWJtaXRfYW5kX3dhaXQo
JnJpbmcsIDEpOwoJCXJlYXAoJnJpbmcpOwoJfQoKCS8qIG9uZSBDUUUgdGhhdCBzdGF5cyBp
biB0aGUgQ1EgcmluZywgYW5kIGEgcmVjdiB0aGF0IGlzIHBlbmRpbmcgKi8KCXNxZSA9IGlv
X3VyaW5nX2dldF9zcWUoJnJpbmcpOwoJaW9fdXJpbmdfcHJlcF9ub3Aoc3FlKTsKCXNxZS0+
dXNlcl9kYXRhID0gMjsKCWlvX3VyaW5nX3N1Ym1pdF9hbmRfd2FpdCgmcmluZywgMSk7Cglx
dWV1ZV9yZWN2KCZyaW5nLCBmZCwgYnVmLCBzaXplb2YoYnVmKSk7Cglpb191cmluZ19zdWJt
aXQoJnJpbmcpOwoKCXQwID0gbm93KCk7Cgl3aGlsZSAobm93KCkgLSB0MCA8IHNlY3MpIHsK
CQl1c2xlZXAoMTAwMCk7CgkJaW9fdXJpbmdfZW50ZXIocmluZy5yaW5nX2ZkLCAwLCAxLCBJ
T1JJTkdfRU5URVJfR0VURVZFTlRTLCBOVUxMKTsKCQllbnRlcnMrKzsKCQlpZiAoaW9fdXJp
bmdfY3FfcmVhZHkoJnJpbmcpID4gMSkgewoJCQlmaXJzdCA9IG5vdygpIC0gdDA7CgkJCWJy
ZWFrOwoJCX0KCX0KCWlmIChmaXJzdCA8IDApCgkJcHJpbnRmKCJoZWxkIChkZWZlcj0lcyk6
IHJlY3YgZGlkIG5vdCBjb21wbGV0ZSBpbiAlLjFmcywgJWx1IGVudGVyc1xuIiwKCQkgICAg
ICAgYXJndls0XSwgc2VjcywgZW50ZXJzKTsKCWVsc2UKCQlwcmludGYoImhlbGQgKGRlZmVy
PSVzKTogcmVjdiBjb21wbGV0ZWQgYWZ0ZXIgJS4xZiBtcywgJWx1IGVudGVyc1xuIiwKCQkg
ICAgICAgYXJndls0XSwgZmlyc3QgKiAxMDAwLCBlbnRlcnMpOwoKCS8qIG5vdyByZWFwIGV2
ZXJ5dGhpbmcgYW5kIHdhaXQgbGlrZSBhIG5vcm1hbCBhcHBsaWNhdGlvbiAqLwoJdDAgPSBu
b3coKTsKCXJlYXAoJnJpbmcpOwoJaWYgKGZpcnN0IDwgMCkgewoJCWlvX3VyaW5nX3N1Ym1p
dF9hbmRfd2FpdCgmcmluZywgMSk7CgkJcHJpbnRmKCJoZWxkIChkZWZlcj0lcyk6IGFmdGVy
IHJlYXBpbmcsIHJlY3YgY29tcGxldGVkIGluICUuMWYgbXNcbiIsCgkJICAgICAgIGFyZ3Zb
NF0sIChub3coKSAtIHQwKSAqIDEwMDApOwoJfQoJaW9fdXJpbmdfcXVldWVfZXhpdCgmcmlu
Zyk7CglyZXR1cm4gMDsKfQoKLyogZHluYW1pYyB0cmFja2luZywgdGhlbiBpZGxlIGxvbmcg
ZW5vdWdoIGZvciB0aGUgZW50cnkgdG8gZ28gc3RhbGUgKi8Kc3RhdGljIGludCBkb19keW4o
Y2hhciAqKmFyZ3YpCnsKCWludCBmZCA9IHVkcF9iaW5kKGF0b2koYXJndlsyXSkpOwoJZG91
YmxlIGFjdGl2ZSA9IGF0b2YoYXJndlszXSksIGlkbGUgPSBhdG9mKGFyZ3ZbNF0pLCBlbmQ7
CglzdHJ1Y3QgX19rZXJuZWxfdGltZXNwZWMgdHMgPSB7IC50dl9uc2VjID0gMTAwMDAwMDAw
IH07CglzdHJ1Y3QgaW9fdXJpbmdfY3FlICpjcWU7CglzdHJ1Y3QgaW9fdXJpbmcgcmluZzsK
CXVuc2lnbmVkIGxvbmcgbiA9IDAsIHdhaXRzID0gMDsKCWNoYXIgYnVmWzI1Nl07CglpbnQg
cGVuZGluZyA9IDA7CgoJcmluZ19zZXR1cCgmcmluZywgMSwgSU9fVVJJTkdfTkFQSV9UUkFD
S0lOR19EWU5BTUlDLCAwKTsKCWVuZCA9IG5vdygpICsgYWN0aXZlOwoJd2hpbGUgKG5vdygp
IDwgZW5kKSB7CgkJaWYgKCFwZW5kaW5nKSB7CgkJCXF1ZXVlX3JlY3YoJnJpbmcsIGZkLCBi
dWYsIHNpemVvZihidWYpKTsKCQkJcGVuZGluZyA9IDE7CgkJfQoJCWlvX3VyaW5nX3N1Ym1p
dF9hbmRfd2FpdF90aW1lb3V0KCZyaW5nLCAmY3FlLCAxLCAmdHMsIE5VTEwpOwoJCWlmIChp
b191cmluZ19jcV9yZWFkeSgmcmluZykpIHsKCQkJbiArPSByZWFwKCZyaW5nKTsKCQkJcGVu
ZGluZyA9IDA7CgkJfQoJfQoJcHJpbnRmKCJkeW46ICVsdSBwYWNrZXRzIHJlY2VpdmVkIHdo
aWxlIGFjdGl2ZVxuIiwgbik7CgkvKiB0aGUgc29ja2V0IGlzIG5vIGxvbmdlciBwb2xsZWQ6
IHdhaXQgd2l0aCB0aW1lb3V0cyBvbmx5ICovCglpZiAocGVuZGluZykgewoJCXN0cnVjdCBp
b191cmluZ19zcWUgKnNxZSA9IGlvX3VyaW5nX2dldF9zcWUoJnJpbmcpOwoKCQlpb191cmlu
Z19wcmVwX2NhbmNlbDY0KHNxZSwgMSwgMCk7CgkJc3FlLT51c2VyX2RhdGEgPSAzOwoJCWlv
X3VyaW5nX3N1Ym1pdF9hbmRfd2FpdCgmcmluZywgMik7CgkJcmVhcCgmcmluZyk7Cgl9Cgll
bmQgPSBub3coKSArIGlkbGU7Cgl3aGlsZSAobm93KCkgPCBlbmQpIHsKCQlpb191cmluZ19z
dWJtaXRfYW5kX3dhaXRfdGltZW91dCgmcmluZywgJmNxZSwgMSwgJnRzLCBOVUxMKTsKCQl3
YWl0cysrOwoJfQoJcHJpbnRmKCJkeW46ICVsdSBpZGxlIHdhaXRzIGRvbmVcbiIsIHdhaXRz
KTsKCWlvX3VyaW5nX3VucmVnaXN0ZXJfbmFwaSgmcmluZywgTlVMTCk7Cglpb191cmluZ19x
dWV1ZV9leGl0KCZyaW5nKTsKCXJldHVybiAwOwp9CgpzdGF0aWMgaW50IGRvX3N0YWxsKGNo
YXIgKiphcmd2KQp7CglzdHJ1Y3QgX19rZXJuZWxfdGltZXNwZWMgdHMgPSB7IC50dl9uc2Vj
ID0gMTAwMDAwMCB9OwoJZG91YmxlIHNlY3MgPSBhdG9mKGFyZ3ZbNF0pLCB0MDsKCXVpZF90
IHVpZCA9IGF0b2koYXJndlszXSk7CglzdHJ1Y3QgaW9fdXJpbmdfY3FlICpjcWU7CglzdHJ1
Y3QgaW9fdXJpbmdfc3FlICpzcWU7CglzdHJ1Y3QgaW9fdXJpbmcgcmluZzsKCXVuc2lnbmVk
IGxvbmcgZW50ZXJzID0gMDsKCglpZiAoc2V0cmVzZ2lkKHVpZCwgdWlkLCB1aWQpIHx8IHNl
dHJlc3VpZCh1aWQsIHVpZCwgdWlkKSkgewoJCXBlcnJvcigic2V0cmVzdWlkIik7CgkJcmV0
dXJuIDE7Cgl9CglyaW5nX3NldHVwKCZyaW5nLCAwLCBJT19VUklOR19OQVBJX1RSQUNLSU5H
X1NUQVRJQywgYXRvaShhcmd2WzJdKSk7CgkvKiBlbXB0eSBDUTogYnVzeSBwb2xscyB3aXRo
IHByZWZlcl9idXN5X3BvbGwsIHRoZW4gdGltZXMgb3V0ICovCglpb191cmluZ193YWl0X2Nx
ZV90aW1lb3V0KCZyaW5nLCAmY3FlLCAmdHMpOwoJc3FlID0gaW9fdXJpbmdfZ2V0X3NxZSgm
cmluZyk7Cglpb191cmluZ19wcmVwX25vcChzcWUpOwoJaW9fdXJpbmdfc3VibWl0X2FuZF93
YWl0KCZyaW5nLCAxKTsKCXQwID0gbm93KCk7Cgl3aGlsZSAobm93KCkgLSB0MCA8IHNlY3Mp
IHsKCQl1c2xlZXAoMTAwMCk7CgkJaW9fdXJpbmdfZW50ZXIocmluZy5yaW5nX2ZkLCAwLCAx
LCBJT1JJTkdfRU5URVJfR0VURVZFTlRTLCBOVUxMKTsKCQllbnRlcnMrKzsKCX0KCXByaW50
Zigic3RhbGwgKHVpZCAldSk6ICVsdSBlbnRlcnMgaW4gJS4xZnNcbiIsIGdldHVpZCgpLCBl
bnRlcnMsIHNlY3MpOwoJaW9fdXJpbmdfcXVldWVfZXhpdCgmcmluZyk7CglyZXR1cm4gMDsK
fQoKaW50IG1haW4oaW50IGFyZ2MsIGNoYXIgKiphcmd2KQp7CglzZXR2YnVmKHN0ZG91dCwg
TlVMTCwgX0lPTkJGLCAwKTsKCWlmIChhcmdjID49IDIgJiYgIXN0cmNtcChhcmd2WzFdLCAi
YWJpIikpCgkJcmV0dXJuIGRvX2FiaSgpOwoJaWYgKGFyZ2MgPj0gNiAmJiAhc3RyY21wKGFy
Z3ZbMV0sICJzZW5kIikpCgkJcmV0dXJuIGRvX3NlbmQoYXJndik7CglpZiAoYXJnYyA+PSA2
ICYmICFzdHJjbXAoYXJndlsxXSwgInJlY3YiKSkKCQlyZXR1cm4gZG9fcmVjdihhcmd2KTsK
CWlmIChhcmdjID49IDYgJiYgIXN0cmNtcChhcmd2WzFdLCAiaGVsZCIpKQoJCXJldHVybiBk
b19oZWxkKGFyZ3YpOwoJaWYgKGFyZ2MgPj0gNSAmJiAhc3RyY21wKGFyZ3ZbMV0sICJkeW4i
KSkKCQlyZXR1cm4gZG9fZHluKGFyZ3YpOwoJaWYgKGFyZ2MgPj0gNSAmJiAhc3RyY21wKGFy
Z3ZbMV0sICJzdGFsbCIpKQoJCXJldHVybiBkb19zdGFsbChhcmd2KTsKCWZwcmludGYoc3Rk
ZXJyLCAidXNhZ2VcbiIpOwoJcmV0dXJuIDI7Cn0KCg==
--------------4wHx05ADZEaadpAmtpXW5uhv
Content-Type: application/x-sh; name="guest.sh"
Content-Disposition: attachment; filename="guest.sh"
Content-Transfer-Encoding: 7bit

#!/bin/bash
# Guest side of the NAPI irq suspension test. Two e1000e NICs on one qemu
# hub; the second one is moved to a netns and sends UDP to the first.
# Usage: guest.sh <results dir> <test binary> <kernel tree> [dyn]
RES=$1; T=$2; WT=$3; DYN=$4
exec > $RES/guest.log 2>&1
export PYTHONDONTWRITEBYTECODE=1
YNL="python3 $WT/tools/net/ynl/pyynl/cli.py --no-schema --spec $WT/Documentation/netlink/specs/netdev.yaml"

ip link set lo up
IFS_=()
for d in /sys/class/net/*; do
	[ -e $d/device/driver ] || continue
	case $(readlink $d/device/driver) in *e1000e) IFS_+=($(basename $d));; esac
done
A=${IFS_[0]}; B=${IFS_[1]}
echo "NICs: $A $B"
ip netns add peer
ip link set $B netns peer
ip addr add 10.9.0.1/24 dev $A
ip link set $A up
ip netns exec peer ip addr add 10.9.0.2/24 dev $B
ip netns exec peer ip link set $B up
ip netns exec peer ip link set lo up
for i in $(seq 1 20); do
	ping -c1 -W1 10.9.0.2 >/dev/null 2>&1 && break
	sleep 0.5
done
ping -c2 10.9.0.2 | tail -2

IDX=$(cat /sys/class/net/$A/ifindex)
$YNL --dump napi-get --json "{\"ifindex\": $IDX}" --output-json | tee $RES/napi.json
echo
ID=$(python3 -I -c "import json,sys; print(json.load(open('$RES/napi.json'))[0]['id'])")
echo "NAPI id $ID"

setcfg() {
	$YNL --do napi-set --json "{\"id\": $ID, \"defer-hard-irqs\": 100, \"gro-flush-timeout\": 200000, \"irq-suspend-timeout\": $1}"
	$YNL --dump napi-get --json "{\"ifindex\": $IDX}" --output-json; echo
}
irqs() { grep -E "$A|e1000|eth" /proc/interrupts | awk '{s=0; for(i=2;i<=NF;i++) if ($i ~ /^[0-9]+$/) s+=$i; print "irq", $1, s}' | tr '\n' ' '; echo; }

echo "=== abi"
$T abi

ip netns exec peer $T send 10.9.0.1 9000 10000 100000 &
SENDER=$!
sleep 1

for st in 0 20000000; do
	echo "=== irq-suspend-timeout $st ns"
	setcfg $st
	for defer in 1 0; do
		irqs
		timeout 30 $T recv 9000 $ID $defer 5
		irqs
		timeout 30 $T held 9000 $ID $defer 5
	done
	echo "--- unprivileged ring with a static NAPI id and no socket"
	ping -c3 -i0.2 -W1 10.9.0.2 | tail -2
	timeout 30 $T stall $ID 65534 6 &
	sleep 1
	echo "ping while it runs:"
	ping -c4 -i1 -W1 10.9.0.2 | tail -2
	wait $!
	echo "ping after it exits:"
	ping -c3 -i0.2 -W1 10.9.0.2 | tail -2
done

if [ -n "$DYN" ]; then
	echo "=== dynamic tracking, stale entry removal"
	timeout 120 $T dyn 9000 3 65
fi
kill $SENDER

echo "=== dmesg"
dmesg | grep -E 'WARNING|BUG|inconsistent|possible|sleeping function|Call Trace|suspicious|stall' | head -40
dmesg > $RES/dmesg.txt
echo "=== done"
--------------4wHx05ADZEaadpAmtpXW5uhv
Content-Type: text/plain; charset=UTF-8; name="guest-as-posted.log"
Content-Disposition: attachment; filename="guest-as-posted.log"
Content-Transfer-Encoding: base64

TklDczogZW5wMHMxIGVucDBzMgoyIHBhY2tldHMgdHJhbnNtaXR0ZWQsIDIgcmVjZWl2ZWQs
IDAlIHBhY2tldCBsb3NzLCB0aW1lIDEwNTRtcwpydHQgbWluL2F2Zy9tYXgvbWRldiA9IDAu
MTMyLzAuMTMzLzAuMTM0LzAuMDAxIG1zClt7ImlkIjogNjUsICJpZmluZGV4IjogMiwgImly
cSI6IDYwLCAidGhyZWFkZWQiOiAiZGlzYWJsZWQiLCAiZGVmZXItaGFyZC1pcnFzIjogMCwg
ImlycS1zdXNwZW5kLXRpbWVvdXQiOiAwLCAiZ3JvLWZsdXNoLXRpbWVvdXQiOiAwfV0KCk5B
UEkgaWQgNjUKPT09IGFiaQpyZWdpc3RlciBzdGF0aWMsIGJ1ZGdldCAwICAgICAgICAgICAg
ICAgICAgICByZXQgICAgMCAoZXhwZWN0ICAgIDApIG9rICBjdXJyIGJ1ZGdldCAwCnJlZ2lz
dGVyIHN0YXRpYywgYnVkZ2V0IDY0ICAgICAgICAgICAgICAgICAgIHJldCAgICAwIChleHBl
Y3QgICAgMCkgb2sgIGN1cnIgYnVkZ2V0IDAKcmVnaXN0ZXIgc3RhdGljLCBidWRnZXQgNjUg
KHJvb3QpICAgICAgICAgICAgcmV0ICAgIDAgKGV4cGVjdCAgICAwKSBvayAgY3VyciBidWRn
ZXQgNjQKcmVnaXN0ZXIgc3RhdGljLCBidWRnZXQgNjU1MzUgKHJvb3QpICAgICAgICAgcmV0
ICAgIDAgKGV4cGVjdCAgICAwKSBvayAgY3VyciBidWRnZXQgNjUKYWRkIGlkIHdpdGggYnVk
Z2V0IDggICAgICAgICAgICAgICAgICAgICAgICAgcmV0ICAtMjIgKGV4cGVjdCAgLTIyKSBv
ayAgY3VyciBidWRnZXQgOAphZGQgaWQsIGJ1ZGdldCAwICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICByZXQgICAgMCAoZXhwZWN0ICAgIDApIG9rICBjdXJyIGJ1ZGdldCA2NTUzNQpk
ZWwgaWQgd2l0aCBidWRnZXQgOCAgICAgICAgICAgICAgICAgICAgICAgICByZXQgIC0yMiAo
ZXhwZWN0ICAtMjIpIG9rICBjdXJyIGJ1ZGdldCA4CmRlbCBpZCwgYnVkZ2V0IDAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHJldCAgICAwIChleHBlY3QgICAgMCkgb2sgIGN1cnIg
YnVkZ2V0IDY1NTM1CnVucmVnaXN0ZXIgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHJldCAgICAwIGN1cnIgYnVkZ2V0IDY1NTM1IHRvIDEwMCByZXN2IDAgb2sKcmVnaXN0
ZXIgc3RhdGljLCBidWRnZXQgNjQgKG5vYm9keSkgICAgICAgICAgcmV0ICAgIDAgKGV4cGVj
dCAgICAwKSBvayAgY3VyciBidWRnZXQgMApyZWdpc3RlciBzdGF0aWMsIGJ1ZGdldCA2NSAo
bm9ib2R5KSAgICAgICAgICByZXQgICAtMSAoZXhwZWN0ICAgLTEpIG9rICBjdXJyIGJ1ZGdl
dCA2NQpyZWdpc3RlciBkeW5hbWljLCBidWRnZXQgMCAobm9ib2R5KSAgICAgICAgICByZXQg
ICAgMCAoZXhwZWN0ICAgIDApIG9rICBjdXJyIGJ1ZGdldCA2NAo9PT0gaXJxLXN1c3BlbmQt
dGltZW91dCAwIG5zCk5vbmUKW3siaWQiOiA2NSwgImlmaW5kZXgiOiAyLCAiaXJxIjogNjAs
ICJ0aHJlYWRlZCI6ICJkaXNhYmxlZCIsICJkZWZlci1oYXJkLWlycXMiOiAxMDAsICJpcnEt
c3VzcGVuZC10aW1lb3V0IjogMCwgImdyby1mbHVzaC10aW1lb3V0IjogMjAwMDAwfV0KCmly
cSA2MDogMjM0IGlycSA2MTogMjQgaXJxIDYyOiA0IApyZWN2IChkZWZlcj0xKTogNDk3IHBh
Y2tldHMgcmVjZWl2ZWQKaXJxIDYwOiAyMzQgaXJxIDYxOiAyNiBpcnEgNjI6IDQgCmhlbGQg
KGRlZmVyPTEpOiByZWN2IGNvbXBsZXRlZCBhZnRlciAxMC40IG1zLCAxMCBlbnRlcnMKaXJx
IDYwOiAyMzQgaXJxIDYxOiAyOCBpcnEgNjI6IDQgCnJlY3YgKGRlZmVyPTApOiA0OTYgcGFj
a2V0cyByZWNlaXZlZAppcnEgNjA6IDIzNCBpcnEgNjE6IDMwIGlycSA2MjogNCAKaGVsZCAo
ZGVmZXI9MCk6IHJlY3YgY29tcGxldGVkIGFmdGVyIDEwLjQgbXMsIDEwIGVudGVycwotLS0g
dW5wcml2aWxlZ2VkIHJpbmcgd2l0aCBhIHN0YXRpYyBOQVBJIGlkIGFuZCBubyBzb2NrZXQK
MyBwYWNrZXRzIHRyYW5zbWl0dGVkLCAzIHJlY2VpdmVkLCAwJSBwYWNrZXQgbG9zcywgdGlt
ZSA0MDltcwpydHQgbWluL2F2Zy9tYXgvbWRldiA9IDAuMTIxLzAuMjAyLzAuMjg4LzAuMDY4
IG1zCnBpbmcgd2hpbGUgaXQgcnVuczoKNCBwYWNrZXRzIHRyYW5zbWl0dGVkLCA0IHJlY2Vp
dmVkLCAwJSBwYWNrZXQgbG9zcywgdGltZSAzMDk4bXMKcnR0IG1pbi9hdmcvbWF4L21kZXYg
PSAwLjExNy8wLjE3OC8wLjMxMC8wLjA3NiBtcwpzdGFsbCAodWlkIDY1NTM0KTogNTcyMSBl
bnRlcnMgaW4gNi4wcwpwaW5nIGFmdGVyIGl0IGV4aXRzOgozIHBhY2tldHMgdHJhbnNtaXR0
ZWQsIDMgcmVjZWl2ZWQsIDAlIHBhY2tldCBsb3NzLCB0aW1lIDQwOW1zCnJ0dCBtaW4vYXZn
L21heC9tZGV2ID0gMC4wODUvMC4xODIvMC4yNzMvMC4wNzYgbXMKPT09IGlycS1zdXNwZW5k
LXRpbWVvdXQgMjAwMDAwMDAgbnMKTm9uZQpbeyJpZCI6IDY1LCAiaWZpbmRleCI6IDIsICJp
cnEiOiA2MCwgInRocmVhZGVkIjogImRpc2FibGVkIiwgImRlZmVyLWhhcmQtaXJxcyI6IDEw
MCwgImlycS1zdXNwZW5kLXRpbWVvdXQiOiAyMDAwMDAwMCwgImdyby1mbHVzaC10aW1lb3V0
IjogMjAwMDAwfV0KCmlycSA2MDogMjM0IGlycSA2MTogNzYgaXJxIDYyOiA0IApyZWN2IChk
ZWZlcj0xKTogNDk0IHBhY2tldHMgcmVjZWl2ZWQKaXJxIDYwOiAyMzQgaXJxIDYxOiA3NiBp
cnEgNjI6IDQgCmhlbGQgKGRlZmVyPTEpOiByZWN2IGRpZCBub3QgY29tcGxldGUgaW4gNS4w
cywgNDcwMCBlbnRlcnMKaGVsZCAoZGVmZXI9MSk6IGFmdGVyIHJlYXBpbmcsIHJlY3YgY29t
cGxldGVkIGluIDAuMyBtcwppcnEgNjA6IDIzNCBpcnEgNjE6IDc4IGlycSA2MjogNiAKcmVj
diAoZGVmZXI9MCk6IDY0NSBwYWNrZXRzIHJlY2VpdmVkCmlycSA2MDogMjM0IGlycSA2MTog
ODYgaXJxIDYyOiAzMiAKaGVsZCAoZGVmZXI9MCk6IHJlY3YgZGlkIG5vdCBjb21wbGV0ZSBp
biA1LjBzLCA0Njk5IGVudGVycwpoZWxkIChkZWZlcj0wKTogYWZ0ZXIgcmVhcGluZywgcmVj
diBjb21wbGV0ZWQgaW4gMC40IG1zCi0tLSB1bnByaXZpbGVnZWQgcmluZyB3aXRoIGEgc3Rh
dGljIE5BUEkgaWQgYW5kIG5vIHNvY2tldAozIHBhY2tldHMgdHJhbnNtaXR0ZWQsIDMgcmVj
ZWl2ZWQsIDAlIHBhY2tldCBsb3NzLCB0aW1lIDQwMm1zCnJ0dCBtaW4vYXZnL21heC9tZGV2
ID0gMC4xODkvMy43OTYvMTAuOTU3LzUuMDYzIG1zCnBpbmcgd2hpbGUgaXQgcnVuczoKNCBw
YWNrZXRzIHRyYW5zbWl0dGVkLCAwIHJlY2VpdmVkLCAxMDAlIHBhY2tldCBsb3NzLCB0aW1l
IDMxMDZtcwoKc3RhbGwgKHVpZCA2NTUzNCk6IDU2NDEgZW50ZXJzIGluIDYuMHMKcGluZyBh
ZnRlciBpdCBleGl0czoKMyBwYWNrZXRzIHRyYW5zbWl0dGVkLCAzIHJlY2VpdmVkLCAwJSBw
YWNrZXQgbG9zcywgdGltZSA0MDRtcwpydHQgbWluL2F2Zy9tYXgvbWRldiA9IDAuMTkzLzMu
NTQ3LzEwLjEyNi80LjY1MiBtcwo9PT0gZG1lc2cKWyAgICAwLjEzOTg0Nl0ga3Byb2Jlczog
a3Byb2JlIGp1bXAtb3B0aW1pemF0aW9uIGlzIGVuYWJsZWQuIEFsbCBrcHJvYmVzIGFyZSBv
cHRpbWl6ZWQgaWYgcG9zc2libGUuClsgICAgMC4yMDE2OTNdIDlwOiBJbnN0YWxsaW5nIHY5
ZnMgOXAyMDAwIGZpbGUgc3lzdGVtIHN1cHBvcnQKWyAgICAwLjU4NzQ5NV0gOXBuZXQ6IElu
c3RhbGxpbmcgOVAyMDAwIHN1cHBvcnQKPT09IGRvbmUKCg==
--------------4wHx05ADZEaadpAmtpXW5uhv
Content-Type: text/plain; charset=UTF-8; name="guest-with-fixup.log"
Content-Disposition: attachment; filename="guest-with-fixup.log"
Content-Transfer-Encoding: base64

TklDczogZW5wMHMxIGVucDBzMgoyIHBhY2tldHMgdHJhbnNtaXR0ZWQsIDIgcmVjZWl2ZWQs
IDAlIHBhY2tldCBsb3NzLCB0aW1lIDEwNTRtcwpydHQgbWluL2F2Zy9tYXgvbWRldiA9IDAu
MTM4LzAuMTgxLzAuMjI1LzAuMDQzIG1zClt7ImlkIjogNjUsICJpZmluZGV4IjogMiwgImly
cSI6IDYwLCAidGhyZWFkZWQiOiAiZGlzYWJsZWQiLCAiZGVmZXItaGFyZC1pcnFzIjogMCwg
ImlycS1zdXNwZW5kLXRpbWVvdXQiOiAwLCAiZ3JvLWZsdXNoLXRpbWVvdXQiOiAwfV0KCk5B
UEkgaWQgNjUKPT09IGFiaQpyZWdpc3RlciBzdGF0aWMsIGJ1ZGdldCAwICAgICAgICAgICAg
ICAgICAgICByZXQgICAgMCAoZXhwZWN0ICAgIDApIG9rICBjdXJyIGJ1ZGdldCAwCnJlZ2lz
dGVyIHN0YXRpYywgYnVkZ2V0IDY0ICAgICAgICAgICAgICAgICAgIHJldCAgICAwIChleHBl
Y3QgICAgMCkgb2sgIGN1cnIgYnVkZ2V0IDAKcmVnaXN0ZXIgc3RhdGljLCBidWRnZXQgNjUg
KHJvb3QpICAgICAgICAgICAgcmV0ICAgIDAgKGV4cGVjdCAgICAwKSBvayAgY3VyciBidWRn
ZXQgNjQKcmVnaXN0ZXIgc3RhdGljLCBidWRnZXQgNjU1MzUgKHJvb3QpICAgICAgICAgcmV0
ICAgIDAgKGV4cGVjdCAgICAwKSBvayAgY3VyciBidWRnZXQgNjUKYWRkIGlkIHdpdGggYnVk
Z2V0IDggICAgICAgICAgICAgICAgICAgICAgICAgcmV0ICAtMjIgKGV4cGVjdCAgLTIyKSBv
ayAgY3VyciBidWRnZXQgOAphZGQgaWQsIGJ1ZGdldCAwICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICByZXQgICAgMCAoZXhwZWN0ICAgIDApIG9rICBjdXJyIGJ1ZGdldCA2NTUzNQpk
ZWwgaWQgd2l0aCBidWRnZXQgOCAgICAgICAgICAgICAgICAgICAgICAgICByZXQgIC0yMiAo
ZXhwZWN0ICAtMjIpIG9rICBjdXJyIGJ1ZGdldCA4CmRlbCBpZCwgYnVkZ2V0IDAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIHJldCAgICAwIChleHBlY3QgICAgMCkgb2sgIGN1cnIg
YnVkZ2V0IDY1NTM1CnVucmVnaXN0ZXIgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIHJldCAgICAwIGN1cnIgYnVkZ2V0IDY1NTM1IHRvIDEwMCByZXN2IDAgb2sKcmVnaXN0
ZXIgc3RhdGljLCBidWRnZXQgNjQgKG5vYm9keSkgICAgICAgICAgcmV0ICAgIDAgKGV4cGVj
dCAgICAwKSBvayAgY3VyciBidWRnZXQgMApyZWdpc3RlciBzdGF0aWMsIGJ1ZGdldCA2NSAo
bm9ib2R5KSAgICAgICAgICByZXQgICAtMSAoZXhwZWN0ICAgLTEpIG9rICBjdXJyIGJ1ZGdl
dCA2NQpyZWdpc3RlciBkeW5hbWljLCBidWRnZXQgMCAobm9ib2R5KSAgICAgICAgICByZXQg
ICAgMCAoZXhwZWN0ICAgIDApIG9rICBjdXJyIGJ1ZGdldCA2NAo9PT0gaXJxLXN1c3BlbmQt
dGltZW91dCAwIG5zCk5vbmUKW3siaWQiOiA2NSwgImlmaW5kZXgiOiAyLCAiaXJxIjogNjAs
ICJ0aHJlYWRlZCI6ICJkaXNhYmxlZCIsICJkZWZlci1oYXJkLWlycXMiOiAxMDAsICJpcnEt
c3VzcGVuZC10aW1lb3V0IjogMCwgImdyby1mbHVzaC10aW1lb3V0IjogMjAwMDAwfV0KCmly
cSA2MDogMjMwIGlycSA2MTogMjQgaXJxIDYyOiA0IApyZWN2IChkZWZlcj0xKTogNDkzIHBh
Y2tldHMgcmVjZWl2ZWQKaXJxIDYwOiAyMzAgaXJxIDYxOiAyNiBpcnEgNjI6IDQgCmhlbGQg
KGRlZmVyPTEpOiByZWN2IGNvbXBsZXRlZCBhZnRlciAxMC40IG1zLCAxMCBlbnRlcnMKaXJx
IDYwOiAyMzAgaXJxIDYxOiAyOCBpcnEgNjI6IDQgCnJlY3YgKGRlZmVyPTApOiA0OTQgcGFj
a2V0cyByZWNlaXZlZAppcnEgNjA6IDIzMCBpcnEgNjE6IDMwIGlycSA2MjogNCAKaGVsZCAo
ZGVmZXI9MCk6IHJlY3YgY29tcGxldGVkIGFmdGVyIDEwLjQgbXMsIDEwIGVudGVycwotLS0g
dW5wcml2aWxlZ2VkIHJpbmcgd2l0aCBhIHN0YXRpYyBOQVBJIGlkIGFuZCBubyBzb2NrZXQK
MyBwYWNrZXRzIHRyYW5zbWl0dGVkLCAzIHJlY2VpdmVkLCAwJSBwYWNrZXQgbG9zcywgdGlt
ZSA0MDltcwpydHQgbWluL2F2Zy9tYXgvbWRldiA9IDAuMDg2LzAuMjY5LzAuMzg4LzAuMTMx
IG1zCnBpbmcgd2hpbGUgaXQgcnVuczoKNCBwYWNrZXRzIHRyYW5zbWl0dGVkLCA0IHJlY2Vp
dmVkLCAwJSBwYWNrZXQgbG9zcywgdGltZSAzMDgybXMKcnR0IG1pbi9hdmcvbWF4L21kZXYg
PSAwLjE1Mi8wLjIxNS8wLjI5MC8wLjA0OSBtcwpzdGFsbCAodWlkIDY1NTM0KTogNTY5MCBl
bnRlcnMgaW4gNi4wcwpwaW5nIGFmdGVyIGl0IGV4aXRzOgozIHBhY2tldHMgdHJhbnNtaXR0
ZWQsIDMgcmVjZWl2ZWQsIDAlIHBhY2tldCBsb3NzLCB0aW1lIDQwOW1zCnJ0dCBtaW4vYXZn
L21heC9tZGV2ID0gMC4xNTcvMC4yMjUvMC4zMjEvMC4wNjkgbXMKPT09IGlycS1zdXNwZW5k
LXRpbWVvdXQgMjAwMDAwMDAgbnMKTm9uZQpbeyJpZCI6IDY1LCAiaWZpbmRleCI6IDIsICJp
cnEiOiA2MCwgInRocmVhZGVkIjogImRpc2FibGVkIiwgImRlZmVyLWhhcmQtaXJxcyI6IDEw
MCwgImlycS1zdXNwZW5kLXRpbWVvdXQiOiAyMDAwMDAwMCwgImdyby1mbHVzaC10aW1lb3V0
IjogMjAwMDAwfV0KCmlycSA2MDogMjMwIGlycSA2MTogNzYgaXJxIDYyOiA0IApyZWN2IChk
ZWZlcj0xKTogNDkzIHBhY2tldHMgcmVjZWl2ZWQKaXJxIDYwOiAyMzAgaXJxIDYxOiA3NiBp
cnEgNjI6IDQgCmhlbGQgKGRlZmVyPTEpOiByZWN2IGNvbXBsZXRlZCBhZnRlciAyMC4yIG1z
LCAxOSBlbnRlcnMKaXJxIDYwOiAyMzAgaXJxIDYxOiA3OCBpcnEgNjI6IDQgCnJlY3YgKGRl
ZmVyPTApOiA0OTYgcGFja2V0cyByZWNlaXZlZAppcnEgNjA6IDIzMCBpcnEgNjE6IDgwIGly
cSA2MjogNCAKaGVsZCAoZGVmZXI9MCk6IHJlY3YgY29tcGxldGVkIGFmdGVyIDIwLjIgbXMs
IDE5IGVudGVycwotLS0gdW5wcml2aWxlZ2VkIHJpbmcgd2l0aCBhIHN0YXRpYyBOQVBJIGlk
IGFuZCBubyBzb2NrZXQKMyBwYWNrZXRzIHRyYW5zbWl0dGVkLCAzIHJlY2VpdmVkLCAwJSBw
YWNrZXQgbG9zcywgdGltZSA0MDltcwpydHQgbWluL2F2Zy9tYXgvbWRldiA9IDAuMTE1LzAu
MTc4LzAuMjgwLzAuMDcyIG1zCnBpbmcgd2hpbGUgaXQgcnVuczoKNCBwYWNrZXRzIHRyYW5z
bWl0dGVkLCA0IHJlY2VpdmVkLCAwJSBwYWNrZXQgbG9zcywgdGltZSAzMDUwbXMKcnR0IG1p
bi9hdmcvbWF4L21kZXYgPSAwLjEwNS8wLjE4My8wLjI2My8wLjA2OSBtcwpzdGFsbCAodWlk
IDY1NTM0KTogNTcxNyBlbnRlcnMgaW4gNi4wcwpwaW5nIGFmdGVyIGl0IGV4aXRzOgozIHBh
Y2tldHMgdHJhbnNtaXR0ZWQsIDMgcmVjZWl2ZWQsIDAlIHBhY2tldCBsb3NzLCB0aW1lIDQx
Mm1zCnJ0dCBtaW4vYXZnL21heC9tZGV2ID0gMC4xMTIvMC4xNTEvMC4xNzcvMC4wMjggbXMK
PT09IGRtZXNnClsgICAgMC4xNDI2MjVdIGtwcm9iZXM6IGtwcm9iZSBqdW1wLW9wdGltaXph
dGlvbiBpcyBlbmFibGVkLiBBbGwga3Byb2JlcyBhcmUgb3B0aW1pemVkIGlmIHBvc3NpYmxl
LgpbICAgIDAuMjA0MDE2XSA5cDogSW5zdGFsbGluZyB2OWZzIDlwMjAwMCBmaWxlIHN5c3Rl
bSBzdXBwb3J0ClsgICAgMC42NTg2NzZdIDlwbmV0OiBJbnN0YWxsaW5nIDlQMjAwMCBzdXBw
b3J0Cj09PSBkb25lCgo=

--------------4wHx05ADZEaadpAmtpXW5uhv--
